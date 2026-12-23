#!/usr/bin/env bash

set -e

# keep track of the last executed command
trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
# echo an error message before exiting
trap 'echo "\"${last_command}\" command failed with exit code $?."' EXIT

if [ -d "$HOME/.config/REAPER" ]; then
  BACKUP_TIMESTAMP=$(date -u "+%Y%m%dT%H%M%S")
  BACKUP_FOLDER="$HOME/.config/ultraschall/backups/$BACKUP_TIMESTAMP"
  mkdir -p "$BACKUP_FOLDER"
  cp -r "$HOME/.config/REAPER" "$BACKUP_FOLDER"
  if [ $? -eq 0 ]; then
    echo "Your current REAPER configuration has been saved to $BACKUP_FOLDER."
  fi

  echo "Installing the Ultraschall REAPER Theme..."
  tar xf ./themes/ultraschall-theme.tar -C "$HOME/.config/REAPER"
  echo "Done."

  echo "Installing the Ultraschall REAPER Plug-ins..."
  cp -fr ./plugins/* "$HOME/.config/REAPER/UserPlugins"
  echo "Done."

  echo "Installing the Ultraschall StudioLink plugin..."
  mkdir -p "$HOME/.config/REAPER/UserPlugins/FX"
  cp -f ./custom-plugins/StudioLink.clap "$HOME/.config/REAPER/UserPlugins/FX"
  echo "Done."

  echo "Installing the Ultraschall StudioLink OnAir plugin..."
  mkdir -p "$HOME/.config/REAPER/UserPlugins/FX"
  cp -f ./custom-plugins/StudioLinkOnAir.clap "$HOME/.config/REAPER/UserPlugins/FX"
  echo "Done."

  echo "Installing the Ultraschall Soundboard plugin..."
  mkdir -p "$HOME/.config/REAPER/UserPlugins/FX"
  rm -rf "$HOME/.vst3/Soundboard.vst3"
  cp -fr ./custom-plugins/Soundboard.vst3 "$HOME/.config/REAPER/UserPlugins/FX"
  echo "Done."

  echo "Installing the Ultraschall REAPER Scripts..."
  cp -fr ./scripts/* "$HOME/.config/REAPER/Scripts"
  echo "Done."

  echo "Installing Liberation fonts..."
  if [ -d "$HOME/.fonts" ]; then
    rm -f "$HOME/.fonts/LiberationMono*.ttf"
    rm -f "$HOME/.fonts/LiberationSans*.ttf"
    rm -f "$HOME/.fonts/LiberationSerif*.ttf"
  else
    mkdir -p "$HOME/.fonts"
  fi
  cp -f ./fonts/LiberationMono*.ttf "$HOME/.fonts"
  cp -f ./fonts/LiberationSans*.ttf "$HOME/.fonts"
  cp -f ./fonts/LiberationSerif*.ttf "$HOME/.fonts"
  fc-cache -f
  echo "Done."
else
  echo "Please open REAPER first to set it up, then run this installer again."
fi

trap - DEBUG
trap - EXIT
