import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十条（节选）　市、县（市、区）人民政府应当开展年度产业政策梳理，
开展活动
-/
def check_9fe79acee7f5_20 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "年度产业政策梳理"⟩
theorem rule_9fe79acee7f5_20 (e : Evidence) :
    review check_9fe79acee7f5_20 e = .missing ↔ gap check_9fe79acee7f5_20 e :=
  gap_iff check_9fe79acee7f5_20 e
example : tests check_9fe79acee7f5_20 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对企业商业秘密保护工作的领导，
加强工作
-/
def check_6d815f93018e_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对企业商业秘密保护工作的领导"⟩
theorem rule_6d815f93018e_3 (e : Evidence) :
    review check_6d815f93018e_3 e = .missing ↔ gap check_6d815f93018e_3 e :=
  gap_iff check_6d815f93018e_3 e
example : tests check_6d815f93018e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强全民健身宣传，
加强工作
-/
def check_3a8e44e9d056_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "全民健身宣传"⟩
theorem rule_3a8e44e9d056_6 (e : Evidence) :
    review check_3a8e44e9d056_6 e = .missing ↔ gap check_3a8e44e9d056_6 e :=
  gap_iff check_3a8e44e9d056_6 e
example : tests check_3a8e44e9d056_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十九条（节选）　市、县(市、区)新闻出版、文化旅游等主管部门应当加强全民阅读推广工作,组织开展阅读推广活动,挖掘温州本土文化,培育温州本土阅读品牌,引导公民树立终身阅读理念,营造全民阅读良好社会氛围。
加强工作
-/
def check_880459fb8959_19 : Rule := ⟨"市、县(市、区)新闻出版、文化旅游等主管部门", .strengthen, "全民阅读推广工作,组织开展阅读推广活动,挖掘温州本土文化,培育温州本土阅读品牌,引导公民树立终身阅读理念,营造全民阅读良好社会氛围"⟩
theorem rule_880459fb8959_19 (e : Evidence) :
    review check_880459fb8959_19 e = .missing ↔ gap check_880459fb8959_19 e :=
  gap_iff check_880459fb8959_19 e
example : tests check_880459fb8959_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对家政服务业管理工作的领导，
加强工作
-/
def check_a77f55251856_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对家政服务业管理工作的领导"⟩
theorem rule_a77f55251856_3 (e : Evidence) :
    review check_a77f55251856_3 e = .missing ↔ gap check_a77f55251856_3 e :=
  gap_iff check_a77f55251856_3 e
example : tests check_a77f55251856_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十一条（节选）　居家养老服务机构应当开展对其从业人员的职业道德教育和职业技能培训。
开展活动
-/
def check_bbae76bc49ab_31 : Rule := ⟨"居家养老服务机构", .conduct, "对其从业人员的职业道德教育和职业技能培训"⟩
theorem rule_bbae76bc49ab_31 (e : Evidence) :
    review check_bbae76bc49ab_31 e = .missing ↔ gap check_bbae76bc49ab_31 e :=
  gap_iff check_bbae76bc49ab_31 e
example : tests check_bbae76bc49ab_31 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容环境卫生工作的领导，
加强工作
-/
def check_82ed56df4de1_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容环境卫生工作的领导"⟩
theorem rule_82ed56df4de1_4 (e : Evidence) :
    review check_82ed56df4de1_4 e = .missing ↔ gap check_82ed56df4de1_4 e :=
  gap_iff check_82ed56df4de1_4 e
example : tests check_82ed56df4de1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对市政设施管理工作的领导，
加强工作
-/
def check_dc034aa30139_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市政设施管理工作的领导"⟩
theorem rule_dc034aa30139_3 (e : Evidence) :
    review check_dc034aa30139_3 e = .missing ↔ gap check_dc034aa30139_3 e :=
  gap_iff check_dc034aa30139_3 e
example : tests check_dc034aa30139_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当组织教育、发展改革、经济和信息化、公安、自然资源和规划、住房城乡建设、商务、卫生健康、统计、公共数据等部门，
组织活动
-/
def check_3a601538e98a_27 : Rule := ⟨"市、县（市、区）人民政府", .organize, "教育、发展改革、经济和信息化、公安、自然资源和规划、住房城乡建设、商务、卫生健康、统计、公共数据等部门"⟩
theorem rule_3a601538e98a_27 (e : Evidence) :
    review check_3a601538e98a_27 e = .missing ↔ gap check_3a601538e98a_27 e :=
  gap_iff check_3a601538e98a_27 e
example : tests check_3a601538e98a_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织气象主管机构和发展改革、自然资源和规划、生态环境、农业农村、文化旅游等部门开展气候资源调查，
组织活动
-/
def check_a4f1dc7cdb2e_11 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象主管机构和发展改革、自然资源和规划、生态环境、农业农村、文化旅游等部门开展气候资源调查"⟩
theorem rule_a4f1dc7cdb2e_11 (e : Evidence) :
    review check_a4f1dc7cdb2e_11 e = .missing ↔ gap check_a4f1dc7cdb2e_11 e :=
  gap_iff check_a4f1dc7cdb2e_11 e
example : tests check_a4f1dc7cdb2e_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第五条（节选）　市、永嘉县人民政府应当加强对永嘉昆曲保护工作的领导，
加强工作
-/
def check_322ca1b35b72_5 : Rule := ⟨"市、永嘉县人民政府", .strengthen, "对永嘉昆曲保护工作的领导"⟩
theorem rule_322ca1b35b72_5 (e : Evidence) :
    review check_322ca1b35b72_5 e = .missing ↔ gap check_322ca1b35b72_5 e :=
  gap_iff check_322ca1b35b72_5 e
example : tests check_322ca1b35b72_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十二条（节选）　市、永嘉县人民政府及其文化主管部门应当加强国有永嘉昆曲演出团体管理体制机制研究，
加强工作
-/
def check_322ca1b35b72_12 : Rule := ⟨"市、永嘉县人民政府及其文化主管部门", .strengthen, "国有永嘉昆曲演出团体管理体制机制研究"⟩
theorem rule_322ca1b35b72_12 (e : Evidence) :
    review check_322ca1b35b72_12 e = .missing ↔ gap check_322ca1b35b72_12 e :=
  gap_iff check_322ca1b35b72_12 e
example : tests check_322ca1b35b72_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十六条（节选）　市、县（市、区）人民政府及其文化主管部门应当加强永嘉昆曲宣传，
加强工作
-/
def check_322ca1b35b72_16 : Rule := ⟨"市、县（市、区）人民政府及其文化主管部门", .strengthen, "永嘉昆曲宣传"⟩
theorem rule_322ca1b35b72_16 (e : Evidence) :
    review check_322ca1b35b72_16 e = .missing ↔ gap check_322ca1b35b72_16 e :=
  gap_iff check_322ca1b35b72_16 e
example : tests check_322ca1b35b72_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
