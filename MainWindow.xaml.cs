using System.Diagnostics; using System.IO; using System.Windows;
namespace ClaudeExecutor;
public partial class MainWindow : Window {
 public MainWindow(){InitializeComponent();}
 private async void Run_Click(object sender,RoutedEventArgs e){
   string? lune=FindLune(); if(lune==null){Output.Text="Lune executable not found. Install Lune and add 'lune' to PATH.\nSee README.md.";return;}
   string file=Path.Combine(Path.GetTempPath(),"claude_executor_"+Guid.NewGuid().ToString("N")+".luau"); await File.WriteAllTextAsync(file,Editor.Text);
   try {var p=new Process(); p.StartInfo.FileName=lune; p.StartInfo.ArgumentList.Add("run");p.StartInfo.ArgumentList.Add(file);p.StartInfo.UseShellExecute=false;p.StartInfo.RedirectStandardOutput=true;p.StartInfo.RedirectStandardError=true;p.StartInfo.CreateNoWindow=true;p.Start();
   var stdout=p.StandardOutput.ReadToEndAsync();var stderr=p.StandardError.ReadToEndAsync();await p.WaitForExitAsync();Output.Text=await stdout+await stderr+"\n[exit code: "+p.ExitCode+"]";}
   catch(Exception ex){Output.Text="Runtime error: "+ex.Message;} finally{try{File.Delete(file);}catch{}}
 }
 private static string? FindLune(){string? path=Environment.GetEnvironmentVariable("PATH");if(path==null)return null;foreach(var d in path.Split(Path.PathSeparator)){var f=Path.Combine(d,"lune.exe");if(File.Exists(f))return f;}return null;}
 private void Clear_Click(object sender,RoutedEventArgs e){Editor.Clear();Output.Clear();}
}