import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第十条（节选）　市、县（区）人民政府应当根据停车设施专项规划组织建设公共停车场。
办理依据核对
-/
def check_ccf69c6c2aaf_10 : Rule := ⟨"市、县（区）人民政府", none, .basedOn, "停车设施专项规划",
    "停车设施专项规划", [], some "组织建设公共停车场"⟩
theorem rule_ccf69c6c2aaf_10 (e : Evidence) :
    review check_ccf69c6c2aaf_10 e = .unmet ↔ gap check_ccf69c6c2aaf_10 e :=
  gap_iff check_ccf69c6c2aaf_10 e
example : tests check_ccf69c6c2aaf_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
