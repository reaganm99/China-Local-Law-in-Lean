import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十五条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；质询案以书面答复的，应当由受质询机关的负责人签署，由主席团印发会议或者印发提出质询案的代表。
两处明示条件及对应事项核对
-/
def check_d4a1151fe19d_25 : Rule :=
  ⟨"质询案以口头答复的", "应当由受质询机关的负责人到会答复", "质询案以书面答复的", "应当由受质询机关的负责人签署，由主席团印发会议或者印发提出质询案的代表", .independent⟩
theorem rule_d4a1151fe19d_25 (e : Evidence) :
    ((review check_d4a1151fe19d_25 e).1 = .refer check_d4a1151fe19d_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4a1151fe19d_25.first = .yes) ∧
    ((review check_d4a1151fe19d_25 e).2 = .refer check_d4a1151fe19d_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4a1151fe19d_25.second = .yes ∧ additional check_d4a1151fe19d_25 e = .yes) :=
  review_iff check_d4a1151fe19d_25 e
set_option maxRecDepth 4096 in
example : tests check_d4a1151fe19d_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十条（节选）　因实施乡村规划给单位或者个人合法权益造成损失的，应当按照有关规定给予公平合理补偿；村民宅基地被占用的，应当采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平合理补偿。
两处明示条件及对应事项核对
-/
def check_0506156c8070_40 : Rule :=
  ⟨"因实施乡村规划给单位或者个人合法权益造成损失的", "应当按照有关规定给予公平合理补偿", "村民宅基地被占用的", "应当采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平合理补偿", .independent⟩
theorem rule_0506156c8070_40 (e : Evidence) :
    ((review check_0506156c8070_40 e).1 = .refer check_0506156c8070_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0506156c8070_40.first = .yes) ∧
    ((review check_0506156c8070_40 e).2 = .refer check_0506156c8070_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0506156c8070_40.second = .yes ∧ additional check_0506156c8070_40 e = .yes) :=
  review_iff check_0506156c8070_40 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_40 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十八条（节选）　违反本条例第二十一条第一款规定，在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；逾期不改的，可以拆除。
后续条件和初始情形分开核对
-/
def check_0506156c8070_58 : Rule :=
  ⟨"违反本条例第二十一条第一款规定，在乡、村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡（镇）人民政府责令停止建设、限期改正", "逾期不改的", "可以拆除", .later⟩
theorem rule_0506156c8070_58 (e : Evidence) :
    ((review check_0506156c8070_58 e).1 = .refer check_0506156c8070_58.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0506156c8070_58.first = .yes) ∧
    ((review check_0506156c8070_58 e).2 = .refer check_0506156c8070_58.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0506156c8070_58.second = .yes ∧ additional check_0506156c8070_58 e = .yes) :=
  review_iff check_0506156c8070_58 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_58 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十六条（节选）　申请人通过告知承诺制方式申请办理人力资源服务许可的，应当如实签署告知承诺书，并对承诺的真实性、合法性负责；申请人书面承诺符合告知承诺制要求并按照规定提交材料的，人力资源社会保障行政部门应当当场作出行政许可决定。
两处明示条件及对应事项核对
-/
def check_9384ca51bc0b_26 : Rule :=
  ⟨"申请人通过告知承诺制方式申请办理人力资源服务许可的", "应当如实签署告知承诺书，并对承诺的真实性、合法性负责", "申请人书面承诺符合告知承诺制要求并按照规定提交材料的", "人力资源社会保障行政部门应当当场作出行政许可决定", .independent⟩
theorem rule_9384ca51bc0b_26 (e : Evidence) :
    ((review check_9384ca51bc0b_26 e).1 = .refer check_9384ca51bc0b_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9384ca51bc0b_26.first = .yes) ∧
    ((review check_9384ca51bc0b_26 e).2 = .refer check_9384ca51bc0b_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9384ca51bc0b_26.second = .yes ∧ additional check_9384ca51bc0b_26 e = .yes) :=
  review_iff check_9384ca51bc0b_26 e
set_option maxRecDepth 4096 in
example : tests check_9384ca51bc0b_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十六条（节选）　企业确因工作需要变更职工方协商代表工作岗位的，应当事先征求企业工会或者上级工会的意见；涉及变更劳动合同约定内容的，企业应当与本人协商一致。
两处明示条件及对应事项核对
-/
def check_666f3d3ea3ae_16 : Rule :=
  ⟨"企业确因工作需要变更职工方协商代表工作岗位的", "应当事先征求企业工会或者上级工会的意见", "涉及变更劳动合同约定内容的", "企业应当与本人协商一致", .independent⟩
theorem rule_666f3d3ea3ae_16 (e : Evidence) :
    ((review check_666f3d3ea3ae_16 e).1 = .refer check_666f3d3ea3ae_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_16.first = .yes) ∧
    ((review check_666f3d3ea3ae_16 e).2 = .refer check_666f3d3ea3ae_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_16.second = .yes ∧ additional check_666f3d3ea3ae_16 e = .yes) :=
  review_iff check_666f3d3ea3ae_16 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十八条（节选）　因履行工资集体合同发生争议，双方经协商解决不成的，可以依法向劳动人事争议仲裁机构申请仲裁；对仲裁裁决不服的，可以依法向人民法院提起诉讼。
两处明示条件及对应事项核对
-/
def check_666f3d3ea3ae_38 : Rule :=
  ⟨"因履行工资集体合同发生争议，双方经协商解决不成的", "可以依法向劳动人事争议仲裁机构申请仲裁", "对仲裁裁决不服的", "可以依法向人民法院提起诉讼", .independent⟩
theorem rule_666f3d3ea3ae_38 (e : Evidence) :
    ((review check_666f3d3ea3ae_38 e).1 = .refer check_666f3d3ea3ae_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_38.first = .yes) ∧
    ((review check_666f3d3ea3ae_38 e).2 = .refer check_666f3d3ea3ae_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_38.second = .yes ∧ additional check_666f3d3ea3ae_38 e = .yes) :=
  review_iff check_666f3d3ea3ae_38 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十四条（节选）　已建立行业、区域职工代表大会的，行业性、区域性工资集体合同草案应当提交职工代表大会审议通过；尚未建立行业、区域职工代表大会的，行业性、区域性工资集体合同草案应当征求本行业、本区域职工的意见。
两处明示条件及对应事项核对
-/
def check_666f3d3ea3ae_44 : Rule :=
  ⟨"已建立行业、区域职工代表大会的", "行业性、区域性工资集体合同草案应当提交职工代表大会审议通过", "尚未建立行业、区域职工代表大会的", "行业性、区域性工资集体合同草案应当征求本行业、本区域职工的意见", .independent⟩
theorem rule_666f3d3ea3ae_44 (e : Evidence) :
    ((review check_666f3d3ea3ae_44 e).1 = .refer check_666f3d3ea3ae_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_44.first = .yes) ∧
    ((review check_666f3d3ea3ae_44 e).2 = .refer check_666f3d3ea3ae_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_44.second = .yes ∧ additional check_666f3d3ea3ae_44 e = .yes) :=
  review_iff check_666f3d3ea3ae_44 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十一条（节选）　职工方协商代表在协商和签订工资集体合同过程中违反本条例规定的，由企业工会或者上级工会责令改正；拒不改正的，提请职工代表大会或者职工大会撤销其协商代表资格。
后续条件和初始情形分开核对
-/
def check_666f3d3ea3ae_51 : Rule :=
  ⟨"职工方协商代表在协商和签订工资集体合同过程中违反本条例规定的", "由企业工会或者上级工会责令改正", "拒不改正的", "提请职工代表大会或者职工大会撤销其协商代表资格", .later⟩
theorem rule_666f3d3ea3ae_51 (e : Evidence) :
    ((review check_666f3d3ea3ae_51 e).1 = .refer check_666f3d3ea3ae_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_51.first = .yes) ∧
    ((review check_666f3d3ea3ae_51 e).2 = .refer check_666f3d3ea3ae_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_666f3d3ea3ae_51.second = .yes ∧ additional check_666f3d3ea3ae_51 e = .yes) :=
  review_iff check_666f3d3ea3ae_51 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_51 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十一条（节选）　经营者违反本条例第十四条第一款规定，未做好体育设施、器材的维修保养工作，可能危及消费者安全的，由体育行政部门责令改正；拒不改正的，由市场监督管理部门责令停业。
后续条件和初始情形分开核对
-/
def check_97341722720b_21 : Rule :=
  ⟨"经营者违反本条例第十四条第一款规定，未做好体育设施、器材的维修保养工作，可能危及消费者安全的", "由体育行政部门责令改正", "拒不改正的", "由市场监督管理部门责令停业", .later⟩
theorem rule_97341722720b_21 (e : Evidence) :
    ((review check_97341722720b_21 e).1 = .refer check_97341722720b_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_97341722720b_21.first = .yes) ∧
    ((review check_97341722720b_21 e).2 = .refer check_97341722720b_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_97341722720b_21.second = .yes ∧ additional check_97341722720b_21 e = .yes) :=
  review_iff check_97341722720b_21 e
set_option maxRecDepth 4096 in
example : tests check_97341722720b_21 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十一条（节选）　转包、转让给农村集体经济组织成员的，承包方应当将转包、转让合同报发包方备案；转包、转让给农村集体经济组织以外的单位或者个人的，承包方应当经发包方书面同意，始得与第三者签订转包、转让合同。
两处明示条件及对应事项核对
-/
def check_3b4bc875ad85_21 : Rule :=
  ⟨"转包、转让给农村集体经济组织成员的", "承包方应当将转包、转让合同报发包方备案", "转包、转让给农村集体经济组织以外的单位或者个人的", "承包方应当经发包方书面同意，始得与第三者签订转包、转让合同", .independent⟩
theorem rule_3b4bc875ad85_21 (e : Evidence) :
    ((review check_3b4bc875ad85_21 e).1 = .refer check_3b4bc875ad85_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3b4bc875ad85_21.first = .yes) ∧
    ((review check_3b4bc875ad85_21 e).2 = .refer check_3b4bc875ad85_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3b4bc875ad85_21.second = .yes ∧ additional check_3b4bc875ad85_21 e = .yes) :=
  review_iff check_3b4bc875ad85_21 e
set_option maxRecDepth 4096 in
example : tests check_3b4bc875ad85_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十九条（节选）　异议成立的，将案件移送至有管辖权的仲裁委员会并书面通知当事人；异议不成立的，应当书面决定驳回。
两处明示条件及对应事项核对
-/
def check_ee0877faad2f_39 : Rule :=
  ⟨"异议成立的", "将案件移送至有管辖权的仲裁委员会并书面通知当事人", "异议不成立的", "应当书面决定驳回", .independent⟩
theorem rule_ee0877faad2f_39 (e : Evidence) :
    ((review check_ee0877faad2f_39 e).1 = .refer check_ee0877faad2f_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee0877faad2f_39.first = .yes) ∧
    ((review check_ee0877faad2f_39 e).2 = .refer check_ee0877faad2f_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee0877faad2f_39.second = .yes ∧ additional check_ee0877faad2f_39 e = .yes) :=
  review_iff check_ee0877faad2f_39 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十六条（节选）　仲裁委员会收到仲裁申请之日起五个工作日内，认为符合受理条件的，应当受理，并通知申请人；认为不符合受理条件的，应当书面通知申请人不予受理，并说明理由。
两处明示条件及对应事项核对
-/
def check_ee0877faad2f_46 : Rule :=
  ⟨"仲裁委员会收到仲裁申请之日起五个工作日内，认为符合受理条件的", "应当受理，并通知申请人", "认为不符合受理条件的", "应当书面通知申请人不予受理，并说明理由", .independent⟩
theorem rule_ee0877faad2f_46 (e : Evidence) :
    ((review check_ee0877faad2f_46 e).1 = .refer check_ee0877faad2f_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee0877faad2f_46.first = .yes) ∧
    ((review check_ee0877faad2f_46 e).2 = .refer check_ee0877faad2f_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee0877faad2f_46.second = .yes ∧ additional check_ee0877faad2f_46 e = .yes) :=
  review_iff check_ee0877faad2f_46 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十九条（节选）　对符合移植条件的，县级以上人民政府应当自受理古树名木移植申请之日起二十个工作日内予以批准；对不符合移植条件的，应当书面告知申请人并说明理由。
两处明示条件及对应事项核对
-/
def check_84cb87b14cc1_29 : Rule :=
  ⟨"对符合移植条件的", "县级以上人民政府应当自受理古树名木移植申请之日起二十个工作日内予以批准", "对不符合移植条件的", "应当书面告知申请人并说明理由", .independent⟩
theorem rule_84cb87b14cc1_29 (e : Evidence) :
    ((review check_84cb87b14cc1_29 e).1 = .refer check_84cb87b14cc1_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_84cb87b14cc1_29.first = .yes) ∧
    ((review check_84cb87b14cc1_29 e).2 = .refer check_84cb87b14cc1_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_84cb87b14cc1_29.second = .yes ∧ additional check_84cb87b14cc1_29 e = .yes) :=
  review_iff check_84cb87b14cc1_29 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十四条（节选）　农用地土壤污染责任人不明确或者存在争议的，由县级以上人民政府农业农村、林业主管部门会同生态环境、自然资源等主管部门认定；跨行政区域的，由其共同上一级人民政府农业农村、林业主管部门会同生态环境、自然资源主管部门认定。
两处明示条件及对应事项核对
-/
def check_47c7ed41ecfb_34 : Rule :=
  ⟨"农用地土壤污染责任人不明确或者存在争议的", "由县级以上人民政府农业农村、林业主管部门会同生态环境、自然资源等主管部门认定", "跨行政区域的", "由其共同上一级人民政府农业农村、林业主管部门会同生态环境、自然资源主管部门认定", .independent⟩
theorem rule_47c7ed41ecfb_34 (e : Evidence) :
    ((review check_47c7ed41ecfb_34 e).1 = .refer check_47c7ed41ecfb_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_47c7ed41ecfb_34.first = .yes) ∧
    ((review check_47c7ed41ecfb_34 e).2 = .refer check_47c7ed41ecfb_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_47c7ed41ecfb_34.second = .yes ∧ additional check_47c7ed41ecfb_34 e = .yes) :=
  review_iff check_47c7ed41ecfb_34 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十五条（节选）　城市管理综合执法部门和有关行政主管部门违反本条例规定，未履行协作和配合职责的，由本级人民政府或者有关机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_168518b7c9d2_45 : Rule :=
  ⟨"城市管理综合执法部门和有关行政主管部门违反本条例规定，未履行协作和配合职责的", "由本级人民政府或者有关机关责令改正，通报批评", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_168518b7c9d2_45 (e : Evidence) :
    ((review check_168518b7c9d2_45 e).1 = .refer check_168518b7c9d2_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_168518b7c9d2_45.first = .yes) ∧
    ((review check_168518b7c9d2_45 e).2 = .refer check_168518b7c9d2_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_168518b7c9d2_45.second = .yes ∧ additional check_168518b7c9d2_45 e = .yes) :=
  review_iff check_168518b7c9d2_45 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_45 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第六条（节选）　县级以上人民代表大会代表因健康等特殊原因不能出席本级人民代表大会会议的，会前应当书面向本级人民代表大会常务委员会请假；乡、民族乡、镇人民代表大会代表因健康等特殊原因不能出席本级人民代表大会会议的，会前应当书面向乡、民族乡、镇人民代表大会主席团请假。
两处明示条件及对应事项核对
-/
def check_ffa403c61c12_6 : Rule :=
  ⟨"县级以上人民代表大会代表因健康等特殊原因不能出席本级人民代表大会会议的", "会前应当书面向本级人民代表大会常务委员会请假", "乡、民族乡、镇人民代表大会代表因健康等特殊原因不能出席本级人民代表大会会议的", "会前应当书面向乡、民族乡、镇人民代表大会主席团请假", .independent⟩
theorem rule_ffa403c61c12_6 (e : Evidence) :
    ((review check_ffa403c61c12_6 e).1 = .refer check_ffa403c61c12_6.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffa403c61c12_6.first = .yes) ∧
    ((review check_ffa403c61c12_6 e).2 = .refer check_ffa403c61c12_6.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffa403c61c12_6.second = .yes ∧ additional check_ffa403c61c12_6 e = .yes) :=
  review_iff check_ffa403c61c12_6 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_6 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十条（节选）　提出质询案的代表半数以上对受质询机关的答复不满意，要求受质询机关再作答复的，受质询机关应当再次答复；情况特别复杂，会议期间答复不了的，经主席团决定，受质询机关应当在闭会后三个月内书面向有关代表作出答复。
两处明示条件及对应事项核对
-/
def check_ffa403c61c12_10 : Rule :=
  ⟨"提出质询案的代表半数以上对受质询机关的答复不满意，要求受质询机关再作答复的", "受质询机关应当再次答复", "情况特别复杂，会议期间答复不了的", "经主席团决定，受质询机关应当在闭会后三个月内书面向有关代表作出答复", .independent⟩
theorem rule_ffa403c61c12_10 (e : Evidence) :
    ((review check_ffa403c61c12_10 e).1 = .refer check_ffa403c61c12_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffa403c61c12_10.first = .yes) ∧
    ((review check_ffa403c61c12_10 e).2 = .refer check_ffa403c61c12_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffa403c61c12_10.second = .yes ∧ additional check_ffa403c61c12_10 e = .yes) :=
  review_iff check_ffa403c61c12_10 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三条（节选）　规划建设铁路、管线等各类设施，跨越、穿越或者在公路建筑控制区内并行于已立项建设或者在建的高速公路、国道、省道的，应当征得自治区人民政府交通运输主管部门的同意；跨越、穿越或者在公路建筑控制区内并行于县道、乡道的，应当征得设区的市人民政府交通运输主管部门同意。
两处明示条件及对应事项核对
-/
def check_88f858509487_3 : Rule :=
  ⟨"规划建设铁路、管线等各类设施，跨越、穿越或者在公路建筑控制区内并行于已立项建设或者在建的高速公路、国道、省道的", "应当征得自治区人民政府交通运输主管部门的同意", "跨越、穿越或者在公路建筑控制区内并行于县道、乡道的", "应当征得设区的市人民政府交通运输主管部门同意", .independent⟩
theorem rule_88f858509487_3 (e : Evidence) :
    ((review check_88f858509487_3 e).1 = .refer check_88f858509487_3.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_88f858509487_3.first = .yes) ∧
    ((review check_88f858509487_3 e).2 = .refer check_88f858509487_3.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_88f858509487_3.second = .yes ∧ additional check_88f858509487_3 e = .yes) :=
  review_iff check_88f858509487_3 e
set_option maxRecDepth 4096 in
example : tests check_88f858509487_3 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十九条（节选）　违反本办法有关规定，不按照国家颁布的规范和标准使用规范汉字的，由其所在单位或者相关主管部门给予批评教育，责令限期改正；拒不改正的，由管理语言文字工作的部门向社会公示。
后续条件和初始情形分开核对
-/
def check_598f5d1b749b_19 : Rule :=
  ⟨"违反本办法有关规定，不按照国家颁布的规范和标准使用规范汉字的", "由其所在单位或者相关主管部门给予批评教育，责令限期改正", "拒不改正的", "由管理语言文字工作的部门向社会公示", .later⟩
theorem rule_598f5d1b749b_19 (e : Evidence) :
    ((review check_598f5d1b749b_19 e).1 = .refer check_598f5d1b749b_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_598f5d1b749b_19.first = .yes) ∧
    ((review check_598f5d1b749b_19 e).2 = .refer check_598f5d1b749b_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_598f5d1b749b_19.second = .yes ∧ additional check_598f5d1b749b_19 e = .yes) :=
  review_iff check_598f5d1b749b_19 e
set_option maxRecDepth 4096 in
example : tests check_598f5d1b749b_19 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十五条（节选）　城乡规划主管部门或者自治区人民政府确定的镇人民政府对建设单位或者个人提交的修建性详细规划或者建设工程设计方案的总平面图进行审定，对符合控制性详细规划、规划条件和国家、自治区有关规范、标准要求的，予以审定；对不符合要求的，不予审定，并书面说明理由。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_15 : Rule :=
  ⟨"城乡规划主管部门或者自治区人民政府确定的镇人民政府对建设单位或者个人提交的修建性详细规划或者建设工程设计方案的总平面图进行审定，对符合控制性详细规划、规划条件和国家、自治区有关规范、标准要求的", "予以审定", "对不符合要求的", "不予审定，并书面说明理由", .independent⟩
theorem rule_eb01f3285929_15 (e : Evidence) :
    ((review check_eb01f3285929_15 e).1 = .refer check_eb01f3285929_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_15.first = .yes) ∧
    ((review check_eb01f3285929_15 e).2 = .refer check_eb01f3285929_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_15.second = .yes ∧ additional check_eb01f3285929_15 e = .yes) :=
  review_iff check_eb01f3285929_15 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十四条（节选）　城乡规划主管部门受理申请后，按照城乡规划要求进行审查，对项目选址符合城乡规划要求的，核发建设项目选址意见书；对不符合要求的，不予核发，并书面说明理由。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_24 : Rule :=
  ⟨"城乡规划主管部门受理申请后，按照城乡规划要求进行审查，对项目选址符合城乡规划要求的", "核发建设项目选址意见书", "对不符合要求的", "不予核发，并书面说明理由", .independent⟩
theorem rule_eb01f3285929_24 (e : Evidence) :
    ((review check_eb01f3285929_24 e).1 = .refer check_eb01f3285929_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_24.first = .yes) ∧
    ((review check_eb01f3285929_24 e).2 = .refer check_eb01f3285929_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_24.second = .yes ∧ additional check_eb01f3285929_24 e = .yes) :=
  review_iff check_eb01f3285929_24 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十一条（节选）　对符合条件的，核发建设工程规划许可证；对不符合条件的，不予核发，并书面说明理由。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_31 : Rule :=
  ⟨"对符合条件的", "核发建设工程规划许可证", "对不符合条件的", "不予核发，并书面说明理由", .independent⟩
theorem rule_eb01f3285929_31 (e : Evidence) :
    ((review check_eb01f3285929_31 e).1 = .refer check_eb01f3285929_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_31.first = .yes) ∧
    ((review check_eb01f3285929_31 e).2 = .refer check_eb01f3285929_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_31.second = .yes ∧ additional check_eb01f3285929_31 e = .yes) :=
  review_iff check_eb01f3285929_31 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十七条（节选）　镇或者乡人民政府对提交的材料进行初审，对材料齐全的，提出初审意见；对材料不齐全的，告知其应当补正的有关材料。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_37 : Rule :=
  ⟨"镇或者乡人民政府对提交的材料进行初审，对材料齐全的", "提出初审意见", "对材料不齐全的", "告知其应当补正的有关材料", .independent⟩
theorem rule_eb01f3285929_37 (e : Evidence) :
    ((review check_eb01f3285929_37 e).1 = .refer check_eb01f3285929_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_37.first = .yes) ∧
    ((review check_eb01f3285929_37 e).2 = .refer check_eb01f3285929_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_37.second = .yes ∧ additional check_eb01f3285929_37 e = .yes) :=
  review_iff check_eb01f3285929_37 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十三条（节选）　城乡规划主管部门核查临时建设工程相关文件图纸后，对不影响近期建设规划实施，不影响城乡的交通、市容、安全，不干扰周边环境的，核发临时建设规划许可证；不符合条件的，不予核发，并书面说明理由。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_43 : Rule :=
  ⟨"城乡规划主管部门核查临时建设工程相关文件图纸后，对不影响近期建设规划实施，不影响城乡的交通、市容、安全，不干扰周边环境的", "核发临时建设规划许可证", "不符合条件的", "不予核发，并书面说明理由", .independent⟩
theorem rule_eb01f3285929_43 (e : Evidence) :
    ((review check_eb01f3285929_43 e).1 = .refer check_eb01f3285929_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_43.first = .yes) ∧
    ((review check_eb01f3285929_43 e).2 = .refer check_eb01f3285929_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_43.second = .yes ∧ additional check_eb01f3285929_43 e = .yes) :=
  review_iff check_eb01f3285929_43 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十六条（节选）　符合规划条件的，向建设单位或者个人出具建设工程规划核实证明；对不符合规划条件的，责令其限期纠正，重新予以核实。
两处明示条件及对应事项核对
-/
def check_eb01f3285929_46 : Rule :=
  ⟨"符合规划条件的", "向建设单位或者个人出具建设工程规划核实证明", "对不符合规划条件的", "责令其限期纠正，重新予以核实", .independent⟩
theorem rule_eb01f3285929_46 (e : Evidence) :
    ((review check_eb01f3285929_46 e).1 = .refer check_eb01f3285929_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_46.first = .yes) ∧
    ((review check_eb01f3285929_46 e).2 = .refer check_eb01f3285929_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb01f3285929_46.second = .yes ∧ additional check_eb01f3285929_46 e = .yes) :=
  review_iff check_eb01f3285929_46 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第五条（节选）　工会会员变动工作单位的，会籍转入新的工作单位工会；新的工作单位未建立工会的，会籍按照有关规定管理。
两处明示条件及对应事项核对
-/
def check_2b85398524fc_5 : Rule :=
  ⟨"工会会员变动工作单位的", "会籍转入新的工作单位工会", "新的工作单位未建立工会的", "会籍按照有关规定管理", .independent⟩
theorem rule_2b85398524fc_5 (e : Evidence) :
    ((review check_2b85398524fc_5 e).1 = .refer check_2b85398524fc_5.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b85398524fc_5.first = .yes) ∧
    ((review check_2b85398524fc_5 e).2 = .refer check_2b85398524fc_5.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b85398524fc_5.second = .yes ∧ additional check_2b85398524fc_5 e = .yes) :=
  review_iff check_2b85398524fc_5 e
set_option maxRecDepth 4096 in
example : tests check_2b85398524fc_5 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十条（节选）　对违反劳动保障法律、法规的，工会应当提出改正意见；拒不改正的，工会应当提请政府有关行政主管部门依法处理。
后续条件和初始情形分开核对
-/
def check_2b85398524fc_10 : Rule :=
  ⟨"对违反劳动保障法律、法规的", "工会应当提出改正意见", "拒不改正的", "工会应当提请政府有关行政主管部门依法处理", .later⟩
theorem rule_2b85398524fc_10 (e : Evidence) :
    ((review check_2b85398524fc_10 e).1 = .refer check_2b85398524fc_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b85398524fc_10.first = .yes) ∧
    ((review check_2b85398524fc_10 e).2 = .refer check_2b85398524fc_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b85398524fc_10.second = .yes ∧ additional check_2b85398524fc_10 e = .yes) :=
  review_iff check_2b85398524fc_10 e
set_option maxRecDepth 4096 in
example : tests check_2b85398524fc_10 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第七条（节选）　对权属有争议的，当事人应当主动协商，互谅互让达成协议；对协商不成的，由县级以上人民政府依法调处。
两处明示条件及对应事项核对
-/
def check_fc59ea3c9b87_7 : Rule :=
  ⟨"对权属有争议的", "当事人应当主动协商，互谅互让达成协议", "对协商不成的", "由县级以上人民政府依法调处", .independent⟩
theorem rule_fc59ea3c9b87_7 (e : Evidence) :
    ((review check_fc59ea3c9b87_7 e).1 = .refer check_fc59ea3c9b87_7.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_7.first = .yes) ∧
    ((review check_fc59ea3c9b87_7 e).2 = .refer check_fc59ea3c9b87_7.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_7.second = .yes ∧ additional check_fc59ea3c9b87_7 e = .yes) :=
  review_iff check_fc59ea3c9b87_7 e
set_option maxRecDepth 4096 in
example : tests check_fc59ea3c9b87_7 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第八条（节选）　依法征用安置归侨的农、林场土地的，应当按照国家和自治区有关规定给予补偿；依法征用安置归侨的农、林场生产用地的，应当对职工进行妥善安置。
两处明示条件及对应事项核对
-/
def check_fc59ea3c9b87_8 : Rule :=
  ⟨"依法征用安置归侨的农、林场土地的", "应当按照国家和自治区有关规定给予补偿", "依法征用安置归侨的农、林场生产用地的", "应当对职工进行妥善安置", .independent⟩
theorem rule_fc59ea3c9b87_8 (e : Evidence) :
    ((review check_fc59ea3c9b87_8 e).1 = .refer check_fc59ea3c9b87_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_8.first = .yes) ∧
    ((review check_fc59ea3c9b87_8 e).2 = .refer check_fc59ea3c9b87_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_8.second = .yes ∧ additional check_fc59ea3c9b87_8 e = .yes) :=
  review_iff check_fc59ea3c9b87_8 e
set_option maxRecDepth 4096 in
example : tests check_fc59ea3c9b87_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十七条（节选）　违反本办法第九条规定，挪用、截留、抵扣、私分安置归侨的农、林场专项经费的，由其主管部门责令追回；拖欠安置归侨的农、林场专项经费的，由有关部门限时核拨。
两处明示条件及对应事项核对
-/
def check_fc59ea3c9b87_17 : Rule :=
  ⟨"违反本办法第九条规定，挪用、截留、抵扣、私分安置归侨的农、林场专项经费的", "由其主管部门责令追回", "拖欠安置归侨的农、林场专项经费的", "由有关部门限时核拨", .independent⟩
theorem rule_fc59ea3c9b87_17 (e : Evidence) :
    ((review check_fc59ea3c9b87_17 e).1 = .refer check_fc59ea3c9b87_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_17.first = .yes) ∧
    ((review check_fc59ea3c9b87_17 e).2 = .refer check_fc59ea3c9b87_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc59ea3c9b87_17.second = .yes ∧ additional check_fc59ea3c9b87_17 e = .yes) :=
  review_iff check_fc59ea3c9b87_17 e
set_option maxRecDepth 4096 in
example : tests check_fc59ea3c9b87_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十四条（节选）　学校、幼儿园、托儿所及其人员违反本办法规定，不依法履行保护未成年人合法权益的义务或者侵害未成年人合法权益的，由教育行政部门或其他有关主管部门责令改正；情节严重或者逾期不改的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_8874921c0d76_54 : Rule :=
  ⟨"学校、幼儿园、托儿所及其人员违反本办法规定，不依法履行保护未成年人合法权益的义务或者侵害未成年人合法权益的", "由教育行政部门或其他有关主管部门责令改正", "情节严重或者逾期不改的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_8874921c0d76_54 (e : Evidence) :
    ((review check_8874921c0d76_54 e).1 = .refer check_8874921c0d76_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8874921c0d76_54.first = .yes) ∧
    ((review check_8874921c0d76_54 e).2 = .refer check_8874921c0d76_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8874921c0d76_54.second = .yes ∧ additional check_8874921c0d76_54 e = .yes) :=
  review_iff check_8874921c0d76_54 e
set_option maxRecDepth 4096 in
example : tests check_8874921c0d76_54 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十八条（节选）　未按照本办法规定完成采伐迹地、火烧迹地更新造林的，责令限期完成更新造林；逾期不更新造林的，由林业主管部门组织造林，所需费用由违法责任人承担。
后续条件和初始情形分开核对
-/
def check_62b6d113b4d1_38 : Rule :=
  ⟨"未按照本办法规定完成采伐迹地、火烧迹地更新造林的", "责令限期完成更新造林", "逾期不更新造林的", "由林业主管部门组织造林，所需费用由违法责任人承担", .later⟩
theorem rule_62b6d113b4d1_38 (e : Evidence) :
    ((review check_62b6d113b4d1_38 e).1 = .refer check_62b6d113b4d1_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_62b6d113b4d1_38.first = .yes) ∧
    ((review check_62b6d113b4d1_38 e).2 = .refer check_62b6d113b4d1_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_62b6d113b4d1_38.second = .yes ∧ additional check_62b6d113b4d1_38 e = .yes) :=
  review_iff check_62b6d113b4d1_38 e
set_option maxRecDepth 4096 in
example : tests check_62b6d113b4d1_38 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十四条（节选）　残疾人参加人民政府及其部门组织的体育比赛、特殊艺术演出的，所在单位应当给予支持和帮助，集训、比赛、演出期间，不得扣减其工资、奖金和其他福利待遇；无固定单位的，由组织单位给予补助。
两处明示条件及对应事项核对
-/
def check_aabcd80cb4c1_24 : Rule :=
  ⟨"残疾人参加人民政府及其部门组织的体育比赛、特殊艺术演出的", "所在单位应当给予支持和帮助，集训、比赛、演出期间，不得扣减其工资、奖金和其他福利待遇", "无固定单位的", "由组织单位给予补助", .independent⟩
theorem rule_aabcd80cb4c1_24 (e : Evidence) :
    ((review check_aabcd80cb4c1_24 e).1 = .refer check_aabcd80cb4c1_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabcd80cb4c1_24.first = .yes) ∧
    ((review check_aabcd80cb4c1_24 e).2 = .refer check_aabcd80cb4c1_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabcd80cb4c1_24.second = .yes ∧ additional check_aabcd80cb4c1_24 e = .yes) :=
  review_iff check_aabcd80cb4c1_24 e
set_option maxRecDepth 4096 in
example : tests check_aabcd80cb4c1_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第四十条（节选）　有关行政部门及其工作人员未依法履行本办法规定保障残疾人合法权益职责的，由监察机关或者所在单位责令改正；情节严重的，由监察机关或者所在单位依法对直接负责的主管人员和其他直接责任人员给予处分。
程度条件与前段情形分开核对
-/
def check_aabcd80cb4c1_40 : Rule :=
  ⟨"有关行政部门及其工作人员未依法履行本办法规定保障残疾人合法权益职责的", "由监察机关或者所在单位责令改正", "情节严重的", "由监察机关或者所在单位依法对直接负责的主管人员和其他直接责任人员给予处分", .degree⟩
theorem rule_aabcd80cb4c1_40 (e : Evidence) :
    ((review check_aabcd80cb4c1_40 e).1 = .refer check_aabcd80cb4c1_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabcd80cb4c1_40.first = .yes) ∧
    ((review check_aabcd80cb4c1_40 e).2 = .refer check_aabcd80cb4c1_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabcd80cb4c1_40.second = .yes ∧ additional check_aabcd80cb4c1_40 e = .yes) :=
  review_iff check_aabcd80cb4c1_40 e
set_option maxRecDepth 4096 in
example : tests check_aabcd80cb4c1_40 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十三条（节选）　老年人与子女或者其他亲属共同出资购买、建造房屋的，应当保障老年人享有的居住等相关权益；调换、拆迁、改建共有房屋的，应当优先照顾老年人的需求。
两处明示条件及对应事项核对
-/
def check_d3d3cafba063_13 : Rule :=
  ⟨"老年人与子女或者其他亲属共同出资购买、建造房屋的", "应当保障老年人享有的居住等相关权益", "调换、拆迁、改建共有房屋的", "应当优先照顾老年人的需求", .independent⟩
theorem rule_d3d3cafba063_13 (e : Evidence) :
    ((review check_d3d3cafba063_13 e).1 = .refer check_d3d3cafba063_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d3d3cafba063_13.first = .yes) ∧
    ((review check_d3d3cafba063_13 e).2 = .refer check_d3d3cafba063_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d3d3cafba063_13.second = .yes ∧ additional check_d3d3cafba063_13 e = .yes) :=
  review_iff check_d3d3cafba063_13 e
set_option maxRecDepth 4096 in
example : tests check_d3d3cafba063_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十八条（节选）　违反本办法第二十六条第二款规定，未经县级以上人民政府批准，擅自改变公共养老服务设施用途的，由上级主管部门或者所在地人民政府责令改正；未经县级以上人民政府批准，擅自拆除公共养老服务设施的，由上级主管部门或者所在地人民政府责令限期恢复。
两处明示条件及对应事项核对
-/
def check_d3d3cafba063_58 : Rule :=
  ⟨"违反本办法第二十六条第二款规定，未经县级以上人民政府批准，擅自改变公共养老服务设施用途的", "由上级主管部门或者所在地人民政府责令改正", "未经县级以上人民政府批准，擅自拆除公共养老服务设施的", "由上级主管部门或者所在地人民政府责令限期恢复", .independent⟩
theorem rule_d3d3cafba063_58 (e : Evidence) :
    ((review check_d3d3cafba063_58 e).1 = .refer check_d3d3cafba063_58.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d3d3cafba063_58.first = .yes) ∧
    ((review check_d3d3cafba063_58 e).2 = .refer check_d3d3cafba063_58.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d3d3cafba063_58.second = .yes ∧ additional check_d3d3cafba063_58 e = .yes) :=
  review_iff check_d3d3cafba063_58 e
set_option maxRecDepth 4096 in
example : tests check_d3d3cafba063_58 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十四条（节选）　公共视听载体设在公共交通工具内的，向公共交通工具运营单位登记地的县级人民政府广播电视行政主管部门备案；设在其他地方的，向公共视听载体所在地的县级人民政府广播电视行政主管部门备案。
两处明示条件及对应事项核对
-/
def check_8980488282e3_14 : Rule :=
  ⟨"公共视听载体设在公共交通工具内的", "向公共交通工具运营单位登记地的县级人民政府广播电视行政主管部门备案", "设在其他地方的", "向公共视听载体所在地的县级人民政府广播电视行政主管部门备案", .independent⟩
theorem rule_8980488282e3_14 (e : Evidence) :
    ((review check_8980488282e3_14 e).1 = .refer check_8980488282e3_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8980488282e3_14.first = .yes) ∧
    ((review check_8980488282e3_14 e).2 = .refer check_8980488282e3_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8980488282e3_14.second = .yes ∧ additional check_8980488282e3_14 e = .yes) :=
  review_iff check_8980488282e3_14 e
set_option maxRecDepth 4096 in
example : tests check_8980488282e3_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十三条（节选）　广播电视传输运营服务提供者接到用户故障报修需要上门维修的，应当即时安排维修；不能即时安排维修的，应当在合同约定的维修时间内上门维修。
两处明示条件及对应事项核对
-/
def check_8980488282e3_23 : Rule :=
  ⟨"广播电视传输运营服务提供者接到用户故障报修需要上门维修的", "应当即时安排维修", "不能即时安排维修的", "应当在合同约定的维修时间内上门维修", .independent⟩
theorem rule_8980488282e3_23 (e : Evidence) :
    ((review check_8980488282e3_23 e).1 = .refer check_8980488282e3_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8980488282e3_23.first = .yes) ∧
    ((review check_8980488282e3_23 e).2 = .refer check_8980488282e3_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8980488282e3_23.second = .yes ∧ additional check_8980488282e3_23 e = .yes) :=
  review_iff check_8980488282e3_23 e
set_option maxRecDepth 4096 in
example : tests check_8980488282e3_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十七条（节选）　总承包方或者勘察、设计、施工、设备采购承包方将工程分包的，分包合同与总包或者承包合同的有关约定应当一致；有不一致的，以总包或者承包合同为准。
两处明示条件及对应事项核对
-/
def check_6dcfe50c32d3_27 : Rule :=
  ⟨"总承包方或者勘察、设计、施工、设备采购承包方将工程分包的", "分包合同与总包或者承包合同的有关约定应当一致", "有不一致的", "以总包或者承包合同为准", .independent⟩
theorem rule_6dcfe50c32d3_27 (e : Evidence) :
    ((review check_6dcfe50c32d3_27 e).1 = .refer check_6dcfe50c32d3_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6dcfe50c32d3_27.first = .yes) ∧
    ((review check_6dcfe50c32d3_27 e).2 = .refer check_6dcfe50c32d3_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6dcfe50c32d3_27.second = .yes ∧ additional check_6dcfe50c32d3_27 e = .yes) :=
  review_iff check_6dcfe50c32d3_27 e
set_option maxRecDepth 4096 in
example : tests check_6dcfe50c32d3_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十一条（节选）　退回的新兵，入伍前是普通高等学校学生的，自本人提出复学申请之日起十五日内，原学校应当按照有关规定准予复学；入伍前是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职。
两处明示条件及对应事项核对
-/
def check_e77a4d17dba5_21 : Rule :=
  ⟨"退回的新兵，入伍前是普通高等学校学生的", "自本人提出复学申请之日起十五日内，原学校应当按照有关规定准予复学", "入伍前是机关、团体、企业事业组织工作人员的", "原单位应当按照有关规定准予复工、复职", .independent⟩
theorem rule_e77a4d17dba5_21 (e : Evidence) :
    ((review check_e77a4d17dba5_21 e).1 = .refer check_e77a4d17dba5_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e77a4d17dba5_21.first = .yes) ∧
    ((review check_e77a4d17dba5_21 e).2 = .refer check_e77a4d17dba5_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e77a4d17dba5_21.second = .yes ∧ additional check_e77a4d17dba5_21 e = .yes) :=
  review_iff check_e77a4d17dba5_21 e
set_option maxRecDepth 4096 in
example : tests check_e77a4d17dba5_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十六条（节选）　达到稳定脱贫标准的，应当及时予以脱贫认定；未达到稳定脱贫标准的，不得虚假脱贫。
两处明示条件及对应事项核对
-/
def check_cc06983fe49c_16 : Rule :=
  ⟨"达到稳定脱贫标准的", "应当及时予以脱贫认定", "未达到稳定脱贫标准的", "不得虚假脱贫", .independent⟩
theorem rule_cc06983fe49c_16 (e : Evidence) :
    ((review check_cc06983fe49c_16 e).1 = .refer check_cc06983fe49c_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cc06983fe49c_16.first = .yes) ∧
    ((review check_cc06983fe49c_16 e).2 = .refer check_cc06983fe49c_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cc06983fe49c_16.second = .yes ∧ additional check_cc06983fe49c_16 e = .yes) :=
  review_iff check_cc06983fe49c_16 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十九条（节选）　投资者申请办理重大投资项目选址手续涉及多类规划、多个部门的，由县级以上人民政府城乡规划主管部门组织相关部门协调确定；跨多个行政区域的，由上一级人民政府城乡规划主管部门组织协调确定。
两处明示条件及对应事项核对
-/
def check_589507efeda6_19 : Rule :=
  ⟨"投资者申请办理重大投资项目选址手续涉及多类规划、多个部门的", "由县级以上人民政府城乡规划主管部门组织相关部门协调确定", "跨多个行政区域的", "由上一级人民政府城乡规划主管部门组织协调确定", .independent⟩
theorem rule_589507efeda6_19 (e : Evidence) :
    ((review check_589507efeda6_19 e).1 = .refer check_589507efeda6_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_589507efeda6_19.first = .yes) ∧
    ((review check_589507efeda6_19 e).2 = .refer check_589507efeda6_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_589507efeda6_19.second = .yes ∧ additional check_589507efeda6_19 e = .yes) :=
  review_iff check_589507efeda6_19 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十三条（节选）　干扰投资者正常生产经营活动的，由有关机关责令改正，并依法处理；给投资者造成损害的，依法承担相应法律责任。
两处明示条件及对应事项核对
-/
def check_589507efeda6_33 : Rule :=
  ⟨"干扰投资者正常生产经营活动的", "由有关机关责令改正，并依法处理", "给投资者造成损害的", "依法承担相应法律责任", .independent⟩
theorem rule_589507efeda6_33 (e : Evidence) :
    ((review check_589507efeda6_33 e).1 = .refer check_589507efeda6_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_589507efeda6_33.first = .yes) ∧
    ((review check_589507efeda6_33 e).2 = .refer check_589507efeda6_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_589507efeda6_33.second = .yes ∧ additional check_589507efeda6_33 e = .yes) :=
  review_iff check_589507efeda6_33 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十六条（节选）　制作出版物、音像制品等需要拍摄馆藏一级文物和馆藏二级文物的，应当报自治区人民政府文物行政部门批准；拍摄馆藏三级文物的，应当报设区的市人民政府文物行政部门批准。
两处明示条件及对应事项核对
-/
def check_9a7551d8aa07_36 : Rule :=
  ⟨"制作出版物、音像制品等需要拍摄馆藏一级文物和馆藏二级文物的", "应当报自治区人民政府文物行政部门批准", "拍摄馆藏三级文物的", "应当报设区的市人民政府文物行政部门批准", .independent⟩
theorem rule_9a7551d8aa07_36 (e : Evidence) :
    ((review check_9a7551d8aa07_36 e).1 = .refer check_9a7551d8aa07_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a7551d8aa07_36.first = .yes) ∧
    ((review check_9a7551d8aa07_36 e).2 = .refer check_9a7551d8aa07_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a7551d8aa07_36.second = .yes ∧ additional check_9a7551d8aa07_36 e = .yes) :=
  review_iff check_9a7551d8aa07_36 e
set_option maxRecDepth 4096 in
example : tests check_9a7551d8aa07_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十九条（节选）　景区经营者违反本条例第四十五条规定，不符合景区开放条件而接待旅游者的，由该景区主管部门依法处理；景区没有主管部门的，由县级以上人民政府旅游主管部门依法处理。
两处明示条件及对应事项核对
-/
def check_568236a136d9_59 : Rule :=
  ⟨"景区经营者违反本条例第四十五条规定，不符合景区开放条件而接待旅游者的", "由该景区主管部门依法处理", "景区没有主管部门的", "由县级以上人民政府旅游主管部门依法处理", .independent⟩
theorem rule_568236a136d9_59 (e : Evidence) :
    ((review check_568236a136d9_59 e).1 = .refer check_568236a136d9_59.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_568236a136d9_59.first = .yes) ∧
    ((review check_568236a136d9_59 e).2 = .refer check_568236a136d9_59.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_568236a136d9_59.second = .yes ∧ additional check_568236a136d9_59 e = .yes) :=
  review_iff check_568236a136d9_59 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_59 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十六条（节选）　通过申请批准方式取得无居民海岛使用权的，凭项目用岛批复文件和无居民海岛使用金缴纳凭证办理登记手续；通过招标、拍卖、挂牌方式取得无居民海岛使用权的，凭无居民海岛使用权出让合同和无居民海岛使用金缴纳凭证办理登记手续。
两处明示条件及对应事项核对
-/
def check_33235bf33820_26 : Rule :=
  ⟨"通过申请批准方式取得无居民海岛使用权的", "凭项目用岛批复文件和无居民海岛使用金缴纳凭证办理登记手续", "通过招标、拍卖、挂牌方式取得无居民海岛使用权的", "凭无居民海岛使用权出让合同和无居民海岛使用金缴纳凭证办理登记手续", .independent⟩
theorem rule_33235bf33820_26 (e : Evidence) :
    ((review check_33235bf33820_26 e).1 = .refer check_33235bf33820_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_33235bf33820_26.first = .yes) ∧
    ((review check_33235bf33820_26 e).2 = .refer check_33235bf33820_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_33235bf33820_26.second = .yes ∧ additional check_33235bf33820_26 e = .yes) :=
  review_iff check_33235bf33820_26 e
set_option maxRecDepth 4096 in
example : tests check_33235bf33820_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第四条（节选）　因特殊原因需要提前或者延期换届选举的，由村民委员会提出申请，经村民会议或者村民代表会议讨论通过后，由乡、民族乡、镇人民政府报请县级人民政府批准；县级行政区域内所有村民委员会提前或者延期换届选举的，由设区的市人民政府报请自治区人民政府批准。
两处明示条件及对应事项核对
-/
def check_94fa0fd9c1e6_4 : Rule :=
  ⟨"因特殊原因需要提前或者延期换届选举的", "由村民委员会提出申请，经村民会议或者村民代表会议讨论通过后，由乡、民族乡、镇人民政府报请县级人民政府批准", "县级行政区域内所有村民委员会提前或者延期换届选举的", "由设区的市人民政府报请自治区人民政府批准", .independent⟩
theorem rule_94fa0fd9c1e6_4 (e : Evidence) :
    ((review check_94fa0fd9c1e6_4 e).1 = .refer check_94fa0fd9c1e6_4.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_94fa0fd9c1e6_4.first = .yes) ∧
    ((review check_94fa0fd9c1e6_4 e).2 = .refer check_94fa0fd9c1e6_4.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_94fa0fd9c1e6_4.second = .yes ∧ additional check_94fa0fd9c1e6_4 e = .yes) :=
  review_iff check_94fa0fd9c1e6_4 e
set_option maxRecDepth 4096 in
example : tests check_94fa0fd9c1e6_4 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十四条（节选）　登记参加选举的村民过半数投票，且收回选票数等于或者少于发出选票数的，选举有效；收回选票数多于发出选票数的，选举无效。
两处明示条件及对应事项核对
-/
def check_94fa0fd9c1e6_24 : Rule :=
  ⟨"登记参加选举的村民过半数投票，且收回选票数等于或者少于发出选票数的", "选举有效", "收回选票数多于发出选票数的", "选举无效", .independent⟩
theorem rule_94fa0fd9c1e6_24 (e : Evidence) :
    ((review check_94fa0fd9c1e6_24 e).1 = .refer check_94fa0fd9c1e6_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_94fa0fd9c1e6_24.first = .yes) ∧
    ((review check_94fa0fd9c1e6_24 e).2 = .refer check_94fa0fd9c1e6_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_94fa0fd9c1e6_24.second = .yes ∧ additional check_94fa0fd9c1e6_24 e = .yes) :=
  review_iff check_94fa0fd9c1e6_24 e
set_option maxRecDepth 4096 in
example : tests check_94fa0fd9c1e6_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十条（节选）　因建设需要占用、拆除水利工程或者影响水利工程正常运行的，建设单位应当事先征得水行政主管部门同意，并在规定期限内采取相应的补救措施；造成损失的，依法给予补偿。
两处明示条件及对应事项核对
-/
def check_2a70b631d5a6_30 : Rule :=
  ⟨"因建设需要占用、拆除水利工程或者影响水利工程正常运行的", "建设单位应当事先征得水行政主管部门同意，并在规定期限内采取相应的补救措施", "造成损失的", "依法给予补偿", .independent⟩
theorem rule_2a70b631d5a6_30 (e : Evidence) :
    ((review check_2a70b631d5a6_30 e).1 = .refer check_2a70b631d5a6_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2a70b631d5a6_30.first = .yes) ∧
    ((review check_2a70b631d5a6_30 e).2 = .refer check_2a70b631d5a6_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2a70b631d5a6_30.second = .yes ∧ additional check_2a70b631d5a6_30 e = .yes) :=
  review_iff check_2a70b631d5a6_30 e
set_option maxRecDepth 4096 in
example : tests check_2a70b631d5a6_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十七条（节选）　对属于本部门权限范围的，应当及时受理；对不属于本部门权限范围的，应当及时移交有权处理的部门并告知投诉举报人。
两处明示条件及对应事项核对
-/
def check_df6a4cf76645_27 : Rule :=
  ⟨"对属于本部门权限范围的", "应当及时受理", "对不属于本部门权限范围的", "应当及时移交有权处理的部门并告知投诉举报人", .independent⟩
theorem rule_df6a4cf76645_27 (e : Evidence) :
    ((review check_df6a4cf76645_27 e).1 = .refer check_df6a4cf76645_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df6a4cf76645_27.first = .yes) ∧
    ((review check_df6a4cf76645_27 e).2 = .refer check_df6a4cf76645_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df6a4cf76645_27.second = .yes ∧ additional check_df6a4cf76645_27 e = .yes) :=
  review_iff check_df6a4cf76645_27 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十六条（节选）　对属于本级人民政府审批的，报本级人民政府；对属于上级人民政府审批的，经本级人民政府审查后，逐级上报有审批权的人民政府。
两处明示条件及对应事项核对
-/
def check_ed6d36e39005_16 : Rule :=
  ⟨"对属于本级人民政府审批的", "报本级人民政府", "对属于上级人民政府审批的", "经本级人民政府审查后，逐级上报有审批权的人民政府", .independent⟩
theorem rule_ed6d36e39005_16 (e : Evidence) :
    ((review check_ed6d36e39005_16 e).1 = .refer check_ed6d36e39005_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_16.first = .yes) ∧
    ((review check_ed6d36e39005_16 e).2 = .refer check_ed6d36e39005_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_16.second = .yes ∧ additional check_ed6d36e39005_16 e = .yes) :=
  review_iff check_ed6d36e39005_16 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十三条（节选）　通过申请批准方式取得海域使用权的，凭项目用海批复文件和海域使用金缴纳凭证办理登记手续；通过招标、拍卖、挂牌方式取得海域使用权的，凭海域使用权出让合同和海域使用金缴纳凭证办理登记手续。
两处明示条件及对应事项核对
-/
def check_ed6d36e39005_23 : Rule :=
  ⟨"通过申请批准方式取得海域使用权的", "凭项目用海批复文件和海域使用金缴纳凭证办理登记手续", "通过招标、拍卖、挂牌方式取得海域使用权的", "凭海域使用权出让合同和海域使用金缴纳凭证办理登记手续", .independent⟩
theorem rule_ed6d36e39005_23 (e : Evidence) :
    ((review check_ed6d36e39005_23 e).1 = .refer check_ed6d36e39005_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_23.first = .yes) ∧
    ((review check_ed6d36e39005_23 e).2 = .refer check_ed6d36e39005_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_23.second = .yes ∧ additional check_ed6d36e39005_23 e = .yes) :=
  review_iff check_ed6d36e39005_23 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十六条（节选）　经批准使用的海域，海域使用权人自取得海域使用权登记之日起连续二年闲置未开发利用的，由海洋行政主管部门责令开发利用；连续三年闲置无正当理由未开发利用的，由批准该海域使用权的人民政府收回海域使用权。
两处明示条件及对应事项核对
-/
def check_ed6d36e39005_36 : Rule :=
  ⟨"经批准使用的海域，海域使用权人自取得海域使用权登记之日起连续二年闲置未开发利用的", "由海洋行政主管部门责令开发利用", "连续三年闲置无正当理由未开发利用的", "由批准该海域使用权的人民政府收回海域使用权", .independent⟩
theorem rule_ed6d36e39005_36 (e : Evidence) :
    ((review check_ed6d36e39005_36 e).1 = .refer check_ed6d36e39005_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_36.first = .yes) ∧
    ((review check_ed6d36e39005_36 e).2 = .refer check_ed6d36e39005_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ed6d36e39005_36.second = .yes ∧ additional check_ed6d36e39005_36 e = .yes) :=
  review_iff check_ed6d36e39005_36 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第九条（节选）　未征得消费者同意而提供商品或者服务的，消费者可以拒付相关费用；消费者已支付相关费用的，经营者应当退还。
两处明示条件及对应事项核对
-/
def check_806d2f66e240_9 : Rule :=
  ⟨"未征得消费者同意而提供商品或者服务的", "消费者可以拒付相关费用", "消费者已支付相关费用的", "经营者应当退还", .independent⟩
theorem rule_806d2f66e240_9 (e : Evidence) :
    ((review check_806d2f66e240_9 e).1 = .refer check_806d2f66e240_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_9.first = .yes) ∧
    ((review check_806d2f66e240_9 e).2 = .refer check_806d2f66e240_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_9.second = .yes ∧ additional check_806d2f66e240_9 e = .yes) :=
  review_iff check_806d2f66e240_9 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十九条（节选）　到期未能修复商品的，经营者应当根据消费者的要求退货或者更换同型号、同规格的商品；在三包有效期限内经两次修理仍不能正常使用的，经营者应当根据消费者的要求更换或者退货。
两处明示条件及对应事项核对
-/
def check_806d2f66e240_19 : Rule :=
  ⟨"到期未能修复商品的", "经营者应当根据消费者的要求退货或者更换同型号、同规格的商品", "在三包有效期限内经两次修理仍不能正常使用的", "经营者应当根据消费者的要求更换或者退货", .independent⟩
theorem rule_806d2f66e240_19 (e : Evidence) :
    ((review check_806d2f66e240_19 e).1 = .refer check_806d2f66e240_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_19.first = .yes) ∧
    ((review check_806d2f66e240_19 e).2 = .refer check_806d2f66e240_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_19.second = .yes ∧ additional check_806d2f66e240_19 e = .yes) :=
  review_iff check_806d2f66e240_19 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十四条（节选）　经调解达成协议的，消费者权益保护委员会根据争议双方的要求，可以制作调解协议书；调解不成的，应当告知当事人其他解决途径。
两处明示条件及对应事项核对
-/
def check_806d2f66e240_54 : Rule :=
  ⟨"经调解达成协议的", "消费者权益保护委员会根据争议双方的要求，可以制作调解协议书", "调解不成的", "应当告知当事人其他解决途径", .independent⟩
theorem rule_806d2f66e240_54 (e : Evidence) :
    ((review check_806d2f66e240_54 e).1 = .refer check_806d2f66e240_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_54.first = .yes) ∧
    ((review check_806d2f66e240_54 e).2 = .refer check_806d2f66e240_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_54.second = .yes ∧ additional check_806d2f66e240_54 e = .yes) :=
  review_iff check_806d2f66e240_54 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_54 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十五条（节选）　达成调解协议的，有关行政部门应当制作调解书；未能达成调解协议的，在终止调解后七个工作日内处理并告知消费者。
两处明示条件及对应事项核对
-/
def check_806d2f66e240_55 : Rule :=
  ⟨"达成调解协议的", "有关行政部门应当制作调解书", "未能达成调解协议的", "在终止调解后七个工作日内处理并告知消费者", .independent⟩
theorem rule_806d2f66e240_55 (e : Evidence) :
    ((review check_806d2f66e240_55 e).1 = .refer check_806d2f66e240_55.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_55.first = .yes) ∧
    ((review check_806d2f66e240_55 e).2 = .refer check_806d2f66e240_55.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_806d2f66e240_55.second = .yes ∧ additional check_806d2f66e240_55 e = .yes) :=
  review_iff check_806d2f66e240_55 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_55 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十一条（节选）　违反本条例第十八条第四款规定，港口岸线临时使用人未恢复岸线原状的，由港口行政管理部门责令限期恢复；逾期不恢复的，强制清除临时性建筑物、构筑物和其他设施，清除费用由港口岸线临时使用人承担。
后续条件和初始情形分开核对
-/
def check_e68db408a5d3_41 : Rule :=
  ⟨"违反本条例第十八条第四款规定，港口岸线临时使用人未恢复岸线原状的", "由港口行政管理部门责令限期恢复", "逾期不恢复的", "强制清除临时性建筑物、构筑物和其他设施，清除费用由港口岸线临时使用人承担", .later⟩
theorem rule_e68db408a5d3_41 (e : Evidence) :
    ((review check_e68db408a5d3_41 e).1 = .refer check_e68db408a5d3_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e68db408a5d3_41.first = .yes) ∧
    ((review check_e68db408a5d3_41 e).2 = .refer check_e68db408a5d3_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e68db408a5d3_41.second = .yes ∧ additional check_e68db408a5d3_41 e = .yes) :=
  review_iff check_e68db408a5d3_41 e
set_option maxRecDepth 4096 in
example : tests check_e68db408a5d3_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十八条（节选）　符合条件的，燃气管理部门应当自受理申请之日起十二个工作日内，作出许可决定；不予许可的，应当书面向申请人说明理由。
两处明示条件及对应事项核对
-/
def check_b298f7706940_18 : Rule :=
  ⟨"符合条件的", "燃气管理部门应当自受理申请之日起十二个工作日内，作出许可决定", "不予许可的", "应当书面向申请人说明理由", .independent⟩
theorem rule_b298f7706940_18 (e : Evidence) :
    ((review check_b298f7706940_18 e).1 = .refer check_b298f7706940_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b298f7706940_18.first = .yes) ∧
    ((review check_b298f7706940_18 e).2 = .refer check_b298f7706940_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b298f7706940_18.second = .yes ∧ additional check_b298f7706940_18 e = .yes) :=
  review_iff check_b298f7706940_18 e
set_option maxRecDepth 4096 in
example : tests check_b298f7706940_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第六十一条（节选）　各级人民政府、爱卫会及其成员单位，违反本条例规定，未依法履行职责的，由上级机关责令改正；情节严重的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_ffdad61ffdf1_61 : Rule :=
  ⟨"各级人民政府、爱卫会及其成员单位，违反本条例规定，未依法履行职责的", "由上级机关责令改正", "情节严重的", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_ffdad61ffdf1_61 (e : Evidence) :
    ((review check_ffdad61ffdf1_61 e).1 = .refer check_ffdad61ffdf1_61.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffdad61ffdf1_61.first = .yes) ∧
    ((review check_ffdad61ffdf1_61 e).2 = .refer check_ffdad61ffdf1_61.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ffdad61ffdf1_61.second = .yes ∧ additional check_ffdad61ffdf1_61 e = .yes) :=
  review_iff check_ffdad61ffdf1_61 e
set_option maxRecDepth 4096 in
example : tests check_ffdad61ffdf1_61 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十五条（节选）　业主违反约定逾期不支付物业费的，物业服务人可以通过信函、电话、短信息等方式催告其在合理期限内支付；合理期限届满后仍不支付的，物业服务人、业主委员会可以在业主户门、物业管理区域内显著位置将欠费情况予以公告，物业服务人也可以提起诉讼或者申请仲裁。
两处明示条件及对应事项核对
-/
def check_d2c63f5fc350_65 : Rule :=
  ⟨"业主违反约定逾期不支付物业费的", "物业服务人可以通过信函、电话、短信息等方式催告其在合理期限内支付", "合理期限届满后仍不支付的", "物业服务人、业主委员会可以在业主户门、物业管理区域内显著位置将欠费情况予以公告，物业服务人也可以提起诉讼或者申请仲裁", .independent⟩
theorem rule_d2c63f5fc350_65 (e : Evidence) :
    ((review check_d2c63f5fc350_65 e).1 = .refer check_d2c63f5fc350_65.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d2c63f5fc350_65.first = .yes) ∧
    ((review check_d2c63f5fc350_65 e).2 = .refer check_d2c63f5fc350_65.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d2c63f5fc350_65.second = .yes ∧ additional check_d2c63f5fc350_65 e = .yes) :=
  review_iff check_d2c63f5fc350_65 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_65 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十三条（节选）　新建电信设施需要修剪树木的，电信业务经营者应当与树木所有权人或者管理者协商；需要砍伐树木的，应当依法办理采伐许可手续，并按照相关标准给予补偿。
两处明示条件及对应事项核对
-/
def check_26eca55bd551_33 : Rule :=
  ⟨"新建电信设施需要修剪树木的", "电信业务经营者应当与树木所有权人或者管理者协商", "需要砍伐树木的", "应当依法办理采伐许可手续，并按照相关标准给予补偿", .independent⟩
theorem rule_26eca55bd551_33 (e : Evidence) :
    ((review check_26eca55bd551_33 e).1 = .refer check_26eca55bd551_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_26eca55bd551_33.first = .yes) ∧
    ((review check_26eca55bd551_33 e).2 = .refer check_26eca55bd551_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_26eca55bd551_33.second = .yes ∧ additional check_26eca55bd551_33 e = .yes) :=
  review_iff check_26eca55bd551_33 e
set_option maxRecDepth 4096 in
example : tests check_26eca55bd551_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十一条（节选）　公共信用信息提供单位或者自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构收到异议申请后，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内进行审核并处理；需要其他单位协助核查信息的，应当自收到异议申请之日起五个工作日内进行核查并处理。
两处明示条件及对应事项核对
-/
def check_c7b050c547da_61 : Rule :=
  ⟨"公共信用信息提供单位或者自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构收到异议申请后，属于本单位处理范围的", "应当自收到异议申请之日起三个工作日内进行审核并处理", "需要其他单位协助核查信息的", "应当自收到异议申请之日起五个工作日内进行核查并处理", .independent⟩
theorem rule_c7b050c547da_61 (e : Evidence) :
    ((review check_c7b050c547da_61 e).1 = .refer check_c7b050c547da_61.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7b050c547da_61.first = .yes) ∧
    ((review check_c7b050c547da_61 e).2 = .refer check_c7b050c547da_61.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7b050c547da_61.second = .yes ∧ additional check_c7b050c547da_61 e = .yes) :=
  review_iff check_c7b050c547da_61 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_61 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十七条（节选）　违反本条例第二十七条规定，擅自将政府投资建设的社会科学普及场馆、设施改为其他用途的，由有关人民政府或者部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_9bac753f9712_37 : Rule :=
  ⟨"违反本条例第二十七条规定，擅自将政府投资建设的社会科学普及场馆、设施改为其他用途的", "由有关人民政府或者部门责令限期改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_9bac753f9712_37 (e : Evidence) :
    ((review check_9bac753f9712_37 e).1 = .refer check_9bac753f9712_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9bac753f9712_37.first = .yes) ∧
    ((review check_9bac753f9712_37 e).2 = .refer check_9bac753f9712_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9bac753f9712_37.second = .yes ∧ additional check_9bac753f9712_37 e = .yes) :=
  review_iff check_9bac753f9712_37 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_37 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十三条（节选）　约定按份共有的，科技成果完成人或者团队持有的份额不低于百分之七十；赋予科技成果完成人或者团队科技成果长期使用权的，许可使用期限不少于十年。
两处明示条件及对应事项核对
-/
def check_54b7a84fb807_43 : Rule :=
  ⟨"约定按份共有的", "科技成果完成人或者团队持有的份额不低于百分之七十", "赋予科技成果完成人或者团队科技成果长期使用权的", "许可使用期限不少于十年", .independent⟩
theorem rule_54b7a84fb807_43 (e : Evidence) :
    ((review check_54b7a84fb807_43 e).1 = .refer check_54b7a84fb807_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_54b7a84fb807_43.first = .yes) ∧
    ((review check_54b7a84fb807_43 e).2 = .refer check_54b7a84fb807_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_54b7a84fb807_43.second = .yes ∧ additional check_54b7a84fb807_43 e = .yes) :=
  review_iff check_54b7a84fb807_43 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第八条（节选）　相关权利人的合法权益因保护红树林生态需要遭受损失的，自治区、设区的市、县级人民政府应当按照有关规定给予公平合理补偿；对相关权利人生产、生活造成影响的，还应当作出妥善安排。
两处明示条件及对应事项核对
-/
def check_22f85990662f_8 : Rule :=
  ⟨"相关权利人的合法权益因保护红树林生态需要遭受损失的", "自治区、设区的市、县级人民政府应当按照有关规定给予公平合理补偿", "对相关权利人生产、生活造成影响的", "还应当作出妥善安排", .independent⟩
theorem rule_22f85990662f_8 (e : Evidence) :
    ((review check_22f85990662f_8 e).1 = .refer check_22f85990662f_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22f85990662f_8.first = .yes) ∧
    ((review check_22f85990662f_8 e).2 = .refer check_22f85990662f_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22f85990662f_8.second = .yes ∧ additional check_22f85990662f_8 e = .yes) :=
  review_iff check_22f85990662f_8 e
set_option maxRecDepth 4096 in
example : tests check_22f85990662f_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十二条（节选）　经批准移植的，移植后五年内的养护，由移植申请单位负责，并承担移植和养护费用；经批准采伐、采挖的，采伐、采挖申请单位应当补种成活不少于采伐、采挖面积和株数的红树林树木。
两处明示条件及对应事项核对
-/
def check_22f85990662f_22 : Rule :=
  ⟨"经批准移植的", "移植后五年内的养护，由移植申请单位负责，并承担移植和养护费用", "经批准采伐、采挖的", "采伐、采挖申请单位应当补种成活不少于采伐、采挖面积和株数的红树林树木", .independent⟩
theorem rule_22f85990662f_22 (e : Evidence) :
    ((review check_22f85990662f_22 e).1 = .refer check_22f85990662f_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22f85990662f_22.first = .yes) ∧
    ((review check_22f85990662f_22 e).2 = .refer check_22f85990662f_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22f85990662f_22.second = .yes ∧ additional check_22f85990662f_22 e = .yes) :=
  review_iff check_22f85990662f_22 e
set_option maxRecDepth 4096 in
example : tests check_22f85990662f_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第八条（节选）　委托方对物价主管部门的估价结论有异议的，可以在收到估价结论之日起七日内向上一级物价主管部门书面提出复核申请；对自治区物价主管部门第一次的估价结论有异议的，可以再申请复核一次。
两处明示条件及对应事项核对
-/
def check_fb53560c8771_8 : Rule :=
  ⟨"委托方对物价主管部门的估价结论有异议的", "可以在收到估价结论之日起七日内向上一级物价主管部门书面提出复核申请", "对自治区物价主管部门第一次的估价结论有异议的", "可以再申请复核一次", .independent⟩
theorem rule_fb53560c8771_8 (e : Evidence) :
    ((review check_fb53560c8771_8 e).1 = .refer check_fb53560c8771_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fb53560c8771_8.first = .yes) ∧
    ((review check_fb53560c8771_8 e).2 = .refer check_fb53560c8771_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fb53560c8771_8.second = .yes ∧ additional check_fb53560c8771_8 e = .yes) :=
  review_iff check_fb53560c8771_8 e
set_option maxRecDepth 4096 in
example : tests check_fb53560c8771_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十八条（节选）　具备投递条件的，邮政企业应当自登记或者收到书面通知之日起七日内安排投递；不具备投递条件的，邮政企业应当与用户协商邮件投递的方式和地点。
两处明示条件及对应事项核对
-/
def check_395b168e7eb3_18 : Rule :=
  ⟨"具备投递条件的", "邮政企业应当自登记或者收到书面通知之日起七日内安排投递", "不具备投递条件的", "邮政企业应当与用户协商邮件投递的方式和地点", .independent⟩
theorem rule_395b168e7eb3_18 (e : Evidence) :
    ((review check_395b168e7eb3_18 e).1 = .refer check_395b168e7eb3_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_395b168e7eb3_18.first = .yes) ∧
    ((review check_395b168e7eb3_18 e).2 = .refer check_395b168e7eb3_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_395b168e7eb3_18.second = .yes ∧ additional check_395b168e7eb3_18 e = .yes) :=
  review_iff check_395b168e7eb3_18 e
set_option maxRecDepth 4096 in
example : tests check_395b168e7eb3_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第五十条（节选）　公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，由县级以上人民政府文化主管部门取消其参评资格；已被认定为非物质文化遗产代表性项目及其保护单位或者代表性传承人的，予以撤销，并责令其退还项目保护、传承的资助、补助经费。
两处明示条件及对应事项核对
-/
def check_f7666d3403b1_50 : Rule :=
  ⟨"公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的", "由县级以上人民政府文化主管部门取消其参评资格", "已被认定为非物质文化遗产代表性项目及其保护单位或者代表性传承人的", "予以撤销，并责令其退还项目保护、传承的资助、补助经费", .independent⟩
theorem rule_f7666d3403b1_50 (e : Evidence) :
    ((review check_f7666d3403b1_50 e).1 = .refer check_f7666d3403b1_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f7666d3403b1_50.first = .yes) ∧
    ((review check_f7666d3403b1_50 e).2 = .refer check_f7666d3403b1_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f7666d3403b1_50.second = .yes ∧ additional check_f7666d3403b1_50 e = .yes) :=
  review_iff check_f7666d3403b1_50 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_50 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十五条（节选）　预算调整方案获得通过的，本级人民政府按照调整后的预算执行；预算调整方案未获得通过的，本级人民政府不得调整预算。
两处明示条件及对应事项核对
-/
def check_716111822760_35 : Rule :=
  ⟨"预算调整方案获得通过的", "本级人民政府按照调整后的预算执行", "预算调整方案未获得通过的", "本级人民政府不得调整预算", .independent⟩
theorem rule_716111822760_35 (e : Evidence) :
    ((review check_716111822760_35 e).1 = .refer check_716111822760_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_716111822760_35.first = .yes) ∧
    ((review check_716111822760_35 e).2 = .refer check_716111822760_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_716111822760_35.second = .yes ∧ additional check_716111822760_35 e = .yes) :=
  review_iff check_716111822760_35 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十一条（节选）　决算草案获得通过的，本级人民政府依法批复决算；决算草案未获得通过的，本级人民政府应当根据本级人民代表大会常务委员会的审议意见依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准。
两处明示条件及对应事项核对
-/
def check_716111822760_41 : Rule :=
  ⟨"决算草案获得通过的", "本级人民政府依法批复决算", "决算草案未获得通过的", "本级人民政府应当根据本级人民代表大会常务委员会的审议意见依法重新编制决算草案，提请下一次本级人民代表大会常务委员会会议审查和批准", .independent⟩
theorem rule_716111822760_41 (e : Evidence) :
    ((review check_716111822760_41 e).1 = .refer check_716111822760_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_716111822760_41.first = .yes) ∧
    ((review check_716111822760_41 e).2 = .refer check_716111822760_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_716111822760_41.second = .yes ∧ additional check_716111822760_41 e = .yes) :=
  review_iff check_716111822760_41 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第五十条（节选）　违反本条例第三十二条第一款规定，在升学、就业等方面歧视结束专门学校学习的未成年人的，由所在单位或者教育行政、人力资源社会保障等部门责令改正；拒不改正的，对直接负责的主管人员或者其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_7fb4ee274020_50 : Rule :=
  ⟨"违反本条例第三十二条第一款规定，在升学、就业等方面歧视结束专门学校学习的未成年人的", "由所在单位或者教育行政、人力资源社会保障等部门责令改正", "拒不改正的", "对直接负责的主管人员或者其他直接责任人员依法给予处分", .later⟩
theorem rule_7fb4ee274020_50 (e : Evidence) :
    ((review check_7fb4ee274020_50 e).1 = .refer check_7fb4ee274020_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7fb4ee274020_50.first = .yes) ∧
    ((review check_7fb4ee274020_50 e).2 = .refer check_7fb4ee274020_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7fb4ee274020_50.second = .yes ∧ additional check_7fb4ee274020_50 e = .yes) :=
  review_iff check_7fb4ee274020_50 e
set_option maxRecDepth 4096 in
example : tests check_7fb4ee274020_50 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十五条（节选）　乡镇人民政府、街道办事处及其工作人员不按照本条例规定履行职责的，由上级监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_a5651f64cedf_45 : Rule :=
  ⟨"乡镇人民政府、街道办事处及其工作人员不按照本条例规定履行职责的", "由上级监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_a5651f64cedf_45 (e : Evidence) :
    ((review check_a5651f64cedf_45 e).1 = .refer check_a5651f64cedf_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5651f64cedf_45.first = .yes) ∧
    ((review check_a5651f64cedf_45 e).2 = .refer check_a5651f64cedf_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5651f64cedf_45.second = .yes ∧ additional check_a5651f64cedf_45 e = .yes) :=
  review_iff check_a5651f64cedf_45 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_45 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
