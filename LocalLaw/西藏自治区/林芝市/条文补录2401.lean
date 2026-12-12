import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十七条（节选）　市人民代表大会专门委员会，应当向市人民代表大会会议提出书面工作报告。
报告报送要求
-/
def check_bbf407120c28_37 : Rule := ⟨"市人民代表大会专门委员会，", none, "向市人民代表大会会议提出书面工作", none, .report, "报告", ""⟩
theorem rule_bbf407120c28_37 (e : Evidence) :
    review check_bbf407120c28_37 e = .missing ↔ gap check_bbf407120c28_37 e :=
  gap_iff check_bbf407120c28_37 e
example : tests check_bbf407120c28_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十五条（节选）　选举结果，由会议主持人当场宣布，并应当公布候选人得票数。
公示公开要求
-/
def check_bbf407120c28_45 : Rule := ⟨"选举结果，由会议主持人当场宣布，并", none, "", none, .publish, "公布", "候选人得票数"⟩
theorem rule_bbf407120c28_45 (e : Evidence) :
    review check_bbf407120c28_45 e = .missing ↔ gap check_bbf407120c28_45 e :=
  gap_iff check_bbf407120c28_45 e
example : tests check_bbf407120c28_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十三条（节选）　论证、听证和评估的情况，应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_50e926db5f3d_43 : Rule := ⟨"论证、听证和评估的情况，", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_50e926db5f3d_43 (e : Evidence) :
    review check_50e926db5f3d_43 e = .missing ↔ gap check_50e926db5f3d_43 e :=
  gap_iff check_50e926db5f3d_43 e
example : tests check_50e926db5f3d_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十九条（节选）　地方性法规的标题题注应当载明该法规的制定机关、批准机关和通过日期。
登记备案要求
-/
def check_50e926db5f3d_49 : Rule := ⟨"地方性法规的标题题注", none, "", none, .register, "载明", "该法规的制定机关、批准机关和通过日期"⟩
theorem rule_50e926db5f3d_49 (e : Evidence) :
    review check_50e926db5f3d_49 e = .missing ↔ gap check_50e926db5f3d_49 e :=
  gap_iff check_50e926db5f3d_49 e
example : tests check_50e926db5f3d_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十一条（节选）　红色文化资源名录应当载明红色文化资源的名称、类型、历史价值、产权归属、保护责任人等内容，
登记备案要求
-/
def check_baf2b0814e43_11 : Rule := ⟨"红色文化资源名录", none, "", none, .register, "载明", "红色文化资源的名称、类型、历史价值、产权归属、保护责任人等内容"⟩
theorem rule_baf2b0814e43_11 (e : Evidence) :
    review check_baf2b0814e43_11 e = .missing ↔ gap check_baf2b0814e43_11 e :=
  gap_iff check_baf2b0814e43_11 e
example : tests check_baf2b0814e43_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
