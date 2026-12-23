{ lib, ... }:
let
  skillsDir = ./claude/skills;
  isSkill = name: type:
    type == "directory"
    && !lib.hasPrefix "_" name
    && builtins.pathExists (skillsDir + "/${name}/SKILL.md");
in
{
  home.file = lib.mapAttrs'
    (name: _: lib.nameValuePair ".claude/skills/${name}" {
      source = skillsDir + "/${name}";
      recursive = false;
    })
    (lib.filterAttrs isSkill (builtins.readDir skillsDir));
}
