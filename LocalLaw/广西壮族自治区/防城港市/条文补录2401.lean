import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第六条（节选）　用于海砂开采、运输的船舶应当向交通运输、海洋等主管部门备案。
登记备案要求
-/
def check_95a4e6def065_6 : Rule := ⟨"用于海砂开采、运输的船舶", none, "向交通运输、海洋等主管部门", none, .register, "备案", ""⟩
theorem rule_95a4e6def065_6 (e : Evidence) :
    review check_95a4e6def065_6 e = .missing ↔ gap check_95a4e6def065_6 e :=
  gap_iff check_95a4e6def065_6 e
example : tests check_95a4e6def065_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_738e59bdae18_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_738e59bdae18_46 (e : Evidence) :
    review check_738e59bdae18_46 e = .missing ↔ gap check_738e59bdae18_46 e :=
  gap_iff check_738e59bdae18_46 e
example : tests check_738e59bdae18_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
