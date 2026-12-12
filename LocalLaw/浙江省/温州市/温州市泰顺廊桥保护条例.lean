import Std

/- 《温州市泰顺廊桥保护条例》
温州市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
-/

namespace LocalLaw.«浙江省».«温州市».«温州市泰顺廊桥保护条例»

/- 原文
第七条　泰顺县人民政府应当将泰顺廊桥保护所需经费列入本级财政预算，用于下列事项：
（一）编制泰顺廊桥相关保护规划；
（二）保养、修缮泰顺廊桥；
（三）整治泰顺廊桥周边环境；
（四）申报世界文化遗产；
（五）继承、弘扬泰顺廊桥传统民俗文化；
（六）传承、传播木拱桥传统营造技艺；
（七）其他保护项目。
-/

/- 财政预算所列经费的用途。第六项单列传统营造技艺传承传播，第七项仅涵盖其他保护项目 -/
inductive BridgeBudgetUse where
  | planning | maintenance | surroundings | heritageNomination
  | folkTraditions | traditionalCraft
  | other (protectsBridge : Bool)

def listedBudgetUse : BridgeBudgetUse → Bool
  | .other protectsBridge => protectsBridge
  | _ => true

theorem otherBudgetUseRequiresProtection (protectsBridge : Bool) :
    listedBudgetUse (.other protectsBridge) = true ↔ protectsBridge = true := Iff.rfl

example : listedBudgetUse .traditionalCraft = true := by decide
example : listedBudgetUse (.other false) = false := by decide

/- 原文
第十九条　泰顺县人民政府应当采取下列措施，推动传承、传播木拱桥传统营造技艺：
（一）建设传承基地、体验基地；
（二）支持木拱桥传统营造技艺代表性项目传承人开展木拱桥营造实践活动，开展授徒、传艺、交流等后继人才培养活动；
（三）鼓励发掘、记录、整理、展示木拱桥传统营造技艺及其实物，出版相关书籍和音像资料；
（四）传承、传播木拱桥传统营造技艺的其他措施。
-/

/- 传统营造技艺传承传播措施第一项。县政府建设传承和体验两类基地 -/
def baseMeasuresTaken (heritageBase experienceBase : Bool) : Bool :=
  heritageBase && experienceBase

theorem heritageBaseAloneInsufficient (experienceBase : Bool) :
    baseMeasuresTaken true experienceBase = true ↔ experienceBase = true := by
  cases experienceBase <;> decide

example : baseMeasuresTaken true true = true := by decide
example : baseMeasuresTaken true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市泰顺廊桥保护条例»
