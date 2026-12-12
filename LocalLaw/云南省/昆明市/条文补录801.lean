import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第三条（节选）　市、县（市、区）人民防空主管部门负责本行政区域内人民防空工程的规划、建设、使用和维护等相关监督管理工作。
直接负责事项
-/
def check_f9dae1a85e8b_3 : Rule := ⟨.direct, "市、县（市、区）人民防空主管部门", "本行政区域内人民防空工程的规划、建设、使用和维护等相关监督管理工作"⟩
theorem rule_f9dae1a85e8b_3 (x : Record) :
    assess check_f9dae1a85e8b_3 x = .missing ↔
      x.inScope check_f9dae1a85e8b_3.office check_f9dae1a85e8b_3.matter = .yes ∧
      allocation check_f9dae1a85e8b_3 x = .yes ∧ x.performed check_f9dae1a85e8b_3.office check_f9dae1a85e8b_3.matter = .no :=
  missing_iff _ _
example : tests check_f9dae1a85e8b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第六条（节选）　市、县（市、区）交通运输行政管理部门负责组织领导本行政区域的公共汽车客运管理工作。
直接负责事项
-/
def check_d63762267307_6 : Rule := ⟨.direct, "市、县（市、区）交通运输行政管理部门", "组织领导本行政区域的公共汽车客运管理工作"⟩
theorem rule_d63762267307_6 (x : Record) :
    assess check_d63762267307_6 x = .missing ↔
      x.inScope check_d63762267307_6.office check_d63762267307_6.matter = .yes ∧
      allocation check_d63762267307_6 x = .yes ∧ x.performed check_d63762267307_6.office check_d63762267307_6.matter = .no :=
  missing_iff _ _
example : tests check_d63762267307_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第三十五条（节选）　交通运输、公安、安全监督等有关部门依照各自职责加强对公共汽车客运安全的监督管理。
职责分工事项
-/
def check_d63762267307_35 : Rule := ⟨.allocated, "交通运输、公安、安全监督等有关部门", "加强对公共汽车客运安全的监督管理"⟩
theorem rule_d63762267307_35 (x : Record) :
    assess check_d63762267307_35 x = .missing ↔
      x.inScope check_d63762267307_35.office check_d63762267307_35.matter = .yes ∧
      allocation check_d63762267307_35 x = .yes ∧ x.performed check_d63762267307_35.office check_d63762267307_35.matter = .no :=
  missing_iff _ _
example : tests check_d63762267307_35 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第四条（节选）　其他行政管理部门按照各自职责，配合园林绿化行政管理部门共同做好公园的建设和管理工作。
职责分工事项
-/
def check_e033b96895f6_4 : Rule := ⟨.allocated, "其他行政管理部门", "配合园林绿化行政管理部门共同做好公园的建设和管理工作"⟩
theorem rule_e033b96895f6_4 (x : Record) :
    assess check_e033b96895f6_4 x = .missing ↔
      x.inScope check_e033b96895f6_4.office check_e033b96895f6_4.matter = .yes ∧
      allocation check_e033b96895f6_4 x = .yes ∧ x.performed check_e033b96895f6_4.office check_e033b96895f6_4.matter = .no :=
  missing_iff _ _
example : tests check_e033b96895f6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第四条（节选）　农业（畜牧）、城市管理、工商、卫生等行政管理部门依照各自职责做好养犬管理工作。
职责分工事项
-/
def check_989a2c6474d8_4 : Rule := ⟨.allocated, "农业（畜牧）、城市管理、工商、卫生等行政管理部门", "做好养犬管理工作"⟩
theorem rule_989a2c6474d8_4 (x : Record) :
    assess check_989a2c6474d8_4 x = .missing ↔
      x.inScope check_989a2c6474d8_4.office check_989a2c6474d8_4.matter = .yes ∧
      allocation check_989a2c6474d8_4 x = .yes ∧ x.performed check_989a2c6474d8_4.office check_989a2c6474d8_4.matter = .no :=
  missing_iff _ _
example : tests check_989a2c6474d8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十一条（节选）　卫生行政管理部门负责狂犬病等疫病防治知识的宣传教育。
直接负责事项
-/
def check_989a2c6474d8_11 : Rule := ⟨.direct, "卫生行政管理部门", "狂犬病等疫病防治知识的宣传教育"⟩
theorem rule_989a2c6474d8_11 (x : Record) :
    assess check_989a2c6474d8_11 x = .missing ↔
      x.inScope check_989a2c6474d8_11.office check_989a2c6474d8_11.matter = .yes ∧
      allocation check_989a2c6474d8_11 x = .yes ∧ x.performed check_989a2c6474d8_11.office check_989a2c6474d8_11.matter = .no :=
  missing_iff _ _
example : tests check_989a2c6474d8_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十二条（节选）　街道办事处、乡（镇）人民政府以及村（居）民委员会负责组织开展文明养犬及狂犬病等疫病防治知识的宣传教育工作。
直接负责事项
-/
def check_989a2c6474d8_12 : Rule := ⟨.direct, "街道办事处、乡（镇）人民政府以及村（居）民委员会", "组织开展文明养犬及狂犬病等疫病防治知识的宣传教育工作"⟩
theorem rule_989a2c6474d8_12 (x : Record) :
    assess check_989a2c6474d8_12 x = .missing ↔
      x.inScope check_989a2c6474d8_12.office check_989a2c6474d8_12.matter = .yes ∧
      allocation check_989a2c6474d8_12 x = .yes ∧ x.performed check_989a2c6474d8_12.office check_989a2c6474d8_12.matter = .no :=
  missing_iff _ _
example : tests check_989a2c6474d8_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五条（节选）　卫生健康部门负责推进医养康养结合发展和老年健康服务工作。
直接负责事项
-/
def check_314241a8136c_5 : Rule := ⟨.direct, "卫生健康部门", "推进医养康养结合发展和老年健康服务工作"⟩
theorem rule_314241a8136c_5 (x : Record) :
    assess check_314241a8136c_5 x = .missing ↔
      x.inScope check_314241a8136c_5.office check_314241a8136c_5.matter = .yes ∧
      allocation check_314241a8136c_5 x = .yes ∧ x.performed check_314241a8136c_5.office check_314241a8136c_5.matter = .no :=
  missing_iff _ _
example : tests check_314241a8136c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第五条（节选）　县（市、区）人民政府负责本行政区域历史文化名城的保护利用和监督管理工作。
直接负责事项
-/
def check_1fb030bb8a9d_5 : Rule := ⟨.direct, "县（市、区）人民政府", "本行政区域历史文化名城的保护利用和监督管理工作"⟩
theorem rule_1fb030bb8a9d_5 (x : Record) :
    assess check_1fb030bb8a9d_5 x = .missing ↔
      x.inScope check_1fb030bb8a9d_5.office check_1fb030bb8a9d_5.matter = .yes ∧
      allocation check_1fb030bb8a9d_5 x = .yes ∧ x.performed check_1fb030bb8a9d_5.office check_1fb030bb8a9d_5.matter = .no :=
  missing_iff _ _
example : tests check_1fb030bb8a9d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第六条（节选）　历史文化名城保护专家委员会负责为市人民政府和历史文化名城保护委员会决策提供咨询意见。
直接负责事项
-/
def check_1fb030bb8a9d_6 : Rule := ⟨.direct, "历史文化名城保护专家委员会", "为市人民政府和历史文化名城保护委员会决策提供咨询意见"⟩
theorem rule_1fb030bb8a9d_6 (x : Record) :
    assess check_1fb030bb8a9d_6 x = .missing ↔
      x.inScope check_1fb030bb8a9d_6.office check_1fb030bb8a9d_6.matter = .yes ∧
      allocation check_1fb030bb8a9d_6 x = .yes ∧ x.performed check_1fb030bb8a9d_6.office check_1fb030bb8a9d_6.matter = .no :=
  missing_iff _ _
example : tests check_1fb030bb8a9d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第五条（节选）　市、县（市、区）人民政府生态环境主管部门负责本行政区域内地下水污染防治监督管理工作。
直接负责事项
-/
def check_f8648c4fb3c6_5 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境主管部门", "本行政区域内地下水污染防治监督管理工作"⟩
theorem rule_f8648c4fb3c6_5 (x : Record) :
    assess check_f8648c4fb3c6_5 x = .missing ↔
      x.inScope check_f8648c4fb3c6_5.office check_f8648c4fb3c6_5.matter = .yes ∧
      allocation check_f8648c4fb3c6_5 x = .yes ∧ x.performed check_f8648c4fb3c6_5.office check_f8648c4fb3c6_5.matter = .no :=
  missing_iff _ _
example : tests check_f8648c4fb3c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第六条（节选）　城管综合执法部门负责查处违反城乡规划的建设活动。
直接负责事项
-/
def check_56aa018d56cd_6 : Rule := ⟨.direct, "城管综合执法部门", "查处违反城乡规划的建设活动"⟩
theorem rule_56aa018d56cd_6 (x : Record) :
    assess check_56aa018d56cd_6 x = .missing ↔
      x.inScope check_56aa018d56cd_6.office check_56aa018d56cd_6.matter = .yes ∧
      allocation check_56aa018d56cd_6 x = .yes ∧ x.performed check_56aa018d56cd_6.office check_56aa018d56cd_6.matter = .no :=
  missing_iff _ _
example : tests check_56aa018d56cd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第五条（节选）　发展改革、公安、财政、自然资源规划、生态环境、卫生健康、住房城乡建设、应急、市场监管等行政管理部门按照各自职责，共同做好城市供水用水管理的相关工作。
职责分工事项
-/
def check_bc9b53592022_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源规划、生态环境、卫生健康、住房城乡建设、应急、市场监管等行政管理部门", "共同做好城市供水用水管理的相关工作"⟩
theorem rule_bc9b53592022_5 (x : Record) :
    assess check_bc9b53592022_5 x = .missing ↔
      x.inScope check_bc9b53592022_5.office check_bc9b53592022_5.matter = .yes ∧
      allocation check_bc9b53592022_5 x = .yes ∧ x.performed check_bc9b53592022_5.office check_bc9b53592022_5.matter = .no :=
  missing_iff _ _
example : tests check_bc9b53592022_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第四条（节选）　城乡规划行政管理部门负责城市地下管线的规划管理和信息管理。
直接负责事项
-/
def check_7ada2b8e38d2_4 : Rule := ⟨.direct, "城乡规划行政管理部门", "城市地下管线的规划管理和信息管理"⟩
theorem rule_7ada2b8e38d2_4 (x : Record) :
    assess check_7ada2b8e38d2_4 x = .missing ↔
      x.inScope check_7ada2b8e38d2_4.office check_7ada2b8e38d2_4.matter = .yes ∧
      allocation check_7ada2b8e38d2_4 x = .yes ∧ x.performed check_7ada2b8e38d2_4.office check_7ada2b8e38d2_4.matter = .no :=
  missing_iff _ _
example : tests check_7ada2b8e38d2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第五条（节选）　县（市、区）和开发（度假）区城市管理部门负责本辖区内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_b2c1eed80d09_5 : Rule := ⟨.direct, "县（市、区）和开发（度假）区城市管理部门", "本辖区内的城市市容和环境卫生管理工作"⟩
theorem rule_b2c1eed80d09_5 (x : Record) :
    assess check_b2c1eed80d09_5 x = .missing ↔
      x.inScope check_b2c1eed80d09_5.office check_b2c1eed80d09_5.matter = .yes ∧
      allocation check_b2c1eed80d09_5 x = .yes ∧ x.performed check_b2c1eed80d09_5.office check_b2c1eed80d09_5.matter = .no :=
  missing_iff _ _
example : tests check_b2c1eed80d09_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第四条（节选）　市、县（市、区）和开发（度假）区城市管理综合行政执法部门负责辖区内的城市管理综合行政执法工作。
直接负责事项
-/
def check_e0b7f11ad147_4 : Rule := ⟨.direct, "市、县（市、区）和开发（度假）区城市管理综合行政执法部门", "辖区内的城市管理综合行政执法工作"⟩
theorem rule_e0b7f11ad147_4 (x : Record) :
    assess check_e0b7f11ad147_4 x = .missing ↔
      x.inScope check_e0b7f11ad147_4.office check_e0b7f11ad147_4.matter = .yes ∧
      allocation check_e0b7f11ad147_4 x = .yes ∧ x.performed check_e0b7f11ad147_4.office check_e0b7f11ad147_4.matter = .no :=
  missing_iff _ _
example : tests check_e0b7f11ad147_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四条（节选）　市人民政府相关职能部门按照各自的职责配合做好城市节约用水工作。
职责分工事项
-/
def check_07a174633bef_4 : Rule := ⟨.allocated, "市人民政府相关职能部门", "配合做好城市节约用水工作"⟩
theorem rule_07a174633bef_4 (x : Record) :
    assess check_07a174633bef_4 x = .missing ↔
      x.inScope check_07a174633bef_4.office check_07a174633bef_4.matter = .yes ∧
      allocation check_07a174633bef_4 x = .yes ∧ x.performed check_07a174633bef_4.office check_07a174633bef_4.matter = .no :=
  missing_iff _ _
example : tests check_07a174633bef_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第五条（节选）　自然资源规划、住房城乡建设等行政管理部门按照各自的职责，做好城镇绿化工作。
职责分工事项
-/
def check_9068056a7dfd_5 : Rule := ⟨.allocated, "自然资源规划、住房城乡建设等行政管理部门", "做好城镇绿化工作"⟩
theorem rule_9068056a7dfd_5 (x : Record) :
    assess check_9068056a7dfd_5 x = .missing ↔
      x.inScope check_9068056a7dfd_5.office check_9068056a7dfd_5.matter = .yes ∧
      allocation check_9068056a7dfd_5 x = .yes ∧ x.performed check_9068056a7dfd_5.office check_9068056a7dfd_5.matter = .no :=
  missing_iff _ _
example : tests check_9068056a7dfd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十五条（节选）　县（市、区）绿化行政管理部门负责辖区内绿化质量监督和检查。
直接负责事项
-/
def check_9068056a7dfd_25 : Rule := ⟨.direct, "县（市、区）绿化行政管理部门", "辖区内绿化质量监督和检查"⟩
theorem rule_9068056a7dfd_25 (x : Record) :
    assess check_9068056a7dfd_25 x = .missing ↔
      x.inScope check_9068056a7dfd_25.office check_9068056a7dfd_25.matter = .yes ∧
      allocation check_9068056a7dfd_25 x = .yes ∧ x.performed check_9068056a7dfd_25.office check_9068056a7dfd_25.matter = .no :=
  missing_iff _ _
example : tests check_9068056a7dfd_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十一条（节选）　县级以上地方总工会劳动法律监督委员会负责组织本地区的工会劳动法律监督活动。
直接负责事项
-/
def check_34dc228e38ec_11 : Rule := ⟨.direct, "县级以上地方总工会劳动法律监督委员会", "组织本地区的工会劳动法律监督活动"⟩
theorem rule_34dc228e38ec_11 (x : Record) :
    assess check_34dc228e38ec_11 x = .missing ↔
      x.inScope check_34dc228e38ec_11.office check_34dc228e38ec_11.matter = .yes ∧
      allocation check_34dc228e38ec_11 x = .yes ∧ x.performed check_34dc228e38ec_11.office check_34dc228e38ec_11.matter = .no :=
  missing_iff _ _
example : tests check_34dc228e38ec_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第四条（节选）　市、县（市、区）人力资源社会保障部门负责本行政区域内工资支付监督管理工作。
直接负责事项
-/
def check_3aa9a383fe68_4 : Rule := ⟨.direct, "市、县（市、区）人力资源社会保障部门", "本行政区域内工资支付监督管理工作"⟩
theorem rule_3aa9a383fe68_4 (x : Record) :
    assess check_3aa9a383fe68_4 x = .missing ↔
      x.inScope check_3aa9a383fe68_4.office check_3aa9a383fe68_4.matter = .yes ∧
      allocation check_3aa9a383fe68_4 x = .yes ∧ x.performed check_3aa9a383fe68_4.office check_3aa9a383fe68_4.matter = .no :=
  missing_iff _ _
example : tests check_3aa9a383fe68_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第六条（节选）　城市管理行政部门负责户外广告设施的设置审批及其监督管理。
直接负责事项
-/
def check_9ba129a496f0_6 : Rule := ⟨.direct, "城市管理行政部门", "户外广告设施的设置审批及其监督管理"⟩
theorem rule_9ba129a496f0_6 (x : Record) :
    assess check_9ba129a496f0_6 x = .missing ↔
      x.inScope check_9ba129a496f0_6.office check_9ba129a496f0_6.matter = .yes ∧
      allocation check_9ba129a496f0_6 x = .yes ∧ x.performed check_9ba129a496f0_6.office check_9ba129a496f0_6.matter = .no :=
  missing_iff _ _
example : tests check_9ba129a496f0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第四条（节选）　市、县(市)区、乡(镇)人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_1205c19a06f3_4 : Rule := ⟨.direct, "市、县(市)区、乡(镇)人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_1205c19a06f3_4 (x : Record) :
    assess check_1205c19a06f3_4 x = .missing ↔
      x.inScope check_1205c19a06f3_4.office check_1205c19a06f3_4.matter = .yes ∧
      allocation check_1205c19a06f3_4 x = .yes ∧ x.performed check_1205c19a06f3_4.office check_1205c19a06f3_4.matter = .no :=
  missing_iff _ _
example : tests check_1205c19a06f3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十条（节选）　县(市)区文物行政主管部门负责建立健全本辖区内各级文物保护单位的保护、管理制度。
直接负责事项
-/
def check_1205c19a06f3_10 : Rule := ⟨.direct, "县(市)区文物行政主管部门", "建立健全本辖区内各级文物保护单位的保护、管理制度"⟩
theorem rule_1205c19a06f3_10 (x : Record) :
    assess check_1205c19a06f3_10 x = .missing ↔
      x.inScope check_1205c19a06f3_10.office check_1205c19a06f3_10.matter = .yes ∧
      allocation check_1205c19a06f3_10 x = .yes ∧ x.performed check_1205c19a06f3_10.office check_1205c19a06f3_10.matter = .no :=
  missing_iff _ _
example : tests check_1205c19a06f3_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第四条（节选）　交通、工商等行政管理部门应当按照各自职责,配合做好机动车客运行业治安管理工作。
职责分工事项
-/
def check_2ef9a32d987f_4 : Rule := ⟨.allocated, "交通、工商等行政管理部门", ",配合做好机动车客运行业治安管理工作"⟩
theorem rule_2ef9a32d987f_4 (x : Record) :
    assess check_2ef9a32d987f_4 x = .missing ↔
      x.inScope check_2ef9a32d987f_4.office check_2ef9a32d987f_4.matter = .yes ∧
      allocation check_2ef9a32d987f_4 x = .yes ∧ x.performed check_2ef9a32d987f_4.office check_2ef9a32d987f_4.matter = .no :=
  missing_iff _ _
example : tests check_2ef9a32d987f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第六条（节选）　监察部门负责村务公开的专项监督检查工作。
直接负责事项
-/
def check_b486ba50a4e7_6 : Rule := ⟨.direct, "监察部门", "村务公开的专项监督检查工作"⟩
theorem rule_b486ba50a4e7_6 (x : Record) :
    assess check_b486ba50a4e7_6 x = .missing ↔
      x.inScope check_b486ba50a4e7_6.office check_b486ba50a4e7_6.matter = .yes ∧
      allocation check_b486ba50a4e7_6 x = .yes ∧ x.performed check_b486ba50a4e7_6.office check_b486ba50a4e7_6.matter = .no :=
  missing_iff _ _
example : tests check_b486ba50a4e7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第六条（节选）　市水行政主管部门负责水源保护区的管理和监督；
直接负责事项
-/
def check_846d07661d62_6 : Rule := ⟨.direct, "市水行政主管部门", "水源保护区的管理和监督"⟩
theorem rule_846d07661d62_6 (x : Record) :
    assess check_846d07661d62_6 x = .missing ↔
      x.inScope check_846d07661d62_6.office check_846d07661d62_6.matter = .yes ∧
      allocation check_846d07661d62_6 x = .yes ∧ x.performed check_846d07661d62_6.office check_846d07661d62_6.matter = .no :=
  missing_iff _ _
example : tests check_846d07661d62_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第七条（节选）　市、县（市、区）档案行政主管部门负责本行政区域内档案工作的管理、监督、指导；
直接负责事项
-/
def check_89fe06818301_7 : Rule := ⟨.direct, "市、县（市、区）档案行政主管部门", "本行政区域内档案工作的管理、监督、指导"⟩
theorem rule_89fe06818301_7 (x : Record) :
    assess check_89fe06818301_7 x = .missing ↔
      x.inScope check_89fe06818301_7.office check_89fe06818301_7.matter = .yes ∧
      allocation check_89fe06818301_7 x = .yes ∧ x.performed check_89fe06818301_7.office check_89fe06818301_7.matter = .no :=
  missing_iff _ _
example : tests check_89fe06818301_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第四条（节选）　教育行政部门负责本行政区域内民办教育工作的服务和管理；
直接负责事项
-/
def check_21dfa473474e_4 : Rule := ⟨.direct, "教育行政部门", "本行政区域内民办教育工作的服务和管理"⟩
theorem rule_21dfa473474e_4 (x : Record) :
    assess check_21dfa473474e_4 x = .missing ↔
      x.inScope check_21dfa473474e_4.office check_21dfa473474e_4.matter = .yes ∧
      allocation check_21dfa473474e_4 x = .yes ∧ x.performed check_21dfa473474e_4.office check_21dfa473474e_4.matter = .no :=
  missing_iff _ _
example : tests check_21dfa473474e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第十三条（节选）　市、县（市、区）教育人才服务机构负责为民办学校提供人事档案管理、转正定级、专业技术职务申报、档案工资调整、组织人事关系接转、社会保险和住房公积金代办、岗位及专业技能培训、出具以档案材料为依据的有关证明等服务。
直接负责事项
-/
def check_21dfa473474e_13 : Rule := ⟨.direct, "市、县（市、区）教育人才服务机构", "为民办学校提供人事档案管理、转正定级、专业技术职务申报、档案工资调整、组织人事关系接转、社会保险和住房公积金代办、岗位及专业技能培训、出具以档案材料为依据的有关证明等服务"⟩
theorem rule_21dfa473474e_13 (x : Record) :
    assess check_21dfa473474e_13 x = .missing ↔
      x.inScope check_21dfa473474e_13.office check_21dfa473474e_13.matter = .yes ∧
      allocation check_21dfa473474e_13 x = .yes ∧ x.performed check_21dfa473474e_13.office check_21dfa473474e_13.matter = .no :=
  missing_iff _ _
example : tests check_21dfa473474e_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第六条（节选）　市、县（市、区）相关行政管理部门依照各自职责做好流动人口服务管理工作。
职责分工事项
-/
def check_3ea0235e0099_6 : Rule := ⟨.allocated, "市、县（市、区）相关行政管理部门", "做好流动人口服务管理工作"⟩
theorem rule_3ea0235e0099_6 (x : Record) :
    assess check_3ea0235e0099_6 x = .missing ↔
      x.inScope check_3ea0235e0099_6.office check_3ea0235e0099_6.matter = .yes ∧
      allocation check_3ea0235e0099_6 x = .yes ∧ x.performed check_3ea0235e0099_6.office check_3ea0235e0099_6.matter = .no :=
  missing_iff _ _
example : tests check_3ea0235e0099_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第五条（节选）　市、县（市、区）民族事务行政主管部门负责本行政区域内清真食品的监督管理工作。
直接负责事项
-/
def check_9134a8b2eaa8_5 : Rule := ⟨.direct, "市、县（市、区）民族事务行政主管部门", "本行政区域内清真食品的监督管理工作"⟩
theorem rule_9134a8b2eaa8_5 (x : Record) :
    assess check_9134a8b2eaa8_5 x = .missing ↔
      x.inScope check_9134a8b2eaa8_5.office check_9134a8b2eaa8_5.matter = .yes ∧
      allocation check_9134a8b2eaa8_5 x = .yes ∧ x.performed check_9134a8b2eaa8_5.office check_9134a8b2eaa8_5.matter = .no :=
  missing_iff _ _
example : tests check_9134a8b2eaa8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第六条（节选）　市、县（市、区）人民政府负责本行政区域的知识产权统筹协调工作；
直接负责事项
-/
def check_6932ab7639aa_6 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域的知识产权统筹协调工作"⟩
theorem rule_6932ab7639aa_6 (x : Record) :
    assess check_6932ab7639aa_6 x = .missing ↔
      x.inScope check_6932ab7639aa_6.office check_6932ab7639aa_6.matter = .yes ∧
      allocation check_6932ab7639aa_6 x = .yes ∧ x.performed check_6932ab7639aa_6.office check_6932ab7639aa_6.matter = .no :=
  missing_iff _ _
example : tests check_6932ab7639aa_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第六条（节选）　昆明市和晋宁区人民政府文物行政部门负责石寨山大遗址保护的监督、管理。
直接负责事项
-/
def check_f78206499c73_6 : Rule := ⟨.direct, "昆明市和晋宁区人民政府文物行政部门", "石寨山大遗址保护的监督、管理"⟩
theorem rule_f78206499c73_6 (x : Record) :
    assess check_f78206499c73_6 x = .missing ↔
      x.inScope check_f78206499c73_6.office check_f78206499c73_6.matter = .yes ∧
      allocation check_f78206499c73_6 x = .yes ∧ x.performed check_f78206499c73_6.office check_f78206499c73_6.matter = .no :=
  missing_iff _ _
example : tests check_f78206499c73_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第六条（节选）　县（市、区）医疗保障行政部门负责辖区内社会医疗保险工作。
直接负责事项
-/
def check_b32455d340b4_6 : Rule := ⟨.direct, "县（市、区）医疗保障行政部门", "辖区内社会医疗保险工作"⟩
theorem rule_b32455d340b4_6 (x : Record) :
    assess check_b32455d340b4_6 x = .missing ↔
      x.inScope check_b32455d340b4_6.office check_b32455d340b4_6.matter = .yes ∧
      allocation check_b32455d340b4_6 x = .yes ∧ x.performed check_b32455d340b4_6.office check_b32455d340b4_6.matter = .no :=
  missing_iff _ _
example : tests check_b32455d340b4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第七条（节选）　市、县（市、区）人民政府其他有关部门在各自职责范围内，负责科学技术进步与创新工作。
职责分工事项
-/
def check_9a320f1e1525_7 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "负责科学技术进步与创新工作"⟩
theorem rule_9a320f1e1525_7 (x : Record) :
    assess check_9a320f1e1525_7 x = .missing ↔
      x.inScope check_9a320f1e1525_7.office check_9a320f1e1525_7.matter = .yes ∧
      allocation check_9a320f1e1525_7 x = .yes ∧ x.performed check_9a320f1e1525_7.office check_9a320f1e1525_7.matter = .no :=
  missing_iff _ _
example : tests check_9a320f1e1525_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第七条（节选）　市、县（市、区）文化行政主管部门负责本行政区域内非物质文化遗产保护的组织、规划、协调、监督和管理工作。
直接负责事项
-/
def check_7574ffbe1e09_7 : Rule := ⟨.direct, "市、县（市、区）文化行政主管部门", "本行政区域内非物质文化遗产保护的组织、规划、协调、监督和管理工作"⟩
theorem rule_7574ffbe1e09_7 (x : Record) :
    assess check_7574ffbe1e09_7 x = .missing ↔
      x.inScope check_7574ffbe1e09_7.office check_7574ffbe1e09_7.matter = .yes ∧
      allocation check_7574ffbe1e09_7 x = .yes ∧ x.performed check_7574ffbe1e09_7.office check_7574ffbe1e09_7.matter = .no :=
  missing_iff _ _
example : tests check_7574ffbe1e09_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
