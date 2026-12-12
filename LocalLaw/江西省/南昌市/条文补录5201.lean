import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十六条（节选）　企业使用或者生产列入国家清洁生产、资源综合利用等鼓励名录的技术、工艺、设备或者产品的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_ee196aaff2f9_46 : Rule :=
  ⟨"企业使用或者生产列入国家清洁生产、资源综合利用等鼓励名录的技术、工艺、设备或者产品的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_ee196aaff2f9_46 (e : Evidence) :
    review check_ee196aaff2f9_46 e = .conforms ↔ aligned check_ee196aaff2f9_46 e :=
  aligned_iff check_ee196aaff2f9_46 e
example : tests check_ee196aaff2f9_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第十二条（节选）　一般管理区内，养犬人应当依照国家有关规定，定期为犬只进行狂犬病免疫接种。
单类引用要求核对
-/
def check_9646b249413f_12 : Rule :=
  ⟨"一般管理区内，养犬人应当", "依照国家有关规定", .national, none, "定期为犬只进行狂犬病免疫接种"⟩
theorem rule_9646b249413f_12 (e : Evidence) :
    review check_9646b249413f_12 e = .conforms ↔ aligned check_9646b249413f_12 e :=
  aligned_iff check_9646b249413f_12 e
example : tests check_9646b249413f_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十八条（节选）　历史文化名城、历史文化街区、历史文化名镇、历史文化名村等保护规划的内容和组织编制、审批、修改等程序，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_1b54e1fab548_18 : Rule :=
  ⟨"历史文化名城、历史文化街区、历史文化名镇、历史文化名村等保护规划的内容和组织编制、审批、修改等程序，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_1b54e1fab548_18 (e : Evidence) :
    review check_1b54e1fab548_18 e = .conforms ↔ aligned check_1b54e1fab548_18 e :=
  aligned_iff check_1b54e1fab548_18 e
example : tests check_1b54e1fab548_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第二十一条（节选）　城市供水特许经营办法按照国家有关规定执行。
单类引用要求核对
-/
def check_76fc65901529_21 : Rule :=
  ⟨"城市供水特许经营办法", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_76fc65901529_21 (e : Evidence) :
    review check_76fc65901529_21 e = .conforms ↔ aligned check_76fc65901529_21 e :=
  aligned_iff check_76fc65901529_21 e
example : tests check_76fc65901529_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十二条（节选）　具备条件的企业事业单位、社会组织或者个人可以按照国家有关规定作为政府购买居家养老服务的承接主体。
单类引用要求核对
-/
def check_4883b5fc2504_22 : Rule :=
  ⟨"具备条件的企业事业单位、社会组织或者个人可以", "按照国家有关规定", .national, none, "作为政府购买居家养老服务的承接主体"⟩
theorem rule_4883b5fc2504_22 (e : Evidence) :
    review check_4883b5fc2504_22 e = .conforms ↔ aligned check_4883b5fc2504_22 e :=
  aligned_iff check_4883b5fc2504_22 e
example : tests check_4883b5fc2504_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第七条（节选）　在爱国卫生工作中取得显著成绩的单位和个人，由当地人民政府按照国家和本省有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_467c592e8ec3_7 : Rule :=
  ⟨"在爱国卫生工作中取得显著成绩的单位和个人，由当地人民政府", "按照国家和本省有关规定", .national, (some .provincial), "予以表彰、奖励"⟩
theorem rule_467c592e8ec3_7 (e : Evidence) :
    review check_467c592e8ec3_7 e = .conforms ↔ aligned check_467c592e8ec3_7 e :=
  aligned_iff check_467c592e8ec3_7 e
example : tests check_467c592e8ec3_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十四条（节选）　接受职业学校教育的学生，经学校考核合格，按照国家有关规定发给学历证书。
单类引用要求核对
-/
def check_d4e08f31507b_24 : Rule :=
  ⟨"接受职业学校教育的学生，经学校考核合格，", "按照国家有关规定", .national, none, "发给学历证书"⟩
theorem rule_d4e08f31507b_24 (e : Evidence) :
    review check_d4e08f31507b_24 e = .conforms ↔ aligned check_d4e08f31507b_24 e :=
  aligned_iff check_d4e08f31507b_24 e
example : tests check_d4e08f31507b_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十四条（节选）　鼓励单位和个人对职业教育提供资助和捐赠，提供资助和捐赠的单位和个人按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_d4e08f31507b_34 : Rule :=
  ⟨"鼓励单位和个人对职业教育提供资助和捐赠，提供资助和捐赠的单位和个人", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_d4e08f31507b_34 (e : Evidence) :
    review check_d4e08f31507b_34 e = .conforms ↔ aligned check_d4e08f31507b_34 e :=
  aligned_iff check_d4e08f31507b_34 e
example : tests check_d4e08f31507b_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十六条（节选）　轨道交通建设需要征收土地、房屋及其他建（构）筑物的，按照有关法律、法规规定进行，并予以补偿。
两类引用要求核对
-/
def check_28c96519ed73_16 : Rule :=
  ⟨"轨道交通建设需要征收土地、房屋及其他建（构）筑物的，", "按照有关法律、法规规定", .laws, (some .regulations), "进行，并予以补偿"⟩
theorem rule_28c96519ed73_16 (e : Evidence) :
    review check_28c96519ed73_16 e = .conforms ↔ aligned check_28c96519ed73_16 e :=
  aligned_iff check_28c96519ed73_16 e
example : tests check_28c96519ed73_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
