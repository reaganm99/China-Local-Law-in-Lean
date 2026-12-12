import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第九条（节选）　养犬登记证期满需继续养犬的，养犬人应当在有效期满三十日前申请办理延续登记。
登记备案要求
-/
def check_02590ca1111b_9 : Rule := ⟨"养犬登记证期满需继续养犬的，养犬人", none, "在有效期满三十日前申请办理延续", none, .register, "登记", ""⟩
theorem rule_02590ca1111b_9 (e : Evidence) :
    review check_02590ca1111b_9 e = .missing ↔ gap check_02590ca1111b_9 e :=
  gap_iff check_02590ca1111b_9 e
example : tests check_02590ca1111b_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_905f717b5231_44 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_905f717b5231_44 (e : Evidence) :
    review check_905f717b5231_44 e = .missing ↔ gap check_905f717b5231_44 e :=
  gap_iff check_905f717b5231_44 e
example : tests check_905f717b5231_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十九条（节选）　主任会议认为应当提交市人民代表大会审议的法规案，
报告报送要求
-/
def check_905f717b5231_49 : Rule := ⟨"主任会议认为", none, "", none, .report, "提交", "市人民代表大会审议的法规案"⟩
theorem rule_905f717b5231_49 (e : Evidence) :
    review check_905f717b5231_49 e = .missing ↔ gap check_905f717b5231_49 e :=
  gap_iff check_905f717b5231_49 e
example : tests check_905f717b5231_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十六条（节选）　公告应当载明实施强制拆除的时间、相关依据、违法建设内财物搬离期限等内容。
登记备案要求
-/
def check_1160d2022599_26 : Rule := ⟨"公告", none, "", none, .register, "载明", "实施强制拆除的时间、相关依据、违法建设内财物搬离期限等内容"⟩
theorem rule_1160d2022599_26 (e : Evidence) :
    review check_1160d2022599_26 e = .missing ↔ gap check_1160d2022599_26 e :=
  gap_iff check_1160d2022599_26 e
example : tests check_1160d2022599_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
