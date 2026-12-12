import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第八条（节选）　市、县（区）、乡（镇）人民政府应当组织开展传统村落保护的宣传教育活动，
组织开展活动
-/
def check_ef7065c37e97_8 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .organizeConduct, "传统村落保护的宣传教育活动"⟩
theorem rule_ef7065c37e97_8 (e : Evidence) :
    review check_ef7065c37e97_8 e = .missing ↔ gap check_ef7065c37e97_8 e :=
  gap_iff check_ef7065c37e97_8 e
example : tests check_ef7065c37e97_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第五条（节选）　市、县、区人民政府应当加强对住宅小区物业管理工作的组织领导，
加强工作
-/
def check_f56bef3f9b7c_5 : Rule := ⟨"市、县、区人民政府", .strengthen, "对住宅小区物业管理工作的组织领导"⟩
theorem rule_f56bef3f9b7c_5 (e : Evidence) :
    review check_f56bef3f9b7c_5 e = .missing ↔ gap check_f56bef3f9b7c_5 e :=
  gap_iff check_f56bef3f9b7c_5 e
example : tests check_f56bef3f9b7c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十五条（节选）　市、县、区人民政府及其有关部门应当加强对信阳毛尖茶文化的宣传和推广，
加强工作
-/
def check_c7aa218003b2_25 : Rule := ⟨"市、县、区人民政府及其有关部门", .strengthen, "对信阳毛尖茶文化的宣传和推广"⟩
theorem rule_c7aa218003b2_25 (e : Evidence) :
    review check_c7aa218003b2_25 e = .missing ↔ gap check_c7aa218003b2_25 e :=
  gap_iff check_c7aa218003b2_25 e
example : tests check_c7aa218003b2_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第五条（节选）　市、县、区人民政府应当加强城乡社区治理体系和治理能力建设，
加强工作
-/
def check_dc728825f41d_5 : Rule := ⟨"市、县、区人民政府", .strengthen, "城乡社区治理体系和治理能力建设"⟩
theorem rule_dc728825f41d_5 (e : Evidence) :
    review check_dc728825f41d_5 e = .missing ↔ gap check_dc728825f41d_5 e :=
  gap_iff check_dc728825f41d_5 e
example : tests check_dc728825f41d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十一条（节选）　市、县、区人民政府应当加强城乡社区综合服务设施建设，
加强工作
-/
def check_dc728825f41d_11 : Rule := ⟨"市、县、区人民政府", .strengthen, "城乡社区综合服务设施建设"⟩
theorem rule_dc728825f41d_11 (e : Evidence) :
    review check_dc728825f41d_11 e = .missing ↔ gap check_dc728825f41d_11 e :=
  gap_iff check_dc728825f41d_11 e
example : tests check_dc728825f41d_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十二条（节选）　市、县、区人大常委会应当加强对城乡社区治理工作的监督，
加强工作
-/
def check_dc728825f41d_42 : Rule := ⟨"市、县、区人大常委会", .strengthen, "对城乡社区治理工作的监督"⟩
theorem rule_dc728825f41d_42 (e : Evidence) :
    review check_dc728825f41d_42 e = .missing ↔ gap check_dc728825f41d_42 e :=
  gap_iff check_dc728825f41d_42 e
example : tests check_dc728825f41d_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第四条（节选）　市、县、区人民政府应当加强对城市排水工作的领导，
加强工作
-/
def check_667813961dc9_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "对城市排水工作的领导"⟩
theorem rule_667813961dc9_4 (e : Evidence) :
    review check_667813961dc9_4 e = .missing ↔ gap check_667813961dc9_4 e :=
  gap_iff check_667813961dc9_4 e
example : tests check_667813961dc9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第四条（节选）　市、县、区人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_413eaeab29a8_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_413eaeab29a8_4 (e : Evidence) :
    review check_413eaeab29a8_4 e = .missing ↔ gap check_413eaeab29a8_4 e :=
  gap_iff check_413eaeab29a8_4 e
example : tests check_413eaeab29a8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第四条（节选）　市、县（区）人民政府应当加强对大气污染防治工作的领导，
加强工作
-/
def check_ea33ca1693db_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对大气污染防治工作的领导"⟩
theorem rule_ea33ca1693db_4 (e : Evidence) :
    review check_ea33ca1693db_4 e = .missing ↔ gap check_ea33ca1693db_4 e :=
  gap_iff check_ea33ca1693db_4 e
example : tests check_ea33ca1693db_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强农业生产散尘防治；
加强工作
-/
def check_ea33ca1693db_27 : Rule := ⟨"市、县（区）人民政府", .strengthen, "农业生产散尘防治"⟩
theorem rule_ea33ca1693db_27 (e : Evidence) :
    review check_ea33ca1693db_27 e = .missing ↔ gap check_ea33ca1693db_27 e :=
  gap_iff check_ea33ca1693db_27 e
example : tests check_ea33ca1693db_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三十条（节选）　市、县（区）人民政府及有关部门应当加强农村生态环境综合整治和保护，
加强工作
-/
def check_75bcef496782_30 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "农村生态环境综合整治和保护"⟩
theorem rule_75bcef496782_30 (e : Evidence) :
    review check_75bcef496782_30 e = .missing ↔ gap check_75bcef496782_30 e :=
  gap_iff check_75bcef496782_30 e
example : tests check_75bcef496782_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强红色资源保护的宣传教育，
加强工作
-/
def check_9d14e8868137_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "红色资源保护的宣传教育"⟩
theorem rule_9d14e8868137_7 (e : Evidence) :
    review check_9d14e8868137_7 e = .missing ↔ gap check_9d14e8868137_7 e :=
  gap_iff check_9d14e8868137_7 e
example : tests check_9d14e8868137_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第四条（节选）　市、县人民政府应当加强鲇鱼山水库饮用水水源保护工作，
加强工作
-/
def check_d080b10cadfd_4 : Rule := ⟨"市、县人民政府", .strengthen, "鲇鱼山水库饮用水水源保护工作"⟩
theorem rule_d080b10cadfd_4 (e : Evidence) :
    review check_d080b10cadfd_4 e = .missing ↔ gap check_d080b10cadfd_4 e :=
  gap_iff check_d080b10cadfd_4 e
example : tests check_d080b10cadfd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
