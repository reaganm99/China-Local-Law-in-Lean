import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_d7f796a17a9e_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_d7f796a17a9e_4 (e : Evidence) :
    review check_d7f796a17a9e_4 e = .missing ↔ gap check_d7f796a17a9e_4 e :=
  gap_iff check_d7f796a17a9e_4 e
example : tests check_d7f796a17a9e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对农贸市场规划建设、改造提升和供应保障等工作的组织领导，
加强工作
-/
def check_2b7ce37ec522_5 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对农贸市场规划建设、改造提升和供应保障等工作的组织领导"⟩
theorem rule_2b7ce37ec522_5 (e : Evidence) :
    review check_2b7ce37ec522_5 e = .missing ↔ gap check_2b7ce37ec522_5 e :=
  gap_iff check_2b7ce37ec522_5 e
example : tests check_2b7ce37ec522_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第五十八条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_a006f5967c82_58 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_a006f5967c82_58 (e : Evidence) :
    review check_a006f5967c82_58 e = .missing ↔ gap check_a006f5967c82_58 e :=
  gap_iff check_a006f5967c82_58 e
example : tests check_a006f5967c82_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三十一条（节选）　市、县级市（区）人民政府应当组织自然资源、住房和城乡建设、生态环境、水行政、公安、城市管理、民政等部门建立山体保护执法通报制度，
组织活动
-/
def check_f497d4000a5c_31 : Rule := ⟨"市、县级市（区）人民政府", .organize, "自然资源、住房和城乡建设、生态环境、水行政、公安、城市管理、民政等部门建立山体保护执法通报制度"⟩
theorem rule_f497d4000a5c_31 (e : Evidence) :
    review check_f497d4000a5c_31 e = .missing ↔ gap check_f497d4000a5c_31 e :=
  gap_iff check_f497d4000a5c_31 e
example : tests check_f497d4000a5c_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三十二条（节选）　山体保护单位和个人应当加强山体巡查，
加强工作
-/
def check_f497d4000a5c_32 : Rule := ⟨"山体保护单位和个人", .strengthen, "山体巡查"⟩
theorem rule_f497d4000a5c_32 (e : Evidence) :
    review check_f497d4000a5c_32 e = .missing ↔ gap check_f497d4000a5c_32 e :=
  gap_iff check_f497d4000a5c_32 e
example : tests check_f497d4000a5c_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对工业固体废物管理工作的领导，
加强工作
-/
def check_422cbb0e73f5_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对工业固体废物管理工作的领导"⟩
theorem rule_422cbb0e73f5_4 (e : Evidence) :
    review check_422cbb0e73f5_4 e = .missing ↔ gap check_422cbb0e73f5_4 e :=
  gap_iff check_422cbb0e73f5_4 e
example : tests check_422cbb0e73f5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第五条（节选）　市、县级市（区）人民政府及其有关主管部门应当加强扬尘污染防治法律、法规的宣传教育，
加强工作
-/
def check_1e7b3b9168d1_5 : Rule := ⟨"市、县级市（区）人民政府及其有关主管部门", .strengthen, "扬尘污染防治法律、法规的宣传教育"⟩
theorem rule_1e7b3b9168d1_5 (e : Evidence) :
    review check_1e7b3b9168d1_5 e = .missing ↔ gap check_1e7b3b9168d1_5 e :=
  gap_iff check_1e7b3b9168d1_5 e
example : tests check_1e7b3b9168d1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第二条（节选）　市、县级市（区）人民政府应当加强对未成年残疾人保障工作的领导，
加强工作
-/
def check_f7c25936246c_2 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对未成年残疾人保障工作的领导"⟩
theorem rule_f7c25936246c_2 (e : Evidence) :
    review check_f7c25936246c_2 e = .missing ↔ gap check_f7c25936246c_2 e :=
  gap_iff check_f7c25936246c_2 e
example : tests check_f7c25936246c_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十二条（节选）　工会、共青团、妇联、残疾人联合会、慈善组织、红十字会等人民团体和社会组织应当开展关爱活动，
开展活动
-/
def check_f7c25936246c_12 : Rule := ⟨"工会、共青团、妇联、残疾人联合会、慈善组织、红十字会等人民团体和社会组织", .conduct, "关爱活动"⟩
theorem rule_f7c25936246c_12 (e : Evidence) :
    review check_f7c25936246c_12 e = .missing ↔ gap check_f7c25936246c_12 e :=
  gap_iff check_f7c25936246c_12 e
example : tests check_f7c25936246c_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第九条（节选）　机关、团体、企业事业单位和其他组织应当加强基本建设、科学研究、设备仪器、产品生产、信息化建设项目等科技档案的收集、整理、归档和移交。
加强工作
-/
def check_4b1b80d56c97_9 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "基本建设、科学研究、设备仪器、产品生产、信息化建设项目等科技档案的收集、整理、归档和移交"⟩
theorem rule_4b1b80d56c97_9 (e : Evidence) :
    review check_4b1b80d56c97_9 e = .missing ↔ gap check_4b1b80d56c97_9 e :=
  gap_iff check_4b1b80d56c97_9 e
example : tests check_4b1b80d56c97_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四十条（节选）　单位应当加强消防宣传教育，
加强工作
-/
def check_5f98bc38da1f_40 : Rule := ⟨"单位", .strengthen, "消防宣传教育"⟩
theorem rule_5f98bc38da1f_40 (e : Evidence) :
    review check_5f98bc38da1f_40 e = .missing ↔ gap check_5f98bc38da1f_40 e :=
  gap_iff check_5f98bc38da1f_40 e
example : tests check_5f98bc38da1f_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第三条（节选）　市、县级市（区）人民政府应当加强对本行政区域内电梯安全工作的领导，
加强工作
-/
def check_e68a25aa4d11_3 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对本行政区域内电梯安全工作的领导"⟩
theorem rule_e68a25aa4d11_3 (e : Evidence) :
    review check_e68a25aa4d11_3 e = .missing ↔ gap check_e68a25aa4d11_3 e :=
  gap_iff check_e68a25aa4d11_3 e
example : tests check_e68a25aa4d11_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第二十三条（节选）　工商行政管理部门、质量技术监督部门应当加强对镇江香醋集体商标、地理标志产品专用标志的日常监督管理，
加强工作
-/
def check_f257aa95d353_23 : Rule := ⟨"工商行政管理部门、质量技术监督部门", .strengthen, "对镇江香醋集体商标、地理标志产品专用标志的日常监督管理"⟩
theorem rule_f257aa95d353_23 (e : Evidence) :
    review check_f257aa95d353_23 e = .missing ↔ gap check_f257aa95d353_23 e :=
  gap_iff check_f257aa95d353_23 e
example : tests check_f257aa95d353_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
