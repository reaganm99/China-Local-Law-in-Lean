import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十三条（节选）　开发建设普通商品住宅、保障性住房以及城中村、棚户区改造涉及的房屋建设等建设项目，开发建设单位应当按照中小学校、幼儿园布局专项规划配建中小学校和幼儿园。
依规办理核对
-/
def check_07ae270b0e0c_23 : Rule := ⟨"开发建设普通商品住宅、保障性住房以及城中村、棚户区改造涉及的房屋建设等建设项目，开发建设单位", none, .applyRule, "中小学校、幼儿园布局专项规划",
    "中小学校、幼儿园布局专项规划", [], some "配建中小学校和幼儿园"⟩
theorem rule_07ae270b0e0c_23 (e : Evidence) :
    review check_07ae270b0e0c_23 e = .unmet ↔ gap check_07ae270b0e0c_23 e :=
  gap_iff check_07ae270b0e0c_23 e
example : tests check_07ae270b0e0c_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
