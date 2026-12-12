import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十八条（节选）　各专门委员会每年应当向市人民代表大会报告工作；
报告报送要求
-/
def check_64dc60b689b6_18 : Rule := ⟨"各专门委员会每年", none, "向市人民代表大会", none, .report, "报告", "工作"⟩
theorem rule_64dc60b689b6_18 (e : Evidence) :
    review check_64dc60b689b6_18 e = .missing ↔ gap check_64dc60b689b6_18 e :=
  gap_iff check_64dc60b689b6_18 e
example : tests check_64dc60b689b6_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十七条（节选）　受质询的机关必须在会议期间负责答复。
通知告知要求
-/
def check_f5f90def05f0_47 : Rule := ⟨"受质询的机关", none, "在会议期间负责", none, .notify, "答复", ""⟩
theorem rule_f5f90def05f0_47 (e : Evidence) :
    review check_f5f90def05f0_47 e = .missing ↔ gap check_f5f90def05f0_47 e :=
  gap_iff check_f5f90def05f0_47 e
example : tests check_f5f90def05f0_47 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十五条（节选）　常务委员会会议审议后即交付表决的法规案，法制委员会应当在会议期间作出关于法规草案审议结果的报告，
报告报送要求
-/
def check_e18200e5f990_35 : Rule := ⟨"常务委员会会议审议后即交付表决的法规案，法制委员会", none, "在会议期间作出关于法规草案审议结果的", none, .report, "报告", ""⟩
theorem rule_e18200e5f990_35 (e : Evidence) :
    review check_e18200e5f990_35 e = .missing ↔ gap check_e18200e5f990_35 e :=
  gap_iff check_e18200e5f990_35 e
example : tests check_e18200e5f990_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十一条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_e18200e5f990_61 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e18200e5f990_61 (e : Evidence) :
    review check_e18200e5f990_61 e = .missing ↔ gap check_e18200e5f990_61 e :=
  gap_iff check_e18200e5f990_61 e
example : tests check_e18200e5f990_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十二条（节选）　监护人应当提交监护关系的合法有效证明。
报告报送要求
-/
def check_eb81c31c59b4_12 : Rule := ⟨"监护人", none, "", none, .report, "提交", "监护关系的合法有效证明"⟩
theorem rule_eb81c31c59b4_12 (e : Evidence) :
    review check_eb81c31c59b4_12 e = .missing ↔ gap check_eb81c31c59b4_12 e :=
  gap_iff check_eb81c31c59b4_12 e
example : tests check_eb81c31c59b4_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十四条（节选）　申请房屋权属登记，自然人应当提交合法有效的身份证明，
报告报送要求
-/
def check_eb81c31c59b4_14 : Rule := ⟨"申请房屋权属登记，自然人", none, "", none, .report, "提交", "合法有效的身份证明"⟩
theorem rule_eb81c31c59b4_14 (e : Evidence) :
    review check_eb81c31c59b4_14 e = .missing ↔ gap check_eb81c31c59b4_14 e :=
  gap_iff check_eb81c31c59b4_14 e
example : tests check_eb81c31c59b4_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十九条（节选）　有关部门应当将专职讲解人员资格考核的相关资料报旅游管理部门备案。
登记备案要求
-/
def check_ef06595ad1cd_39 : Rule := ⟨"有关部门", none, "将专职讲解人员资格考核的相关资料报旅游管理部门", none, .register, "备案", ""⟩
theorem rule_ef06595ad1cd_39 (e : Evidence) :
    review check_ef06595ad1cd_39 e = .missing ↔ gap check_ef06595ad1cd_39 e :=
  gap_iff check_ef06595ad1cd_39 e
example : tests check_ef06595ad1cd_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十二条（节选）　市、县级人民政府应当将封山禁牧的具体区域向社会公布。
公示公开要求
-/
def check_ccb04b3dc651_32 : Rule := ⟨"市、县级人民政府", none, "将封山禁牧的具体区域", some "向社会", .publish, "公布", ""⟩
theorem rule_ccb04b3dc651_32 (e : Evidence) :
    review check_ccb04b3dc651_32 e = .missing ↔ gap check_ccb04b3dc651_32 e :=
  gap_iff check_ccb04b3dc651_32 e
example : tests check_ccb04b3dc651_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第六条（节选）　协议书应当载明出资方式、比例和各方的权利义务。
登记备案要求
-/
def check_a3f4c0a03ef0_6 : Rule := ⟨"协议书", none, "", none, .register, "载明", "出资方式、比例和各方的权利义务"⟩
theorem rule_a3f4c0a03ef0_6 (e : Evidence) :
    review check_a3f4c0a03ef0_6 e = .missing ↔ gap check_a3f4c0a03ef0_6 e :=
  gap_iff check_a3f4c0a03ef0_6 e
example : tests check_a3f4c0a03ef0_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
