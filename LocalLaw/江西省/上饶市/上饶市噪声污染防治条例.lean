import Std

/- 《上饶市噪声污染防治条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-04-16，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市噪声污染防治条例»

/- 原文
第二十八条　违反本条例规定，商场超市、餐饮服务等商业经营场所使用设备、设施产生噪声超过噪声排放标准的，由市场监督管理部门依法处罚。
违反本条例规定，游艺、歌舞等营业性文化娱乐场所使用设备、设施产生噪声超过噪声排放标准的，由文化主管部门依法处罚。
-/

/- 经营场所设备设施噪声超标的处罚机关。基于条例违法、设备设施产生噪声且超过排放标准的事实，商业经营场所由市场监督管理部门依法处罚，营业性文化娱乐场所由文化主管部门依法处罚 -/
inductive NoiseVenue where
  | commercial
  | culturalEntertainment

inductive NoisePenaltyAuthority where
  | marketRegulation
  | culture
  deriving DecidableEq

def noisePenaltyAuthority
    (venue : NoiseVenue) (violatesOrdinance equipmentNoise exceedsStandard : Bool) :
    Option NoisePenaltyAuthority :=
  if violatesOrdinance && equipmentNoise && exceedsStandard then
    some (match venue with
      | .commercial => .marketRegulation
      | .culturalEntertainment => .culture)
  else none

theorem excessEquipmentNoiseRoutesByVenue (venue : NoiseVenue) (unlawful : Bool)
    (established : unlawful = true) :
    noisePenaltyAuthority venue unlawful true true =
      some (match venue with
        | .commercial => .marketRegulation
        | .culturalEntertainment => .culture) := by
  simp [noisePenaltyAuthority, established]

example : noisePenaltyAuthority .culturalEntertainment true true true = some .culture := by decide
example : noisePenaltyAuthority .commercial true true false = none := by decide

/- 原文
第三十二条　本条例所称噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
本条例所称噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。
-/

/- 噪声污染定义第一款。超过噪声排放标准，或者未依法采取防控措施而产生噪声，还须干扰他人正常生活、工作和学习 -/
def constitutesNoisePollution
    (exceedsStandard noiseFromMissingRequiredControls interferesWithOthers : Bool) : Bool :=
  (exceedsStandard || noiseFromMissingRequiredControls) && interferesWithOthers

theorem noiseWithoutInterferenceIsNotPollution (exceeds missingControls : Bool) :
    constitutesNoisePollution exceeds missingControls false = false := by
  simp [constitutesNoisePollution]

example : constitutesNoisePollution false true true = true := by decide
example : constitutesNoisePollution true false false = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市噪声污染防治条例»


/- 《上饶市噪声污染防治条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-04-16，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市噪声污染防治条例».Extra10

/- 原文
第十条　生态环境主管部门会同公安机关根据声环境保护的需要，可以在医院、学校等噪声敏感建筑物周边划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。
-/

/- 噪声敏感建筑物周边的禁行禁鸣路段及时间。生态环境主管部门会同公安机关根据保护需要可以划定周边禁行禁鸣路段及时间，划定后向社会公告并由公安机关交通管理部门依法设置标志、标线 -/
def noiseRestrictionAvailable (nearSensitiveBuilding protectionNeeded jointDesignation : Bool) : Bool :=
  nearSensitiveBuilding && protectionNeeded && jointDesignation

def noiseRestrictionImplementation (designated publiclyAnnounced lawfullySignedAndMarked : Bool) : Bool :=
  !designated || (publiclyAnnounced && lawfullySignedAndMarked)

theorem mayDesignateNoiseRestriction : noiseRestrictionAvailable true true true = true := by decide

theorem designationRequiresAnnouncement :
    noiseRestrictionImplementation true false true = false := by decide

example : noiseRestrictionAvailable true false true = false := by decide
example : noiseRestrictionAvailable true true false = false := by decide
example : noiseRestrictionImplementation true true true = true := by decide
example : noiseRestrictionImplementation true true false = false := by decide

/- 原文
第十二条　机动车、非机动车防盗报警装置应当规范安装、合理使用，避免防盗报警装置长时间鸣响干扰他人正常生活、工作和学习。
-/

/- 机动车和非机动车防盗报警装置的噪声干扰。规范安装、合理使用，并避免装置长时间鸣响干扰正常生活、工作和学习。安装及使用是否合规范由外部给定 -/
inductive AlarmVehicle where
  | motor | nonMotor

def alarmRule (_vehicle : AlarmVehicle)
    (properInstallation reasonableUse prolongedSound disruptsLife disruptsWork disruptsStudy : Bool) : Bool :=
  properInstallation && reasonableUse &&
    !(prolongedSound && (disruptsLife || disruptsWork || disruptsStudy))

theorem extendedAlarmInterferenceFails (vehicle : AlarmVehicle) :
    alarmRule vehicle true true true false false true = false := by cases vehicle <;> decide

example : alarmRule .nonMotor true true false false false false = true := by decide
example : alarmRule .motor false true false false false false = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市噪声污染防治条例».Extra10
