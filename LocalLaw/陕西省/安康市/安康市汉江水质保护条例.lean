import Std

/- 《安康市汉江水质保护条例》
安康市人民代表大会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
-/

namespace LocalLaw.«陕西省».«安康市».«安康市汉江水质保护条例»

/- 原文
第三条　汉江流域水质保护坚持生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与、损害担责的原则。
-/

/- 汉江流域水质保护原则。将条文列举的七项原则分别记录，原则要求同时纳入。 -/
def protectionPrinciplesIncluded (ecology green prevention systemic regional publicParticipation accountability : Bool) : Bool :=
  ecology && green && prevention && systemic && regional && publicParticipation && accountability

theorem allProtectionPrinciplesIncluded :
    protectionPrinciplesIncluded true true true true true true true = true := by decide

example : protectionPrinciplesIncluded true true true true true false true = false := by decide
example : protectionPrinciplesIncluded true true true true true true false = false := by decide

/- 原文
第七条　汉江流域实行河湖长制，分级分段组织领导水资源保护、水污染防治、水域岸线管理、水环境治理等工作。
-/

/- 河湖长制组织层级。河湖长制对相关工作实行分级和分段组织领导。 -/
def riverChiefOrganization (riverChiefSystem byLevel byReach : Bool) : Bool :=
  riverChiefSystem && byLevel && byReach

theorem levelsAloneInsufficient (system : Bool) :
    riverChiefOrganization system true false = false := by
  cases system <;> decide

example : riverChiefOrganization true true true = true := by decide
example : riverChiefOrganization false true true = false := by decide

/- 原文
第四十条　本市人民政府与汉中市人民政府协商确定跨界区域河道汛期漂浮物联动打捞方案，明确清理责任、清理时间、范围、费用承担等事项。
-/

/- 跨界河道汛期漂浮物联动打捞。安康市政府与汉中市政府协商确定方案，须明确清理责任、时间、范围和费用承担。 -/
def jointSalvagePlanComplete (agreedWithHanzhong responsibility time scope costs : Bool) : Bool :=
  agreedWithHanzhong && responsibility && time && scope && costs

theorem missingCostAllocation (agreed responsibility time scope : Bool) :
    jointSalvagePlanComplete agreed responsibility time scope false = false := by
  simp [jointSalvagePlanComplete]

example : jointSalvagePlanComplete true true true true true = true := by decide
example : jointSalvagePlanComplete false true true true true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市汉江水质保护条例»
