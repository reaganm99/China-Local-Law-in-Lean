import Std

/- 《鹰潭市优化营商环境若干规定》
鹰潭市人民代表大会常务委员会 · 索引公布日 2023-12-18，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市优化营商环境若干规定»

/- 原文
第七条　在城镇规划建设用地范围内，供水、供电、供气、通信、排水等基础配套设施应当延伸至用户建筑区划红线，不得由用户承担建筑区划红线外发生的费用，法律、法规和国家、省有关政策另有规定的除外。
-/

/- 城镇规划建设用地内的基础配套。模型区分延伸义务与红线外费用禁令，例外限于符合条文依据的另有规定。 -/
def extensionRequired (inPlannedLand : Bool) : Bool := inPlannedLand

def userChargeProhibited (inPlannedLand outsideLine hasException : Bool) : Bool :=
  inPlannedLand && outsideLine && !hasException

theorem article7_default_connection_and_charge :
    extensionRequired true = true ∧ userChargeProhibited true true false = true := by
  decide

example : userChargeProhibited true true true = false := by decide
example : userChargeProhibited true true false = true := by decide
example : userChargeProhibited true false false = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市优化营商环境若干规定»
