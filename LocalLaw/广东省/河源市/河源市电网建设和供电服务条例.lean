import Std

/- 《河源市电网建设和供电服务条例》
河源市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
-/

namespace LocalLaw.«广东省».«河源市».«河源市电网建设和供电服务条例»

/- 原文
第七条　本市加快构建适应国民经济和社会发展需要的新型电力系统，推动新能源多元化开发利用，加强电源、电网、负荷、储能协同建设，推进电网基础设施智能化改造和智能微电网建设，提升城乡配电网供电保障能力和综合承载能力，支持和配合重点产业聚集区、智慧产业园区、民生保障等重点项目发展。
-/

/- 电力系统协同建设。加强电源、电网、负荷、储能协同建设 -/
def coversPowerSystemCoordination (generation grid load storage : Bool) : Bool :=
  generation && grid && load && storage

theorem coordinationRequiresStorage :
    coversPowerSystemCoordination true true true false = false := by decide

example : coversPowerSystemCoordination true true true true = true := by decide
example : coversPowerSystemCoordination true false true true = false := by decide

/- 原文
第十七条　在电力设施周围或者电力设施保护区内进行可能危害电力设施安全的打桩、钻探、开挖、爆破、施工作业、无人机飞行等活动的，作业单位或者个人应当与电力设施产权人协商并就有关安全保护措施达成协议，确保施工作业和电力设施安全。
对危害电力设施安全的行为，电力设施产权人有权制止并劝其改正、恢复原状、排除妨害、赔偿损失，请求有关行政主管部门和司法机关处理，以及采取法律、法规或者政府授权的其他必要手段。
-/

/- 安全保护协商程序。在设施周围或保护区内开展可能危害设施安全的活动，作业方须与产权人协商并达成保护措施协议 -/
def requiresPowerFacilityProtectionAgreement
    (nearFacility inProtectionZone mayEndangerFacility : Bool) : Bool :=
  (nearFacility || inProtectionZone) && mayEndangerFacility

theorem protectedZoneHazardRequiresAgreement :
    requiresPowerFacilityProtectionAgreement false true true = true := by decide

example : requiresPowerFacilityProtectionAgreement true false true = true := by decide
example : requiresPowerFacilityProtectionAgreement true true false = false := by decide

end LocalLaw.«广东省».«河源市».«河源市电网建设和供电服务条例»
