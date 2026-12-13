import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十七条（节选）　县级以上人民政府卫生健康、教育等主管部门应当按照各自职责开展下列人口与计划生育综合服务：（一）实行基本婚检免费制度，加强婚育咨询指导；（二）建立健全孕前、孕产期保健服务制度，预防出生缺陷，提高出生人口素质；（三）宣传普及婴幼儿照护、家庭养育和早期发展科学知识；（四）指导公民选择安全、有效、适宜的避孕节育措施，预防和减少非意愿妊娠，提高公民生殖健康水平。
连续编号分项核对·列举事项的分项归属
-/
def check_d5e54530b5b8_27 : Rule :=
  ⟨"县级以上人民政府卫生健康、教育等主管部门应当按照各自职责开展下列人口与计划生育综合服务：", .candidate, ["实行基本婚检免费制度，加强婚育咨询指导", "建立健全孕前、孕产期保健服务制度，预防出生缺陷，提高出生人口素质", "宣传普及婴幼儿照护、家庭养育和早期发展科学知识", "指导公民选择安全、有效、适宜的避孕节育措施，预防和减少非意愿妊娠，提高公民生殖健康水平"]⟩
theorem rule_d5e54530b5b8_27 (e : Evidence) :
    confirmed check_d5e54530b5b8_27 e = true ↔ e.sameCase = true ∧ e.common check_d5e54530b5b8_27.head = .yes ∧
      (∃ s ∈ check_d5e54530b5b8_27.items, matched check_d5e54530b5b8_27 e s = true) ∧
      (requiresAll check_d5e54530b5b8_27.mode = true → ∀ s ∈ check_d5e54530b5b8_27.items, accounted check_d5e54530b5b8_27 e s = true) :=
  confirmed_iff check_d5e54530b5b8_27 e
set_option maxRecDepth 4096 in
example : tests check_d5e54530b5b8_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十条（节选）　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，享受以下优待、奖励：（一）自领取《独生子女父母光荣证》之月起，每月奖励独生子女保健费，发到子女年满十四周岁止，发放标准由自治区人民政府规定；（二）优先提供职业技能培训、职业技能鉴定；（三）就业、住房、救济及子女入托、入学、医疗等方面，在同等条件下优先照顾。
连续编号分项核对·列举事项的分项归属
-/
def check_d5e54530b5b8_40 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，享受以下优待、奖励：", .candidate, ["自领取《独生子女父母光荣证》之月起，每月奖励独生子女保健费，发到子女年满十四周岁止，发放标准由自治区人民政府规定", "优先提供职业技能培训、职业技能鉴定", "就业、住房、救济及子女入托、入学、医疗等方面，在同等条件下优先照顾"]⟩
theorem rule_d5e54530b5b8_40 (e : Evidence) :
    confirmed check_d5e54530b5b8_40 e = true ↔ e.sameCase = true ∧ e.common check_d5e54530b5b8_40.head = .yes ∧
      (∃ s ∈ check_d5e54530b5b8_40.items, matched check_d5e54530b5b8_40 e s = true) ∧
      (requiresAll check_d5e54530b5b8_40.mode = true → ∀ s ∈ check_d5e54530b5b8_40.items, accounted check_d5e54530b5b8_40 e s = true) :=
  confirmed_iff check_d5e54530b5b8_40 e
set_option maxRecDepth 4096 in
example : tests check_d5e54530b5b8_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十八条（节选）　人才中介服务机构开展以下人事代理业务，必须经过人力资源社会保障行政部门的授权（以下简称授权代理）：（一）流动人员人事档案管理；（二）在规定的范围内申报或者组织评审专业技术职务任职资格；（三）配合企业事业单位人事制度改革，开展单位人事管理集体代理业务；（四）转正定级和工龄核定；（五）大中专毕业生接收手续；（六）流动人才户口办理和因私出国审查；（七）辞职辞退人员身份认定。
连续编号分项核对·列举事项的分项归属
-/
def check_16809ba9a83b_18 : Rule :=
  ⟨"人才中介服务机构开展以下人事代理业务，必须经过人力资源社会保障行政部门的授权（以下简称授权代理）：", .candidate, ["流动人员人事档案管理", "在规定的范围内申报或者组织评审专业技术职务任职资格", "配合企业事业单位人事制度改革，开展单位人事管理集体代理业务", "转正定级和工龄核定", "大中专毕业生接收手续", "流动人才户口办理和因私出国审查", "辞职辞退人员身份认定"]⟩
theorem rule_16809ba9a83b_18 (e : Evidence) :
    confirmed check_16809ba9a83b_18 e = true ↔ e.sameCase = true ∧ e.common check_16809ba9a83b_18.head = .yes ∧
      (∃ s ∈ check_16809ba9a83b_18.items, matched check_16809ba9a83b_18 e s = true) ∧
      (requiresAll check_16809ba9a83b_18.mode = true → ∀ s ∈ check_16809ba9a83b_18.items, accounted check_16809ba9a83b_18 e s = true) :=
  confirmed_iff check_16809ba9a83b_18 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十四条（节选）　用人单位招聘人才应当如实公布下列内容：（一）单位名称、地址、性质以及业务范围；（二）招聘人数、条件、工种、岗位；（三）工资报酬和社会保险待遇；（四）招聘时间、地点和联系方式；（五）其他相关内容。
连续编号分项核对·列举事项的分项归属
-/
def check_16809ba9a83b_24 : Rule :=
  ⟨"用人单位招聘人才应当如实公布下列内容：", .candidate, ["单位名称、地址、性质以及业务范围", "招聘人数、条件、工种、岗位", "工资报酬和社会保险待遇", "招聘时间、地点和联系方式", "其他相关内容"]⟩
theorem rule_16809ba9a83b_24 (e : Evidence) :
    confirmed check_16809ba9a83b_24 e = true ↔ e.sameCase = true ∧ e.common check_16809ba9a83b_24.head = .yes ∧
      (∃ s ∈ check_16809ba9a83b_24.items, matched check_16809ba9a83b_24 e s = true) ∧
      (requiresAll check_16809ba9a83b_24.mode = true → ∀ s ∈ check_16809ba9a83b_24.items, accounted check_16809ba9a83b_24 e s = true) :=
  confirmed_iff check_16809ba9a83b_24 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入自治区人民代表大会会议议程的各项议案、报告的修改意见；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_8ced354526ef_10 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入自治区人民代表大会会议议程的各项议案、报告的修改意见", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_8ced354526ef_10 (e : Evidence) :
    confirmed check_8ced354526ef_10 e = true ↔ e.sameCase = true ∧ e.common check_8ced354526ef_10.head = .yes ∧
      (∃ s ∈ check_8ced354526ef_10.items, matched check_8ced354526ef_10 e s = true) ∧
      (requiresAll check_8ced354526ef_10.mode = true → ∀ s ∈ check_8ced354526ef_10.items, accounted check_8ced354526ef_10 e s = true) :=
  confirmed_iff check_8ced354526ef_10 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第四条（节选）　常务委员会及其办事机构、工作机构和自治区人民代表大会专门委员会中的下列人员由常务委员会任免或通过：（一）根据主任会议的提名，任免常务委员会的副秘书长，办公厅主任、副主任，各工作委员会主任、副主任及其他人员；（二）根据主任会议的提名，通过常务委员会代表资格审查委员会的组成人员；（三）根据主任会议的提名，通过常务委员会特定问题调查委员会的组成人员；（四）在自治区人民代表大会闭会期间，根据主任会议的提名，任免专门委员会的个别副主任委员和部分委员；（五）在自治区人民代表大会闭会期间，常务委员会主任缺位时，由主任会议提名，在副主任中决定代理主任。
连续编号分项核对·列举事项的分项归属
-/
def check_68a99bfa92ab_4 : Rule :=
  ⟨"常务委员会及其办事机构、工作机构和自治区人民代表大会专门委员会中的下列人员由常务委员会任免或通过：", .candidate, ["根据主任会议的提名，任免常务委员会的副秘书长，办公厅主任、副主任，各工作委员会主任、副主任及其他人员", "根据主任会议的提名，通过常务委员会代表资格审查委员会的组成人员", "根据主任会议的提名，通过常务委员会特定问题调查委员会的组成人员", "在自治区人民代表大会闭会期间，根据主任会议的提名，任免专门委员会的个别副主任委员和部分委员", "在自治区人民代表大会闭会期间，常务委员会主任缺位时，由主任会议提名，在副主任中决定代理主任"]⟩
theorem rule_68a99bfa92ab_4 (e : Evidence) :
    confirmed check_68a99bfa92ab_4 e = true ↔ e.sameCase = true ∧ e.common check_68a99bfa92ab_4.head = .yes ∧
      (∃ s ∈ check_68a99bfa92ab_4.items, matched check_68a99bfa92ab_4 e s = true) ∧
      (requiresAll check_68a99bfa92ab_4.mode = true → ∀ s ∈ check_68a99bfa92ab_4.items, accounted check_68a99bfa92ab_4 e s = true) :=
  confirmed_iff check_68a99bfa92ab_4 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第五条（节选）　行政机关中的下列人员由常务委员会任免：（一）根据自治区主席的提名，决定自治区人民政府秘书长、厅（局）长、委员会（办公室）主任的任免；（二）在自治区人民代表大会闭会期间，根据自治区主席的提名，决定个别副主席的任免；（三）在自治区人民代表大会闭会期间，自治区主席缺位时，根据主任会议的提名，从副主席中决定代理主席。
连续编号分项核对·列举事项的分项归属
-/
def check_68a99bfa92ab_5 : Rule :=
  ⟨"行政机关中的下列人员由常务委员会任免：", .candidate, ["根据自治区主席的提名，决定自治区人民政府秘书长、厅（局）长、委员会（办公室）主任的任免", "在自治区人民代表大会闭会期间，根据自治区主席的提名，决定个别副主席的任免", "在自治区人民代表大会闭会期间，自治区主席缺位时，根据主任会议的提名，从副主席中决定代理主席"]⟩
theorem rule_68a99bfa92ab_5 (e : Evidence) :
    confirmed check_68a99bfa92ab_5 e = true ↔ e.sameCase = true ∧ e.common check_68a99bfa92ab_5.head = .yes ∧
      (∃ s ∈ check_68a99bfa92ab_5.items, matched check_68a99bfa92ab_5 e s = true) ∧
      (requiresAll check_68a99bfa92ab_5.mode = true → ∀ s ∈ check_68a99bfa92ab_5.items, accounted check_68a99bfa92ab_5 e s = true) :=
  confirmed_iff check_68a99bfa92ab_5 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第六条（节选）　监察机关中的下列人员由常务委员会任免：（一）根据自治区监察委员会主任的提名，任免自治区监察委员会副主任、委员；（二）在自治区人民代表大会闭会期间，自治区监察委员会主任缺位时，根据主任会议的提名，从副主任中决定代理主任。
连续编号分项核对·列举事项的分项归属
-/
def check_68a99bfa92ab_6 : Rule :=
  ⟨"监察机关中的下列人员由常务委员会任免：", .candidate, ["根据自治区监察委员会主任的提名，任免自治区监察委员会副主任、委员", "在自治区人民代表大会闭会期间，自治区监察委员会主任缺位时，根据主任会议的提名，从副主任中决定代理主任"]⟩
theorem rule_68a99bfa92ab_6 (e : Evidence) :
    confirmed check_68a99bfa92ab_6 e = true ↔ e.sameCase = true ∧ e.common check_68a99bfa92ab_6.head = .yes ∧
      (∃ s ∈ check_68a99bfa92ab_6.items, matched check_68a99bfa92ab_6 e s = true) ∧
      (requiresAll check_68a99bfa92ab_6.mode = true → ∀ s ∈ check_68a99bfa92ab_6.items, accounted check_68a99bfa92ab_6 e s = true) :=
  confirmed_iff check_68a99bfa92ab_6 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第七条（节选）　审判机关中的下列人员由常务委员会任免：（一）根据自治区高级人民法院院长的提名，任免自治区高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员；（二）根据自治区高级人民法院院长的提名，任免银川铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员；（三）在自治区人民代表大会闭会期间，自治区高级人民法院院长缺位时，根据主任会议的提名，从副院长中决定代理院长。
连续编号分项核对·列举事项的分项归属
-/
def check_68a99bfa92ab_7 : Rule :=
  ⟨"审判机关中的下列人员由常务委员会任免：", .candidate, ["根据自治区高级人民法院院长的提名，任免自治区高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员", "根据自治区高级人民法院院长的提名，任免银川铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", "在自治区人民代表大会闭会期间，自治区高级人民法院院长缺位时，根据主任会议的提名，从副院长中决定代理院长"]⟩
theorem rule_68a99bfa92ab_7 (e : Evidence) :
    confirmed check_68a99bfa92ab_7 e = true ↔ e.sameCase = true ∧ e.common check_68a99bfa92ab_7.head = .yes ∧
      (∃ s ∈ check_68a99bfa92ab_7.items, matched check_68a99bfa92ab_7 e s = true) ∧
      (requiresAll check_68a99bfa92ab_7.mode = true → ∀ s ∈ check_68a99bfa92ab_7.items, accounted check_68a99bfa92ab_7 e s = true) :=
  confirmed_iff check_68a99bfa92ab_7 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第八条（节选）　检察机关中的下列人员由常务委员会任免：（一）根据自治区人民检察院检察长的提名，任免自治区人民检察院的副检察长、检察委员会委员、检察员；（二）根据自治区人民检察院检察长的提名，任免银川铁路运输检察院检察长、副检察长、检察委员会委员、检察员；（三）根据自治区人民检察院检察长的提请，批准任免设区的市人民检察院检察长；（四）在自治区人民代表大会闭会期间，自治区人民检察院检察长缺位时，根据主任会议提名，从副检察长中决定代理检察长，并由自治区人民检察院报最高人民检察院备案。
连续编号分项核对·列举事项的分项归属
-/
def check_68a99bfa92ab_8 : Rule :=
  ⟨"检察机关中的下列人员由常务委员会任免：", .candidate, ["根据自治区人民检察院检察长的提名，任免自治区人民检察院的副检察长、检察委员会委员、检察员", "根据自治区人民检察院检察长的提名，任免银川铁路运输检察院检察长、副检察长、检察委员会委员、检察员", "根据自治区人民检察院检察长的提请，批准任免设区的市人民检察院检察长", "在自治区人民代表大会闭会期间，自治区人民检察院检察长缺位时，根据主任会议提名，从副检察长中决定代理检察长，并由自治区人民检察院报最高人民检察院备案"]⟩
theorem rule_68a99bfa92ab_8 (e : Evidence) :
    confirmed check_68a99bfa92ab_8 e = true ↔ e.sameCase = true ∧ e.common check_68a99bfa92ab_8.head = .yes ∧
      (∃ s ∈ check_68a99bfa92ab_8.items, matched check_68a99bfa92ab_8 e s = true) ∧
      (requiresAll check_68a99bfa92ab_8.mode = true → ∀ s ∈ check_68a99bfa92ab_8.items, accounted check_68a99bfa92ab_8 e s = true) :=
  confirmed_iff check_68a99bfa92ab_8 e
set_option maxRecDepth 4096 in
example : tests check_68a99bfa92ab_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第五条（节选）　听证机构就地方性法规草案涉及的下列事项举行立法听证会：（一）对公民、法人、其他组织切身利益有重大影响的，涉及社会普遍关注的，需要听取各方面意见的事项；（二）意见分歧较大的事项或者涉及重大利益调整的事项；（三）制定地方性法规所依据的事实情况比较复杂的事项；（四）拟设定行政许可的事项或者拟补充设定行政处罚的事项；（五）其他需要举行立法听证会的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_56df9d197ce4_5 : Rule :=
  ⟨"听证机构就地方性法规草案涉及的下列事项举行立法听证会：", .candidate, ["对公民、法人、其他组织切身利益有重大影响的，涉及社会普遍关注的，需要听取各方面意见的事项", "意见分歧较大的事项或者涉及重大利益调整的事项", "制定地方性法规所依据的事实情况比较复杂的事项", "拟设定行政许可的事项或者拟补充设定行政处罚的事项", "其他需要举行立法听证会的事项"]⟩
theorem rule_56df9d197ce4_5 (e : Evidence) :
    confirmed check_56df9d197ce4_5 e = true ↔ e.sameCase = true ∧ e.common check_56df9d197ce4_5.head = .yes ∧
      (∃ s ∈ check_56df9d197ce4_5.items, matched check_56df9d197ce4_5 e s = true) ∧
      (requiresAll check_56df9d197ce4_5.mode = true → ∀ s ∈ check_56df9d197ce4_5.items, accounted check_56df9d197ce4_5 e s = true) :=
  confirmed_iff check_56df9d197ce4_5 e
set_option maxRecDepth 4096 in
example : tests check_56df9d197ce4_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十四条（节选）　下列商品和服务实行政府指导价或者政府定价：（一）重要公用事业；（二）重要公益性服务；（三）网络型自然垄断环节的商品和服务；（四）法律、行政法规规定的其他实行政府指导价、政府定价的商品和服务。
连续编号分项核对·列举事项的分项归属
-/
def check_3496d91579d0_14 : Rule :=
  ⟨"下列商品和服务实行政府指导价或者政府定价：", .candidate, ["重要公用事业", "重要公益性服务", "网络型自然垄断环节的商品和服务", "法律、行政法规规定的其他实行政府指导价、政府定价的商品和服务"]⟩
theorem rule_3496d91579d0_14 (e : Evidence) :
    confirmed check_3496d91579d0_14 e = true ↔ e.sameCase = true ∧ e.common check_3496d91579d0_14.head = .yes ∧
      (∃ s ∈ check_3496d91579d0_14.items, matched check_3496d91579d0_14 e s = true) ∧
      (requiresAll check_3496d91579d0_14.mode = true → ∀ s ∈ check_3496d91579d0_14.items, accounted check_3496d91579d0_14 e s = true) :=
  confirmed_iff check_3496d91579d0_14 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十四条（节选）　协商确定职工年度工资总额及调整幅度应综合参考下列因素：(一)地区、行业、企业的人工成本水平；(二)地区、行业的职工平均工资水平；(三)政府发布的工资指导线、劳动力市场工资指导价位；(四)本地区城镇居民消费价格指数；(五)企业劳动生产率和经济效益；(六)上年度企业职工工资总额和职工平均工资水平；(七)其他有关情况。
连续编号分项核对·列举事项的分项归属
-/
def check_aa984d44aca1_24 : Rule :=
  ⟨"协商确定职工年度工资总额及调整幅度应综合参考下列因素：", .candidate, ["地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "政府发布的工资指导线、劳动力市场工资指导价位", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "上年度企业职工工资总额和职工平均工资水平", "其他有关情况"]⟩
theorem rule_aa984d44aca1_24 (e : Evidence) :
    confirmed check_aa984d44aca1_24 e = true ↔ e.sameCase = true ∧ e.common check_aa984d44aca1_24.head = .yes ∧
      (∃ s ∈ check_aa984d44aca1_24.items, matched check_aa984d44aca1_24 e s = true) ∧
      (requiresAll check_aa984d44aca1_24.mode = true → ∀ s ∈ check_aa984d44aca1_24.items, accounted check_aa984d44aca1_24 e s = true) :=
  confirmed_iff check_aa984d44aca1_24 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十七条（节选）　热用户有下列情形之一的，不得停止用热：（一）供热设施在供热保修期内的；（二）供热系统不具备分户控制供热条件的；（三）危害共用供热设施安全运行的。
连续编号分项核对·列举禁令的行为命中
-/
def check_99fc5d1f9424_27 : Rule :=
  ⟨"热用户有下列情形之一的，不得停止用热：", .prohibited, ["供热设施在供热保修期内的", "供热系统不具备分户控制供热条件的", "危害共用供热设施安全运行的"]⟩
theorem rule_99fc5d1f9424_27 (e : Evidence) :
    confirmed check_99fc5d1f9424_27 e = true ↔ e.sameCase = true ∧ e.common check_99fc5d1f9424_27.head = .yes ∧
      (∃ s ∈ check_99fc5d1f9424_27.items, matched check_99fc5d1f9424_27 e s = true) ∧
      (requiresAll check_99fc5d1f9424_27.mode = true → ∀ s ∈ check_99fc5d1f9424_27.items, accounted check_99fc5d1f9424_27 e s = true) :=
  confirmed_iff check_99fc5d1f9424_27 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第六条（节选）　县级以上人民政府有关部门履行下列相关职责：（一）财政部门负责辅警队伍建设所需经费的保障工作；（二）人力资源社会保障部门负责指导辅警的招聘、薪酬确定和工伤保险等社会保障工作；（三）退役军人事务部门负责因公（工）死亡符合烈士评定条件辅警的烈士评定审核审查及烈属抚恤工作；（四）医疗保障部门负责辅警的医疗保险管理工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d35b3c504bec_6 : Rule :=
  ⟨"县级以上人民政府有关部门履行下列相关职责：", .role, ["财政部门负责辅警队伍建设所需经费的保障工作", "人力资源社会保障部门负责指导辅警的招聘、薪酬确定和工伤保险等社会保障工作", "退役军人事务部门负责因公（工）死亡符合烈士评定条件辅警的烈士评定审核审查及烈属抚恤工作", "医疗保障部门负责辅警的医疗保险管理工作"]⟩
theorem rule_d35b3c504bec_6 (e : Evidence) :
    confirmed check_d35b3c504bec_6 e = true ↔ e.sameCase = true ∧ e.common check_d35b3c504bec_6.head = .yes ∧
      (∃ s ∈ check_d35b3c504bec_6.items, matched check_d35b3c504bec_6 e s = true) ∧
      (requiresAll check_d35b3c504bec_6.mode = true → ∀ s ∈ check_d35b3c504bec_6.items, accounted check_d35b3c504bec_6 e s = true) :=
  confirmed_iff check_d35b3c504bec_6 e
set_option maxRecDepth 4096 in
example : tests check_d35b3c504bec_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十条（节选）　参加辅警招聘人员应当符合下列条件：（一）具有中华人民共和国国籍；（二）遵守宪法、法律法规；（三）年满18周岁；（四）具有履行岗位职责所需的文化程度和资格技能条件；（五）身心健康、品行良好；（六）公安机关要求的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_d35b3c504bec_10 : Rule :=
  ⟨"参加辅警招聘人员应当符合下列条件：", .duty, ["具有中华人民共和国国籍", "遵守宪法、法律法规", "年满18周岁", "具有履行岗位职责所需的文化程度和资格技能条件", "身心健康、品行良好", "公安机关要求的其他条件"]⟩
theorem rule_d35b3c504bec_10 (e : Evidence) :
    confirmed check_d35b3c504bec_10 e = true ↔ e.sameCase = true ∧ e.common check_d35b3c504bec_10.head = .yes ∧
      (∃ s ∈ check_d35b3c504bec_10.items, matched check_d35b3c504bec_10 e s = true) ∧
      (requiresAll check_d35b3c504bec_10.mode = true → ∀ s ∈ check_d35b3c504bec_10.items, accounted check_d35b3c504bec_10 e s = true) :=
  confirmed_iff check_d35b3c504bec_10 e
set_option maxRecDepth 4096 in
example : tests check_d35b3c504bec_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十五条（节选）　辅警享有下列权利：（一）获得履行职责必要的工作条件；（二）依法获得工作报酬，享受国家规定的福利和社会保险待遇；（三）参加岗位培训；（四）对所在单位的工作提出意见和建议；（五）依法要求解除劳动合同;（六）法律法规规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_d35b3c504bec_15 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履行职责必要的工作条件", "依法获得工作报酬，享受国家规定的福利和社会保险待遇", "参加岗位培训", "对所在单位的工作提出意见和建议", "依法要求解除劳动合同", "法律法规规定和劳动合同约定的其他权利"]⟩
theorem rule_d35b3c504bec_15 (e : Evidence) :
    confirmed check_d35b3c504bec_15 e = true ↔ e.sameCase = true ∧ e.common check_d35b3c504bec_15.head = .yes ∧
      (∃ s ∈ check_d35b3c504bec_15.items, matched check_d35b3c504bec_15 e s = true) ∧
      (requiresAll check_d35b3c504bec_15.mode = true → ∀ s ∈ check_d35b3c504bec_15.items, accounted check_d35b3c504bec_15 e s = true) :=
  confirmed_iff check_d35b3c504bec_15 e
set_option maxRecDepth 4096 in
example : tests check_d35b3c504bec_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十六条（节选）　辅警应当履行下列义务：（一）服从公安机关管理，听从人民警察指挥；（二）学习政治理论和业务知识，提高工作能力；（三）严守工作纪律，保守秘密；（四）忠于职守，文明履职、规范执勤；（五）法律法规规定和劳动合同约定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_d35b3c504bec_16 : Rule :=
  ⟨"辅警应当履行下列义务：", .duty, ["服从公安机关管理，听从人民警察指挥", "学习政治理论和业务知识，提高工作能力", "严守工作纪律，保守秘密", "忠于职守，文明履职、规范执勤", "法律法规规定和劳动合同约定的其他义务"]⟩
theorem rule_d35b3c504bec_16 (e : Evidence) :
    confirmed check_d35b3c504bec_16 e = true ↔ e.sameCase = true ∧ e.common check_d35b3c504bec_16.head = .yes ∧
      (∃ s ∈ check_d35b3c504bec_16.items, matched check_d35b3c504bec_16 e s = true) ∧
      (requiresAll check_d35b3c504bec_16.mode = true → ∀ s ∈ check_d35b3c504bec_16.items, accounted check_d35b3c504bec_16 e s = true) :=
  confirmed_iff check_d35b3c504bec_16 e
set_option maxRecDepth 4096 in
example : tests check_d35b3c504bec_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十条（节选）　根据当事人的申请，公证机构办理下列公证事项：（一）合同；（二）继承；（三）委托、声明、赠与、遗嘱；（四）财产分割；（五）招标投标、拍卖；（六）婚姻状况、亲属关系、收养关系；（七）出生、生存、死亡、身份、经历、学历、学位、职务、职称、有无违法犯罪记录；（八）公司章程；（九）保全证据；（十）文书上的签名、印鉴、日期，文书的副本、影印本与原本相符；（十一）当事人自愿申请办理的其他公证事项。
连续编号分项核对·列举事项的分项归属
-/
def check_84a55c1379d8_10 : Rule :=
  ⟨"根据当事人的申请，公证机构办理下列公证事项：", .candidate, ["合同", "继承", "委托、声明、赠与、遗嘱", "财产分割", "招标投标、拍卖", "婚姻状况、亲属关系、收养关系", "出生、生存、死亡、身份、经历、学历、学位、职务、职称、有无违法犯罪记录", "公司章程", "保全证据", "文书上的签名、印鉴、日期，文书的副本、影印本与原本相符", "当事人自愿申请办理的其他公证事项"]⟩
theorem rule_84a55c1379d8_10 (e : Evidence) :
    confirmed check_84a55c1379d8_10 e = true ↔ e.sameCase = true ∧ e.common check_84a55c1379d8_10.head = .yes ∧
      (∃ s ∈ check_84a55c1379d8_10.items, matched check_84a55c1379d8_10 e s = true) ∧
      (requiresAll check_84a55c1379d8_10.mode = true → ∀ s ∈ check_84a55c1379d8_10.items, accounted check_84a55c1379d8_10 e s = true) :=
  confirmed_iff check_84a55c1379d8_10 e
set_option maxRecDepth 4096 in
example : tests check_84a55c1379d8_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十二条（节选）　在公路及公路用地范围内，禁止下列行为：（一）挖沟、截水、取土、采石，利用公路、公路边沟进行灌溉或者排放污水（物），填埋、堵塞、损坏公路排水设施，利用桥涵、边沟筑坝蓄水，设置闸门；（二）打场晒粮，堆放物料，倾倒垃圾、废料，放养牲畜，积肥，制坯，种植作物，燃烧物品；（三）设置电杆、变压器及其他类似设施；（四）摆摊设点，占道经营，乱停乱放车辆；（五）其他违法利用、侵占以及危及公路安全畅通的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_1db3dfbe6d54_12 : Rule :=
  ⟨"在公路及公路用地范围内，禁止下列行为：", .prohibited, ["挖沟、截水、取土、采石，利用公路、公路边沟进行灌溉或者排放污水（物），填埋、堵塞、损坏公路排水设施，利用桥涵、边沟筑坝蓄水，设置闸门", "打场晒粮，堆放物料，倾倒垃圾、废料，放养牲畜，积肥，制坯，种植作物，燃烧物品", "设置电杆、变压器及其他类似设施", "摆摊设点，占道经营，乱停乱放车辆", "其他违法利用、侵占以及危及公路安全畅通的行为"]⟩
theorem rule_1db3dfbe6d54_12 (e : Evidence) :
    confirmed check_1db3dfbe6d54_12 e = true ↔ e.sameCase = true ∧ e.common check_1db3dfbe6d54_12.head = .yes ∧
      (∃ s ∈ check_1db3dfbe6d54_12.items, matched check_1db3dfbe6d54_12 e s = true) ∧
      (requiresAll check_1db3dfbe6d54_12.mode = true → ∀ s ∈ check_1db3dfbe6d54_12.items, accounted check_1db3dfbe6d54_12 e s = true) :=
  confirmed_iff check_1db3dfbe6d54_12 e
set_option maxRecDepth 4096 in
example : tests check_1db3dfbe6d54_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十八条（节选）　农业机械安全监督管理执法人员进行农业机械安全监督检查时，可以采取下列措施：（一）向有关单位和个人了解情况，查阅、复制有关资料；（二）查验拖拉机、联合收割机证书、牌照以及有关操作证件；（三）检查危及人身、财产安全的农业机械的安全状况，对存在重大事故隐患的农业机械，责令当事人立即停止作业或者停止农业机械的转移，并进行维修；（四）责令农业机械操作人员改正违规操作行为。
连续编号分项核对·列举事项的分项归属
-/
def check_d56eaefacec4_28 : Rule :=
  ⟨"农业机械安全监督管理执法人员进行农业机械安全监督检查时，可以采取下列措施：", .candidate, ["向有关单位和个人了解情况，查阅、复制有关资料", "查验拖拉机、联合收割机证书、牌照以及有关操作证件", "检查危及人身、财产安全的农业机械的安全状况，对存在重大事故隐患的农业机械，责令当事人立即停止作业或者停止农业机械的转移，并进行维修", "责令农业机械操作人员改正违规操作行为"]⟩
theorem rule_d56eaefacec4_28 (e : Evidence) :
    confirmed check_d56eaefacec4_28 e = true ↔ e.sameCase = true ∧ e.common check_d56eaefacec4_28.head = .yes ∧
      (∃ s ∈ check_d56eaefacec4_28.items, matched check_d56eaefacec4_28 e s = true) ∧
      (requiresAll check_d56eaefacec4_28.mode = true → ∀ s ∈ check_d56eaefacec4_28.items, accounted check_d56eaefacec4_28 e s = true) :=
  confirmed_iff check_d56eaefacec4_28 e
set_option maxRecDepth 4096 in
example : tests check_d56eaefacec4_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十二条（节选）　任何单位和个人不得实施下列行为：（一）在农村公路上堆放物料、设置障碍、挖沟引水或者打场晒粮、倾倒垃圾、排放污物等；（二）损毁、擅自移动、涂改农村公路标志或者擅自设置其他标志；（三）在公路用地范围内挖砂、采石、取土等；（四）在农村公路建筑控制区内新建、扩建永久性非公路防护、养护需要的建筑物和地面构筑物；（五）在公路建筑控制区外修建遮挡公路标志、妨碍安全视距的建筑物、地面构筑物以及其他设施。
连续编号分项核对·列举禁令的行为命中
-/
def check_3fc55f51e8dd_22 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .prohibited, ["在农村公路上堆放物料、设置障碍、挖沟引水或者打场晒粮、倾倒垃圾、排放污物等", "损毁、擅自移动、涂改农村公路标志或者擅自设置其他标志", "在公路用地范围内挖砂、采石、取土等", "在农村公路建筑控制区内新建、扩建永久性非公路防护、养护需要的建筑物和地面构筑物", "在公路建筑控制区外修建遮挡公路标志、妨碍安全视距的建筑物、地面构筑物以及其他设施"]⟩
theorem rule_3fc55f51e8dd_22 (e : Evidence) :
    confirmed check_3fc55f51e8dd_22 e = true ↔ e.sameCase = true ∧ e.common check_3fc55f51e8dd_22.head = .yes ∧
      (∃ s ∈ check_3fc55f51e8dd_22.items, matched check_3fc55f51e8dd_22 e s = true) ∧
      (requiresAll check_3fc55f51e8dd_22.mode = true → ∀ s ∈ check_3fc55f51e8dd_22.items, accounted check_3fc55f51e8dd_22 e s = true) :=
  confirmed_iff check_3fc55f51e8dd_22 e
set_option maxRecDepth 4096 in
example : tests check_3fc55f51e8dd_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十七条（节选）　有下列情形之一者，为无效承包合同：（一）违反法律、法规和国家有关规定的；（二）损害国家、集体和社会公共利益的；（三）违背集体经济组织章程、村民大会或者村民代表大会决议的；（四）采取欺诈、胁迫或者仗权垄断以及其他不正当手段签订的；（五）发包方无权发包的。
连续编号分项核对·择一事由的触发
-/
def check_5a3e4f3f5065_17 : Rule :=
  ⟨"有下列情形之一者，为无效承包合同：", .reason, ["违反法律、法规和国家有关规定的", "损害国家、集体和社会公共利益的", "违背集体经济组织章程、村民大会或者村民代表大会决议的", "采取欺诈、胁迫或者仗权垄断以及其他不正当手段签订的", "发包方无权发包的"]⟩
theorem rule_5a3e4f3f5065_17 (e : Evidence) :
    confirmed check_5a3e4f3f5065_17 e = true ↔ e.sameCase = true ∧ e.common check_5a3e4f3f5065_17.head = .yes ∧
      (∃ s ∈ check_5a3e4f3f5065_17.items, matched check_5a3e4f3f5065_17 e s = true) ∧
      (requiresAll check_5a3e4f3f5065_17.mode = true → ∀ s ∈ check_5a3e4f3f5065_17.items, accounted check_5a3e4f3f5065_17 e s = true) :=
  confirmed_iff check_5a3e4f3f5065_17 e
set_option maxRecDepth 4096 in
example : tests check_5a3e4f3f5065_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第十四条（节选）　创业和就业公共服务机构按照国家规定免费为劳动者提供以下服务：（一）创业就业政策法规咨询；（二）创业项目推介；（三）创业指导、职业指导和职业介绍服务；（四）职业供求信息、市场工资指导价位和职业培训信息发布；（五）公益性就业岗位信息；（六）对就业困难人员实施就业援助；（七）办理就业登记、失业登记等事务；（八）为符合条件的创业者和中小企业提供小额贷款担保服务；（九）其他创业和就业公共服务。
连续编号分项核对·列举事项的分项归属
-/
def check_5f8ced0e476d_14 : Rule :=
  ⟨"创业和就业公共服务机构按照国家规定免费为劳动者提供以下服务：", .candidate, ["创业就业政策法规咨询", "创业项目推介", "创业指导、职业指导和职业介绍服务", "职业供求信息、市场工资指导价位和职业培训信息发布", "公益性就业岗位信息", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "为符合条件的创业者和中小企业提供小额贷款担保服务", "其他创业和就业公共服务"]⟩
theorem rule_5f8ced0e476d_14 (e : Evidence) :
    confirmed check_5f8ced0e476d_14 e = true ↔ e.sameCase = true ∧ e.common check_5f8ced0e476d_14.head = .yes ∧
      (∃ s ∈ check_5f8ced0e476d_14.items, matched check_5f8ced0e476d_14 e s = true) ∧
      (requiresAll check_5f8ced0e476d_14.mode = true → ∀ s ∈ check_5f8ced0e476d_14.items, accounted check_5f8ced0e476d_14 e s = true) :=
  confirmed_iff check_5f8ced0e476d_14 e
set_option maxRecDepth 4096 in
example : tests check_5f8ced0e476d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十七条（节选）　司法鉴定人享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问有关当事人、证人等；（二）要求鉴定委托人提供鉴定所需要的鉴定材料；（三）进行鉴定所必需的检验、检查和模拟实验；（四）拒绝接受不合法、不具备鉴定条件或者超出登记执业类别的鉴定委托；（五）拒绝解决、回答与司法鉴定无关的问题；（六）在与其他司法鉴定人意见不一致时保留意见；（七）获得合法报酬和依法获得出庭保障；（八）接受岗前培训和继续教育；（九）因出庭作证，本人或者其近亲属人身安全和自由受到威胁或者伤害时，有权请求司法机关保护；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_9325cd749710_17 : Rule :=
  ⟨"司法鉴定人享有下列权利：", .candidate, ["了解、查阅与鉴定事项有关的情况和资料，询问有关当事人、证人等", "要求鉴定委托人提供鉴定所需要的鉴定材料", "进行鉴定所必需的检验、检查和模拟实验", "拒绝接受不合法、不具备鉴定条件或者超出登记执业类别的鉴定委托", "拒绝解决、回答与司法鉴定无关的问题", "在与其他司法鉴定人意见不一致时保留意见", "获得合法报酬和依法获得出庭保障", "接受岗前培训和继续教育", "因出庭作证，本人或者其近亲属人身安全和自由受到威胁或者伤害时，有权请求司法机关保护", "法律、法规规定的其他权利"]⟩
theorem rule_9325cd749710_17 (e : Evidence) :
    confirmed check_9325cd749710_17 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_17.head = .yes ∧
      (∃ s ∈ check_9325cd749710_17.items, matched check_9325cd749710_17 e s = true) ∧
      (requiresAll check_9325cd749710_17.mode = true → ∀ s ∈ check_9325cd749710_17.items, accounted check_9325cd749710_17 e s = true) :=
  confirmed_iff check_9325cd749710_17 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十四条（节选）　有下列情形之一的鉴定委托，司法鉴定机构不得受理：（一）委托鉴定事项超出本鉴定机构业务范围的；（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法的；（三）鉴定用途不合法或者违背社会公序良俗的；（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的；（五）鉴定要求超出本机构技术条件或者鉴定能力的；（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；（七）不符合法律、法规规定的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_9325cd749710_24 : Rule :=
  ⟨"有下列情形之一的鉴定委托，司法鉴定机构不得受理：", .prohibited, ["委托鉴定事项超出本鉴定机构业务范围的", "发现鉴定材料不真实、不完整、不充分或者取得方式不合法的", "鉴定用途不合法或者违背社会公序良俗的", "鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范的", "鉴定要求超出本机构技术条件或者鉴定能力的", "委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的", "不符合法律、法规规定的其他情形"]⟩
theorem rule_9325cd749710_24 (e : Evidence) :
    confirmed check_9325cd749710_24 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_24.head = .yes ∧
      (∃ s ∈ check_9325cd749710_24.items, matched check_9325cd749710_24 e s = true) ∧
      (requiresAll check_9325cd749710_24.mode = true → ∀ s ∈ check_9325cd749710_24.items, accounted check_9325cd749710_24 e s = true) :=
  confirmed_iff check_9325cd749710_24 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十五条（节选）　司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督、检查：（一）遵守法律、法规和规章情况；（二）遵守职业道德和职业纪律情况；（三）遵守司法鉴定程序、技术标准和技术操作规范等情况；（四）制定和执行管理制度情况；（五）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_9325cd749710_35 : Rule :=
  ⟨"司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督、检查：", .candidate, ["遵守法律、法规和规章情况", "遵守职业道德和职业纪律情况", "遵守司法鉴定程序、技术标准和技术操作规范等情况", "制定和执行管理制度情况", "法律、法规规定的其他事项"]⟩
theorem rule_9325cd749710_35 (e : Evidence) :
    confirmed check_9325cd749710_35 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_35.head = .yes ∧
      (∃ s ∈ check_9325cd749710_35.items, matched check_9325cd749710_35 e s = true) ∧
      (requiresAll check_9325cd749710_35.mode = true → ∀ s ∈ check_9325cd749710_35.items, accounted check_9325cd749710_35 e s = true) :=
  confirmed_iff check_9325cd749710_35 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十三条（节选）　司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门责令改正，给予警告：（一）超出登记的司法鉴定业务范围或者执业类别从事司法鉴定业务的；（二）同时在两个以上司法鉴定机构执业的；（三）司法鉴定人私自接受司法鉴定委托的；（四）违反回避规定的；（五）法律、行政法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_9325cd749710_43 : Rule :=
  ⟨"司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门责令改正，给予警告：", .reason, ["超出登记的司法鉴定业务范围或者执业类别从事司法鉴定业务的", "同时在两个以上司法鉴定机构执业的", "司法鉴定人私自接受司法鉴定委托的", "违反回避规定的", "法律、行政法规规定的其他情形"]⟩
theorem rule_9325cd749710_43 (e : Evidence) :
    confirmed check_9325cd749710_43 e = true ↔ e.sameCase = true ∧ e.common check_9325cd749710_43.head = .yes ∧
      (∃ s ∈ check_9325cd749710_43.items, matched check_9325cd749710_43 e s = true) ∧
      (requiresAll check_9325cd749710_43.mode = true → ∀ s ∈ check_9325cd749710_43.items, accounted check_9325cd749710_43 e s = true) :=
  confirmed_iff check_9325cd749710_43 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十一条（节选）　国土空间详细规划应当按照下列规定组织编制、审批：（一）城镇开发边界内详细规划，由设区的市、县（市）人民政府自然资源主管部门组织编制的，经本级人民政府批准后，报同级人民代表大会常务委员会和上一级人民政府备案；由乡镇人民政府组织编制的，报县级人民政府审批；（二）城镇开发边界外村庄规划由乡镇人民政府组织编制，经村民会议或者村民代表会议讨论同意，报县级人民政府审批；（三）风景名胜区等特殊区域详细规划按照法律、法规以及自治区相关规定编制、审批。
连续编号分项核对·列举事项的分项归属
-/
def check_2621b1950e60_21 : Rule :=
  ⟨"国土空间详细规划应当按照下列规定组织编制、审批：", .candidate, ["城镇开发边界内详细规划，由设区的市、县（市）人民政府自然资源主管部门组织编制的，经本级人民政府批准后，报同级人民代表大会常务委员会和上一级人民政府备案；由乡镇人民政府组织编制的，报县级人民政府审批", "城镇开发边界外村庄规划由乡镇人民政府组织编制，经村民会议或者村民代表会议讨论同意，报县级人民政府审批", "风景名胜区等特殊区域详细规划按照法律、法规以及自治区相关规定编制、审批"]⟩
theorem rule_2621b1950e60_21 (e : Evidence) :
    confirmed check_2621b1950e60_21 e = true ↔ e.sameCase = true ∧ e.common check_2621b1950e60_21.head = .yes ∧
      (∃ s ∈ check_2621b1950e60_21.items, matched check_2621b1950e60_21 e s = true) ∧
      (requiresAll check_2621b1950e60_21.mode = true → ∀ s ∈ check_2621b1950e60_21.items, accounted check_2621b1950e60_21 e s = true) :=
  confirmed_iff check_2621b1950e60_21 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十七条（节选）　建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查：（一）土壤污染状况普查、详查和监测、现场检查发现存在土壤污染风险的；（二）用途拟变更为居住、公共管理与公共服务用地的；（三）用途拟变更为农产品、食品生产加工、储存用地或者农用地的；（四）土壤污染重点监管单位生产经营用地用途拟变更或者土地使用权拟收回、转让的；（五）有色金属冶炼、石油开采、石油加工、化工、焦化、电镀、制革、制药等可能造成土壤污染的企业，以及污水处理厂、垃圾填埋场、危险废物处置场等关停搬迁的；（六）法律、法规规定的其它情形。
连续编号分项核对·择一事由的触发
-/
def check_92d345c53998_37 : Rule :=
  ⟨"建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查：", .reason, ["土壤污染状况普查、详查和监测、现场检查发现存在土壤污染风险的", "用途拟变更为居住、公共管理与公共服务用地的", "用途拟变更为农产品、食品生产加工、储存用地或者农用地的", "土壤污染重点监管单位生产经营用地用途拟变更或者土地使用权拟收回、转让的", "有色金属冶炼、石油开采、石油加工、化工、焦化、电镀、制革、制药等可能造成土壤污染的企业，以及污水处理厂、垃圾填埋场、危险废物处置场等关停搬迁的", "法律、法规规定的其它情形"]⟩
theorem rule_92d345c53998_37 (e : Evidence) :
    confirmed check_92d345c53998_37 e = true ↔ e.sameCase = true ∧ e.common check_92d345c53998_37.head = .yes ∧
      (∃ s ∈ check_92d345c53998_37.items, matched check_92d345c53998_37 e s = true) ∧
      (requiresAll check_92d345c53998_37.mode = true → ∀ s ∈ check_92d345c53998_37.items, accounted check_92d345c53998_37 e s = true) :=
  confirmed_iff check_92d345c53998_37 e
set_option maxRecDepth 4096 in
example : tests check_92d345c53998_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十三条（节选）　有下列情形之一的，可以动用储备粮：（一）本行政区域内粮食明显供不应求或者市场价格异常波动；（二）发生重大自然灾害或者其他突发事件，需要动用储备粮的；（三）县级以上人民政府认为需要动用储备粮的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_1fdda9137c3d_33 : Rule :=
  ⟨"有下列情形之一的，可以动用储备粮：", .reason, ["本行政区域内粮食明显供不应求或者市场价格异常波动", "发生重大自然灾害或者其他突发事件，需要动用储备粮的", "县级以上人民政府认为需要动用储备粮的其他情形"]⟩
theorem rule_1fdda9137c3d_33 (e : Evidence) :
    confirmed check_1fdda9137c3d_33 e = true ↔ e.sameCase = true ∧ e.common check_1fdda9137c3d_33.head = .yes ∧
      (∃ s ∈ check_1fdda9137c3d_33.items, matched check_1fdda9137c3d_33 e s = true) ∧
      (requiresAll check_1fdda9137c3d_33.mode = true → ∀ s ∈ check_1fdda9137c3d_33.items, accounted check_1fdda9137c3d_33 e s = true) :=
  confirmed_iff check_1fdda9137c3d_33 e
set_option maxRecDepth 4096 in
example : tests check_1fdda9137c3d_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十七条（节选）　城市绿化管理工作实行行业管理、部门管理与单位、群众管理相结合的原则，并按下列规定负责管理：（一）城市的公共绿地、生产绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，由城市绿化行政主管部门管理；（二）各单位附属绿地和生活区的绿化以及单位自建的公园、苗圃等由本单位管理；（三）居住区的绿化，由居住区物业管理机构负责或者由城市绿化行政主管部门根据实际情况确定的单位管理；（四）公路、铁路、河道、沟渠两侧的绿化，分别由其主管部门管理；（五）城市居民在居住的庭院内种植的树木，归个人所有和管理。
连续编号分项核对·列举事项的分项归属
-/
def check_b31bf001f97b_17 : Rule :=
  ⟨"城市绿化管理工作实行行业管理、部门管理与单位、群众管理相结合的原则，并按下列规定负责管理：", .candidate, ["城市的公共绿地、生产绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，由城市绿化行政主管部门管理", "各单位附属绿地和生活区的绿化以及单位自建的公园、苗圃等由本单位管理", "居住区的绿化，由居住区物业管理机构负责或者由城市绿化行政主管部门根据实际情况确定的单位管理", "公路、铁路、河道、沟渠两侧的绿化，分别由其主管部门管理", "城市居民在居住的庭院内种植的树木，归个人所有和管理"]⟩
theorem rule_b31bf001f97b_17 (e : Evidence) :
    confirmed check_b31bf001f97b_17 e = true ↔ e.sameCase = true ∧ e.common check_b31bf001f97b_17.head = .yes ∧
      (∃ s ∈ check_b31bf001f97b_17.items, matched check_b31bf001f97b_17 e s = true) ∧
      (requiresAll check_b31bf001f97b_17.mode = true → ∀ s ∈ check_b31bf001f97b_17.items, accounted check_b31bf001f97b_17 e s = true) :=
  confirmed_iff check_b31bf001f97b_17 e
set_option maxRecDepth 4096 in
example : tests check_b31bf001f97b_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十一条（节选）　禁止生产经营下列乳制品：（一）腐败变质、混有异物、掺假掺杂或者感官性状异常的；（二）被包装材料、容器、运输工具等污染的；（三）标注虚假生产日期、保质期或者超过保质期的；（四）用非食品原料生产的或者添加食品添加剂以外的化学物质和其他危害人体健康物质的；（五）营养成分不符合食品安全标准的专供婴幼儿和其他特定人群食用的；（六）其他不符合法律、法规或者食品安全标准的。
连续编号分项核对·列举禁令的行为命中
-/
def check_ebafe9aca48f_31 : Rule :=
  ⟨"禁止生产经营下列乳制品：", .prohibited, ["腐败变质、混有异物、掺假掺杂或者感官性状异常的", "被包装材料、容器、运输工具等污染的", "标注虚假生产日期、保质期或者超过保质期的", "用非食品原料生产的或者添加食品添加剂以外的化学物质和其他危害人体健康物质的", "营养成分不符合食品安全标准的专供婴幼儿和其他特定人群食用的", "其他不符合法律、法规或者食品安全标准的"]⟩
theorem rule_ebafe9aca48f_31 (e : Evidence) :
    confirmed check_ebafe9aca48f_31 e = true ↔ e.sameCase = true ∧ e.common check_ebafe9aca48f_31.head = .yes ∧
      (∃ s ∈ check_ebafe9aca48f_31.items, matched check_ebafe9aca48f_31 e s = true) ∧
      (requiresAll check_ebafe9aca48f_31.mode = true → ∀ s ∈ check_ebafe9aca48f_31.items, accounted check_ebafe9aca48f_31 e s = true) :=
  confirmed_iff check_ebafe9aca48f_31 e
set_option maxRecDepth 4096 in
example : tests check_ebafe9aca48f_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十六条（节选）　生产经营单位作出下列涉及安全生产的经营决策，应当听取安全生产管理机构以及安全生产管理人员的意见，如实记录意见听取情况：（一）安全生产投入计划；（二）新建、改建、扩建工程项目计划；（三）重大设备、设施、工艺流程变更计划；（四）生产经营布局调整计划；（五）生产经营项目、场所、设备的发包或者出租计划；（六）其他涉及安全生产的经营决策。
连续编号分项核对·列举事项的分项归属
-/
def check_8f7023be3ad0_26 : Rule :=
  ⟨"生产经营单位作出下列涉及安全生产的经营决策，应当听取安全生产管理机构以及安全生产管理人员的意见，如实记录意见听取情况：", .candidate, ["安全生产投入计划", "新建、改建、扩建工程项目计划", "重大设备、设施、工艺流程变更计划", "生产经营布局调整计划", "生产经营项目、场所、设备的发包或者出租计划", "其他涉及安全生产的经营决策"]⟩
theorem rule_8f7023be3ad0_26 (e : Evidence) :
    confirmed check_8f7023be3ad0_26 e = true ↔ e.sameCase = true ∧ e.common check_8f7023be3ad0_26.head = .yes ∧
      (∃ s ∈ check_8f7023be3ad0_26.items, matched check_8f7023be3ad0_26 e s = true) ∧
      (requiresAll check_8f7023be3ad0_26.mode = true → ∀ s ∈ check_8f7023be3ad0_26.items, accounted check_8f7023be3ad0_26 e s = true) :=
  confirmed_iff check_8f7023be3ad0_26 e
set_option maxRecDepth 4096 in
example : tests check_8f7023be3ad0_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十二条（节选）　宗教团体应当依法依章程开展工作，履行下列职能：（一）协助人民政府宣传贯彻落实法律、法规、规章和政策，维护信教公民合法权益，教育引导宗教界人士和信教公民正确处理国法与教规关系，增强国家意识、公民意识、法治意识；（二）指导开展习近平新时代中国特色社会主义思想、国旗、宪法和法律法规、社会主义核心价值观、中华优秀传统文化进宗教活动场所活动，教育引导信教公民增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，铸牢中华民族共同体意识；（三）按照权限认定、管理宗教教职人员，实行考试、考核、培训、备案管理，指导宗教教职人员依法依规开展宗教教务活动，建立完善宗教教职人员行为规范，健全宗教教职人员违规惩戒、公示通报机制，建立监督举报平台；（四）开展宗教典籍研究，编写讲经布道范本，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释；（五）开展宗教文化研究，弘扬中华优秀传统文化，自觉革除陈规陋习，引导信教公民移风易俗，形成健康文明的生活习俗；（六）开展宗教教职人员教育培训，加强政治教育、法治教育、文化教育、宗教教育，提高宗教教职人员综合素质，培养精通宗教经典教义和中华优秀传统文化的宗教教职人员；（七）法律、法规、规章规定的其他职能。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_cb084507879e_12 : Rule :=
  ⟨"宗教团体应当依法依章程开展工作，履行下列职能：", .role, ["协助人民政府宣传贯彻落实法律、法规、规章和政策，维护信教公民合法权益，教育引导宗教界人士和信教公民正确处理国法与教规关系，增强国家意识、公民意识、法治意识", "指导开展习近平新时代中国特色社会主义思想、国旗、宪法和法律法规、社会主义核心价值观、中华优秀传统文化进宗教活动场所活动，教育引导信教公民增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，铸牢中华民族共同体意识", "按照权限认定、管理宗教教职人员，实行考试、考核、培训、备案管理，指导宗教教职人员依法依规开展宗教教务活动，建立完善宗教教职人员行为规范，健全宗教教职人员违规惩戒、公示通报机制，建立监督举报平台", "开展宗教典籍研究，编写讲经布道范本，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释", "开展宗教文化研究，弘扬中华优秀传统文化，自觉革除陈规陋习，引导信教公民移风易俗，形成健康文明的生活习俗", "开展宗教教职人员教育培训，加强政治教育、法治教育、文化教育、宗教教育，提高宗教教职人员综合素质，培养精通宗教经典教义和中华优秀传统文化的宗教教职人员", "法律、法规、规章规定的其他职能"]⟩
theorem rule_cb084507879e_12 (e : Evidence) :
    confirmed check_cb084507879e_12 e = true ↔ e.sameCase = true ∧ e.common check_cb084507879e_12.head = .yes ∧
      (∃ s ∈ check_cb084507879e_12.items, matched check_cb084507879e_12 e s = true) ∧
      (requiresAll check_cb084507879e_12.mode = true → ∀ s ∈ check_cb084507879e_12.items, accounted check_cb084507879e_12 e s = true) :=
  confirmed_iff check_cb084507879e_12 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十四条（节选）　宗教团体的下列事项，应当书面报告同级宗教事务部门：（一）工作规划、年度工作计划、年度工作总结；（二）大额财务支出、重大资产处置、重大建设工程项目；（三）成立分支机构、代表机构、社会组织以及经济实体；（四）发生安全事故，造成人员伤亡或者财产损失情况；（五）影响本团体正常开展工作的矛盾、纠纷；（六）发生重大违法违规问题；（七）宗教团体负责人因赴自治区外参加会议、培训学习等原因离开自治区的；（八）法律、法规和规章规定的其他应当报告的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_cb084507879e_14 : Rule :=
  ⟨"宗教团体的下列事项，应当书面报告同级宗教事务部门：", .candidate, ["工作规划、年度工作计划、年度工作总结", "大额财务支出、重大资产处置、重大建设工程项目", "成立分支机构、代表机构、社会组织以及经济实体", "发生安全事故，造成人员伤亡或者财产损失情况", "影响本团体正常开展工作的矛盾、纠纷", "发生重大违法违规问题", "宗教团体负责人因赴自治区外参加会议、培训学习等原因离开自治区的", "法律、法规和规章规定的其他应当报告的事项"]⟩
theorem rule_cb084507879e_14 (e : Evidence) :
    confirmed check_cb084507879e_14 e = true ↔ e.sameCase = true ∧ e.common check_cb084507879e_14.head = .yes ∧
      (∃ s ∈ check_cb084507879e_14.items, matched check_cb084507879e_14 e s = true) ∧
      (requiresAll check_cb084507879e_14.mode = true → ∀ s ∈ check_cb084507879e_14.items, accounted check_cb084507879e_14 e s = true) :=
  confirmed_iff check_cb084507879e_14 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十二条（节选）　本办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b4591d5a5cb1_22 : Rule :=
  ⟨"本办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_b4591d5a5cb1_22 (e : Evidence) :
    confirmed check_b4591d5a5cb1_22 e = true ↔ e.sameCase = true ∧ e.common check_b4591d5a5cb1_22.head = .yes ∧
      (∃ s ∈ check_b4591d5a5cb1_22.items, matched check_b4591d5a5cb1_22 e s = true) ∧
      (requiresAll check_b4591d5a5cb1_22.mode = true → ∀ s ∈ check_b4591d5a5cb1_22.items, accounted check_b4591d5a5cb1_22 e s = true) :=
  confirmed_iff check_b4591d5a5cb1_22 e
set_option maxRecDepth 4096 in
example : tests check_b4591d5a5cb1_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第八条（节选）　居民委员会履行下列职责：（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；（二）支持和引导居民践行社会主义核心价值观，遵循公序良俗，摒除陈规陋习，倡导居民在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式；（三）支持和引导居民铸牢中华民族共同体意识，增进团结、互相尊重、互相帮助，维护、巩固和发展平等团结互助和谐的社会主义民族关系；（四）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民；（五）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；（六）协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；（七）支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务；（八）指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；（九）协助人民政府或者街道办事处做好与居民利益有关的其他工作；（十）向人民政府或者街道办事处反映居民的意见、要求和提出建议；（十一）其他依法应当履行的职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_db5c74670888_8 : Rule :=
  ⟨"居民委员会履行下列职责：", .role, ["宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益", "支持和引导居民践行社会主义核心价值观，遵循公序良俗，摒除陈规陋习，倡导居民在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式", "支持和引导居民铸牢中华民族共同体意识，增进团结、互相尊重、互相帮助，维护、巩固和发展平等团结互助和谐的社会主义民族关系", "办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民", "调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁", "协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作", "支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务", "指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷", "协助人民政府或者街道办事处做好与居民利益有关的其他工作", "向人民政府或者街道办事处反映居民的意见、要求和提出建议", "其他依法应当履行的职责"]⟩
theorem rule_db5c74670888_8 (e : Evidence) :
    confirmed check_db5c74670888_8 e = true ↔ e.sameCase = true ∧ e.common check_db5c74670888_8.head = .yes ∧
      (∃ s ∈ check_db5c74670888_8.items, matched check_db5c74670888_8 e s = true) ∧
      (requiresAll check_db5c74670888_8.mode = true → ∀ s ∈ check_db5c74670888_8.items, accounted check_db5c74670888_8 e s = true) :=
  confirmed_iff check_db5c74670888_8 e
set_option maxRecDepth 4096 in
example : tests check_db5c74670888_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十九条（节选）　违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：（一）妨碍工会组织职工通过职工代表大会和其他形式依法行使民主权利的；（二）非法撤销、合并工会组织的；（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；（四）无正当理由拒绝或者拖延进行平等协商的；（五）擅自改变工会所属企业、事业单位隶属关系的；（六）其他侵犯工会和工会工作人员合法权益的情形。
连续编号分项核对·择一事由的触发
-/
def check_14a8966173ab_49 : Rule :=
  ⟨"违反本办法规定，有下列情形之一的，由县级以上人民政府责令改正，依法处理：", .reason, ["妨碍工会组织职工通过职工代表大会和其他形式依法行使民主权利的", "非法撤销、合并工会组织的", "妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的", "无正当理由拒绝或者拖延进行平等协商的", "擅自改变工会所属企业、事业单位隶属关系的", "其他侵犯工会和工会工作人员合法权益的情形"]⟩
theorem rule_14a8966173ab_49 (e : Evidence) :
    confirmed check_14a8966173ab_49 e = true ↔ e.sameCase = true ∧ e.common check_14a8966173ab_49.head = .yes ∧
      (∃ s ∈ check_14a8966173ab_49.items, matched check_14a8966173ab_49 e s = true) ∧
      (requiresAll check_14a8966173ab_49.mode = true → ∀ s ∈ check_14a8966173ab_49.items, accounted check_14a8966173ab_49 e s = true) :=
  confirmed_iff check_14a8966173ab_49 e
set_option maxRecDepth 4096 in
example : tests check_14a8966173ab_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第七条（节选）　村民委员会履行下列职责：（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动村民履行法律规定的义务，维护村民的合法权益；（二）支持和引导村民践行社会主义核心价值观，遵循公序良俗，摒除陈规陋习，倡导村民在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式，培育文明乡风；（三）支持和引导村民铸牢中华民族共同体意识，增进团结、互相尊重、互相帮助，维护、巩固和发展平等团结互助和谐的社会主义民族关系；（四）发展文化教育，普及科技知识，促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民；（五）办理本村的公共事务和公益事业，开展便民利民的服务活动；（六）召集村民会议、村民代表会议，执行村民会议和村民代表会议的决定、决议，组织实施村民自治章程和村规民约；（七）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；（八）尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益；（九）依照法律规定，引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设；（十）协助维护社会治安，协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；（十一）支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务；（十二）向人民政府反映村民的意见、要求和提出建议；（十三）其他依法应当履行的职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9726ff218fbc_7 : Rule :=
  ⟨"村民委员会履行下列职责：", .role, ["宣传宪法、法律、法规，宣传党和国家的政策，支持和推动村民履行法律规定的义务，维护村民的合法权益", "支持和引导村民践行社会主义核心价值观，遵循公序良俗，摒除陈规陋习，倡导村民在衣食住行、生活交往、婚丧嫁娶、礼仪习俗等方面追求现代文明方式，培育文明乡风", "支持和引导村民铸牢中华民族共同体意识，增进团结、互相尊重、互相帮助，维护、巩固和发展平等团结互助和谐的社会主义民族关系", "发展文化教育，普及科技知识，促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民", "办理本村的公共事务和公益事业，开展便民利民的服务活动", "召集村民会议、村民代表会议，执行村民会议和村民代表会议的决定、决议，组织实施村民自治章程和村规民约", "支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展", "尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益", "依照法律规定，引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设", "协助维护社会治安，协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作", "支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务", "向人民政府反映村民的意见、要求和提出建议", "其他依法应当履行的职责"]⟩
theorem rule_9726ff218fbc_7 (e : Evidence) :
    confirmed check_9726ff218fbc_7 e = true ↔ e.sameCase = true ∧ e.common check_9726ff218fbc_7.head = .yes ∧
      (∃ s ∈ check_9726ff218fbc_7.items, matched check_9726ff218fbc_7 e s = true) ∧
      (requiresAll check_9726ff218fbc_7.mode = true → ∀ s ∈ check_9726ff218fbc_7.items, accounted check_9726ff218fbc_7 e s = true) :=
  confirmed_iff check_9726ff218fbc_7 e
set_option maxRecDepth 4096 in
example : tests check_9726ff218fbc_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十五条（节选）　村民会议或者村民代表会议，每年对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员（以下称被评议人员）的下列情况进行民主评议：（一）遵守法律法规、贯彻执行党和国家的政策，实行民主选举、民主协商、民主决策、民主管理、民主监督情况；（二）执行村民会议、村民代表会议和村民委员会决定、决议情况；（三）分工任务完成情况；（四）遵纪守法、廉洁自律情况；（五）开展生产服务协调工作，促进本村生产建设和经济发展情况；（六）联系村民，为村民服务情况；（七）其他应当评议的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_9726ff218fbc_25 : Rule :=
  ⟨"村民会议或者村民代表会议，每年对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员（以下称被评议人员）的下列情况进行民主评议：", .candidate, ["遵守法律法规、贯彻执行党和国家的政策，实行民主选举、民主协商、民主决策、民主管理、民主监督情况", "执行村民会议、村民代表会议和村民委员会决定、决议情况", "分工任务完成情况", "遵纪守法、廉洁自律情况", "开展生产服务协调工作，促进本村生产建设和经济发展情况", "联系村民，为村民服务情况", "其他应当评议的情况"]⟩
theorem rule_9726ff218fbc_25 (e : Evidence) :
    confirmed check_9726ff218fbc_25 e = true ↔ e.sameCase = true ∧ e.common check_9726ff218fbc_25.head = .yes ∧
      (∃ s ∈ check_9726ff218fbc_25.items, matched check_9726ff218fbc_25 e s = true) ∧
      (requiresAll check_9726ff218fbc_25.mode = true → ∀ s ∈ check_9726ff218fbc_25.items, accounted check_9726ff218fbc_25 e s = true) :=
  confirmed_iff check_9726ff218fbc_25 e
set_option maxRecDepth 4096 in
example : tests check_9726ff218fbc_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第九条（节选）　各级人民政府应当采取下列措施，预防和减轻水土流失：（一）免耕、等高耕作、轮耕轮作、草田轮作、间作套种等；（二）禁牧封育、植树种草、自然修复、舍饲圈养等；（三）保护植被、沙壳、结皮、地衣等；（四）发展生物质能，利用太阳能、风能和水能，以煤、电、气代替薪柴等；（五）从生态脆弱地区向外移民；（六）其他预防和减轻水土流失的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_3d1da0e2e8d2_9 : Rule :=
  ⟨"各级人民政府应当采取下列措施，预防和减轻水土流失：", .duty, ["免耕、等高耕作、轮耕轮作、草田轮作、间作套种等", "禁牧封育、植树种草、自然修复、舍饲圈养等", "保护植被、沙壳、结皮、地衣等", "发展生物质能，利用太阳能、风能和水能，以煤、电、气代替薪柴等", "从生态脆弱地区向外移民", "其他预防和减轻水土流失的措施"]⟩
theorem rule_3d1da0e2e8d2_9 (e : Evidence) :
    confirmed check_3d1da0e2e8d2_9 e = true ↔ e.sameCase = true ∧ e.common check_3d1da0e2e8d2_9.head = .yes ∧
      (∃ s ∈ check_3d1da0e2e8d2_9.items, matched check_3d1da0e2e8d2_9 e s = true) ∧
      (requiresAll check_3d1da0e2e8d2_9.mode = true → ∀ s ∈ check_3d1da0e2e8d2_9.items, accounted check_3d1da0e2e8d2_9 e s = true) :=
  confirmed_iff check_3d1da0e2e8d2_9 e
set_option maxRecDepth 4096 in
example : tests check_3d1da0e2e8d2_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十五条（节选）　下列区域划定为地下水禁止开采区：（一）地下水严重超采地区；（二）地下水超采区内公共供水管网覆盖或者通过替代水源已经解决供水需求的区域；（三）已发生严重的地面沉降、地裂缝、植被退化等地质灾害或者生态损害的区域；（四）开采地下水可能严重破坏生态环境或者经国家、自治区批准建立的自然保护区、对社会公共利益产生重大损害的地区。
连续编号分项核对·列举禁令的行为命中
-/
def check_0422c44dafe8_25 : Rule :=
  ⟨"下列区域划定为地下水禁止开采区：", .prohibited, ["地下水严重超采地区", "地下水超采区内公共供水管网覆盖或者通过替代水源已经解决供水需求的区域", "已发生严重的地面沉降、地裂缝、植被退化等地质灾害或者生态损害的区域", "开采地下水可能严重破坏生态环境或者经国家、自治区批准建立的自然保护区、对社会公共利益产生重大损害的地区"]⟩
theorem rule_0422c44dafe8_25 (e : Evidence) :
    confirmed check_0422c44dafe8_25 e = true ↔ e.sameCase = true ∧ e.common check_0422c44dafe8_25.head = .yes ∧
      (∃ s ∈ check_0422c44dafe8_25.items, matched check_0422c44dafe8_25 e s = true) ∧
      (requiresAll check_0422c44dafe8_25.mode = true → ∀ s ∈ check_0422c44dafe8_25.items, accounted check_0422c44dafe8_25 e s = true) :=
  confirmed_iff check_0422c44dafe8_25 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十五条（节选）　在下列条件下开采，必须编制专门设计，报自治区管理矿山企业的主管部门批准：（一）有煤（岩）与瓦斯突出危险的；（二）有冲击地压的；（三）在需要保护的建筑物、构筑物、铁路、公路下面开采的；（四）在水体下面开采的；（五）在地温异常或者热水涌出地区开采的。
连续编号分项核对·列举事项的分项归属
-/
def check_0e915245e41b_15 : Rule :=
  ⟨"在下列条件下开采，必须编制专门设计，报自治区管理矿山企业的主管部门批准：", .candidate, ["有煤（岩）与瓦斯突出危险的", "有冲击地压的", "在需要保护的建筑物、构筑物、铁路、公路下面开采的", "在水体下面开采的", "在地温异常或者热水涌出地区开采的"]⟩
theorem rule_0e915245e41b_15 (e : Evidence) :
    confirmed check_0e915245e41b_15 e = true ↔ e.sameCase = true ∧ e.common check_0e915245e41b_15.head = .yes ∧
      (∃ s ∈ check_0e915245e41b_15.items, matched check_0e915245e41b_15 e s = true) ∧
      (requiresAll check_0e915245e41b_15.mode = true → ∀ s ∈ check_0e915245e41b_15.items, accounted check_0e915245e41b_15 e s = true) :=
  confirmed_iff check_0e915245e41b_15 e
set_option maxRecDepth 4096 in
example : tests check_0e915245e41b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第四条（节选）　对退役军人分别采取下列方式妥善安置，适用条件按照有关法律法规的规定执行：（一）对退役的军官采取退休、转业、逐月领取退役金、复员等方式；（二）对退役的军士采取逐月领取退役金、自主就业、安排工作、退休、供养等方式；（三）对退役的义务兵采取自主就业、安排工作、供养等方式。
连续编号分项核对·列举事项的分项归属
-/
def check_0892df52fbc2_4 : Rule :=
  ⟨"对退役军人分别采取下列方式妥善安置，适用条件按照有关法律法规的规定执行：", .candidate, ["对退役的军官采取退休、转业、逐月领取退役金、复员等方式", "对退役的军士采取逐月领取退役金、自主就业、安排工作、退休、供养等方式", "对退役的义务兵采取自主就业、安排工作、供养等方式"]⟩
theorem rule_0892df52fbc2_4 (e : Evidence) :
    confirmed check_0892df52fbc2_4 e = true ↔ e.sameCase = true ∧ e.common check_0892df52fbc2_4.head = .yes ∧
      (∃ s ∈ check_0892df52fbc2_4.items, matched check_0892df52fbc2_4 e s = true) ∧
      (requiresAll check_0892df52fbc2_4.mode = true → ∀ s ∈ check_0892df52fbc2_4.items, accounted check_0892df52fbc2_4 e s = true) :=
  confirmed_iff check_0892df52fbc2_4 e
set_option maxRecDepth 4096 in
example : tests check_0892df52fbc2_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十六条（节选）　游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权变更游行队伍的路线：（一）发生重大交通事故或交通堵塞；（二）发生火灾事故；（三）发生严重治安、刑事案件；（四）其他不可预料的情况。
连续编号分项核对·择一事由的触发
-/
def check_a9b58b671801_16 : Rule :=
  ⟨"游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权变更游行队伍的路线：", .reason, ["发生重大交通事故或交通堵塞", "发生火灾事故", "发生严重治安、刑事案件", "其他不可预料的情况"]⟩
theorem rule_a9b58b671801_16 (e : Evidence) :
    confirmed check_a9b58b671801_16 e = true ↔ e.sameCase = true ∧ e.common check_a9b58b671801_16.head = .yes ∧
      (∃ s ∈ check_a9b58b671801_16.items, matched check_a9b58b671801_16 e s = true) ∧
      (requiresAll check_a9b58b671801_16.mode = true → ∀ s ∈ check_a9b58b671801_16.items, accounted check_a9b58b671801_16 e s = true) :=
  confirmed_iff check_a9b58b671801_16 e
set_option maxRecDepth 4096 in
example : tests check_a9b58b671801_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十九条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应予制止，任何人不得阻碍或者抗拒人民警察依法执行公务：（一）未依法申请或申请未获许可的；（二）未按主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·列举禁令的行为命中
-/
def check_a9b58b671801_19 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应予制止，任何人不得阻碍或者抗拒人民警察依法执行公务：", .prohibited, ["未依法申请或申请未获许可的", "未按主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_a9b58b671801_19 (e : Evidence) :
    confirmed check_a9b58b671801_19 e = true ↔ e.sameCase = true ∧ e.common check_a9b58b671801_19.head = .yes ∧
      (∃ s ∈ check_a9b58b671801_19.items, matched check_a9b58b671801_19 e s = true) ∧
      (requiresAll check_a9b58b671801_19.mode = true → ∀ s ∈ check_a9b58b671801_19.items, accounted check_a9b58b671801_19 e s = true) :=
  confirmed_iff check_a9b58b671801_19 e
set_option maxRecDepth 4096 in
example : tests check_a9b58b671801_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十六条（节选）　建设工程造价中的下列费用不列入招标投标的竞争性费用：（一）住房公积金；（二）社会保险费；（三）安全文明施工费；（四）国家和自治区规定的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_dc8ed44634e3_16 : Rule :=
  ⟨"建设工程造价中的下列费用不列入招标投标的竞争性费用：", .candidate, ["住房公积金", "社会保险费", "安全文明施工费", "国家和自治区规定的其他费用"]⟩
theorem rule_dc8ed44634e3_16 (e : Evidence) :
    confirmed check_dc8ed44634e3_16 e = true ↔ e.sameCase = true ∧ e.common check_dc8ed44634e3_16.head = .yes ∧
      (∃ s ∈ check_dc8ed44634e3_16.items, matched check_dc8ed44634e3_16 e s = true) ∧
      (requiresAll check_dc8ed44634e3_16.mode = true → ∀ s ∈ check_dc8ed44634e3_16.items, accounted check_dc8ed44634e3_16 e s = true) :=
  confirmed_iff check_dc8ed44634e3_16 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第六条（节选）　征兵工作有关部门在本级人民政府征兵办公室的统一组织下，履行下列职责：（一）教育部门负责应征公民学历学业审查，指导其主管的普通高等学校做好征兵宣传教育、兵员预征预储、优待政策落实等工作；（二）公安机关负责应征公民政治考核和因政治原因退兵的复核工作；（三）卫生健康部门负责应征公民体格检查、抽查复查和因身体原因退兵的核查、处置工作；（四）人力资源和社会保障部门负责指导技师学院、高级技工学校开展征兵宣传、兵员预征预储等工作；（五）退役军人事务部门负责优抚帮扶、走访慰问、权益维护和就业创业扶持等工作；（六）财政部门负责保障征兵工作所需经费；（七）交通运输部门负责解决新兵运输中的有关问题，协助做好新兵运输途中的安全工作；（八）其他有关部门在职责范围内配合做好征兵工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2e6d9f9fe35d_6 : Rule :=
  ⟨"征兵工作有关部门在本级人民政府征兵办公室的统一组织下，履行下列职责：", .role, ["教育部门负责应征公民学历学业审查，指导其主管的普通高等学校做好征兵宣传教育、兵员预征预储、优待政策落实等工作", "公安机关负责应征公民政治考核和因政治原因退兵的复核工作", "卫生健康部门负责应征公民体格检查、抽查复查和因身体原因退兵的核查、处置工作", "人力资源和社会保障部门负责指导技师学院、高级技工学校开展征兵宣传、兵员预征预储等工作", "退役军人事务部门负责优抚帮扶、走访慰问、权益维护和就业创业扶持等工作", "财政部门负责保障征兵工作所需经费", "交通运输部门负责解决新兵运输中的有关问题，协助做好新兵运输途中的安全工作", "其他有关部门在职责范围内配合做好征兵工作"]⟩
theorem rule_2e6d9f9fe35d_6 (e : Evidence) :
    confirmed check_2e6d9f9fe35d_6 e = true ↔ e.sameCase = true ∧ e.common check_2e6d9f9fe35d_6.head = .yes ∧
      (∃ s ∈ check_2e6d9f9fe35d_6.items, matched check_2e6d9f9fe35d_6 e s = true) ∧
      (requiresAll check_2e6d9f9fe35d_6.mode = true → ∀ s ∈ check_2e6d9f9fe35d_6.items, accounted check_2e6d9f9fe35d_6 e s = true) :=
  confirmed_iff check_2e6d9f9fe35d_6 e
set_option maxRecDepth 4096 in
example : tests check_2e6d9f9fe35d_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三条（节选）　本条例所称慈善活动，是指自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：（一）扶贫、济困；（二）扶老、救孤、恤病、助残、优抚；（三）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害；（四）促进教育、科学、文化、卫生、体育等事业的发展；（五）防治污染和其他公害，保护和改善生态环境；（六）符合本条例规定的其他公益活动。
连续编号分项核对·列举事项的分项归属
-/
def check_7d1cdf90eea6_3 : Rule :=
  ⟨"本条例所称慈善活动，是指自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：", .candidate, ["扶贫、济困", "扶老、救孤、恤病、助残、优抚", "救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害", "促进教育、科学、文化、卫生、体育等事业的发展", "防治污染和其他公害，保护和改善生态环境", "符合本条例规定的其他公益活动"]⟩
theorem rule_7d1cdf90eea6_3 (e : Evidence) :
    confirmed check_7d1cdf90eea6_3 e = true ↔ e.sameCase = true ∧ e.common check_7d1cdf90eea6_3.head = .yes ∧
      (∃ s ∈ check_7d1cdf90eea6_3.items, matched check_7d1cdf90eea6_3 e s = true) ∧
      (requiresAll check_7d1cdf90eea6_3.mode = true → ∀ s ∈ check_7d1cdf90eea6_3.items, accounted check_7d1cdf90eea6_3 e s = true) :=
  confirmed_iff check_7d1cdf90eea6_3 e
set_option maxRecDepth 4096 in
example : tests check_7d1cdf90eea6_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十六条（节选）　慈善活动中有下列情形，依法享受税收优惠：（一）自然人、法人和非法人组织捐赠财产用于慈善活动的；（二）自然人、法人和非法人组织设立慈善信托开展慈善活动的；（三）受益人接受慈善捐赠的。
连续编号分项核对·列举事项的分项归属
-/
def check_7d1cdf90eea6_46 : Rule :=
  ⟨"慈善活动中有下列情形，依法享受税收优惠：", .candidate, ["自然人、法人和非法人组织捐赠财产用于慈善活动的", "自然人、法人和非法人组织设立慈善信托开展慈善活动的", "受益人接受慈善捐赠的"]⟩
theorem rule_7d1cdf90eea6_46 (e : Evidence) :
    confirmed check_7d1cdf90eea6_46 e = true ↔ e.sameCase = true ∧ e.common check_7d1cdf90eea6_46.head = .yes ∧
      (∃ s ∈ check_7d1cdf90eea6_46.items, matched check_7d1cdf90eea6_46 e s = true) ∧
      (requiresAll check_7d1cdf90eea6_46.mode = true → ∀ s ∈ check_7d1cdf90eea6_46.items, accounted check_7d1cdf90eea6_46 e s = true) :=
  confirmed_iff check_7d1cdf90eea6_46 e
set_option maxRecDepth 4096 in
example : tests check_7d1cdf90eea6_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第三条（节选）　主要包括下列项目：（一）政府性基金收入；（二）专项收入；（三）彩票公益金；（四）行政事业性收费收入；（五）罚没收入；（六）国有资本经营收益；（七）国有资产有偿使用收入；（八）国有资源有偿使用收入；（九）以政府名义接受的各种捐赠资金；（十）其他应当纳入非税收入管理的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_fbc7bc9088fc_3 : Rule :=
  ⟨"主要包括下列项目：", .candidate, ["政府性基金收入", "专项收入", "彩票公益金", "行政事业性收费收入", "罚没收入", "国有资本经营收益", "国有资产有偿使用收入", "国有资源有偿使用收入", "以政府名义接受的各种捐赠资金", "其他应当纳入非税收入管理的资金"]⟩
theorem rule_fbc7bc9088fc_3 (e : Evidence) :
    confirmed check_fbc7bc9088fc_3 e = true ↔ e.sameCase = true ∧ e.common check_fbc7bc9088fc_3.head = .yes ∧
      (∃ s ∈ check_fbc7bc9088fc_3.items, matched check_fbc7bc9088fc_3 e s = true) ∧
      (requiresAll check_fbc7bc9088fc_3.mode = true → ∀ s ∈ check_fbc7bc9088fc_3.items, accounted check_fbc7bc9088fc_3 e s = true) :=
  confirmed_iff check_fbc7bc9088fc_3 e
set_option maxRecDepth 4096 in
example : tests check_fbc7bc9088fc_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十三条（节选）　村民委员会选举前，村民选举委员会应当对下列人员进行登记，列入参加选举的村民名单：（一）户籍在本村并且在本村居住的村民；（二）户籍在本村，不在本村居住，本人表示参加选举的村民；（三）户籍不在本村，在本村居住一年以上，本人凭身份证和居住证申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民。
连续编号分项核对·列举事项的分项归属
-/
def check_03e8974e4416_13 : Rule :=
  ⟨"村民委员会选举前，村民选举委员会应当对下列人员进行登记，列入参加选举的村民名单：", .candidate, ["户籍在本村并且在本村居住的村民", "户籍在本村，不在本村居住，本人表示参加选举的村民", "户籍不在本村，在本村居住一年以上，本人凭身份证和居住证申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民"]⟩
theorem rule_03e8974e4416_13 (e : Evidence) :
    confirmed check_03e8974e4416_13 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_13.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_13.items, matched check_03e8974e4416_13 e s = true) ∧
      (requiresAll check_03e8974e4416_13.mode = true → ∀ s ∈ check_03e8974e4416_13.items, accounted check_03e8974e4416_13 e s = true) :=
  confirmed_iff check_03e8974e4416_13 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十五条（节选）　有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：（一）依照法律被剥夺政治权利的；（二）本人书面明确表示不参加选举或者在登记期间经村民选举委员会告知、公告后未表示参加选举的；（三）因精神疾病或者智力残疾等原因无法行使选举权利的。
连续编号分项核对·择一事由的触发
-/
def check_03e8974e4416_15 : Rule :=
  ⟨"有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：", .reason, ["依照法律被剥夺政治权利的", "本人书面明确表示不参加选举或者在登记期间经村民选举委员会告知、公告后未表示参加选举的", "因精神疾病或者智力残疾等原因无法行使选举权利的"]⟩
theorem rule_03e8974e4416_15 (e : Evidence) :
    confirmed check_03e8974e4416_15 e = true ↔ e.sameCase = true ∧ e.common check_03e8974e4416_15.head = .yes ∧
      (∃ s ∈ check_03e8974e4416_15.items, matched check_03e8974e4416_15 e s = true) ∧
      (requiresAll check_03e8974e4416_15.mode = true → ∀ s ∈ check_03e8974e4416_15.items, accounted check_03e8974e4416_15 e s = true) :=
  confirmed_iff check_03e8974e4416_15 e
set_option maxRecDepth 4096 in
example : tests check_03e8974e4416_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十二条（节选）　档案主管部门按照有关规定对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行监督检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位档案工作的监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_ebb54f093d10_42 : Rule :=
  ⟨"档案主管部门按照有关规定对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行监督检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位档案工作的监督和指导情况"]⟩
theorem rule_ebb54f093d10_42 (e : Evidence) :
    confirmed check_ebb54f093d10_42 e = true ↔ e.sameCase = true ∧ e.common check_ebb54f093d10_42.head = .yes ∧
      (∃ s ∈ check_ebb54f093d10_42.items, matched check_ebb54f093d10_42 e s = true) ∧
      (requiresAll check_ebb54f093d10_42.mode = true → ∀ s ∈ check_ebb54f093d10_42.items, accounted check_ebb54f093d10_42 e s = true) :=
  confirmed_iff check_ebb54f093d10_42 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十三条（节选）　档案主管部门应当对下列档案进行重点监督检查：（一）具有永久保存价值的档案；（二）重大活动、重大建设项目、重大突发事件应对的档案；（三）发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案；（四）其他需要重点监管的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_ebb54f093d10_43 : Rule :=
  ⟨"档案主管部门应当对下列档案进行重点监督检查：", .candidate, ["具有永久保存价值的档案", "重大活动、重大建设项目、重大突发事件应对的档案", "发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案", "其他需要重点监管的档案"]⟩
theorem rule_ebb54f093d10_43 (e : Evidence) :
    confirmed check_ebb54f093d10_43 e = true ↔ e.sameCase = true ∧ e.common check_ebb54f093d10_43.head = .yes ∧
      (∃ s ∈ check_ebb54f093d10_43.items, matched check_ebb54f093d10_43 e s = true) ∧
      (requiresAll check_ebb54f093d10_43.mode = true → ∀ s ∈ check_ebb54f093d10_43.items, accounted check_ebb54f093d10_43 e s = true) :=
  confirmed_iff check_ebb54f093d10_43 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十二条（节选）　对具备下列条件的实行排污许可管理的企业事业单位和其他生产经营者，颁发排污许可证：（一）依法取得生态环境影响报告书、生态环境影响报告表批准文件，或者已经办理生态环境影响登记表备案手续；（二）污染物排放符合污染物排放标准等要求，重点污染物排放符合排污许可证申请与核发技术规范和生态环境影响报告书、生态环境影响报告表批准文件以及重点污染物排放总量控制指标要求，实行排污许可管理的企业事业单位和其他生产经营者生产经营场所位于未达到国家生态环境质量标准区域、流域的，还应当符合有关人民政府关于改善生态环境质量的特别要求；（三）采用污染防治设施可以达到许可排放浓度等要求或者符合污染防治可行技术；（四）自行监测方案的监测点位、指标、频次等符合国家自行监测规范；（五）法律、行政法规规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_bed5e5192b3f_12 : Rule :=
  ⟨"对具备下列条件的实行排污许可管理的企业事业单位和其他生产经营者，颁发排污许可证：", .candidate, ["依法取得生态环境影响报告书、生态环境影响报告表批准文件，或者已经办理生态环境影响登记表备案手续", "污染物排放符合污染物排放标准等要求，重点污染物排放符合排污许可证申请与核发技术规范和生态环境影响报告书、生态环境影响报告表批准文件以及重点污染物排放总量控制指标要求，实行排污许可管理的企业事业单位和其他生产经营者生产经营场所位于未达到国家生态环境质量标准区域、流域的，还应当符合有关人民政府关于改善生态环境质量的特别要求", "采用污染防治设施可以达到许可排放浓度等要求或者符合污染防治可行技术", "自行监测方案的监测点位、指标、频次等符合国家自行监测规范", "法律、行政法规规定的其他条件"]⟩
theorem rule_bed5e5192b3f_12 (e : Evidence) :
    confirmed check_bed5e5192b3f_12 e = true ↔ e.sameCase = true ∧ e.common check_bed5e5192b3f_12.head = .yes ∧
      (∃ s ∈ check_bed5e5192b3f_12.items, matched check_bed5e5192b3f_12 e s = true) ∧
      (requiresAll check_bed5e5192b3f_12.mode = true → ∀ s ∈ check_bed5e5192b3f_12.items, accounted check_bed5e5192b3f_12 e s = true) :=
  confirmed_iff check_bed5e5192b3f_12 e
set_option maxRecDepth 4096 in
example : tests check_bed5e5192b3f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十三条（节选）　有下列情形之一的，法律援助机构应当先行提供法律援助，并在五日内对申请人的条件进行审查：（一）当事人面临重大生命财产危险；（二）距法定时效或者期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议；（三）需要立即申请财产保全、证据保全或者先予执行；（四）法律、法规、规章规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_35eb53f3edd1_23 : Rule :=
  ⟨"有下列情形之一的，法律援助机构应当先行提供法律援助，并在五日内对申请人的条件进行审查：", .reason, ["当事人面临重大生命财产危险", "距法定时效或者期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议", "需要立即申请财产保全、证据保全或者先予执行", "法律、法规、规章规定的其他情形"]⟩
theorem rule_35eb53f3edd1_23 (e : Evidence) :
    confirmed check_35eb53f3edd1_23 e = true ↔ e.sameCase = true ∧ e.common check_35eb53f3edd1_23.head = .yes ∧
      (∃ s ∈ check_35eb53f3edd1_23.items, matched check_35eb53f3edd1_23 e s = true) ∧
      (requiresAll check_35eb53f3edd1_23.mode = true → ∀ s ∈ check_35eb53f3edd1_23.items, accounted check_35eb53f3edd1_23 e s = true) :=
  confirmed_iff check_35eb53f3edd1_23 e
set_option maxRecDepth 4096 in
example : tests check_35eb53f3edd1_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十五条（节选）　本条例下列用语的含义：（一）受援人，是指依法获得法律援助的公民或者其他当事人；（二）法律援助人员，是指接受法律援助机构的指派或者安排，依法为经济困难公民和符合法定条件的其他当事人提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格的工作人员等。
连续编号分项核对·列举事项的分项归属
-/
def check_35eb53f3edd1_35 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["受援人，是指依法获得法律援助的公民或者其他当事人", "法律援助人员，是指接受法律援助机构的指派或者安排，依法为经济困难公民和符合法定条件的其他当事人提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格的工作人员等"]⟩
theorem rule_35eb53f3edd1_35 (e : Evidence) :
    confirmed check_35eb53f3edd1_35 e = true ↔ e.sameCase = true ∧ e.common check_35eb53f3edd1_35.head = .yes ∧
      (∃ s ∈ check_35eb53f3edd1_35.items, matched check_35eb53f3edd1_35 e s = true) ∧
      (requiresAll check_35eb53f3edd1_35.mode = true → ∀ s ∈ check_35eb53f3edd1_35.items, accounted check_35eb53f3edd1_35 e s = true) :=
  confirmed_iff check_35eb53f3edd1_35 e
set_option maxRecDepth 4096 in
example : tests check_35eb53f3edd1_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十七条（节选）　民族事务、市场监督管理部门监督检查清真食品生产、经营活动时，有权采取下列措施，被检查单位和个人应当予以配合：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行甄别；（三）查阅相关票证，了解相关情况；（四）查封、扣押违法物品；（五）查封违法生产、经营场所。
连续编号分项核对·列举事项的分项归属
-/
def check_90ce0cc03161_27 : Rule :=
  ⟨"民族事务、市场监督管理部门监督检查清真食品生产、经营活动时，有权采取下列措施，被检查单位和个人应当予以配合：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品进行甄别", "查阅相关票证，了解相关情况", "查封、扣押违法物品", "查封违法生产、经营场所"]⟩
theorem rule_90ce0cc03161_27 (e : Evidence) :
    confirmed check_90ce0cc03161_27 e = true ↔ e.sameCase = true ∧ e.common check_90ce0cc03161_27.head = .yes ∧
      (∃ s ∈ check_90ce0cc03161_27.items, matched check_90ce0cc03161_27 e s = true) ∧
      (requiresAll check_90ce0cc03161_27.mode = true → ∀ s ∈ check_90ce0cc03161_27.items, accounted check_90ce0cc03161_27 e s = true) :=
  confirmed_iff check_90ce0cc03161_27 e
set_option maxRecDepth 4096 in
example : tests check_90ce0cc03161_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十七条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；（五）其他破坏湿地及其生态功能的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_d54ad78be947_27 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .prohibited, ["开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", "排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物", "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为", "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_d54ad78be947_27 (e : Evidence) :
    confirmed check_d54ad78be947_27 e = true ↔ e.sameCase = true ∧ e.common check_d54ad78be947_27.head = .yes ∧
      (∃ s ∈ check_d54ad78be947_27.items, matched check_d54ad78be947_27 e s = true) ∧
      (requiresAll check_d54ad78be947_27.mode = true → ∀ s ∈ check_d54ad78be947_27.items, accounted check_d54ad78be947_27 e s = true) :=
  confirmed_iff check_d54ad78be947_27 e
set_option maxRecDepth 4096 in
example : tests check_d54ad78be947_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第五条（节选）　县级以上人民政府爱国卫生运动委员会（以下简称爱卫会）是本级人民政府的议事协调机构，主要承担以下工作职责：(一)宣传贯彻实施有关爱国卫生工作的法律、法规、规章和政策;(二)制定爱国卫生工作规划、计划、规范和标准；(三)部署、协调和指导爱国卫生工作;(四)组织政府有关部门开展环境卫生整治、病媒生物预防控制、全民健康教育等活动，动员全社会参与爱国卫生运动；(五)开展爱国卫生监督、考核工作和效果评价;(六)组织开展爱国卫生工作交流和科学研究；(七)完成其他爱国卫生工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_7927c0488fde_5 : Rule :=
  ⟨"县级以上人民政府爱国卫生运动委员会（以下简称爱卫会）是本级人民政府的议事协调机构，主要承担以下工作职责：", .role, ["宣传贯彻实施有关爱国卫生工作的法律、法规、规章和政策", "制定爱国卫生工作规划、计划、规范和标准", "部署、协调和指导爱国卫生工作", "组织政府有关部门开展环境卫生整治、病媒生物预防控制、全民健康教育等活动，动员全社会参与爱国卫生运动", "开展爱国卫生监督、考核工作和效果评价", "组织开展爱国卫生工作交流和科学研究", "完成其他爱国卫生工作"]⟩
theorem rule_7927c0488fde_5 (e : Evidence) :
    confirmed check_7927c0488fde_5 e = true ↔ e.sameCase = true ∧ e.common check_7927c0488fde_5.head = .yes ∧
      (∃ s ∈ check_7927c0488fde_5.items, matched check_7927c0488fde_5 e s = true) ∧
      (requiresAll check_7927c0488fde_5.mode = true → ∀ s ∈ check_7927c0488fde_5.items, accounted check_7927c0488fde_5 e s = true) :=
  confirmed_iff check_7927c0488fde_5 e
set_option maxRecDepth 4096 in
example : tests check_7927c0488fde_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十六条（节选）　下列公共场所禁止吸烟（含电子烟）：(一)医疗卫生机构；(二)中小学校、幼儿园、托育机构以及未成年人集中活动的其他场所；(三)中等职业学校，普通高等学校教学区、办公区、图书馆等室内场所；(四)公共汽车、出租车等公共交通工具、电梯轿厢内；(五)飞机、火车、长途汽车等公共交通工具的候车室、售票厅等室内场所；(六)影剧院、音乐厅、展览馆、博物馆、美术馆、图书馆、科技馆、文化馆、体育馆等公共文化场馆；(七)法律、法规规定的其他禁止吸烟场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_7927c0488fde_36 : Rule :=
  ⟨"下列公共场所禁止吸烟（含电子烟）：", .prohibited, ["医疗卫生机构", "中小学校、幼儿园、托育机构以及未成年人集中活动的其他场所", "中等职业学校，普通高等学校教学区、办公区、图书馆等室内场所", "公共汽车、出租车等公共交通工具、电梯轿厢内", "飞机、火车、长途汽车等公共交通工具的候车室、售票厅等室内场所", "影剧院、音乐厅、展览馆、博物馆、美术馆、图书馆、科技馆、文化馆、体育馆等公共文化场馆", "法律、法规规定的其他禁止吸烟场所"]⟩
theorem rule_7927c0488fde_36 (e : Evidence) :
    confirmed check_7927c0488fde_36 e = true ↔ e.sameCase = true ∧ e.common check_7927c0488fde_36.head = .yes ∧
      (∃ s ∈ check_7927c0488fde_36.items, matched check_7927c0488fde_36 e s = true) ∧
      (requiresAll check_7927c0488fde_36.mode = true → ∀ s ∈ check_7927c0488fde_36.items, accounted check_7927c0488fde_36 e s = true) :=
  confirmed_iff check_7927c0488fde_36 e
set_option maxRecDepth 4096 in
example : tests check_7927c0488fde_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十七条（节选）　业主委员会应当自选举产生之日起三十日内，持以下材料向物业所在地县（市、区）房地产行政主管部门和街道办事处、乡（镇）人民政府备案：（一）业主大会设立和业主委员会选举情况的报告；（二）业主大会决议；（三）管理规约、业主大会议事规则；（四）业主委员会委员名单。
连续编号分项核对·列举事项的分项归属
-/
def check_165598f092ac_17 : Rule :=
  ⟨"业主委员会应当自选举产生之日起三十日内，持以下材料向物业所在地县（市、区）房地产行政主管部门和街道办事处、乡（镇）人民政府备案：", .candidate, ["业主大会设立和业主委员会选举情况的报告", "业主大会决议", "管理规约、业主大会议事规则", "业主委员会委员名单"]⟩
theorem rule_165598f092ac_17 (e : Evidence) :
    confirmed check_165598f092ac_17 e = true ↔ e.sameCase = true ∧ e.common check_165598f092ac_17.head = .yes ∧
      (∃ s ∈ check_165598f092ac_17.items, matched check_165598f092ac_17 e s = true) ∧
      (requiresAll check_165598f092ac_17.mode = true → ∀ s ∈ check_165598f092ac_17.items, accounted check_165598f092ac_17 e s = true) :=
  confirmed_iff check_165598f092ac_17 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第九条（节选）　下列区域应当划入生态保护红线：（一）按照国家相关规定经评估确定的重要水源涵养、生物多样性维护、水土保持、防风固沙等生态功能极重要区域，以及水土流失、土地沙化、盐渍化等生态极敏感脆弱区域；（二）国家级和自治区级禁止开发区域；（三）其他需要纳入生态保护红线管理的保护区域。
连续编号分项核对·列举事项的分项归属
-/
def check_b3316b2921b1_9 : Rule :=
  ⟨"下列区域应当划入生态保护红线：", .candidate, ["按照国家相关规定经评估确定的重要水源涵养、生物多样性维护、水土保持、防风固沙等生态功能极重要区域，以及水土流失、土地沙化、盐渍化等生态极敏感脆弱区域", "国家级和自治区级禁止开发区域", "其他需要纳入生态保护红线管理的保护区域"]⟩
theorem rule_b3316b2921b1_9 (e : Evidence) :
    confirmed check_b3316b2921b1_9 e = true ↔ e.sameCase = true ∧ e.common check_b3316b2921b1_9.head = .yes ∧
      (∃ s ∈ check_b3316b2921b1_9.items, matched check_b3316b2921b1_9 e s = true) ∧
      (requiresAll check_b3316b2921b1_9.mode = true → ∀ s ∈ check_b3316b2921b1_9.items, accounted check_b3316b2921b1_9 e s = true) :=
  confirmed_iff check_b3316b2921b1_9 e
set_option maxRecDepth 4096 in
example : tests check_b3316b2921b1_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第八条（节选）　县级以上人民政府有关部门应当按照下列规定，做好本行政区域、本行业的生态环境教育工作：（一）生态环境主管部门负责组织、协调、指导生态环境教育工作；（二）教育行政部门将生态环境法律法规和生态环境保护知识纳入学校教育内容，制定学校生态环境教育计划，指导学校开展生态环境教育工作；（三）文化和旅游、广播电视等部门做好生态环境教育社会宣传和生态文化知识的普及、推广工作；（四）司法行政部门将生态环境法律法规列入法治宣传教育规划、计划，并组织实施；（五）卫生健康部门组织开展医疗卫生机构的生态环境教育工作；（六）人力资源社会保障部门按照国家规定，将生态环境领域法律法规纳入职业技能培训内容和专业技术人员继续教育公需课程；（七）发展改革、科技、工业和信息化、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、市场监督管理、林业和草原、气象、地震等部门，做好相关的生态环境教育工作。
连续编号分项核对·列举事项的分项归属
-/
def check_7edd445f21b1_8 : Rule :=
  ⟨"县级以上人民政府有关部门应当按照下列规定，做好本行政区域、本行业的生态环境教育工作：", .candidate, ["生态环境主管部门负责组织、协调、指导生态环境教育工作", "教育行政部门将生态环境法律法规和生态环境保护知识纳入学校教育内容，制定学校生态环境教育计划，指导学校开展生态环境教育工作", "文化和旅游、广播电视等部门做好生态环境教育社会宣传和生态文化知识的普及、推广工作", "司法行政部门将生态环境法律法规列入法治宣传教育规划、计划，并组织实施", "卫生健康部门组织开展医疗卫生机构的生态环境教育工作", "人力资源社会保障部门按照国家规定，将生态环境领域法律法规纳入职业技能培训内容和专业技术人员继续教育公需课程", "发展改革、科技、工业和信息化、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、市场监督管理、林业和草原、气象、地震等部门，做好相关的生态环境教育工作"]⟩
theorem rule_7edd445f21b1_8 (e : Evidence) :
    confirmed check_7edd445f21b1_8 e = true ↔ e.sameCase = true ∧ e.common check_7edd445f21b1_8.head = .yes ∧
      (∃ s ∈ check_7edd445f21b1_8.items, matched check_7edd445f21b1_8 e s = true) ∧
      (requiresAll check_7edd445f21b1_8.mode = true → ∀ s ∈ check_7edd445f21b1_8.items, accounted check_7edd445f21b1_8 e s = true) :=
  confirmed_iff check_7edd445f21b1_8 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第三十条（节选）　县级以上人民政府应当采取下列措施，推动生态环境教育工作：（一）对国家机关、企业事业单位、群团组织和其他组织开展的生态环境教育进行检查评估，督促落实生态环境教育计划，并公布评估结果；（二）组织开展生态环境警示教育；（三）总结推广生态环境教育先进典型和经验，宣传生态环境保护示范单位；（四）组织开展国际交流与合作，推动社会参与生态环境保护事业；（五）维护社会公共生态环境权益；（六）支持开展生态环境公益诉讼典型案例和相关法治宣传教育；（七）其他推动生态环境教育工作的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_7edd445f21b1_30 : Rule :=
  ⟨"县级以上人民政府应当采取下列措施，推动生态环境教育工作：", .duty, ["对国家机关、企业事业单位、群团组织和其他组织开展的生态环境教育进行检查评估，督促落实生态环境教育计划，并公布评估结果", "组织开展生态环境警示教育", "总结推广生态环境教育先进典型和经验，宣传生态环境保护示范单位", "组织开展国际交流与合作，推动社会参与生态环境保护事业", "维护社会公共生态环境权益", "支持开展生态环境公益诉讼典型案例和相关法治宣传教育", "其他推动生态环境教育工作的措施"]⟩
theorem rule_7edd445f21b1_30 (e : Evidence) :
    confirmed check_7edd445f21b1_30 e = true ↔ e.sameCase = true ∧ e.common check_7edd445f21b1_30.head = .yes ∧
      (∃ s ∈ check_7edd445f21b1_30.items, matched check_7edd445f21b1_30 e s = true) ∧
      (requiresAll check_7edd445f21b1_30.mode = true → ∀ s ∈ check_7edd445f21b1_30.items, accounted check_7edd445f21b1_30 e s = true) :=
  confirmed_iff check_7edd445f21b1_30 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十八条（节选）　负有知识产权管理职责的部门在查处涉嫌侵犯知识产权的行为时，有权采取下列措施：（一）询问有关当事人，调查与涉嫌违法行为有关的情况；（二）对当事人涉嫌违法行为的场所进行现场检查；（三）查阅、复制与涉嫌违法行为有关的合同、发票、账簿、电子数据以及其他有关资料；（四）检查与涉嫌违法行为有关的物品，抽样取证；（五）对可能灭失或者以后难以取得的证据，依法先行登记保存；（六）依法采取查封或者扣押措施；（七）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_34823ee79c50_18 : Rule :=
  ⟨"负有知识产权管理职责的部门在查处涉嫌侵犯知识产权的行为时，有权采取下列措施：", .candidate, ["询问有关当事人，调查与涉嫌违法行为有关的情况", "对当事人涉嫌违法行为的场所进行现场检查", "查阅、复制与涉嫌违法行为有关的合同、发票、账簿、电子数据以及其他有关资料", "检查与涉嫌违法行为有关的物品，抽样取证", "对可能灭失或者以后难以取得的证据，依法先行登记保存", "依法采取查封或者扣押措施", "法律、法规规定的其他措施"]⟩
theorem rule_34823ee79c50_18 (e : Evidence) :
    confirmed check_34823ee79c50_18 e = true ↔ e.sameCase = true ∧ e.common check_34823ee79c50_18.head = .yes ∧
      (∃ s ∈ check_34823ee79c50_18.items, matched check_34823ee79c50_18 e s = true) ∧
      (requiresAll check_34823ee79c50_18.mode = true → ∀ s ∈ check_34823ee79c50_18.items, accounted check_34823ee79c50_18 e s = true) :=
  confirmed_iff check_34823ee79c50_18 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第五条（节选）　审计机关对以下社会保障资金进行审计：（一）养老、医疗、失业、工伤、生育等社会保险基金；（二）城乡居民最低生活保障、农村五保供养、医疗救助、救灾、扶贫、优抚安置等社会救助资金和就业专项资金；（三）住房公积金、廉租住房租赁补贴、建设补助等住房保障资金；（四）发展社会福利事业的社会福利资金；（五）社会募集和捐赠的社会保障性资金；（六）法律、法规、规章以及国家和自治区确定的其他社会保障资金。
连续编号分项核对·列举事项的分项归属
-/
def check_4cfc2a16b61d_5 : Rule :=
  ⟨"审计机关对以下社会保障资金进行审计：", .candidate, ["养老、医疗、失业、工伤、生育等社会保险基金", "城乡居民最低生活保障、农村五保供养、医疗救助、救灾、扶贫、优抚安置等社会救助资金和就业专项资金", "住房公积金、廉租住房租赁补贴、建设补助等住房保障资金", "发展社会福利事业的社会福利资金", "社会募集和捐赠的社会保障性资金", "法律、法规、规章以及国家和自治区确定的其他社会保障资金"]⟩
theorem rule_4cfc2a16b61d_5 (e : Evidence) :
    confirmed check_4cfc2a16b61d_5 e = true ↔ e.sameCase = true ∧ e.common check_4cfc2a16b61d_5.head = .yes ∧
      (∃ s ∈ check_4cfc2a16b61d_5.items, matched check_4cfc2a16b61d_5 e s = true) ∧
      (requiresAll check_4cfc2a16b61d_5.mode = true → ∀ s ∈ check_4cfc2a16b61d_5.items, accounted check_4cfc2a16b61d_5 e s = true) :=
  confirmed_iff check_4cfc2a16b61d_5 e
set_option maxRecDepth 4096 in
example : tests check_4cfc2a16b61d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十一条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织认定失信行为，应当以下列文书为依据：（一）生效的司法裁判文书或者仲裁文书；（二）行政处罚和行政裁决等行政行为决定文书；（三）法律、法规或者国务院政策文件规定可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_54615066a49c_41 : Rule :=
  ⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织认定失信行为，应当以下列文书为依据：", .candidate, ["生效的司法裁判文书或者仲裁文书", "行政处罚和行政裁决等行政行为决定文书", "法律、法规或者国务院政策文件规定可以作为失信行为认定依据的其他文书"]⟩
theorem rule_54615066a49c_41 (e : Evidence) :
    confirmed check_54615066a49c_41 e = true ↔ e.sameCase = true ∧ e.common check_54615066a49c_41.head = .yes ∧
      (∃ s ∈ check_54615066a49c_41.items, matched check_54615066a49c_41 e s = true) ∧
      (requiresAll check_54615066a49c_41.mode = true → ∀ s ∈ check_54615066a49c_41.items, accounted check_54615066a49c_41 e s = true) :=
  confirmed_iff check_54615066a49c_41 e
set_option maxRecDepth 4096 in
example : tests check_54615066a49c_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十五条（节选）　下列人员可以单独申请最低生活保障：（一）最低生活保障边缘家庭中的未成年人、失能失智的老年人、重度残疾人、重病患者；（二）成年无业重度残疾人；（三）县级以上人民政府民政部门规定的其他可以单独申请最低生活保障的特殊困难人员。
连续编号分项核对·列举事项的分项归属
-/
def check_719fa6e5c2d3_15 : Rule :=
  ⟨"下列人员可以单独申请最低生活保障：", .candidate, ["最低生活保障边缘家庭中的未成年人、失能失智的老年人、重度残疾人、重病患者", "成年无业重度残疾人", "县级以上人民政府民政部门规定的其他可以单独申请最低生活保障的特殊困难人员"]⟩
theorem rule_719fa6e5c2d3_15 (e : Evidence) :
    confirmed check_719fa6e5c2d3_15 e = true ↔ e.sameCase = true ∧ e.common check_719fa6e5c2d3_15.head = .yes ∧
      (∃ s ∈ check_719fa6e5c2d3_15.items, matched check_719fa6e5c2d3_15 e s = true) ∧
      (requiresAll check_719fa6e5c2d3_15.mode = true → ∀ s ∈ check_719fa6e5c2d3_15.items, accounted check_719fa6e5c2d3_15 e s = true) :=
  confirmed_iff check_719fa6e5c2d3_15 e
set_option maxRecDepth 4096 in
example : tests check_719fa6e5c2d3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十九条（节选）　特困人员供养包括以下内容：（一）提供粮油、副食品、生活用燃料、服装、被褥等日常生活用品和零用钱等基本生活条件；（二）对生活不能自理的给予日常生活、住院期间必要照料等基本服务；（三）提供疾病治疗，并按照规定给予医疗救助；（四）办理丧葬事宜，集中供养的由供养服务机构办理，分散供养的由乡镇人民政府、街道办事处委托村民委员会、居民委员会或者其亲属办理。
连续编号分项核对·列举事项的分项归属
-/
def check_719fa6e5c2d3_19 : Rule :=
  ⟨"特困人员供养包括以下内容：", .candidate, ["提供粮油、副食品、生活用燃料、服装、被褥等日常生活用品和零用钱等基本生活条件", "对生活不能自理的给予日常生活、住院期间必要照料等基本服务", "提供疾病治疗，并按照规定给予医疗救助", "办理丧葬事宜，集中供养的由供养服务机构办理，分散供养的由乡镇人民政府、街道办事处委托村民委员会、居民委员会或者其亲属办理"]⟩
theorem rule_719fa6e5c2d3_19 (e : Evidence) :
    confirmed check_719fa6e5c2d3_19 e = true ↔ e.sameCase = true ∧ e.common check_719fa6e5c2d3_19.head = .yes ∧
      (∃ s ∈ check_719fa6e5c2d3_19.items, matched check_719fa6e5c2d3_19 e s = true) ∧
      (requiresAll check_719fa6e5c2d3_19.mode = true → ∀ s ∈ check_719fa6e5c2d3_19.items, accounted check_719fa6e5c2d3_19 e s = true) :=
  confirmed_iff check_719fa6e5c2d3_19 e
set_option maxRecDepth 4096 in
example : tests check_719fa6e5c2d3_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十七条（节选）　医疗救助采取下列方式：（一）特困人员、孤儿（含事实无人抚养儿童）参加城乡居民基本医疗保险的费用，给予全额资助；最低生活保障对象等其他符合资助参保条件的医疗救助对象参加城乡居民基本医疗保险的费用，给予定额资助；（二）医疗救助对象在定点医药机构发生的住院费用、因慢性病需要长期服药或者患重特大疾病需要长期门诊治疗的费用，在经基本医疗保险、补充医疗保险支付后，对符合医疗保障基金支付范围的个人自付费用，按照规定给予补助。
连续编号分项核对·列举事项的分项归属
-/
def check_719fa6e5c2d3_27 : Rule :=
  ⟨"医疗救助采取下列方式：", .candidate, ["特困人员、孤儿（含事实无人抚养儿童）参加城乡居民基本医疗保险的费用，给予全额资助；最低生活保障对象等其他符合资助参保条件的医疗救助对象参加城乡居民基本医疗保险的费用，给予定额资助", "医疗救助对象在定点医药机构发生的住院费用、因慢性病需要长期服药或者患重特大疾病需要长期门诊治疗的费用，在经基本医疗保险、补充医疗保险支付后，对符合医疗保障基金支付范围的个人自付费用，按照规定给予补助"]⟩
theorem rule_719fa6e5c2d3_27 (e : Evidence) :
    confirmed check_719fa6e5c2d3_27 e = true ↔ e.sameCase = true ∧ e.common check_719fa6e5c2d3_27.head = .yes ∧
      (∃ s ∈ check_719fa6e5c2d3_27.items, matched check_719fa6e5c2d3_27 e s = true) ∧
      (requiresAll check_719fa6e5c2d3_27.mode = true → ∀ s ∈ check_719fa6e5c2d3_27.items, accounted check_719fa6e5c2d3_27 e s = true) :=
  confirmed_iff check_719fa6e5c2d3_27 e
set_option maxRecDepth 4096 in
example : tests check_719fa6e5c2d3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十八条（节选）　医疗救助按照下列程序实施：（一）对医疗救助对象参加城乡居民基本医疗保险缴费的资助，由县级以上人民政府医疗保障部门会同本级财政部门按照规定程序划转；（二）对最低生活保障对象、特困人员、孤儿（含事实无人抚养儿童）、高龄低收入老年人、防止返贫监测对象在定点医药机构就医发生的医疗费用的补助，实行直接救助，由定点医药机构直接结算；（三）对最低生活保障边缘家庭成员、刚性支出困难家庭中符合条件的大病患者、享受国家定期抚恤补助的优抚对象在定点医药机构就医发生的医疗费用的补助，实行依申请救助，由其在就医结束后向户籍所在地或者经常居住地乡镇人民政府、街道办事处提出医疗救助申请，经审核、公示后，报县级人民政府医疗保障部门确认。
连续编号分项核对·列举事项的分项归属
-/
def check_719fa6e5c2d3_28 : Rule :=
  ⟨"医疗救助按照下列程序实施：", .candidate, ["对医疗救助对象参加城乡居民基本医疗保险缴费的资助，由县级以上人民政府医疗保障部门会同本级财政部门按照规定程序划转", "对最低生活保障对象、特困人员、孤儿（含事实无人抚养儿童）、高龄低收入老年人、防止返贫监测对象在定点医药机构就医发生的医疗费用的补助，实行直接救助，由定点医药机构直接结算", "对最低生活保障边缘家庭成员、刚性支出困难家庭中符合条件的大病患者、享受国家定期抚恤补助的优抚对象在定点医药机构就医发生的医疗费用的补助，实行依申请救助，由其在就医结束后向户籍所在地或者经常居住地乡镇人民政府、街道办事处提出医疗救助申请，经审核、公示后，报县级人民政府医疗保障部门确认"]⟩
theorem rule_719fa6e5c2d3_28 (e : Evidence) :
    confirmed check_719fa6e5c2d3_28 e = true ↔ e.sameCase = true ∧ e.common check_719fa6e5c2d3_28.head = .yes ∧
      (∃ s ∈ check_719fa6e5c2d3_28.items, matched check_719fa6e5c2d3_28 e s = true) ∧
      (requiresAll check_719fa6e5c2d3_28.mode = true → ∀ s ∈ check_719fa6e5c2d3_28.items, accounted check_719fa6e5c2d3_28 e s = true) :=
  confirmed_iff check_719fa6e5c2d3_28 e
set_option maxRecDepth 4096 in
example : tests check_719fa6e5c2d3_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十条（节选）　对最低生活保障对象、特困人员中的在园幼儿、在校学生给予下列教育救助：（一）对接受学前教育的救助对象减免保教费、补助生活费；（二）对接受义务教育的救助对象发放生活补助费；（三）对接受普通高中教育的救助对象发放国家助学金，对其中农村户籍的教育救助对象减免学杂费；（四）对接受中等职业教育的救助对象免除学费、发放国家助学金；（五）对接受普通高等教育的救助对象发放国家助学金、提供国家助学贷款、安排勤工助学岗位等。
连续编号分项核对·列举事项的分项归属
-/
def check_719fa6e5c2d3_30 : Rule :=
  ⟨"对最低生活保障对象、特困人员中的在园幼儿、在校学生给予下列教育救助：", .candidate, ["对接受学前教育的救助对象减免保教费、补助生活费", "对接受义务教育的救助对象发放生活补助费", "对接受普通高中教育的救助对象发放国家助学金，对其中农村户籍的教育救助对象减免学杂费", "对接受中等职业教育的救助对象免除学费、发放国家助学金", "对接受普通高等教育的救助对象发放国家助学金、提供国家助学贷款、安排勤工助学岗位等"]⟩
theorem rule_719fa6e5c2d3_30 (e : Evidence) :
    confirmed check_719fa6e5c2d3_30 e = true ↔ e.sameCase = true ∧ e.common check_719fa6e5c2d3_30.head = .yes ∧
      (∃ s ∈ check_719fa6e5c2d3_30.items, matched check_719fa6e5c2d3_30 e s = true) ∧
      (requiresAll check_719fa6e5c2d3_30.mode = true → ∀ s ∈ check_719fa6e5c2d3_30.items, accounted check_719fa6e5c2d3_30 e s = true) :=
  confirmed_iff check_719fa6e5c2d3_30 e
set_option maxRecDepth 4096 in
example : tests check_719fa6e5c2d3_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第九条（节选）　在禁牧区域内禁止下列活动：（一）放养牛、羊等草食动物；（二）破坏、盗窃、擅自移动禁牧的标志、围栏设施；（三）法律、法规规定禁止的其他活动。
连续编号分项核对·列举禁令的行为命中
-/
def check_bc0cb4762cbd_9 : Rule :=
  ⟨"在禁牧区域内禁止下列活动：", .prohibited, ["放养牛、羊等草食动物", "破坏、盗窃、擅自移动禁牧的标志、围栏设施", "法律、法规规定禁止的其他活动"]⟩
theorem rule_bc0cb4762cbd_9 (e : Evidence) :
    confirmed check_bc0cb4762cbd_9 e = true ↔ e.sameCase = true ∧ e.common check_bc0cb4762cbd_9.head = .yes ∧
      (∃ s ∈ check_bc0cb4762cbd_9.items, matched check_bc0cb4762cbd_9 e s = true) ∧
      (requiresAll check_bc0cb4762cbd_9.mode = true → ∀ s ∈ check_bc0cb4762cbd_9.items, accounted check_bc0cb4762cbd_9 e s = true) :=
  confirmed_iff check_bc0cb4762cbd_9 e
set_option maxRecDepth 4096 in
example : tests check_bc0cb4762cbd_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十条（节选）　农牧、林业主管部门和乡（镇）人民政府监督检查人员履行监督检查职责时，有权采取以下措施：（一）要求被检查单位或者个人提供相关的文件和资料，并可以进行查阅或者复制；（二）要求被检查单位或者个人对草原、林地权属等情况作出说明；（三）进入违法现场进行拍照、摄像和勘验；（四）责令停止违法行为；（五）实施行政处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_bc0cb4762cbd_20 : Rule :=
  ⟨"农牧、林业主管部门和乡（镇）人民政府监督检查人员履行监督检查职责时，有权采取以下措施：", .candidate, ["要求被检查单位或者个人提供相关的文件和资料，并可以进行查阅或者复制", "要求被检查单位或者个人对草原、林地权属等情况作出说明", "进入违法现场进行拍照、摄像和勘验", "责令停止违法行为", "实施行政处罚"]⟩
theorem rule_bc0cb4762cbd_20 (e : Evidence) :
    confirmed check_bc0cb4762cbd_20 e = true ↔ e.sameCase = true ∧ e.common check_bc0cb4762cbd_20.head = .yes ∧
      (∃ s ∈ check_bc0cb4762cbd_20.items, matched check_bc0cb4762cbd_20 e s = true) ∧
      (requiresAll check_bc0cb4762cbd_20.mode = true → ∀ s ∈ check_bc0cb4762cbd_20.items, accounted check_bc0cb4762cbd_20 e s = true) :=
  confirmed_iff check_bc0cb4762cbd_20 e
set_option maxRecDepth 4096 in
example : tests check_bc0cb4762cbd_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十条（节选）　行政复议机关审理下列行政复议案件，认为事实清楚、权利义务关系明确、争议不大的，可以适用简易程序：（一）被申请行政复议的行政行为是当场作出；（二）被申请行政复议的行政行为是警告或者通报批评；（三）案件涉及款额三千元以下；（四）属于政府信息公开案件。
连续编号分项核对·列举事项的分项归属
-/
def check_df8f935d28cb_30 : Rule :=
  ⟨"行政复议机关审理下列行政复议案件，认为事实清楚、权利义务关系明确、争议不大的，可以适用简易程序：", .candidate, ["被申请行政复议的行政行为是当场作出", "被申请行政复议的行政行为是警告或者通报批评", "案件涉及款额三千元以下", "属于政府信息公开案件"]⟩
theorem rule_df8f935d28cb_30 (e : Evidence) :
    confirmed check_df8f935d28cb_30 e = true ↔ e.sameCase = true ∧ e.common check_df8f935d28cb_30.head = .yes ∧
      (∃ s ∈ check_df8f935d28cb_30.items, matched check_df8f935d28cb_30 e s = true) ∧
      (requiresAll check_df8f935d28cb_30.mode = true → ∀ s ∈ check_df8f935d28cb_30.items, accounted check_df8f935d28cb_30 e s = true) :=
  confirmed_iff check_df8f935d28cb_30 e
set_option maxRecDepth 4096 in
example : tests check_df8f935d28cb_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第七条（节选）　不负有法定职责、特定义务或者约定义务的人员，为保护国家利益、公共利益或者他人人身、财产安全，实施下列行为，确认为见义勇为行为：（一）制止正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为的；（二）制止正在实施的侵害国家财产、集体财产或者他人人身、财产安全的违法犯罪行为的；（三）抓获或者主动协助有关机关抓获犯罪嫌疑人、罪犯的；（四）抢险、救灾、救人的；（五）依法确认的其他见义勇为行为的。
连续编号分项核对·列举事项的分项归属
-/
def check_d13b2347e786_7 : Rule :=
  ⟨"不负有法定职责、特定义务或者约定义务的人员，为保护国家利益、公共利益或者他人人身、财产安全，实施下列行为，确认为见义勇为行为：", .candidate, ["制止正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为的", "制止正在实施的侵害国家财产、集体财产或者他人人身、财产安全的违法犯罪行为的", "抓获或者主动协助有关机关抓获犯罪嫌疑人、罪犯的", "抢险、救灾、救人的", "依法确认的其他见义勇为行为的"]⟩
theorem rule_d13b2347e786_7 (e : Evidence) :
    confirmed check_d13b2347e786_7 e = true ↔ e.sameCase = true ∧ e.common check_d13b2347e786_7.head = .yes ∧
      (∃ s ∈ check_d13b2347e786_7.items, matched check_d13b2347e786_7 e s = true) ∧
      (requiresAll check_d13b2347e786_7.mode = true → ∀ s ∈ check_d13b2347e786_7.items, accounted check_d13b2347e786_7 e s = true) :=
  confirmed_iff check_d13b2347e786_7 e
set_option maxRecDepth 4096 in
example : tests check_d13b2347e786_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第七条（节选）　财政部门依法对下列事项实施监督：（一）财政、税收法律、法规的执行情况；（二）本级各部门及其所属各单位预算管理有关工作；（三）税收收入和非税收入的征收、管理情况；（四）国库集中收付和预算单位银行账户的使用、管理情况；（五）政府采购活动；（六）行政、事业单位国有资产的管理情况；（七）政府性债务资金的管理、使用情况；（八）财务会计制度的执行情况；（九）法律、法规规定的其他财政监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_19302e142b0f_7 : Rule :=
  ⟨"财政部门依法对下列事项实施监督：", .candidate, ["财政、税收法律、法规的执行情况", "本级各部门及其所属各单位预算管理有关工作", "税收收入和非税收入的征收、管理情况", "国库集中收付和预算单位银行账户的使用、管理情况", "政府采购活动", "行政、事业单位国有资产的管理情况", "政府性债务资金的管理、使用情况", "财务会计制度的执行情况", "法律、法规规定的其他财政监督事项"]⟩
theorem rule_19302e142b0f_7 (e : Evidence) :
    confirmed check_19302e142b0f_7 e = true ↔ e.sameCase = true ∧ e.common check_19302e142b0f_7.head = .yes ∧
      (∃ s ∈ check_19302e142b0f_7.items, matched check_19302e142b0f_7 e s = true) ∧
      (requiresAll check_19302e142b0f_7.mode = true → ∀ s ∈ check_19302e142b0f_7.items, accounted check_19302e142b0f_7 e s = true) :=
  confirmed_iff check_19302e142b0f_7 e
set_option maxRecDepth 4096 in
example : tests check_19302e142b0f_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第二十二条（节选）　财政部门工作人员在财政监督工作中有下列行为之一的，由所在单位或者其他有权机关依法追究相应责任：（一）玩忽职守、滥用职权、徇私舞弊的；（二）泄露在财政监督工作中知悉的国家秘密和商业秘密的；（三）其他违法行为。
连续编号分项核对·择一事由的触发
-/
def check_19302e142b0f_22 : Rule :=
  ⟨"财政部门工作人员在财政监督工作中有下列行为之一的，由所在单位或者其他有权机关依法追究相应责任：", .reason, ["玩忽职守、滥用职权、徇私舞弊的", "泄露在财政监督工作中知悉的国家秘密和商业秘密的", "其他违法行为"]⟩
theorem rule_19302e142b0f_22 (e : Evidence) :
    confirmed check_19302e142b0f_22 e = true ↔ e.sameCase = true ∧ e.common check_19302e142b0f_22.head = .yes ∧
      (∃ s ∈ check_19302e142b0f_22.items, matched check_19302e142b0f_22 e s = true) ∧
      (requiresAll check_19302e142b0f_22.mode = true → ∀ s ∈ check_19302e142b0f_22.items, accounted check_19302e142b0f_22 e s = true) :=
  confirmed_iff check_19302e142b0f_22 e
set_option maxRecDepth 4096 in
example : tests check_19302e142b0f_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十九条（节选）　机动车上道路行驶，应当遵守下列规定：（一）没有道路中心线的道路，城市道路时速不得超过三十公里，公路时速不得超过四十公里；（二）同方向只有一条机动车道的道路，城市道路时速不得超过五十公里，公路时速不得超过七十公里；（三）同方向二条以上机动车道的道路，城市道路时速不得超过七十公里，公路时速不得超过八十公里；（四）高速公路时速不得超过一百二十公里。
连续编号分项核对·逐项要求的履行记录
-/
def check_50e39f718b2e_39 : Rule :=
  ⟨"机动车上道路行驶，应当遵守下列规定：", .duty, ["没有道路中心线的道路，城市道路时速不得超过三十公里，公路时速不得超过四十公里", "同方向只有一条机动车道的道路，城市道路时速不得超过五十公里，公路时速不得超过七十公里", "同方向二条以上机动车道的道路，城市道路时速不得超过七十公里，公路时速不得超过八十公里", "高速公路时速不得超过一百二十公里"]⟩
theorem rule_50e39f718b2e_39 (e : Evidence) :
    confirmed check_50e39f718b2e_39 e = true ↔ e.sameCase = true ∧ e.common check_50e39f718b2e_39.head = .yes ∧
      (∃ s ∈ check_50e39f718b2e_39.items, matched check_50e39f718b2e_39 e s = true) ∧
      (requiresAll check_50e39f718b2e_39.mode = true → ∀ s ∈ check_50e39f718b2e_39.items, accounted check_50e39f718b2e_39 e s = true) :=
  confirmed_iff check_50e39f718b2e_39 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十三条（节选）　驾驶残疾人机动轮椅车应当遵守下列规定：（一）携带公安机关交通管理部门核发的残疾人机动轮椅车行驶证；（二）可以载一名陪护人员，但不得从事营运。
连续编号分项核对·逐项要求的履行记录
-/
def check_50e39f718b2e_53 : Rule :=
  ⟨"驾驶残疾人机动轮椅车应当遵守下列规定：", .duty, ["携带公安机关交通管理部门核发的残疾人机动轮椅车行驶证", "可以载一名陪护人员，但不得从事营运"]⟩
theorem rule_50e39f718b2e_53 (e : Evidence) :
    confirmed check_50e39f718b2e_53 e = true ↔ e.sameCase = true ∧ e.common check_50e39f718b2e_53.head = .yes ∧
      (∃ s ∈ check_50e39f718b2e_53.items, matched check_50e39f718b2e_53 e s = true) ∧
      (requiresAll check_50e39f718b2e_53.mode = true → ∀ s ∈ check_50e39f718b2e_53.items, accounted check_50e39f718b2e_53 e s = true) :=
  confirmed_iff check_50e39f718b2e_53 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_53 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十条（节选）　从事城市公共汽车客运经营的，应当具备下列条件：（一）有符合规定经检测合格的车辆和站场设施、运营资金；（二）有符合安全运营条件的线路和站点方案；（三）有符合规定的驾驶人员；（四）有与经营业务相适应的管理人员和健全的组织机构、安全管理制度，能够承担相应的责任；（五）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_3e211e1dfab8_20 : Rule :=
  ⟨"从事城市公共汽车客运经营的，应当具备下列条件：", .duty, ["有符合规定经检测合格的车辆和站场设施、运营资金", "有符合安全运营条件的线路和站点方案", "有符合规定的驾驶人员", "有与经营业务相适应的管理人员和健全的组织机构、安全管理制度，能够承担相应的责任", "法律、法规规定的其他条件"]⟩
theorem rule_3e211e1dfab8_20 (e : Evidence) :
    confirmed check_3e211e1dfab8_20 e = true ↔ e.sameCase = true ∧ e.common check_3e211e1dfab8_20.head = .yes ∧
      (∃ s ∈ check_3e211e1dfab8_20.items, matched check_3e211e1dfab8_20 e s = true) ∧
      (requiresAll check_3e211e1dfab8_20.mode = true → ∀ s ∈ check_3e211e1dfab8_20.items, accounted check_3e211e1dfab8_20 e s = true) :=
  confirmed_iff check_3e211e1dfab8_20 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十一条（节选）　从事出租汽车客运经营的，应当具备下列条件：（一）有符合规定经检测合格的车辆；（二）有与其经营规模相适应的经营场所、站场；（三）有符合规定的驾驶人员；（四）有健全的组织机构和安全管理制度，能够承担相应的责任；（五）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_3e211e1dfab8_21 : Rule :=
  ⟨"从事出租汽车客运经营的，应当具备下列条件：", .duty, ["有符合规定经检测合格的车辆", "有与其经营规模相适应的经营场所、站场", "有符合规定的驾驶人员", "有健全的组织机构和安全管理制度，能够承担相应的责任", "法律、法规规定的其他条件"]⟩
theorem rule_3e211e1dfab8_21 (e : Evidence) :
    confirmed check_3e211e1dfab8_21 e = true ↔ e.sameCase = true ∧ e.common check_3e211e1dfab8_21.head = .yes ∧
      (∃ s ∈ check_3e211e1dfab8_21.items, matched check_3e211e1dfab8_21 e s = true) ∧
      (requiresAll check_3e211e1dfab8_21.mode = true → ∀ s ∈ check_3e211e1dfab8_21.items, accounted check_3e211e1dfab8_21 e s = true) :=
  confirmed_iff check_3e211e1dfab8_21 e
set_option maxRecDepth 4096 in
example : tests check_3e211e1dfab8_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十一条（节选）　长城保护员应当履行下列保护责任：（一）巡查、看护长城及其历史环境风貌、长城保护标志和有关长城防护设施，并做好记录；（二）定期向县级人民政府文物主管部门报告长城保护状况和工作情况；（三）发现长城以及长城保护标志、有关长城防护设施受到人为破坏或者自然损毁的，及时向县级人民政府文物主管部门或者公安机关报告，并协助做好相关工作；（四）协助县级人民政府文物主管部门做好长城日常养护、长城保护宣传等工作；（五）其他工作责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_0653c7d0b8f3_21 : Rule :=
  ⟨"长城保护员应当履行下列保护责任：", .duty, ["巡查、看护长城及其历史环境风貌、长城保护标志和有关长城防护设施，并做好记录", "定期向县级人民政府文物主管部门报告长城保护状况和工作情况", "发现长城以及长城保护标志、有关长城防护设施受到人为破坏或者自然损毁的，及时向县级人民政府文物主管部门或者公安机关报告，并协助做好相关工作", "协助县级人民政府文物主管部门做好长城日常养护、长城保护宣传等工作", "其他工作责任"]⟩
theorem rule_0653c7d0b8f3_21 (e : Evidence) :
    confirmed check_0653c7d0b8f3_21 e = true ↔ e.sameCase = true ∧ e.common check_0653c7d0b8f3_21.head = .yes ∧
      (∃ s ∈ check_0653c7d0b8f3_21.items, matched check_0653c7d0b8f3_21 e s = true) ∧
      (requiresAll check_0653c7d0b8f3_21.mode = true → ∀ s ∈ check_0653c7d0b8f3_21.items, accounted check_0653c7d0b8f3_21 e s = true) :=
  confirmed_iff check_0653c7d0b8f3_21 e
set_option maxRecDepth 4096 in
example : tests check_0653c7d0b8f3_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十一条（节选）　地震灾区有关人民政府除依法采取的紧急措施外，还应当采取下列措施：（一）公告震情、灾情、抗震救灾动态信息；（二）组织公民参加抗震救灾；（三）情况紧急时，依法向单位和个人征用抗震救灾设施装备、场地和其他物资；（四）其他应急措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_32d46db29ecb_31 : Rule :=
  ⟨"地震灾区有关人民政府除依法采取的紧急措施外，还应当采取下列措施：", .duty, ["公告震情、灾情、抗震救灾动态信息", "组织公民参加抗震救灾", "情况紧急时，依法向单位和个人征用抗震救灾设施装备、场地和其他物资", "其他应急措施"]⟩
theorem rule_32d46db29ecb_31 (e : Evidence) :
    confirmed check_32d46db29ecb_31 e = true ↔ e.sameCase = true ∧ e.common check_32d46db29ecb_31.head = .yes ∧
      (∃ s ∈ check_32d46db29ecb_31.items, matched check_32d46db29ecb_31 e s = true) ∧
      (requiresAll check_32d46db29ecb_31.mode = true → ∀ s ∈ check_32d46db29ecb_31.items, accounted check_32d46db29ecb_31 e s = true) :=
  confirmed_iff check_32d46db29ecb_31 e
set_option maxRecDepth 4096 in
example : tests check_32d46db29ecb_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十五条（节选）　县级以上人民政府食品安全监督管理部门在履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制合同、票据、账簿以及其他有关资料，向有关人员了解情况；（四）查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂和食品相关产品，以及用于违法生产经营或者被污染的工具、设备；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a1ca83c44c25_25 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门在履行食品安全监督管理职责时，有权采取下列措施：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", "查阅、复制合同、票据、账簿以及其他有关资料，向有关人员了解情况", "查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂和食品相关产品，以及用于违法生产经营或者被污染的工具、设备", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_a1ca83c44c25_25 (e : Evidence) :
    confirmed check_a1ca83c44c25_25 e = true ↔ e.sameCase = true ∧ e.common check_a1ca83c44c25_25.head = .yes ∧
      (∃ s ∈ check_a1ca83c44c25_25.items, matched check_a1ca83c44c25_25 e s = true) ∧
      (requiresAll check_a1ca83c44c25_25.mode = true → ∀ s ∈ check_a1ca83c44c25_25.items, accounted check_a1ca83c44c25_25 e s = true) :=
  confirmed_iff check_a1ca83c44c25_25 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
