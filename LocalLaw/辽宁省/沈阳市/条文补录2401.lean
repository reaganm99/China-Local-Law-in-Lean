import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_cbc36c1f145c_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_cbc36c1f145c_48 (e : Evidence) :
    review check_cbc36c1f145c_48 e = .missing ↔ gap check_cbc36c1f145c_48 e :=
  gap_iff check_cbc36c1f145c_48 e
example : tests check_cbc36c1f145c_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十七条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期。
登记备案要求
-/
def check_cbc36c1f145c_57 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期"⟩
theorem rule_cbc36c1f145c_57 (e : Evidence) :
    review check_cbc36c1f145c_57 e = .missing ↔ gap check_cbc36c1f145c_57 e :=
  gap_iff check_cbc36c1f145c_57 e
example : tests check_cbc36c1f145c_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第七条（节选）　市人民代表大会每年举行会议时，市人民政府应当向大会作关于国民经济和社会发展计划执行情况与计划安排（草案）的报告，
报告报送要求
-/
def check_aec289d514b4_7 : Rule := ⟨"市人民代表大会每年举行会议时，市人民政府", none, "向大会作关于国民经济和社会发展计划执行情况与计划安排（草案）的", none, .report, "报告", ""⟩
theorem rule_aec289d514b4_7 (e : Evidence) :
    review check_aec289d514b4_7 e = .missing ↔ gap check_aec289d514b4_7 e :=
  gap_iff check_aec289d514b4_7 e
example : tests check_aec289d514b4_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十六条（节选）　受质询的市人民政府及其有关工作部门必须在会议期间当面给予答复。
通知告知要求
-/
def check_aec289d514b4_16 : Rule := ⟨"受质询的市人民政府及其有关工作部门", none, "在会议期间当面给予", none, .notify, "答复", ""⟩
theorem rule_aec289d514b4_16 (e : Evidence) :
    review check_aec289d514b4_16 e = .missing ↔ gap check_aec289d514b4_16 e :=
  gap_iff check_aec289d514b4_16 e
example : tests check_aec289d514b4_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第七条（节选）　市城市房屋租赁行政主管部门应当公布房屋租赁合同示范文本，
公示公开要求
-/
def check_60221131462e_7 : Rule := ⟨"市城市房屋租赁行政主管部门", none, "", none, .publish, "公布", "房屋租赁合同示范文本"⟩
theorem rule_60221131462e_7 (e : Evidence) :
    review check_60221131462e_7 e = .missing ↔ gap check_60221131462e_7 e :=
  gap_iff check_60221131462e_7 e
example : tests check_60221131462e_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第九条（节选）　市生态环境主管部门应当公布投诉、举报电话，
公示公开要求
-/
def check_98dd6e7f29af_9 : Rule := ⟨"市生态环境主管部门", none, "", none, .publish, "公布", "投诉、举报电话"⟩
theorem rule_98dd6e7f29af_9 (e : Evidence) :
    review check_98dd6e7f29af_9 e = .missing ↔ gap check_98dd6e7f29af_9 e :=
  gap_iff check_98dd6e7f29af_9 e
example : tests check_98dd6e7f29af_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十七条（节选）　志愿服务经费的筹集、使用和管理，应当公开透明，
公示公开要求
-/
def check_f4a13763b3db_37 : Rule := ⟨"志愿服务经费的筹集、使用和管理，", none, "", none, .publish, "公开", "透明"⟩
theorem rule_f4a13763b3db_37 (e : Evidence) :
    review check_f4a13763b3db_37 e = .missing ↔ gap check_f4a13763b3db_37 e :=
  gap_iff check_f4a13763b3db_37 e
example : tests check_f4a13763b3db_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
