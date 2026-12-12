import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d653614b330a_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d653614b330a_38 (e : Evidence) :
    review check_d653614b330a_38 e = .missing ↔ gap check_d653614b330a_38 e :=
  gap_iff check_d653614b330a_38 e
example : tests check_d653614b330a_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六十四条（节选）　有关专门委员会、法制工作机构应当将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_d653614b330a_64 : Rule := ⟨"有关专门委员会、法制工作机构", none, "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_d653614b330a_64 (e : Evidence) :
    review check_d653614b330a_64 e = .missing ↔ gap check_d653614b330a_64 e :=
  gap_iff check_d653614b330a_64 e
example : tests check_d653614b330a_64 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第十条（节选）　经批准的集中式饮用水水源保护区，县级以上人民政府应当依法公布保护区范围和管理要求。
公示公开要求
-/
def check_057b76f6d51c_10 : Rule := ⟨"经批准的集中式饮用水水源保护区，县级以上人民政府", some "依法", "", none, .publish, "公布", "保护区范围和管理要求"⟩
theorem rule_057b76f6d51c_10 (e : Evidence) :
    review check_057b76f6d51c_10 e = .missing ↔ gap check_057b76f6d51c_10 e :=
  gap_iff check_057b76f6d51c_10 e
example : tests check_057b76f6d51c_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
