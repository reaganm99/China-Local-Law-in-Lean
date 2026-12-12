import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_6a4070e826e5_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6a4070e826e5_38 (e : Evidence) :
    review check_6a4070e826e5_38 e = .missing ↔ gap check_6a4070e826e5_38 e :=
  gap_iff check_6a4070e826e5_38 e
example : tests check_6a4070e826e5_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_4644d65bf309_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_4644d65bf309_17 (e : Evidence) :
    review check_4644d65bf309_17 e = .missing ↔ gap check_4644d65bf309_17 e :=
  gap_iff check_4644d65bf309_17 e
example : tests check_4644d65bf309_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十六条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_4644d65bf309_36 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_4644d65bf309_36 (e : Evidence) :
    review check_4644d65bf309_36 e = .missing ↔ gap check_4644d65bf309_36 e :=
  gap_iff check_4644d65bf309_36 e
example : tests check_4644d65bf309_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十九条（节选）　镜泊湖水域的船舶进出码头（停靠点），应当依法向牡丹江海事管理机构报告航次计划、适航状态、船员配备和载货载客等相关信息。
报告报送要求
-/
def check_e1e2cd7aaa95_19 : Rule := ⟨"镜泊湖水域的船舶进出码头（停靠点），", some "依法", "向牡丹江海事管理机构", none, .report, "报告", "航次计划、适航状态、船员配备和载货载客等相关信息"⟩
theorem rule_e1e2cd7aaa95_19 (e : Evidence) :
    review check_e1e2cd7aaa95_19 e = .missing ↔ gap check_e1e2cd7aaa95_19 e :=
  gap_iff check_e1e2cd7aaa95_19 e
example : tests check_e1e2cd7aaa95_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
