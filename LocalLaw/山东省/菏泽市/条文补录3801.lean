import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第三条（节选）　儿童友好城市建设应当坚持政府主导、部门协作、城乡共建、社会参与、儿童优先、普惠共享、开放包容的原则。
原则适用核对
-/
def check_6fca230784dc_3 : Rule := ⟨"儿童友好城市建设", none, .principle, "政府主导、部门协作、城乡共建、社会参与、儿童优先、普惠共享、开放包容的原则",
    "政府主导、部门协作、城乡共建、社会参与、儿童优先、普惠共享、开放包容的原则", [], none⟩
theorem rule_6fca230784dc_3 (e : Evidence) :
    review check_6fca230784dc_3 e = .unmet ↔ gap check_6fca230784dc_3 e :=
  gap_iff check_6fca230784dc_3 e
example : tests check_6fca230784dc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十三条（节选）　市、县人民政府应当按照有关规定推行规划行政审批与技术审查分离制度。
依规办理核对
-/
def check_9565b474d907_23 : Rule := ⟨"市、县人民政府", none, .applyRule, "有关规定",
    "有关规定", [], some "推行规划行政审批与技术审查分离制度"⟩
theorem rule_9565b474d907_23 (e : Evidence) :
    review check_9565b474d907_23 e = .unmet ↔ gap check_9565b474d907_23 e :=
  gap_iff check_9565b474d907_23 e
example : tests check_9565b474d907_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三条（节选）　物业管理应当遵循业主自治、专业服务与社区管理相结合的原则。
原则适用核对
-/
def check_1eda1e2d04f7_3 : Rule := ⟨"物业管理", none, .principle, "业主自治、专业服务与社区管理相结合的原则",
    "业主自治、专业服务与社区管理相结合的原则", [], none⟩
theorem rule_1eda1e2d04f7_3 (e : Evidence) :
    review check_1eda1e2d04f7_3 e = .unmet ↔ gap check_1eda1e2d04f7_3 e :=
  gap_iff check_1eda1e2d04f7_3 e
example : tests check_1eda1e2d04f7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
