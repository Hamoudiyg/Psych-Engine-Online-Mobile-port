package mobile;

#if sys
import sys.FileSystem;
#end
import haxe.io.Path;
import lime.system.System;

class StorageUtil
{
	public static function getStorageDirectory():String
	{
		#if android
		var dir:String = System.applicationStorageDirectory;
		if (dir == null || dir.length == 0)
			dir = "/sdcard/Android/data/boo.sniro.psychonline/files/";
		return Path.addTrailingSlash(dir);
		#else
		return "./";
		#end
	}

	public static function init():Void
	{
		#if (android && sys)
		var baseDir:String = getStorageDirectory();
		var folders:Array<String> = [
			baseDir,
			baseDir + "mods",
			baseDir + "crash"
		];

		for (folder in folders)
		{
			try
			{
				if (!FileSystem.exists(folder))
					FileSystem.createDirectory(folder);
			}
			catch (e:Dynamic)
			{
				trace('StorageUtil: Failed to create directory $folder -> $e');
			}
		}
		#end
	}
}