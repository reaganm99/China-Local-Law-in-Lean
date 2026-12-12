import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十条（节选）　新建、改建或者扩建住宅、公共建筑、公共设施等建设工程，建设单位应当按照标准和规范配套建设生活垃圾收集设施。
依规办理核对
-/
def check_b6a3b6533ec8_10 : Rule := ⟨"新建、改建或者扩建住宅、公共建筑、公共设施等建设工程，建设单位", none, .applyRule, "标准和规范",
    "标准和规范", [], some "配套建设生活垃圾收集设施"⟩
theorem rule_b6a3b6533ec8_10 (e : Evidence) :
    review check_b6a3b6533ec8_10 e = .unmet ↔ gap check_b6a3b6533ec8_10 e :=
  gap_iff check_b6a3b6533ec8_10 e
example : tests check_b6a3b6533ec8_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当按照政府引导、业主自愿的原则，依法推动既有住宅增设、更新电梯。
依规办理核对
-/
def check_8fcc0df56b5b_44 : Rule := ⟨"市、县（市、区）人民政府", none, .applyRule, "政府引导、业主自愿的原则",
    "政府引导、业主自愿的原则", [], some "依法推动既有住宅增设、更新电梯"⟩
theorem rule_8fcc0df56b5b_44 (e : Evidence) :
    review check_8fcc0df56b5b_44 e = .unmet ↔ gap check_8fcc0df56b5b_44 e :=
  gap_iff check_8fcc0df56b5b_44 e
example : tests check_8fcc0df56b5b_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
