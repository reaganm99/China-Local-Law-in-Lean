import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第八条（节选）　生态环境、农业农村主管部门应当公开畜禽养殖污染举报、投诉方式。
公示公开要求
-/
def check_f912e94e4d4f_8 : Rule := ⟨"生态环境、农业农村主管部门", none, "", none, .publish, "公开", "畜禽养殖污染举报、投诉方式"⟩
theorem rule_f912e94e4d4f_8 (e : Evidence) :
    review check_f912e94e4d4f_8 e = .missing ↔ gap check_f912e94e4d4f_8 e :=
  gap_iff check_f912e94e4d4f_8 e
example : tests check_f912e94e4d4f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_220289818c48_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_220289818c48_47 (e : Evidence) :
    review check_220289818c48_47 e = .missing ↔ gap check_220289818c48_47 e :=
  gap_iff check_220289818c48_47 e
example : tests check_220289818c48_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
