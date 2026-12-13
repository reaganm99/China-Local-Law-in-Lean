import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第十六条（节选）　教育、人力资源和社会保障等部门应当指导和督促学校及其他教育机构将恐怖活动预防、应急知识纳入教育、教学、培训的内容，并根据需要将恐怖活动预防、应急知识编入中小学地方教材和职业培训教材。
行政职权、教育责任和公益事项的范围
-/
-- 仅译有关部门将预防和应急知识纳入教育教学培训时对学校及其他教育机构承担的指导督促职责，教材编入另计。第一项取「教育」这类主体或条件，第二项取「指导」这类对应事项。
def listedPair_e6d1aa177d08_16 (scope item : String) : Bool :=
  (["教育", "人力资源和社会保障"] : List String).contains scope && (["指导", "督促"] : List String).contains item
theorem rule_e6d1aa177d08_16 (s i : String) :
    listedPair_e6d1aa177d08_16 s i = true ↔ s ∈ (["教育", "人力资源和社会保障"] : List String) ∧ i ∈ (["指导", "督促"] : List String) := by
  simp only [listedPair_e6d1aa177d08_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e6d1aa177d08_16 "教育" "指导" = true := by decide
example : listedPair_e6d1aa177d08_16 "人力资源和社会保障" "督促" = true := by decide
example : listedPair_e6d1aa177d08_16 "教育" "未列事项" = false := by decide
example : listedPair_e6d1aa177d08_16 "未列对象" "督促" = false := by decide

end LocalLaw.Supplement
