import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十六条（节选）　协商代表的合法权益受法律保护，其履行协商职责，视为提供正常劳动，企业无正当理由不得调整其工作岗位、降低其工资及各项福利待遇。
单项禁止记录核对
-/
def check_bc12a371715c_16 : Rule :=
  ⟨"协商代表的合法权益受法律保护，其履行协商职责，视为提供正常劳动，企业无正当理由", ["不得调整其工作岗位、降低其工资及各项福利待遇"]⟩
theorem rule_bc12a371715c_16 (e : Evidence) :
    (review check_bc12a371715c_16 e = .noneOccurred ↔
      check_bc12a371715c_16.prohibitions ≠ [] ∧ e.scope check_bc12a371715c_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc12a371715c_16.prohibitions, e.occurred s = .no) ∧
    (review check_bc12a371715c_16 e = .prohibitedSeen ↔
      check_bc12a371715c_16.prohibitions ≠ [] ∧ e.scope check_bc12a371715c_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc12a371715c_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_bc12a371715c_16 e
example : tests check_bc12a371715c_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门不得设定区域性、行业性或者部门间中介服务机构执业限制，不得通过限额管理控制中介服务机构数量，不得强制中小企业接受其指定的中介服务机构提供的服务或者购买其指定的产品。
并列禁止记录核对
-/
def check_319a5831a2b3_63 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["不得设定区域性、行业性或者部门间中介服务机构执业限制", "不得通过限额管理控制中介服务机构数量", "不得强制中小企业接受其指定的中介服务机构提供的服务或者购买其指定的产品"]⟩
theorem rule_319a5831a2b3_63 (e : Evidence) :
    (review check_319a5831a2b3_63 e = .noneOccurred ↔
      check_319a5831a2b3_63.prohibitions ≠ [] ∧ e.scope check_319a5831a2b3_63.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_319a5831a2b3_63.prohibitions, e.occurred s = .no) ∧
    (review check_319a5831a2b3_63 e = .prohibitedSeen ↔
      check_319a5831a2b3_63.prohibitions ≠ [] ∧ e.scope check_319a5831a2b3_63.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_319a5831a2b3_63.prohibitions, e.occurred s = .yes) :=
  outcomes check_319a5831a2b3_63 e
example : tests check_319a5831a2b3_63 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第六条（节选）　华侨享有法律、法规规定的公民权利，并履行法律、法规规定的公民义务，任何组织和个人不得歧视。
单项禁止记录核对
-/
def check_09e86461a432_6 : Rule :=
  ⟨"华侨享有法律、法规规定的公民权利，并履行法律、法规规定的公民义务，任何组织和个人", ["不得歧视"]⟩
theorem rule_09e86461a432_6 (e : Evidence) :
    (review check_09e86461a432_6 e = .noneOccurred ↔
      check_09e86461a432_6.prohibitions ≠ [] ∧ e.scope check_09e86461a432_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09e86461a432_6.prohibitions, e.occurred s = .no) ∧
    (review check_09e86461a432_6 e = .prohibitedSeen ↔
      check_09e86461a432_6.prohibitions ≠ [] ∧ e.scope check_09e86461a432_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09e86461a432_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_09e86461a432_6 e
example : tests check_09e86461a432_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十条（节选）　华侨、华侨投资企业和华侨团体的知识产权受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_09e86461a432_20 : Rule :=
  ⟨"华侨、华侨投资企业和华侨团体的知识产权受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_09e86461a432_20 (e : Evidence) :
    (review check_09e86461a432_20 e = .noneOccurred ↔
      check_09e86461a432_20.prohibitions ≠ [] ∧ e.scope check_09e86461a432_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09e86461a432_20.prohibitions, e.occurred s = .no) ∧
    (review check_09e86461a432_20 e = .prohibitedSeen ↔
      check_09e86461a432_20.prohibitions ≠ [] ∧ e.scope check_09e86461a432_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09e86461a432_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_09e86461a432_20 e
example : tests check_09e86461a432_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十六条（节选）　自治条例和单行条例依照当地民族的特点对法律和行政法规的规定作出的变通规定，不得违背法律或者行政法规的基本原则，不得对宪法和民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定作出变通规定。
并列禁止记录核对
-/
def check_a9ef6a47ad76_76 : Rule :=
  ⟨"自治条例和单行条例依照当地民族的特点对法律和行政法规的规定作出的变通规定，", ["不得违背法律或者行政法规的基本原则", "不得对宪法和民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定作出变通规定"]⟩
theorem rule_a9ef6a47ad76_76 (e : Evidence) :
    (review check_a9ef6a47ad76_76 e = .noneOccurred ↔
      check_a9ef6a47ad76_76.prohibitions ≠ [] ∧ e.scope check_a9ef6a47ad76_76.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9ef6a47ad76_76.prohibitions, e.occurred s = .no) ∧
    (review check_a9ef6a47ad76_76 e = .prohibitedSeen ↔
      check_a9ef6a47ad76_76.prohibitions ≠ [] ∧ e.scope check_a9ef6a47ad76_76.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9ef6a47ad76_76.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9ef6a47ad76_76 e
example : tests check_a9ef6a47ad76_76 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十六条（节选）　人民调解工作室、人民调解小组开展人民调解工作，统一使用所属人民调解委员会印章或者分印章，不得制作、使用人民调解工作室、人民调解小组印章。
单项禁止记录核对
-/
def check_7bba3c8420ee_16 : Rule :=
  ⟨"人民调解工作室、人民调解小组开展人民调解工作，统一使用所属人民调解委员会印章或者分印章，", ["不得制作、使用人民调解工作室、人民调解小组印章"]⟩
theorem rule_7bba3c8420ee_16 (e : Evidence) :
    (review check_7bba3c8420ee_16 e = .noneOccurred ↔
      check_7bba3c8420ee_16.prohibitions ≠ [] ∧ e.scope check_7bba3c8420ee_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7bba3c8420ee_16.prohibitions, e.occurred s = .no) ∧
    (review check_7bba3c8420ee_16 e = .prohibitedSeen ↔
      check_7bba3c8420ee_16.prohibitions ≠ [] ∧ e.scope check_7bba3c8420ee_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7bba3c8420ee_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_7bba3c8420ee_16 e
example : tests check_7bba3c8420ee_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十一条（节选）　任何人不得因女方无劳动收入、劳动收入少或者其他理由，限制或者剥夺妇女依法享有的财产权利。
单项禁止记录核对
-/
def check_085a7ebd5578_41 : Rule :=
  ⟨"任何人", ["不得因女方无劳动收入、劳动收入少或者其他理由，限制或者剥夺妇女依法享有的财产权利"]⟩
theorem rule_085a7ebd5578_41 (e : Evidence) :
    (review check_085a7ebd5578_41 e = .noneOccurred ↔
      check_085a7ebd5578_41.prohibitions ≠ [] ∧ e.scope check_085a7ebd5578_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_085a7ebd5578_41.prohibitions, e.occurred s = .no) ∧
    (review check_085a7ebd5578_41 e = .prohibitedSeen ↔
      check_085a7ebd5578_41.prohibitions ≠ [] ∧ e.scope check_085a7ebd5578_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_085a7ebd5578_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_085a7ebd5578_41 e
example : tests check_085a7ebd5578_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十一条（节选）　律师向有关单位调取的信息资料只能用于案件辩护、代理等法律服务，不得用作其他用途。
单项禁止记录核对
-/
def check_3f7309f9e04f_21 : Rule :=
  ⟨"律师向有关单位调取的信息资料只能用于案件辩护、代理等法律服务，", ["不得用作其他用途"]⟩
theorem rule_3f7309f9e04f_21 (e : Evidence) :
    (review check_3f7309f9e04f_21 e = .noneOccurred ↔
      check_3f7309f9e04f_21.prohibitions ≠ [] ∧ e.scope check_3f7309f9e04f_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f7309f9e04f_21.prohibitions, e.occurred s = .no) ∧
    (review check_3f7309f9e04f_21 e = .prohibitedSeen ↔
      check_3f7309f9e04f_21.prohibitions ≠ [] ∧ e.scope check_3f7309f9e04f_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f7309f9e04f_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f7309f9e04f_21 e
example : tests check_3f7309f9e04f_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十九条（节选）　施工图设计文件未经审查或者经审查不合格的建设工程项目，有关行政主管部门不得颁发施工许可。
单项禁止记录核对
-/
def check_7dc95508f848_19 : Rule :=
  ⟨"施工图设计文件未经审查或者经审查不合格的建设工程项目，有关行政主管部门", ["不得颁发施工许可"]⟩
theorem rule_7dc95508f848_19 (e : Evidence) :
    (review check_7dc95508f848_19 e = .noneOccurred ↔
      check_7dc95508f848_19.prohibitions ≠ [] ∧ e.scope check_7dc95508f848_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7dc95508f848_19.prohibitions, e.occurred s = .no) ∧
    (review check_7dc95508f848_19 e = .prohibitedSeen ↔
      check_7dc95508f848_19.prohibitions ≠ [] ∧ e.scope check_7dc95508f848_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7dc95508f848_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_7dc95508f848_19 e
example : tests check_7dc95508f848_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十二条（节选）　寄件人拒绝提供身份信息或者提供身份信息不实的，快递经营企业不得收寄。
单项禁止记录核对
-/
def check_cddbaa8c4725_22 : Rule :=
  ⟨"寄件人拒绝提供身份信息或者提供身份信息不实的，快递经营企业", ["不得收寄"]⟩
theorem rule_cddbaa8c4725_22 (e : Evidence) :
    (review check_cddbaa8c4725_22 e = .noneOccurred ↔
      check_cddbaa8c4725_22.prohibitions ≠ [] ∧ e.scope check_cddbaa8c4725_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cddbaa8c4725_22.prohibitions, e.occurred s = .no) ∧
    (review check_cddbaa8c4725_22 e = .prohibitedSeen ↔
      check_cddbaa8c4725_22.prohibitions ≠ [] ∧ e.scope check_cddbaa8c4725_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cddbaa8c4725_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_cddbaa8c4725_22 e
example : tests check_cddbaa8c4725_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十三条（节选）　建有建筑物、构筑物及其附属设施的土地，不得单独以土地使用权进行转让。
单项禁止记录核对
-/
def check_b412aa7e86aa_13 : Rule :=
  ⟨"建有建筑物、构筑物及其附属设施的土地，", ["不得单独以土地使用权进行转让"]⟩
theorem rule_b412aa7e86aa_13 (e : Evidence) :
    (review check_b412aa7e86aa_13 e = .noneOccurred ↔
      check_b412aa7e86aa_13.prohibitions ≠ [] ∧ e.scope check_b412aa7e86aa_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b412aa7e86aa_13.prohibitions, e.occurred s = .no) ∧
    (review check_b412aa7e86aa_13 e = .prohibitedSeen ↔
      check_b412aa7e86aa_13.prohibitions ≠ [] ∧ e.scope check_b412aa7e86aa_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b412aa7e86aa_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_b412aa7e86aa_13 e
example : tests check_b412aa7e86aa_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十五条（节选）　保护区禁止建设与防洪、河势控制、水资源综合利用及改善生态无关的项目。
单项禁止记录核对
-/
def check_0a4d2fb00dff_15 : Rule :=
  ⟨"保护区", ["禁止建设与防洪、河势控制、水资源综合利用及改善生态无关的项目"]⟩
theorem rule_0a4d2fb00dff_15 (e : Evidence) :
    (review check_0a4d2fb00dff_15 e = .noneOccurred ↔
      check_0a4d2fb00dff_15.prohibitions ≠ [] ∧ e.scope check_0a4d2fb00dff_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0a4d2fb00dff_15.prohibitions, e.occurred s = .no) ∧
    (review check_0a4d2fb00dff_15 e = .prohibitedSeen ↔
      check_0a4d2fb00dff_15.prohibitions ≠ [] ∧ e.scope check_0a4d2fb00dff_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0a4d2fb00dff_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_0a4d2fb00dff_15 e
example : tests check_0a4d2fb00dff_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第十四条（节选）　对依法由企业自主决策的各类事项，任何组织或者个人不得干预。
单项禁止记录核对
-/
def check_ddb64f830ec8_14 : Rule :=
  ⟨"对依法由企业自主决策的各类事项，任何组织或者个人", ["不得干预"]⟩
theorem rule_ddb64f830ec8_14 (e : Evidence) :
    (review check_ddb64f830ec8_14 e = .noneOccurred ↔
      check_ddb64f830ec8_14.prohibitions ≠ [] ∧ e.scope check_ddb64f830ec8_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ddb64f830ec8_14.prohibitions, e.occurred s = .no) ∧
    (review check_ddb64f830ec8_14 e = .prohibitedSeen ↔
      check_ddb64f830ec8_14.prohibitions ≠ [] ∧ e.scope check_ddb64f830ec8_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ddb64f830ec8_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_ddb64f830ec8_14 e
example : tests check_ddb64f830ec8_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第二十五条（节选）　自愿披露的信息不得与依法披露的信息相冲突，不得误导投资者、客户、供应商、消费者等。
并列禁止记录核对
-/
def check_ddb64f830ec8_25 : Rule :=
  ⟨"自愿披露的信息", ["不得与依法披露的信息相冲突", "不得误导投资者、客户、供应商、消费者等"]⟩
theorem rule_ddb64f830ec8_25 (e : Evidence) :
    (review check_ddb64f830ec8_25 e = .noneOccurred ↔
      check_ddb64f830ec8_25.prohibitions ≠ [] ∧ e.scope check_ddb64f830ec8_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ddb64f830ec8_25.prohibitions, e.occurred s = .no) ∧
    (review check_ddb64f830ec8_25 e = .prohibitedSeen ↔
      check_ddb64f830ec8_25.prohibitions ≠ [] ∧ e.scope check_ddb64f830ec8_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ddb64f830ec8_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_ddb64f830ec8_25 e
example : tests check_ddb64f830ec8_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十条（节选）　社会保险基金监督工作所需经费由同级财政予以保障，不得在社会保险基金中列支。
单项禁止记录核对
-/
def check_1f31acfacfe0_10 : Rule :=
  ⟨"社会保险基金监督工作所需经费由同级财政予以保障，", ["不得在社会保险基金中列支"]⟩
theorem rule_1f31acfacfe0_10 (e : Evidence) :
    (review check_1f31acfacfe0_10 e = .noneOccurred ↔
      check_1f31acfacfe0_10.prohibitions ≠ [] ∧ e.scope check_1f31acfacfe0_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1f31acfacfe0_10.prohibitions, e.occurred s = .no) ∧
    (review check_1f31acfacfe0_10 e = .prohibitedSeen ↔
      check_1f31acfacfe0_10.prohibitions ≠ [] ∧ e.scope check_1f31acfacfe0_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1f31acfacfe0_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_1f31acfacfe0_10 e
example : tests check_1f31acfacfe0_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十二条（节选）　向信用主体提供服务，不得采集与服务无关的其他信息，不得将提供服务与社会信用信息采集捆绑，不得强迫或者变相强迫信用主体接受。
并列禁止记录核对
-/
def check_f33edbcd2fa9_42 : Rule :=
  ⟨"向信用主体提供服务，", ["不得采集与服务无关的其他信息", "不得将提供服务与社会信用信息采集捆绑", "不得强迫或者变相强迫信用主体接受"]⟩
theorem rule_f33edbcd2fa9_42 (e : Evidence) :
    (review check_f33edbcd2fa9_42 e = .noneOccurred ↔
      check_f33edbcd2fa9_42.prohibitions ≠ [] ∧ e.scope check_f33edbcd2fa9_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f33edbcd2fa9_42.prohibitions, e.occurred s = .no) ∧
    (review check_f33edbcd2fa9_42 e = .prohibitedSeen ↔
      check_f33edbcd2fa9_42.prohibitions ≠ [] ∧ e.scope check_f33edbcd2fa9_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f33edbcd2fa9_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_f33edbcd2fa9_42 e
example : tests check_f33edbcd2fa9_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十二条（节选）　董事、执行董事、监事、经理不得自营或者为他人经营与其所任职企业同类的营业或者从事损害本企业利益的活动。
单项禁止记录核对
-/
def check_6cddcc966663_32 : Rule :=
  ⟨"董事、执行董事、监事、经理", ["不得自营或者为他人经营与其所任职企业同类的营业或者从事损害本企业利益的活动"]⟩
theorem rule_6cddcc966663_32 (e : Evidence) :
    (review check_6cddcc966663_32 e = .noneOccurred ↔
      check_6cddcc966663_32.prohibitions ≠ [] ∧ e.scope check_6cddcc966663_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6cddcc966663_32.prohibitions, e.occurred s = .no) ∧
    (review check_6cddcc966663_32 e = .prohibitedSeen ↔
      check_6cddcc966663_32.prohibitions ≠ [] ∧ e.scope check_6cddcc966663_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6cddcc966663_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_6cddcc966663_32 e
example : tests check_6cddcc966663_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十一条（节选）　航道部门为保证航道畅通，从事勘测、整治、疏浚、清障、炸礁、修建航道设施、设置助航标志等，任何单位和个人不得无理阻挠、干涉。
单项禁止记录核对
-/
def check_07285a1726b2_11 : Rule :=
  ⟨"航道部门为保证航道畅通，从事勘测、整治、疏浚、清障、炸礁、修建航道设施、设置助航标志等，任何单位和个人", ["不得无理阻挠、干涉"]⟩
theorem rule_07285a1726b2_11 (e : Evidence) :
    (review check_07285a1726b2_11 e = .noneOccurred ↔
      check_07285a1726b2_11.prohibitions ≠ [] ∧ e.scope check_07285a1726b2_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_07285a1726b2_11.prohibitions, e.occurred s = .no) ∧
    (review check_07285a1726b2_11 e = .prohibitedSeen ↔
      check_07285a1726b2_11.prohibitions ≠ [] ∧ e.scope check_07285a1726b2_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_07285a1726b2_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_07285a1726b2_11 e
example : tests check_07285a1726b2_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第六条（节选）　任何组织或者个人，不得利用计算机信息系统从事危害国家安全、社会秩序、公共利益以及公民、法人和其他组织的合法权益的活动，不得危害计算机信息系统的安全。
并列禁止记录核对
-/
def check_ff0f08617738_6 : Rule :=
  ⟨"任何组织或者个人，", ["不得利用计算机信息系统从事危害国家安全、社会秩序、公共利益以及公民、法人和其他组织的合法权益的活动", "不得危害计算机信息系统的安全"]⟩
theorem rule_ff0f08617738_6 (e : Evidence) :
    (review check_ff0f08617738_6 e = .noneOccurred ↔
      check_ff0f08617738_6.prohibitions ≠ [] ∧ e.scope check_ff0f08617738_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff0f08617738_6.prohibitions, e.occurred s = .no) ∧
    (review check_ff0f08617738_6 e = .prohibitedSeen ↔
      check_ff0f08617738_6.prohibitions ≠ [] ∧ e.scope check_ff0f08617738_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff0f08617738_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_ff0f08617738_6 e
example : tests check_ff0f08617738_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第五条（节选）　经人民代表大会批准的预算，非经法定程序，不得调整。
单项禁止记录核对
-/
def check_591612901918_5 : Rule :=
  ⟨"经人民代表大会批准的预算，非经法定程序，", ["不得调整"]⟩
theorem rule_591612901918_5 (e : Evidence) :
    (review check_591612901918_5 e = .noneOccurred ↔
      check_591612901918_5.prohibitions ≠ [] ∧ e.scope check_591612901918_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_591612901918_5.prohibitions, e.occurred s = .no) ∧
    (review check_591612901918_5 e = .prohibitedSeen ↔
      check_591612901918_5.prohibitions ≠ [] ∧ e.scope check_591612901918_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_591612901918_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_591612901918_5 e
example : tests check_591612901918_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
