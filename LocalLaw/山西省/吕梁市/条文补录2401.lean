import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第六条（节选）　国家机关、人民团体、社会组织和公民提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_d5f91d80b5c7_6 : Rule := ⟨"国家机关、人民团体、社会组织和公民提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_d5f91d80b5c7_6 (e : Evidence) :
    review check_d5f91d80b5c7_6 e = .missing ↔ gap check_d5f91d80b5c7_6 e :=
  gap_iff check_d5f91d80b5c7_6 e
example : tests check_d5f91d80b5c7_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十一条（节选）　法规起草完成，应当提交法规草案文本、起草说明及必要的资料。
报告报送要求
-/
def check_d5f91d80b5c7_11 : Rule := ⟨"法规起草完成，", none, "", none, .report, "提交", "法规草案文本、起草说明及必要的资料"⟩
theorem rule_d5f91d80b5c7_11 (e : Evidence) :
    review check_d5f91d80b5c7_11 e = .missing ↔ gap check_d5f91d80b5c7_11 e :=
  gap_iff check_d5f91d80b5c7_11 e
example : tests check_d5f91d80b5c7_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第十六条（节选）　行政审批主管部门在审查城市绿化工程和建设项目附属绿化工程设计方案时，应当通知城市绿化主管部门参加，
通知告知要求
-/
def check_a7dab256e405_16 : Rule := ⟨"行政审批主管部门在审查城市绿化工程和建设项目附属绿化工程设计方案时，", none, "", none, .notify, "通知", "城市绿化主管部门参加"⟩
theorem rule_a7dab256e405_16 (e : Evidence) :
    review check_a7dab256e405_16 e = .missing ↔ gap check_a7dab256e405_16 e :=
  gap_iff check_a7dab256e405_16 e
example : tests check_a7dab256e405_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三十二条（节选）　供热单位应当在供热开始之日三十日前发布交费公告，
公示公开要求
-/
def check_a3c4bd92e616_32 : Rule := ⟨"供热单位", none, "在供热开始之日三十日前发布交费", none, .publish, "公告", ""⟩
theorem rule_a3c4bd92e616_32 (e : Evidence) :
    review check_a3c4bd92e616_32 e = .missing ↔ gap check_a3c4bd92e616_32 e :=
  gap_iff check_a3c4bd92e616_32 e
example : tests check_a3c4bd92e616_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
