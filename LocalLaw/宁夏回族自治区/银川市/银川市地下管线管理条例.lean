import Std

/- 《银川市地下管线管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2013-09-30，施行日 2013-11-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市地下管线管理条例»

/- 原文
第十条　敷设地下管线应当符合以下避让原则：
（1） 压力管线让重力管线；
（2） 临时管线让永久管线；
（3） 小管径管线让大管径管线；
（4） 可弯曲管线让不易弯曲管线；
（5） 支管线让主干管线；
（六）安全介质管线让易燃易爆介质管线。
-/

/- 地下管线敷设中的成对避让关系。按条文列举的六对管线确定避让方向。 -/
inductive PipelineClass where
  | pressure | gravity | temporary | permanent | smallDiameter | largeDiameter
  | flexible | rigid | branch | trunk | safeMedium | flammableExplosiveMedium

def mustYield : PipelineClass → PipelineClass → Bool
  | .pressure, .gravity
  | .temporary, .permanent
  | .smallDiameter, .largeDiameter
  | .flexible, .rigid
  | .branch, .trunk
  | .safeMedium, .flammableExplosiveMedium => true
  | _, _ => false

theorem pressure_yields_to_gravity : mustYield .pressure .gravity = true := rfl

example : mustYield .branch .trunk = true := rfl
example : mustYield .permanent .temporary = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市地下管线管理条例»
