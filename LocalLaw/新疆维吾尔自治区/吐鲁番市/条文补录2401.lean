import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十五条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_e0cec71978f7_15 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_e0cec71978f7_15 (e : Evidence) :
    review check_e0cec71978f7_15 e = .missing ↔ gap check_e0cec71978f7_15 e :=
  gap_iff check_e0cec71978f7_15 e
example : tests check_e0cec71978f7_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十六条（节选）　罢免市人民代表大会选出的自治区人民代表大会代表，应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_e0cec71978f7_46 : Rule := ⟨"罢免市人民代表大会选出的自治区人民代表大会代表，", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_e0cec71978f7_46 (e : Evidence) :
    review check_e0cec71978f7_46 e = .missing ↔ gap check_e0cec71978f7_46 e :=
  gap_iff check_e0cec71978f7_46 e
example : tests check_e0cec71978f7_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十四条（节选）　建设项目需要取用地下水资源的，申请人应当提交水资源论证报告书，
报告报送要求
-/
def check_ae5f29ab3957_14 : Rule := ⟨"建设项目需要取用地下水资源的，申请人", none, "", none, .report, "提交", "水资源论证报告书"⟩
theorem rule_ae5f29ab3957_14 (e : Evidence) :
    review check_ae5f29ab3957_14 e = .missing ↔ gap check_ae5f29ab3957_14 e :=
  gap_iff check_ae5f29ab3957_14 e
example : tests check_ae5f29ab3957_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第七条（节选）　高昌区人民政府林业和草原主管部门应当公布举报电话，
公示公开要求
-/
def check_32a54ee923d0_7 : Rule := ⟨"高昌区人民政府林业和草原主管部门", none, "", none, .publish, "公布", "举报电话"⟩
theorem rule_32a54ee923d0_7 (e : Evidence) :
    review check_32a54ee923d0_7 e = .missing ↔ gap check_32a54ee923d0_7 e :=
  gap_iff check_32a54ee923d0_7 e
example : tests check_32a54ee923d0_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
