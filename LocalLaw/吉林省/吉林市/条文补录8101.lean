import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十九条（节选）　主席团应当对罢免案先进行初步审议。
对字限定与同案行为核对
-/
def check_f5f90def05f0_39 : Rule :=
  ⟨"主席团", false, .regarding, "罢免案先", "进行", "初步审议"⟩
theorem rule_f5f90def05f0_39 (e : Evidence) :
    review check_f5f90def05f0_39 e = .matched ↔ confirmed check_f5f90def05f0_39 e :=
  matched_iff check_f5f90def05f0_39 e
example : tests check_f5f90def05f0_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十四条（节选）　市人民代表大会的法制工作机构可以对地方性法规具体问题的书面询问进行研究，
对字限定与同案行为核对
-/
def check_e18200e5f990_54 : Rule :=
  ⟨"市人民代表大会的法制工作机构", true, .regarding, "地方性法规具体问题的书面询问", "进行", "研究"⟩
theorem rule_e18200e5f990_54 (e : Evidence) :
    review check_e18200e5f990_54 e = .matched ↔ confirmed check_e18200e5f990_54 e :=
  matched_iff check_e18200e5f990_54 e
example : tests check_e18200e5f990_54 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十八条（节选）　被供热经营企业停止供热的热用户或者办理停止用热的热用户，应当向供热经营企业交纳基础热费。
向字限定与同案行为核对
-/
def check_2e87e7ba3a0c_38 : Rule :=
  ⟨"被供热经营企业停止供热的热用户或者办理停止用热的热用户，", false, .toward, "供热经营企业", "交纳", "基础热费"⟩
theorem rule_2e87e7ba3a0c_38 (e : Evidence) :
    review check_2e87e7ba3a0c_38 e = .matched ↔ confirmed check_2e87e7ba3a0c_38 e :=
  matched_iff check_2e87e7ba3a0c_38 e
example : tests check_2e87e7ba3a0c_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十六条（节选）　因城市建设需要迁移供热设施的,建设单位应当与供热经营企业签订迁移协议,由供热经营企业负责实施。
与字限定与同案行为核对
-/
def check_2e87e7ba3a0c_46 : Rule :=
  ⟨"因城市建设需要迁移供热设施的,建设单位", false, .withParty, "供热经营企业", "签订", "迁移协议,由供热经营企业负责实施"⟩
theorem rule_2e87e7ba3a0c_46 (e : Evidence) :
    review check_2e87e7ba3a0c_46 e = .matched ↔ confirmed check_2e87e7ba3a0c_46 e :=
  matched_iff check_2e87e7ba3a0c_46 e
example : tests check_2e87e7ba3a0c_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第十六条（节选）　因不可抗力致使树木倾斜危及设施安全时，设施管理单位可先行修剪、扶正或者砍伐树木，但必须在二十四小时内报告市、区城市园林绿化行政主管部门和树木管理单位。
在字限定与同案行为核对
-/
def check_64316005f936_16 : Rule :=
  ⟨"因不可抗力致使树木倾斜危及设施安全时，设施管理单位可先行修剪、扶正或者砍伐树木，但", false, .setting, "二十四小时内", "报告", "市、区城市园林绿化行政主管部门和树木管理单位"⟩
theorem rule_64316005f936_16 (e : Evidence) :
    review check_64316005f936_16 e = .matched ↔ confirmed check_64316005f936_16 e :=
  matched_iff check_64316005f936_16 e
example : tests check_64316005f936_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十条（节选）　对于经营性房地产开发用地，无论是利用原有建设用地，还是利用新增建设用地，都必须通过出让方式取得土地使用权。
通过字限定与同案行为核对
-/
def check_a7efacf4f037_10 : Rule :=
  ⟨"对于经营性房地产开发用地，无论是利用原有建设用地，还是利用新增建设用地，都", false, .channel, "出让方式", "取得", "土地使用权"⟩
theorem rule_a7efacf4f037_10 (e : Evidence) :
    review check_a7efacf4f037_10 e = .matched ↔ confirmed check_a7efacf4f037_10 e :=
  matched_iff check_a7efacf4f037_10 e
example : tests check_a7efacf4f037_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第八条（节选）　市、县（市）区人民政府应当在年度财政预算中安排旅游发展专项资金，
在字限定与同案行为核对
-/
def check_ef06595ad1cd_8 : Rule :=
  ⟨"市、县（市）区人民政府", false, .setting, "年度财政预算中", "安排", "旅游发展专项资金"⟩
theorem rule_ef06595ad1cd_8 (e : Evidence) :
    review check_ef06595ad1cd_8 e = .matched ↔ confirmed check_ef06595ad1cd_8 e :=
  matched_iff check_ef06595ad1cd_8 e
example : tests check_ef06595ad1cd_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十条（节选）　物业服务企业退出服务项目时，应当与业主委员会协商，
与字限定与同案行为核对
-/
def check_eb7a7c354e0f_30 : Rule :=
  ⟨"物业服务企业退出服务项目时，", false, .withParty, "业主委员会", "协商", ""⟩
theorem rule_eb7a7c354e0f_30 (e : Evidence) :
    review check_eb7a7c354e0f_30 e = .matched ↔ confirmed check_eb7a7c354e0f_30 e :=
  matched_iff check_eb7a7c354e0f_30 e
example : tests check_eb7a7c354e0f_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十一条（节选）　开发建设单位申请协议选聘物业服务企业的，应当向县（市）区物业行政主管部门申请确认物业服务用房，
向字限定与同案行为核对
-/
def check_eb7a7c354e0f_41 : Rule :=
  ⟨"开发建设单位申请协议选聘物业服务企业的，", false, .toward, "县（市）区物业行政主管部门", "申请", "确认物业服务用房"⟩
theorem rule_eb7a7c354e0f_41 (e : Evidence) :
    review check_eb7a7c354e0f_41 e = .matched ↔ confirmed check_eb7a7c354e0f_41 e :=
  matched_iff check_eb7a7c354e0f_41 e
example : tests check_eb7a7c354e0f_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十条（节选）　商品房的物业专项维修资金由开发建设单位代为交存，开发建设单位在办理物业企业招投标前或者协议选聘物业服务企业备案前，必须与市、县（市）物业行政主管部门签订物业专项维修资金代交代收责任书，
与字限定与同案行为核对
-/
def check_eb7a7c354e0f_70 : Rule :=
  ⟨"商品房的物业专项维修资金由开发建设单位代为交存，开发建设单位在办理物业企业招投标前或者协议选聘物业服务企业备案前，", false, .withParty, "市、县（市）物业行政主管部门", "签订", "物业专项维修资金代交代收责任书"⟩
theorem rule_eb7a7c354e0f_70 (e : Evidence) :
    review check_eb7a7c354e0f_70 e = .matched ↔ confirmed check_eb7a7c354e0f_70 e :=
  matched_iff check_eb7a7c354e0f_70 e
example : tests check_eb7a7c354e0f_70 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十五条（节选）　科协应当对在科学技术工作中做出突出贡献的所属科学技术团体和个人给予表彰和奖励。
对字限定与同案行为核对
-/
def check_5f03ad9ae78d_15 : Rule :=
  ⟨"科协", false, .regarding, "在科学技术工作中做出突出贡献的所属科学技术团体和个人", "给予", "表彰和奖励"⟩
theorem rule_5f03ad9ae78d_15 (e : Evidence) :
    review check_5f03ad9ae78d_15 e = .matched ↔ confirmed check_5f03ad9ae78d_15 e :=
  matched_iff check_5f03ad9ae78d_15 e
example : tests check_5f03ad9ae78d_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十七条（节选）　因不可抗力致使树木倾斜，危及管线安全时，管线管理单位可先行修剪、扶正或者砍伐树木，但应当在二十四小时内报告城市绿化主管部门和绿地管理单位。
在字限定与同案行为核对
-/
def check_97a3e3e7b107_27 : Rule :=
  ⟨"因不可抗力致使树木倾斜，危及管线安全时，管线管理单位可先行修剪、扶正或者砍伐树木，但", false, .setting, "二十四小时内", "报告", "城市绿化主管部门和绿地管理单位"⟩
theorem rule_97a3e3e7b107_27 (e : Evidence) :
    review check_97a3e3e7b107_27 e = .matched ↔ confirmed check_97a3e3e7b107_27 e :=
  matched_iff check_97a3e3e7b107_27 e
example : tests check_97a3e3e7b107_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第八条（节选）　餐厨垃圾排放单位应当将餐厨垃圾交由取得特许经营权的企业收运。
将字限定与同案行为核对
-/
def check_dd1d8ebdf679_8 : Rule :=
  ⟨"餐厨垃圾排放单位", false, .object, "餐厨垃圾", "交由", "取得特许经营权的企业收运"⟩
theorem rule_dd1d8ebdf679_8 (e : Evidence) :
    review check_dd1d8ebdf679_8 e = .matched ↔ confirmed check_dd1d8ebdf679_8 e :=
  matched_iff check_dd1d8ebdf679_8 e
example : tests check_dd1d8ebdf679_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
