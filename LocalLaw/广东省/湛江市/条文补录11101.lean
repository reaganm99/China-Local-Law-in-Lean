import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十四条（节选）　市、县（市、区）人民政府及其相关部门对实体证照和电子证照实行同步签发、同步更新、同步注销，推行电子证照一网申请、受理、审批、公开、查询和打印下载。
并列措施记录核对
-/
def check_5f37970b3d5d_14 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门对实体证照和电子证照实行同步签发、同步更新、同步注销，推行电子证照一网申请、受理、审批、公开、查询和打印下载。", ["同步签发", "同步更新", "同步注销"], .series⟩
theorem rule_5f37970b3d5d_14 (e : Evidence) :
    review check_5f37970b3d5d_14 e = .recorded ↔ e.scope check_5f37970b3d5d_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_5f37970b3d5d_14.items ≠ [] ∧ (∀ x ∈ check_5f37970b3d5d_14.items, e.item x = .yes) ∧
      relationFact check_5f37970b3d5d_14 e = .yes :=
  recorded_iff check_5f37970b3d5d_14 e
example : tests check_5f37970b3d5d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_8f14e4ea4198_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_8f14e4ea4198_8 (e : Evidence) :
    review check_8f14e4ea4198_8 e = .recorded ↔ e.scope check_8f14e4ea4198_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_8f14e4ea4198_8.items ≠ [] ∧ (∀ x ∈ check_8f14e4ea4198_8.items, e.item x = .yes) ∧
      relationFact check_8f14e4ea4198_8 e = .yes :=
  recorded_iff check_8f14e4ea4198_8 e
example : tests check_8f14e4ea4198_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
