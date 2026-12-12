import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f5c889cb55a4_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f5c889cb55a4_32 (e : Evidence) :
    review check_f5c889cb55a4_32 e = .missing ↔ gap check_f5c889cb55a4_32 e :=
  gap_iff check_f5c889cb55a4_32 e
example : tests check_f5c889cb55a4_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第四十条（节选）　地方性法规公告应当载明法规的通过机关、批准机关、通过批准和施行的日期。
登记备案要求
-/
def check_f5c889cb55a4_40 : Rule := ⟨"地方性法规公告", none, "", none, .register, "载明", "法规的通过机关、批准机关、通过批准和施行的日期"⟩
theorem rule_f5c889cb55a4_40 (e : Evidence) :
    review check_f5c889cb55a4_40 e = .missing ↔ gap check_f5c889cb55a4_40 e :=
  gap_iff check_f5c889cb55a4_40 e
example : tests check_f5c889cb55a4_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
