import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第九条（节选）　市和县、区人民政府应当开展产品质量提升行动，
开展活动
-/
def check_59c390957df4_9 : Rule := ⟨"市和县、区人民政府", .conduct, "产品质量提升行动"⟩
theorem rule_59c390957df4_9 (e : Evidence) :
    review check_59c390957df4_9 e = .missing ↔ gap check_59c390957df4_9 e :=
  gap_iff check_59c390957df4_9 e
example : tests check_59c390957df4_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十一条（节选）　市和县、区人民政府应当加强计量、标准、认证认可、检验检测、质量管理等产品质量促进领域高层次人才的培养和引进，
加强工作
-/
def check_59c390957df4_21 : Rule := ⟨"市和县、区人民政府", .strengthen, "计量、标准、认证认可、检验检测、质量管理等产品质量促进领域高层次人才的培养和引进"⟩
theorem rule_59c390957df4_21 (e : Evidence) :
    review check_59c390957df4_21 e = .missing ↔ gap check_59c390957df4_21 e :=
  gap_iff check_59c390957df4_21 e
example : tests check_59c390957df4_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十二条（节选）　市和县、区人民政府应当组织开展全国质量月、中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益保护日、世界知识产权日等活动，
组织开展活动
-/
def check_59c390957df4_22 : Rule := ⟨"市和县、区人民政府", .organizeConduct, "全国质量月、中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益保护日、世界知识产权日等活动"⟩
theorem rule_59c390957df4_22 (e : Evidence) :
    review check_59c390957df4_22 e = .missing ↔ gap check_59c390957df4_22 e :=
  gap_iff check_59c390957df4_22 e
example : tests check_59c390957df4_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十四条（节选）　自然资源和规划、公安机关交通管理等部门和消防救援机构应当加强对居民住宅区停车泊位施划的指导。
加强工作
-/
def check_6c355f97f29f_14 : Rule := ⟨"自然资源和规划、公安机关交通管理等部门和消防救援机构", .strengthen, "对居民住宅区停车泊位施划的指导"⟩
theorem rule_6c355f97f29f_14 (e : Evidence) :
    review check_6c355f97f29f_14 e = .missing ↔ gap check_6c355f97f29f_14 e :=
  gap_iff check_6c355f97f29f_14 e
example : tests check_6c355f97f29f_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十九条（节选）　市和县、区人民政府应当组织建立统一的停车信息管理和服务系统，
组织活动
-/
def check_6c355f97f29f_29 : Rule := ⟨"市和县、区人民政府", .organize, "建立统一的停车信息管理和服务系统"⟩
theorem rule_6c355f97f29f_29 (e : Evidence) :
    review check_6c355f97f29f_29 e = .missing ↔ gap check_6c355f97f29f_29 e :=
  gap_iff check_6c355f97f29f_29 e
example : tests check_6c355f97f29f_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十条（节选）　城市管理行政执法部门应当加强行政执法活动的监督，
加强工作
-/
def check_d5683fd7101c_20 : Rule := ⟨"城市管理行政执法部门", .strengthen, "行政执法活动的监督"⟩
theorem rule_d5683fd7101c_20 (e : Evidence) :
    review check_d5683fd7101c_20 e = .missing ↔ gap check_d5683fd7101c_20 e :=
  gap_iff check_d5683fd7101c_20 e
example : tests check_d5683fd7101c_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十八条（节选）　城市管理行政执法部门应当加强对行政执法辅助人员的培训和监督管理。
加强工作
-/
def check_d5683fd7101c_28 : Rule := ⟨"城市管理行政执法部门", .strengthen, "对行政执法辅助人员的培训和监督管理"⟩
theorem rule_d5683fd7101c_28 (e : Evidence) :
    review check_d5683fd7101c_28 e = .missing ↔ gap check_d5683fd7101c_28 e :=
  gap_iff check_d5683fd7101c_28 e
example : tests check_d5683fd7101c_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第五条（节选）　市和县、区人民政府应当加强智慧交通建设，
加强工作
-/
def check_f7d4b1485ddf_5 : Rule := ⟨"市和县、区人民政府", .strengthen, "智慧交通建设"⟩
theorem rule_f7d4b1485ddf_5 (e : Evidence) :
    review check_f7d4b1485ddf_5 e = .missing ↔ gap check_f7d4b1485ddf_5 e :=
  gap_iff check_f7d4b1485ddf_5 e
example : tests check_f7d4b1485ddf_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第三条（节选）　市和县、区人民政府应当加强对水资源管理工作的领导，
加强工作
-/
def check_7faa80535d7c_3 : Rule := ⟨"市和县、区人民政府", .strengthen, "对水资源管理工作的领导"⟩
theorem rule_7faa80535d7c_3 (e : Evidence) :
    review check_7faa80535d7c_3 e = .missing ↔ gap check_7faa80535d7c_3 e :=
  gap_iff check_7faa80535d7c_3 e
example : tests check_7faa80535d7c_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十六条（节选）　财政、审计部门应当加强对水资源费使用和管理的监督。
加强工作
-/
def check_7faa80535d7c_16 : Rule := ⟨"财政、审计部门", .strengthen, "对水资源费使用和管理的监督"⟩
theorem rule_7faa80535d7c_16 (e : Evidence) :
    review check_7faa80535d7c_16 e = .missing ↔ gap check_7faa80535d7c_16 e :=
  gap_iff check_7faa80535d7c_16 e
example : tests check_7faa80535d7c_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十三条（节选）　煤炭、电力、化工、金融、通信等企业应当加强对经营管理人员和职工的法治宣传教育，
加强工作
-/
def check_ab71613475ed_13 : Rule := ⟨"煤炭、电力、化工、金融、通信等企业", .strengthen, "对经营管理人员和职工的法治宣传教育"⟩
theorem rule_ab71613475ed_13 (e : Evidence) :
    review check_ab71613475ed_13 e = .missing ↔ gap check_ab71613475ed_13 e :=
  gap_iff check_ab71613475ed_13 e
example : tests check_ab71613475ed_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第七条（节选）　市和县、区人民政府及其有关部门应当加强淮南牛肉汤文化和品牌的宣传推广。
加强工作
-/
def check_ee3e9f77467a_7 : Rule := ⟨"市和县、区人民政府及其有关部门", .strengthen, "淮南牛肉汤文化和品牌的宣传推广"⟩
theorem rule_ee3e9f77467a_7 (e : Evidence) :
    review check_ee3e9f77467a_7 e = .missing ↔ gap check_ee3e9f77467a_7 e :=
  gap_iff check_ee3e9f77467a_7 e
example : tests check_ee3e9f77467a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第七条（节选）　市和县、区人民政府应当加强爱国卫生信息化建设，
加强工作
-/
def check_0af7a851c4f7_7 : Rule := ⟨"市和县、区人民政府", .strengthen, "爱国卫生信息化建设"⟩
theorem rule_0af7a851c4f7_7 (e : Evidence) :
    review check_0af7a851c4f7_7 e = .missing ↔ gap check_0af7a851c4f7_7 e :=
  gap_iff check_0af7a851c4f7_7 e
example : tests check_0af7a851c4f7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第五条（节选）　市人民政府应当加强对风景区管理工作的领导，
加强工作
-/
def check_3b54be59c4c1_5 : Rule := ⟨"市人民政府", .strengthen, "对风景区管理工作的领导"⟩
theorem rule_3b54be59c4c1_5 (e : Evidence) :
    review check_3b54be59c4c1_5 e = .missing ↔ gap check_3b54be59c4c1_5 e :=
  gap_iff check_3b54be59c4c1_5 e
example : tests check_3b54be59c4c1_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
