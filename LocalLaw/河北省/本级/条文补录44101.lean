import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十五条（节选）　禁止在下列海域内开采海砂：（一）军事管理区、国防设施保护范围；（二）海底电缆、管道保护范围；（三）航道、锚地、船舶定线制海区；
地方行政责任与适用对象的列举
-/
-- 仅译第三项海域与被禁止活动的对应。第一项取「航道」这类主体或条件，第二项取「开采海砂」这类对应事项。
def listedPair_67c069c82dd8_35 (scope item : String) : Bool :=
  (["航道", "锚地", "船舶定线制海区"] : List String).contains scope && (["开采海砂"] : List String).contains item
theorem rule_67c069c82dd8_35 (s i : String) :
    listedPair_67c069c82dd8_35 s i = true ↔ s ∈ (["航道", "锚地", "船舶定线制海区"] : List String) ∧ i ∈ (["开采海砂"] : List String) := by
  simp only [listedPair_67c069c82dd8_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_67c069c82dd8_35 "航道" "开采海砂" = true := by decide
example : listedPair_67c069c82dd8_35 "船舶定线制海区" "开采海砂" = true := by decide
example : listedPair_67c069c82dd8_35 "航道" "未列事项" = false := by decide
example : listedPair_67c069c82dd8_35 "未列对象" "开采海砂" = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十五条（节选）　鼓励改造提升食用菌菌种生产设施，引导企业运用现代化设备和先进技术，推进规范化、集约化生产经营。
地方行政责任与适用对象的列举
-/
-- 只核对引导企业采用的两类投入，不推定特定生产工艺。第一项取「企业」这类主体或条件，第二项取「现代化设备」这类对应事项。
def listedPair_072129e34398_55 (scope item : String) : Bool :=
  (["企业"] : List String).contains scope && (["现代化设备", "先进技术"] : List String).contains item
theorem rule_072129e34398_55 (s i : String) :
    listedPair_072129e34398_55 s i = true ↔ s ∈ (["企业"] : List String) ∧ i ∈ (["现代化设备", "先进技术"] : List String) := by
  simp only [listedPair_072129e34398_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_072129e34398_55 "企业" "现代化设备" = true := by decide
example : listedPair_072129e34398_55 "企业" "先进技术" = true := by decide
example : listedPair_072129e34398_55 "企业" "未列事项" = false := by decide
example : listedPair_072129e34398_55 "未列对象" "先进技术" = false := by decide

end LocalLaw.Supplement
