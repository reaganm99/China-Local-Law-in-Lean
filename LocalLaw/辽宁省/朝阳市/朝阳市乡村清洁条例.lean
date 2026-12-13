import Std

/- 《朝阳市乡村清洁条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市乡村清洁条例»

/- 原文
第七条　村（居）民委员会负责具体实施本区域内乡村清洁工作，可以通过村规民约约定乡村清洁内容，制定乡村清洁管理制度，落实乡村清洁责任。
鼓励以“道德银行”“积分换购”等方式开展乡村清洁工作。
-/

/- 第一款。村（居）民委员会负责本区域的乡村清洁具体实施，并可以通过村规民约约定清洁内容。 -/
def committeeCleaningRule (isCommittee inArea byVillageRules : Bool) : Bool × Bool :=
  let responsible := isCommittee && inArea
  (responsible, responsible && byVillageRules)

theorem committeeMaySetCleaningContents (isCommittee inArea byVillageRules : Bool)
    (hCommittee : isCommittee = true) (hArea : inArea = true)
    (hRules : byVillageRules = true) :
    committeeCleaningRule isCommittee inArea byVillageRules = (true, true) := by
  simp [committeeCleaningRule, hCommittee, hArea, hRules]

example : committeeCleaningRule true true true = (true, true) := by decide
example : committeeCleaningRule true true false = (true, false) := by decide
example : committeeCleaningRule true false true = (false, false) := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市乡村清洁条例»
