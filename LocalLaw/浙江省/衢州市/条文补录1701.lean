import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十三条（节选）　市、县（市、区）人民政府、监察委员会、人民法院、人民检察院和人民政府有关部门、乡（镇）人民政府、街道办事处负责人应当加强同人大代表、人民群众的联系，
加强工作
-/
def check_599152f2ac93_13 : Rule := ⟨"市、县（市、区）人民政府、监察委员会、人民法院、人民检察院和人民政府有关部门、乡（镇）人民政府、街道办事处负责人", .strengthen, "同人大代表、人民群众的联系"⟩
theorem rule_599152f2ac93_13 (e : Evidence) :
    review check_599152f2ac93_13 e = .missing ↔ gap check_599152f2ac93_13 e :=
  gap_iff check_599152f2ac93_13 e
example : tests check_599152f2ac93_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对优化涉企服务工作的组织领导，
加强工作
-/
def check_99ca78556179_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对优化涉企服务工作的组织领导"⟩
theorem rule_99ca78556179_4 (e : Evidence) :
    review check_99ca78556179_4 e = .missing ↔ gap check_99ca78556179_4 e :=
  gap_iff check_99ca78556179_4 e
example : tests check_99ca78556179_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十五条（节选）　市人民政府和柯城区、衢江区人民政府应当加强信安湖生态环境保护监管能力建设。
加强工作
-/
def check_13b9d075f0b8_15 : Rule := ⟨"市人民政府和柯城区、衢江区人民政府", .strengthen, "信安湖生态环境保护监管能力建设"⟩
theorem rule_13b9d075f0b8_15 (e : Evidence) :
    review check_13b9d075f0b8_15 e = .missing ↔ gap check_13b9d075f0b8_15 e :=
  gap_iff check_13b9d075f0b8_15 e
example : tests check_13b9d075f0b8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强南孔文化研究平台建设，
加强工作
-/
def check_a7216d840af1_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "南孔文化研究平台建设"⟩
theorem rule_a7216d840af1_29 (e : Evidence) :
    review check_a7216d840af1_29 e = .missing ↔ gap check_a7216d840af1_29 e :=
  gap_iff check_a7216d840af1_29 e
example : tests check_a7216d840af1_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第九条（节选）　市、县（市、区）人民政府和有关部门应当加强历史文化街区保护的研究、宣传、教育工作。
加强工作
-/
def check_4b0f51f78fb4_9 : Rule := ⟨"市、县（市、区）人民政府和有关部门", .strengthen, "历史文化街区保护的研究、宣传、教育工作"⟩
theorem rule_4b0f51f78fb4_9 (e : Evidence) :
    review check_4b0f51f78fb4_9 e = .missing ↔ gap check_4b0f51f78fb4_9 e :=
  gap_iff check_4b0f51f78fb4_9 e
example : tests check_4b0f51f78fb4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强国际花园城市宣传工作，
加强工作
-/
def check_6479b605db2b_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "国际花园城市宣传工作"⟩
theorem rule_6479b605db2b_6 (e : Evidence) :
    review check_6479b605db2b_6 e = .missing ↔ gap check_6479b605db2b_6 e :=
  gap_iff check_6479b605db2b_6 e
example : tests check_6479b605db2b_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十四条（节选）　市、县（市、区）人民政府应当开展城市林荫路建设，
开展活动
-/
def check_6479b605db2b_14 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "城市林荫路建设"⟩
theorem rule_6479b605db2b_14 (e : Evidence) :
    review check_6479b605db2b_14 e = .missing ↔ gap check_6479b605db2b_14 e :=
  gap_iff check_6479b605db2b_14 e
example : tests check_6479b605db2b_14 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对工业固体废物管理工作的领导，
加强工作
-/
def check_411f5f8d79e5_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对工业固体废物管理工作的领导"⟩
theorem rule_411f5f8d79e5_5 (e : Evidence) :
    review check_411f5f8d79e5_5 e = .missing ↔ gap check_411f5f8d79e5_5 e :=
  gap_iff check_411f5f8d79e5_5 e
example : tests check_411f5f8d79e5_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十七条（节选）　市、县（市、区）人民政府以及相关主管部门应当加强市政、交通、文化、治安、卫生健康、大数据等文明行为促进工作基础设施的规划、建设、维护、管理和经费保障。
加强工作
-/
def check_96feec3a0e45_27 : Rule := ⟨"市、县（市、区）人民政府以及相关主管部门", .strengthen, "市政、交通、文化、治安、卫生健康、大数据等文明行为促进工作基础设施的规划、建设、维护、管理和经费保障"⟩
theorem rule_96feec3a0e45_27 (e : Evidence) :
    review check_96feec3a0e45_27 e = .missing ↔ gap check_96feec3a0e45_27 e :=
  gap_iff check_96feec3a0e45_27 e
example : tests check_96feec3a0e45_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强海绵城市建设管理工作，
加强工作
-/
def check_bf81089d071e_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "海绵城市建设管理工作"⟩
theorem rule_bf81089d071e_4 (e : Evidence) :
    review check_bf81089d071e_4 e = .missing ↔ gap check_bf81089d071e_4 e :=
  gap_iff check_bf81089d071e_4 e
example : tests check_bf81089d071e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对物业管理工作的领导，
加强工作
-/
def check_40bd46e35bce_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理工作的领导"⟩
theorem rule_40bd46e35bce_4 (e : Evidence) :
    review check_40bd46e35bce_4 e = .missing ↔ gap check_40bd46e35bce_4 e :=
  gap_iff check_40bd46e35bce_4 e
example : tests check_40bd46e35bce_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第八条（节选）　各级人民政府及有关部门、企业事业单位和群团组织应当加强法治宣传教育，
加强工作
-/
def check_f84fb5fab109_8 : Rule := ⟨"各级人民政府及有关部门、企业事业单位和群团组织", .strengthen, "法治宣传教育"⟩
theorem rule_f84fb5fab109_8 (e : Evidence) :
    review check_f84fb5fab109_8 e = .missing ↔ gap check_f84fb5fab109_8 e :=
  gap_iff check_f84fb5fab109_8 e
example : tests check_f84fb5fab109_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对碳账户建设和应用工作的领导，
加强工作
-/
def check_4d16a80d1738_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对碳账户建设和应用工作的领导"⟩
theorem rule_4d16a80d1738_4 (e : Evidence) :
    review check_4d16a80d1738_4 e = .missing ↔ gap check_4d16a80d1738_4 e :=
  gap_iff check_4d16a80d1738_4 e
example : tests check_4d16a80d1738_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
