import Std

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市房屋建筑和市政基础设施工程质量管理条例»

/- 原文
第二十七条　违反本条例第九条规定，施工单位在施工中偷工减料，使用不合格建筑材料、建筑构配件和设备，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的，责令改正，处工程合同价款2%以上4%以下罚款;造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的,依据《建设工程质量管理条例》的相关规定处理。
前款所称工程合同价款是指违法行为直接涉及或者可能影响的分项工程、单位工程或者工程合同价款。
-/

/- 第一款罚款幅度及第二款合同价款口径。对第一款列举的施工违法行为，按第二款所指相关工程合同价款计算百分之二至百分之四罚款 -/
def constructionFineInRange (relevantContractPrice fine : Nat) : Prop :=
  2 * relevantContractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * relevantContractPrice

theorem belowTwoPercentOutsideRange (relevantContractPrice fine : Nat)
    (hBelow : 100 * fine < 2 * relevantContractPrice) :
    ¬ constructionFineInRange relevantContractPrice fine := by
  intro hRange
  exact (Nat.not_lt_of_ge hRange.1) hBelow

example : constructionFineInRange 10000 200 := by unfold constructionFineInRange; decide
example : constructionFineInRange 10000 400 := by unfold constructionFineInRange; decide
example : ¬ constructionFineInRange 10000 401 := by unfold constructionFineInRange; decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市房屋建筑和市政基础设施工程质量管理条例»
