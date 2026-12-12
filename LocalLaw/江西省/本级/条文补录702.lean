import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当拓展入境旅游市场，按照国家和本省有关规定为境外旅游者提供入出境便利。
县级以上职责
-/
def check_d2e73a7c2a80_26 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "拓展入境旅游市场，按照国家和本省有关规定为境外旅游者提供入出境便利", false⟩
theorem rule_d2e73a7c2a80_26 (xs : List Entry) :
    review check_d2e73a7c2a80_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2e73a7c2a80_26 x :=
  witness _ _
example : tests check_d2e73a7c2a80_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好无障碍环境建设工作。
乡镇和街道职责
-/
def check_5a223fca4f85_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好无障碍环境建设工作", false⟩
theorem rule_5a223fca4f85_4 (xs : List Entry) :
    review check_5a223fca4f85_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a223fca4f85_4 x :=
  witness _ _
example : tests check_5a223fca4f85_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十六条（节选）　县级以上人民政府应当建立发展改革、民政、财政、住房城乡建设、残疾人联合会等共同参与、互相配合的工作机制，支持、引导残疾人家庭无障碍设施改造、老年人家庭适老化改造工作。
县级以上职责
-/
def check_5a223fca4f85_16 : Rule := ⟨.countyUp, "县级以上人民政府", "建立发展改革、民政、财政、住房城乡建设、残疾人联合会等共同参与、互相配合的工作机制，支持、引导残疾人家庭无障碍设施改造、老年人家庭适老化改造工作", false⟩
theorem rule_5a223fca4f85_16 (xs : List Entry) :
    review check_5a223fca4f85_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a223fca4f85_16 x :=
  witness _ _
example : tests check_5a223fca4f85_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十四条（节选）　县级以上人民政府工业和信息化主管部门应当采取措施推进适老化、无障碍智能终端与信息技术产品生产制造，指导制造业企业开展智能终端无障碍适配升级改造，促进无障碍相关产业发展。
县级以上职责
-/
def check_5a223fca4f85_34 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化主管部门", "采取措施推进适老化、无障碍智能终端与信息技术产品生产制造，指导制造业企业开展智能终端无障碍适配升级改造，促进无障碍相关产业发展", false⟩
theorem rule_5a223fca4f85_34 (xs : List Entry) :
    review check_5a223fca4f85_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a223fca4f85_34 x :=
  witness _ _
example : tests check_5a223fca4f85_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十一条（节选）　县级以上人民政府应当建立无障碍环境建设信息公示制度，定期发布无障碍环境建设情况通报，向社会公布无障碍环境建设情况。
县级以上职责
-/
def check_5a223fca4f85_41 : Rule := ⟨.countyUp, "县级以上人民政府", "建立无障碍环境建设信息公示制度，定期发布无障碍环境建设情况通报，向社会公布无障碍环境建设情况", false⟩
theorem rule_5a223fca4f85_41 (xs : List Entry) :
    review check_5a223fca4f85_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a223fca4f85_41 x :=
  witness _ _
example : tests check_5a223fca4f85_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六条（节选）　任何组织或者个人不得采取殴打、虐待、胁迫、禁闭等侵害未成年人身心健康的方式对未成年人行为进行干预。
普遍禁止
-/
def check_83579ad42747_6 : Rule := ⟨.publicActors, "任何组织或者个人", "采取殴打、虐待、胁迫、禁闭等侵害未成年人身心健康的方式对未成年人行为进行干预", true⟩
theorem rule_83579ad42747_6 (xs : List Entry) :
    review check_83579ad42747_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83579ad42747_6 x :=
  witness _ _
example : tests check_83579ad42747_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十三条（节选）　各级人民政府应当按照属地管理、分级负责的原则，建立健全未成年人防溺水责任制，加强防溺水宣传教育、设施设备配备、隐患排查整治、巡查管理、应急救援、事故处置等工作。
各级职责
-/
def check_83579ad42747_33 : Rule := ⟨.localLevels, "各级人民政府", "按照属地管理、分级负责的原则，建立健全未成年人防溺水责任制，加强防溺水宣传教育、设施设备配备、隐患排查整治、巡查管理、应急救援、事故处置等工作", false⟩
theorem rule_83579ad42747_33 (xs : List Entry) :
    review check_83579ad42747_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83579ad42747_33 x :=
  witness _ _
example : tests check_83579ad42747_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十六条（节选）　任何单位和个人不得要求机动车所有人到指定的环保检验机构进行环保检验。
普遍禁止
-/
def check_3ba297b75882_26 : Rule := ⟨.publicActors, "任何单位和个人", "要求机动车所有人到指定的环保检验机构进行环保检验", true⟩
theorem rule_3ba297b75882_26 (xs : List Entry) :
    review check_3ba297b75882_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ba297b75882_26 x :=
  witness _ _
example : tests check_3ba297b75882_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第三十六条（节选）　县级以上人民政府市场监督管理、商务部门应当加强机动车燃料生产、销售活动的监督检查，依法查处机动车燃料质量违法行为。
县级以上职责
-/
def check_3ba297b75882_36 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、商务部门", "加强机动车燃料生产、销售活动的监督检查，依法查处机动车燃料质量违法行为", false⟩
theorem rule_3ba297b75882_36 (xs : List Entry) :
    review check_3ba297b75882_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ba297b75882_36 x :=
  witness _ _
example : tests check_3ba297b75882_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第三十七条（节选）　县级以上人民政府发展改革、财政、市场监督管理等部门应当对机动车环保检验机构收费项目和收费标准的执行情况加强监督检查，及时查处违法收费行为。
县级以上职责
-/
def check_3ba297b75882_37 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、市场监督管理等部门", "对机动车环保检验机构收费项目和收费标准的执行情况加强监督检查，及时查处违法收费行为", false⟩
theorem rule_3ba297b75882_37 (xs : List Entry) :
    review check_3ba297b75882_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ba297b75882_37 x :=
  witness _ _
example : tests check_3ba297b75882_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第三条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_996a48c15d98_3 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_996a48c15d98_3 (xs : List Entry) :
    review check_996a48c15d98_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_996a48c15d98_3 x :=
  witness _ _
example : tests check_996a48c15d98_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十条（节选）　任何单位和个人都应当维护村镇公共设施的正常使用，保护村镇内的文物古迹、古建筑、古村落、古树名木和风景名胜。
普遍义务
-/
def check_c1bc5351dba3_30 : Rule := ⟨.publicActors, "任何单位和个人都", "维护村镇公共设施的正常使用，保护村镇内的文物古迹、古建筑、古村落、古树名木和风景名胜", false⟩
theorem rule_c1bc5351dba3_30 (xs : List Entry) :
    review check_c1bc5351dba3_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1bc5351dba3_30 x :=
  witness _ _
example : tests check_c1bc5351dba3_30 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十二条（节选）　任何单位和个人都应当维护村容镇貌和环境卫生。
普遍义务
-/
def check_c1bc5351dba3_32 : Rule := ⟨.publicActors, "任何单位和个人都", "维护村容镇貌和环境卫生", false⟩
theorem rule_c1bc5351dba3_32 (xs : List Entry) :
    review check_c1bc5351dba3_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1bc5351dba3_32 x :=
  witness _ _
example : tests check_c1bc5351dba3_32 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十三条（节选）　县级以上人民政府及其林业、农业农村等有关主管部门应当在防治技术、设备等方面，扶持林业经营者建立林业有害生物防治合作组织，按国家有关规定将防治需要的相关机具列入农机补贴范围。
县级以上职责
-/
def check_bbfd0346473f_33 : Rule := ⟨.countyUp, "县级以上人民政府及其林业、农业农村等有关主管部门", "在防治技术、设备等方面，扶持林业经营者建立林业有害生物防治合作组织，按国家有关规定将防治需要的相关机具列入农机补贴范围", false⟩
theorem rule_bbfd0346473f_33 (xs : List Entry) :
    review check_bbfd0346473f_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbfd0346473f_33 x :=
  witness _ _
example : tests check_bbfd0346473f_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十六条（节选）　县级以上人民政府及其林业、科技等部门应当支持相关科研、教学、生产单位开展林业有害生物防治科学研究，引进、推广和应用先进实用技术。
县级以上职责
-/
def check_bbfd0346473f_36 : Rule := ⟨.countyUp, "县级以上人民政府及其林业、科技等部门", "支持相关科研、教学、生产单位开展林业有害生物防治科学研究，引进、推广和应用先进实用技术", false⟩
theorem rule_bbfd0346473f_36 (xs : List Entry) :
    review check_bbfd0346473f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbfd0346473f_36 x :=
  witness _ _
example : tests check_bbfd0346473f_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十一条（节选）　任何单位和个人不得阻碍林产品质量安全监督管理人员依法执行职务。
普遍禁止
-/
def check_cf7acbb8e847_31 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍林产品质量安全监督管理人员依法执行职务", true⟩
theorem rule_cf7acbb8e847_31 (xs : List Entry) :
    review check_cf7acbb8e847_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf7acbb8e847_31 x :=
  witness _ _
example : tests check_cf7acbb8e847_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十八条（节选）　县级以上人民政府林业主管部门应当建立林产品质量安全投诉和举报制度，公开投诉和举报电话、通信地址或者电子邮箱，受理有关林产品质量安全的投诉和举报，并依法及时调查处理。
县级以上职责
-/
def check_cf7acbb8e847_38 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "建立林产品质量安全投诉和举报制度，公开投诉和举报电话、通信地址或者电子邮箱，受理有关林产品质量安全的投诉和举报，并依法及时调查处理", false⟩
theorem rule_cf7acbb8e847_38 (xs : List Entry) :
    review check_cf7acbb8e847_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf7acbb8e847_38 x :=
  witness _ _
example : tests check_cf7acbb8e847_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第五条（节选）　县级以上人民政府应当对在林木种质资源保护、林木良种选育和推广等工作中作出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
县级以上职责
-/
def check_061885a49bbc_5 : Rule := ⟨.countyUp, "县级以上人民政府", "对在林木种质资源保护、林木良种选育和推广等工作中作出显著成绩的单位和个人，按照有关规定给予表彰和奖励", false⟩
theorem rule_061885a49bbc_5 (xs : List Entry) :
    review check_061885a49bbc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_061885a49bbc_5 x :=
  witness _ _
example : tests check_061885a49bbc_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十四条（节选）　县级以上人民政府标准化主管部门和有关部门应当建立标准分类监督机制，强化依据标准监管，保证强制性标准严格执行。
县级以上职责
-/
def check_21da0d8f9015_34 : Rule := ⟨.countyUp, "县级以上人民政府标准化主管部门和有关部门", "建立标准分类监督机制，强化依据标准监管，保证强制性标准严格执行", false⟩
theorem rule_21da0d8f9015_34 (xs : List Entry) :
    review check_21da0d8f9015_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21da0d8f9015_34 x :=
  witness _ _
example : tests check_21da0d8f9015_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三条（节选）　各级人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_df63097d177b_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入本级财政预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_df63097d177b_3 (xs : List Entry) :
    review check_df63097d177b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df63097d177b_3 x :=
  witness _ _
example : tests check_df63097d177b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_df63097d177b_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，并对所属单位、村（居）民委员会等的档案工作实行监督和指导", false⟩
theorem rule_df63097d177b_11 (xs : List Entry) :
    review check_df63097d177b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df63097d177b_11 x :=
  witness _ _
example : tests check_df63097d177b_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十一条（节选）　县级以上人民政府林业主管部门应当加强对森林风景资源培育和保护工作的指导、检查和监督。
县级以上职责
-/
def check_afc61c98027f_21 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "加强对森林风景资源培育和保护工作的指导、检查和监督", false⟩
theorem rule_afc61c98027f_21 (xs : List Entry) :
    review check_afc61c98027f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afc61c98027f_21 x :=
  witness _ _
example : tests check_afc61c98027f_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第六条（节选）　各级人民政府应当组织全民义务植树，开展植树造林活动，加强森林资源保护和生态建设。
各级职责
-/
def check_793c1186639c_6 : Rule := ⟨.localLevels, "各级人民政府", "组织全民义务植树，开展植树造林活动，加强森林资源保护和生态建设", false⟩
theorem rule_793c1186639c_6 (xs : List Entry) :
    review check_793c1186639c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_793c1186639c_6 x :=
  witness _ _
example : tests check_793c1186639c_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第八条（节选）　县级以上人民政府林业主管部门应当指导农村集体经济组织和经营森林、林木的有关单位，编制森林经营方案。
县级以上职责
-/
def check_793c1186639c_8 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "指导农村集体经济组织和经营森林、林木的有关单位，编制森林经营方案", false⟩
theorem rule_793c1186639c_8 (xs : List Entry) :
    review check_793c1186639c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_793c1186639c_8 x :=
  witness _ _
example : tests check_793c1186639c_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第五十一条（节选）　县级以上人民政府林业主管部门应当加强林权管理工作，引导和支持家庭承包山在林业产权交易中心依法流转。
县级以上职责
-/
def check_793c1186639c_51 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "加强林权管理工作，引导和支持家庭承包山在林业产权交易中心依法流转", false⟩
theorem rule_793c1186639c_51 (xs : List Entry) :
    review check_793c1186639c_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_793c1186639c_51 x :=
  witness _ _
example : tests check_793c1186639c_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十六条（节选）　县级以上人民政府林业主管部门应当会同国有资产、财政、审计等部门加强对国有森林资源转让金使用情况的监督检查。
县级以上职责
-/
def check_9b197cccc512_26 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "会同国有资产、财政、审计等部门加强对国有森林资源转让金使用情况的监督检查", false⟩
theorem rule_9b197cccc512_26 (xs : List Entry) :
    review check_9b197cccc512_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b197cccc512_26 x :=
  witness _ _
example : tests check_9b197cccc512_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十二条（节选）　任何单位和个人不得破坏或者非法占用森林防火警示宣传标志、火情瞭望台、火险监测站和电子监控、无线通信等设施、设备。
普遍禁止
-/
def check_06fceebdb4c2_12 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者非法占用森林防火警示宣传标志、火情瞭望台、火险监测站和电子监控、无线通信等设施、设备", true⟩
theorem rule_06fceebdb4c2_12 (xs : List Entry) :
    review check_06fceebdb4c2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06fceebdb4c2_12 x :=
  witness _ _
example : tests check_06fceebdb4c2_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十八条（节选）　县级以上人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，并向社会公布。
县级以上职责
-/
def check_06fceebdb4c2_18 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，并向社会公布", false⟩
theorem rule_06fceebdb4c2_18 (xs : List Entry) :
    review check_06fceebdb4c2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06fceebdb4c2_18 x :=
  witness _ _
example : tests check_06fceebdb4c2_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十二条（节选）　县级以上人民政府和有森林防火任务的管理机构应当加强森林防火巡查。
县级以上职责
-/
def check_06fceebdb4c2_22 : Rule := ⟨.countyUp, "县级以上人民政府和有森林防火任务的管理机构", "加强森林防火巡查", false⟩
theorem rule_06fceebdb4c2_22 (xs : List Entry) :
    review check_06fceebdb4c2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06fceebdb4c2_22 x :=
  witness _ _
example : tests check_06fceebdb4c2_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十一条（节选）　各级人民政府应当鼓励、支持农民和农业生产经营组织使用农业防治、生物防治、物理防治和其他非化学防治技术，以及高效、低毒、低残留农药。
各级职责
-/
def check_57b3eac4a48f_21 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、支持农民和农业生产经营组织使用农业防治、生物防治、物理防治和其他非化学防治技术，以及高效、低毒、低残留农药", false⟩
theorem rule_57b3eac4a48f_21 (xs : List Entry) :
    review check_57b3eac4a48f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57b3eac4a48f_21 x :=
  witness _ _
example : tests check_57b3eac4a48f_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十五条（节选）　各级人民政府及其文化和旅游、体育等部门应当创造条件，鼓励、帮助残疾人参加各种文化、体育、娱乐活动，并为其提供适应残疾人特殊需要的公共文化服务和产品。
各级职责
-/
def check_2d81521eaaf1_25 : Rule := ⟨.localLevels, "各级人民政府及其文化和旅游、体育等部门", "创造条件，鼓励、帮助残疾人参加各种文化、体育、娱乐活动，并为其提供适应残疾人特殊需要的公共文化服务和产品", false⟩
theorem rule_2d81521eaaf1_25 (xs : List Entry) :
    review check_2d81521eaaf1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d81521eaaf1_25 x :=
  witness _ _
example : tests check_2d81521eaaf1_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当确定适合残疾人生产、经营的产品、项目，优先安排残疾人福利性单位生产或者经营，并根据残疾人福利性单位的生产特点确定某些产品由其专产。
县级以上职责
-/
def check_2d81521eaaf1_29 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "确定适合残疾人生产、经营的产品、项目，优先安排残疾人福利性单位生产或者经营，并根据残疾人福利性单位的生产特点确定某些产品由其专产", false⟩
theorem rule_2d81521eaaf1_29 (xs : List Entry) :
    review check_2d81521eaaf1_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d81521eaaf1_29 x :=
  witness _ _
example : tests check_2d81521eaaf1_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十三条（节选）　各级人民政府应当支持农村金融服务投向适合残疾人特点的种植业、养殖业、农副产品加工业、家庭手工艺制作、零售商业及各类服务业项目。
各级职责
-/
def check_2d81521eaaf1_33 : Rule := ⟨.localLevels, "各级人民政府", "支持农村金融服务投向适合残疾人特点的种植业、养殖业、农副产品加工业、家庭手工艺制作、零售商业及各类服务业项目", false⟩
theorem rule_2d81521eaaf1_33 (xs : List Entry) :
    review check_2d81521eaaf1_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d81521eaaf1_33 x :=
  witness _ _
example : tests check_2d81521eaaf1_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十八条（节选）　各级人民政府和有关部门应当加快推进与残疾人日常生活密切相关的住宅、社区、学校、福利机构、公共服务场所无障碍设施建设和改造，为困难残疾人家庭住宅无障碍改造提供资助。
各级职责
-/
def check_2d81521eaaf1_48 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "加快推进与残疾人日常生活密切相关的住宅、社区、学校、福利机构、公共服务场所无障碍设施建设和改造，为困难残疾人家庭住宅无障碍改造提供资助", false⟩
theorem rule_2d81521eaaf1_48 (xs : List Entry) :
    review check_2d81521eaaf1_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d81521eaaf1_48 x :=
  witness _ _
example : tests check_2d81521eaaf1_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三条（节选）　各级人民政府应当将民办教育事业纳入国民经济和社会发展规划，鼓励、支持和引导民办教育事业的发展，保障民办学校的办学自主权。
各级职责
-/
def check_f367c1328ca0_3 : Rule := ⟨.localLevels, "各级人民政府", "将民办教育事业纳入国民经济和社会发展规划，鼓励、支持和引导民办教育事业的发展，保障民办学校的办学自主权", false⟩
theorem rule_f367c1328ca0_3 (xs : List Entry) :
    review check_f367c1328ca0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f367c1328ca0_3 x :=
  witness _ _
example : tests check_f367c1328ca0_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十九条（节选）　县级以上人民政府教育、劳动和社会保障行政部门应当将民办学校从事办学活动的信用情况，向社会公布。
县级以上职责
-/
def check_f367c1328ca0_29 : Rule := ⟨.countyUp, "县级以上人民政府教育、劳动和社会保障行政部门", "将民办学校从事办学活动的信用情况，向社会公布", false⟩
theorem rule_f367c1328ca0_29 (xs : List Entry) :
    review check_f367c1328ca0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f367c1328ca0_29 x :=
  witness _ _
example : tests check_f367c1328ca0_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第九条（节选）　县级以上人民政府发展改革部门应当会同统计、工业和信息化、商务等部门对民营经济发展情况进行监测分析，为制定政策、作出决策提供参考。
县级以上职责
-/
def check_5d38638ae8f6_9 : Rule := ⟨.countyUp, "县级以上人民政府发展改革部门", "会同统计、工业和信息化、商务等部门对民营经济发展情况进行监测分析，为制定政策、作出决策提供参考", false⟩
theorem rule_5d38638ae8f6_9 (xs : List Entry) :
    review check_5d38638ae8f6_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_9 x :=
  witness _ _
example : tests check_5d38638ae8f6_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当将民营经济组织纳入科技创新梯次培育体系，分级分类制定扶持政策。
县级以上职责
-/
def check_5d38638ae8f6_26 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将民营经济组织纳入科技创新梯次培育体系，分级分类制定扶持政策", false⟩
theorem rule_5d38638ae8f6_26 (xs : List Entry) :
    review check_5d38638ae8f6_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_26 x :=
  witness _ _
example : tests check_5d38638ae8f6_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十三条（节选）　各级人民政府及有关部门应当建立健全民营经济发展激励机制和畅通有效的政企沟通机制，落实政商交往正负面清单，完善联系民营经济组织和行业协会商会制度，听取民营经济组织和行业协会商会意见建议，解决其反映的合理问题。
各级职责
-/
def check_5d38638ae8f6_33 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "建立健全民营经济发展激励机制和畅通有效的政企沟通机制，落实政商交往正负面清单，完善联系民营经济组织和行业协会商会制度，听取民营经济组织和行业协会商会意见建议，解决其反映的合理问题", false⟩
theorem rule_5d38638ae8f6_33 (xs : List Entry) :
    review check_5d38638ae8f6_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_33 x :=
  witness _ _
example : tests check_5d38638ae8f6_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当制定完善鼓励民营经济组织创业的政策措施，提供创业培训、项目孵化、资金扶持等支持，为民营经济组织创业创造有利条件。
县级以上职责
-/
def check_5d38638ae8f6_37 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "制定完善鼓励民营经济组织创业的政策措施，提供创业培训、项目孵化、资金扶持等支持，为民营经济组织创业创造有利条件", false⟩
theorem rule_5d38638ae8f6_37 (xs : List Entry) :
    review check_5d38638ae8f6_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_37 x :=
  witness _ _
example : tests check_5d38638ae8f6_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十九条（节选）　各级人民政府及有关部门应当运用现代技术手段，推行远程监管、预警防控等非现场监管方式，提高监管效率和水平。
各级职责
-/
def check_5d38638ae8f6_39 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "运用现代技术手段，推行远程监管、预警防控等非现场监管方式，提高监管效率和水平", false⟩
theorem rule_5d38638ae8f6_39 (xs : List Entry) :
    review check_5d38638ae8f6_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_39 x :=
  witness _ _
example : tests check_5d38638ae8f6_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十六条（节选）　任何单位或者个人不得干预民营经济组织及其经营者自主决策的采购、生产、定价、销售和内部管理等事项。
普遍禁止
-/
def check_5d38638ae8f6_46 : Rule := ⟨.publicActors, "任何单位或者个人", "干预民营经济组织及其经营者自主决策的采购、生产、定价、销售和内部管理等事项", true⟩
theorem rule_5d38638ae8f6_46 (xs : List Entry) :
    review check_5d38638ae8f6_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d38638ae8f6_46 x :=
  witness _ _
example : tests check_5d38638ae8f6_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第六条（节选）　县级以上人民政府及气象主管机构、有关部门应当开展气候资源保护和利用法律法规、政策及相关知识的宣传，增强社会公众对气候资源保护和利用的意识。
县级以上职责
-/
def check_0e237a72c83b_6 : Rule := ⟨.countyUp, "县级以上人民政府及气象主管机构、有关部门", "开展气候资源保护和利用法律法规、政策及相关知识的宣传，增强社会公众对气候资源保护和利用的意识", false⟩
theorem rule_0e237a72c83b_6 (xs : List Entry) :
    review check_0e237a72c83b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e237a72c83b_6 x :=
  witness _ _
example : tests check_0e237a72c83b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第九条（节选）　任何组织和个人不得向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源资料。
普遍禁止
-/
def check_0e237a72c83b_9 : Rule := ⟨.publicActors, "任何组织和个人", "向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源资料", true⟩
theorem rule_0e237a72c83b_9 (xs : List Entry) :
    review check_0e237a72c83b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e237a72c83b_9 x :=
  witness _ _
example : tests check_0e237a72c83b_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照职责分工，做好气象灾害防御的相关工作。
县级以上职责
-/
def check_161f3c56700e_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，做好气象灾害防御的相关工作", false⟩
theorem rule_161f3c56700e_5 (xs : List Entry) :
    review check_161f3c56700e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_161f3c56700e_5 x :=
  witness _ _
example : tests check_161f3c56700e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第七条（节选）　县级以上人民政府教育主管部门应当将气象灾害防御知识纳入学校有关教学内容，在科协、气象等团体和专业机构指导下开展科普活动，培养、提高学生气象灾害防范意识和自救、互救能力。
县级以上职责
-/
def check_161f3c56700e_7 : Rule := ⟨.countyUp, "县级以上人民政府教育主管部门", "将气象灾害防御知识纳入学校有关教学内容，在科协、气象等团体和专业机构指导下开展科普活动，培养、提高学生气象灾害防范意识和自救、互救能力", false⟩
theorem rule_161f3c56700e_7 (xs : List Entry) :
    review check_161f3c56700e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_161f3c56700e_7 x :=
  witness _ _
example : tests check_161f3c56700e_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十八条（节选）　县级以上人民政府及有关部门应当根据灾害性天气发生、发展趋势信息以及灾情发展和处置情况，适时调整气象灾害响应级别或者作出解除气象灾害应急措施的决定。
县级以上职责
-/
def check_161f3c56700e_38 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "根据灾害性天气发生、发展趋势信息以及灾情发展和处置情况，适时调整气象灾害响应级别或者作出解除气象灾害应急措施的决定", false⟩
theorem rule_161f3c56700e_38 (xs : List Entry) :
    review check_161f3c56700e_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_161f3c56700e_38 x :=
  witness _ _
example : tests check_161f3c56700e_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十五条（节选）　任何单位和个人不得擅自移动和破坏水利工程标志。
普遍禁止
-/
def check_1719c6a94816_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动和破坏水利工程标志", true⟩
theorem rule_1719c6a94816_25 (xs : List Entry) :
    review check_1719c6a94816_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1719c6a94816_25 x :=
  witness _ _
example : tests check_1719c6a94816_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第四条（节选）　县级以上人民政府公安机关应当按照管理权限和便民利民的原则，依法合理划分水域和陆地的治安管辖范围。
县级以上职责
-/
def check_a45a8e9afb35_4 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "按照管理权限和便民利民的原则，依法合理划分水域和陆地的治安管辖范围", false⟩
theorem rule_a45a8e9afb35_4 (xs : List Entry) :
    review check_a45a8e9afb35_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a45a8e9afb35_4 x :=
  witness _ _
example : tests check_a45a8e9afb35_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第九条（节选）　县级以上人民政府公安机关应当加强对水域公共场所的公共安全视频图像信息系统建设、使用的指导和监督管理。
县级以上职责
-/
def check_a45a8e9afb35_9 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "加强对水域公共场所的公共安全视频图像信息系统建设、使用的指导和监督管理", false⟩
theorem rule_a45a8e9afb35_9 (xs : List Entry) :
    review check_a45a8e9afb35_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a45a8e9afb35_9 x :=
  witness _ _
example : tests check_a45a8e9afb35_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当在本辖区无管理单位的危险公共水域醒目位置设置防溺水安全教育警示牌、宣传标语，配备防溺水设施，常态化开展防溺水巡防和隐患排查工作。
乡镇和街道职责
-/
def check_a45a8e9afb35_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在本辖区无管理单位的危险公共水域醒目位置设置防溺水安全教育警示牌、宣传标语，配备防溺水设施，常态化开展防溺水巡防和隐患排查工作", false⟩
theorem rule_a45a8e9afb35_15 (xs : List Entry) :
    review check_a45a8e9afb35_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a45a8e9afb35_15 x :=
  witness _ _
example : tests check_a45a8e9afb35_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十一条（节选）　县级以上人民政府应当组织交通运输、农业农村、水利、公安、生态环境等部门综合治理无船名船号、无船舶证书、无船籍港船舶。
县级以上职责
-/
def check_a45a8e9afb35_21 : Rule := ⟨.countyUp, "县级以上人民政府", "组织交通运输、农业农村、水利、公安、生态环境等部门综合治理无船名船号、无船舶证书、无船籍港船舶", false⟩
theorem rule_a45a8e9afb35_21 (xs : List Entry) :
    review check_a45a8e9afb35_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a45a8e9afb35_21 x :=
  witness _ _
example : tests check_a45a8e9afb35_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当加强用于农业生产、日常生活等用途的非营业性船舶管理，统一界定用途、登记备案、核定船名、标识管理。
乡镇和街道职责
-/
def check_a45a8e9afb35_22 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强用于农业生产、日常生活等用途的非营业性船舶管理，统一界定用途、登记备案、核定船名、标识管理", false⟩
theorem rule_a45a8e9afb35_22 (xs : List Entry) :
    review check_a45a8e9afb35_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a45a8e9afb35_22 x :=
  witness _ _
example : tests check_a45a8e9afb35_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门应当会同同级有关部门，依照上一级水中长期供求规划，结合本地实际，编制本行政区域的水中长期供求规划，并报同级发展和改革主管部门批准。
县级以上职责
-/
def check_a0bbe7789089_30 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "会同同级有关部门，依照上一级水中长期供求规划，结合本地实际，编制本行政区域的水中长期供求规划，并报同级发展和改革主管部门批准", false⟩
theorem rule_a0bbe7789089_30 (xs : List Entry) :
    review check_a0bbe7789089_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0bbe7789089_30 x :=
  witness _ _
example : tests check_a0bbe7789089_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第五十三条（节选）　县级以上人民政府水行政主管部门应当建立健全水资源随机抽查监管机制，加强对水资源开发、利用、节约、保护等情况以及行政许可事项实施情况的检查和监督，及时发现和处理水资源违法行为。
县级以上职责
-/
def check_a0bbe7789089_53 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "建立健全水资源随机抽查监管机制，加强对水资源开发、利用、节约、保护等情况以及行政许可事项实施情况的检查和监督，及时发现和处理水资源违法行为", false⟩
theorem rule_a0bbe7789089_53 (xs : List Entry) :
    review check_a0bbe7789089_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0bbe7789089_53 x :=
  witness _ _
example : tests check_a0bbe7789089_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第五条（节选）　县级以上人民政府交通运输综合执法机构应当提高执法人员综合素质和执法能力，规范执法行为，严格执行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，全面落实执法责任制。
县级以上职责
-/
def check_44737141bb83_5 : Rule := ⟨.countyUp, "县级以上人民政府交通运输综合执法机构", "提高执法人员综合素质和执法能力，规范执法行为，严格执行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，全面落实执法责任制", false⟩
theorem rule_44737141bb83_5 (xs : List Entry) :
    review check_44737141bb83_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44737141bb83_5 x :=
  witness _ _
example : tests check_44737141bb83_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第七条（节选）　任何单位和个人不得违反航道、港口规划建设航道、港口设施和其他设施。
普遍禁止
-/
def check_44737141bb83_7 : Rule := ⟨.publicActors, "任何单位和个人", "违反航道、港口规划建设航道、港口设施和其他设施", true⟩
theorem rule_44737141bb83_7 (xs : List Entry) :
    review check_44737141bb83_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44737141bb83_7 x :=
  witness _ _
example : tests check_44737141bb83_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第八条（节选）　任何单位和个人不得非法侵占、挪作他用。
普遍禁止
-/
def check_44737141bb83_8 : Rule := ⟨.publicActors, "任何单位和个人", "非法侵占、挪作他用", true⟩
theorem rule_44737141bb83_8 (xs : List Entry) :
    review check_44737141bb83_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44737141bb83_8 x :=
  witness _ _
example : tests check_44737141bb83_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十五条（节选）　县级以上人民政府交通运输等主管部门应当加强水上交通安全的监督管理，采取有效措施，防范船舶碰撞事故的发生。
县级以上职责
-/
def check_44737141bb83_35 : Rule := ⟨.countyUp, "县级以上人民政府交通运输等主管部门", "加强水上交通安全的监督管理，采取有效措施，防范船舶碰撞事故的发生", false⟩
theorem rule_44737141bb83_35 (xs : List Entry) :
    review check_44737141bb83_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44737141bb83_35 x :=
  witness _ _
example : tests check_44737141bb83_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十四条（节选）　任何单位和个人不得指使运行维护机构、生态环境监测机构实施篡改、伪造监测数据或者干扰自动监测设备的行为。
普遍禁止
-/
def check_323badb83ed1_14 : Rule := ⟨.publicActors, "任何单位和个人", "指使运行维护机构、生态环境监测机构实施篡改、伪造监测数据或者干扰自动监测设备的行为", true⟩
theorem rule_323badb83ed1_14 (xs : List Entry) :
    review check_323badb83ed1_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_323badb83ed1_14 x :=
  witness _ _
example : tests check_323badb83ed1_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四十五条（节选）　县级以上人民政府河道主管机关及财政、发展改革、审计主管部门应当加强对河道管理各项收费及其使用的审计、监督和管理。
县级以上职责
-/
def check_228549236539_45 : Rule := ⟨.countyUp, "县级以上人民政府河道主管机关及财政、发展改革、审计主管部门", "加强对河道管理各项收费及其使用的审计、监督和管理", false⟩
theorem rule_228549236539_45 (xs : List Entry) :
    review check_228549236539_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_228549236539_45 x :=
  witness _ _
example : tests check_228549236539_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第五条（节选）　县级以上人民政府应当加强对本行政区域内河道采砂管理工作的领导，建立河道采砂管理的督察、通报、考核、问责制度，健全和完善河道采砂管理协调机制，及时处理河道采砂管理中的重大问题。
县级以上职责
-/
def check_7414f8ad09ff_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内河道采砂管理工作的领导，建立河道采砂管理的督察、通报、考核、问责制度，健全和完善河道采砂管理协调机制，及时处理河道采砂管理中的重大问题", false⟩
theorem rule_7414f8ad09ff_5 (xs : List Entry) :
    review check_7414f8ad09ff_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7414f8ad09ff_5 x :=
  witness _ _
example : tests check_7414f8ad09ff_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第七条（节选）　县级以上人民政府水行政主管部门应当按照河道管理权限，拟订本行政区域内采砂船舶（机具）数量控制实施方案，报本级人民政府批准后组织实施。
县级以上职责
-/
def check_7414f8ad09ff_7 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照河道管理权限，拟订本行政区域内采砂船舶（机具）数量控制实施方案，报本级人民政府批准后组织实施", false⟩
theorem rule_7414f8ad09ff_7 (xs : List Entry) :
    review check_7414f8ad09ff_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7414f8ad09ff_7 x :=
  witness _ _
example : tests check_7414f8ad09ff_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第二十八条（节选）　县级以上人民政府船舶工业、标准化主管部门应当加强采砂、运砂船舶建造的监督管理。
县级以上职责
-/
def check_7414f8ad09ff_28 : Rule := ⟨.countyUp, "县级以上人民政府船舶工业、标准化主管部门", "加强采砂、运砂船舶建造的监督管理", false⟩
theorem rule_7414f8ad09ff_28 (xs : List Entry) :
    review check_7414f8ad09ff_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7414f8ad09ff_28 x :=
  witness _ _
example : tests check_7414f8ad09ff_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第六条（节选）　各级人民政府应当将法制宣传教育纳入综合绩效考核、法治建设考核、综治考核和文明创建考核内容。
各级职责
-/
def check_cfff438c4e64_6 : Rule := ⟨.localLevels, "各级人民政府", "将法制宣传教育纳入综合绩效考核、法治建设考核、综治考核和文明创建考核内容", false⟩
theorem rule_cfff438c4e64_6 (xs : List Entry) :
    review check_cfff438c4e64_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfff438c4e64_6 x :=
  witness _ _
example : tests check_cfff438c4e64_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十九条（节选）　村民委员会、居民委员会应当根据实际情况，采取多种形式，向村民、居民宣传法律知识。
村居委员会职责
-/
def check_cfff438c4e64_19 : Rule := ⟨.committees, "村民委员会、居民委员会", "根据实际情况，采取多种形式，向村民、居民宣传法律知识", false⟩
theorem rule_cfff438c4e64_19 (xs : List Entry) :
    review check_cfff438c4e64_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfff438c4e64_19 x :=
  witness _ _
example : tests check_cfff438c4e64_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二条（节选）　县级以上人民政府司法行政部门应当设立法律援助机构，配备与工作任务相适应的工作人员。
县级以上职责
-/
def check_95320414b178_2 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "设立法律援助机构，配备与工作任务相适应的工作人员", false⟩
theorem rule_95320414b178_2 (xs : List Entry) :
    review check_95320414b178_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95320414b178_2 x :=
  witness _ _
example : tests check_95320414b178_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协同做好法律援助工作，为需要法律援助的公民提供帮助。
乡镇和街道职责
-/
def check_95320414b178_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协同做好法律援助工作，为需要法律援助的公民提供帮助", false⟩
theorem rule_95320414b178_5 (xs : List Entry) :
    review check_95320414b178_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95320414b178_5 x :=
  witness _ _
example : tests check_95320414b178_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第六条（节选）　县级以上人民政府司法行政部门应当统筹协调本行政区域内的法律援助资源，合理调配法律援助人员跨行政区域办理法律援助案件。
县级以上职责
-/
def check_95320414b178_6 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "统筹协调本行政区域内的法律援助资源，合理调配法律援助人员跨行政区域办理法律援助案件", false⟩
theorem rule_95320414b178_6 (xs : List Entry) :
    review check_95320414b178_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95320414b178_6 x :=
  witness _ _
example : tests check_95320414b178_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五条（节选）　县级以上人民政府应当将按规定由地方承担的消防事业经费纳入本级财政预算，并随着经济的发展、消防工作任务的变化、财政保障能力的提高，逐步增加财政投入，保障火灾预防和扑救工作的需要。
县级以上职责
-/
def check_af7a4912421b_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将按规定由地方承担的消防事业经费纳入本级财政预算，并随着经济的发展、消防工作任务的变化、财政保障能力的提高，逐步增加财政投入，保障火灾预防和扑救工作的需要", false⟩
theorem rule_af7a4912421b_5 (xs : List Entry) :
    review check_af7a4912421b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af7a4912421b_5 x :=
  witness _ _
example : tests check_af7a4912421b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十四条（节选）　乡（镇）人民政府和街道办事处应当健全消防安全组织，指导、支持和帮助村（居）民委员会和驻地单位开展群众性消防活动，组织或者协助做好火灾和其他灾害事故善后处理工作。
乡镇和街道职责
-/
def check_af7a4912421b_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "健全消防安全组织，指导、支持和帮助村（居）民委员会和驻地单位开展群众性消防活动，组织或者协助做好火灾和其他灾害事故善后处理工作", false⟩
theorem rule_af7a4912421b_14 (xs : List Entry) :
    review check_af7a4912421b_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af7a4912421b_14 x :=
  witness _ _
example : tests check_af7a4912421b_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十八条（节选）　县级以上人民政府和有关部门应当积极推动智慧消防建设，建立消防大数据应用平台，推广使用物联网消防远程监控系统、智慧安全用电监测管理系统。
县级以上职责
-/
def check_af7a4912421b_48 : Rule := ⟨.countyUp, "县级以上人民政府和有关部门", "积极推动智慧消防建设，建立消防大数据应用平台，推广使用物联网消防远程监控系统、智慧安全用电监测管理系统", false⟩
theorem rule_af7a4912421b_48 (xs : List Entry) :
    review check_af7a4912421b_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af7a4912421b_48 x :=
  witness _ _
example : tests check_af7a4912421b_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第十六条（节选）　任何单位和个人不得违反湖泊保护规划从事养殖、种植、房地产和旅游资源开发利用等活动。
普遍禁止
-/
def check_9fd83f97aa05_16 : Rule := ⟨.publicActors, "任何单位和个人", "违反湖泊保护规划从事养殖、种植、房地产和旅游资源开发利用等活动", true⟩
theorem rule_9fd83f97aa05_16 (xs : List Entry) :
    review check_9fd83f97aa05_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd83f97aa05_16 x :=
  witness _ _
example : tests check_9fd83f97aa05_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十九条（节选）　县级以上人民政府湖泊保护主管部门、生态环境、农业农村、林业等有关部门应当加强对湖泊保护、利用、管理的监督检查，建立湖泊保护联合执法机制。
县级以上职责
-/
def check_9fd83f97aa05_39 : Rule := ⟨.countyUp, "县级以上人民政府湖泊保护主管部门、生态环境、农业农村、林业等有关部门", "加强对湖泊保护、利用、管理的监督检查，建立湖泊保护联合执法机制", false⟩
theorem rule_9fd83f97aa05_39 (xs : List Entry) :
    review check_9fd83f97aa05_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fd83f97aa05_39 x :=
  witness _ _
example : tests check_9fd83f97aa05_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第五条（节选）　县级以上人民政府应当加强对湿地保护工作的领导，建立综合协调机制。
县级以上职责
-/
def check_017f367cf7cb_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对湿地保护工作的领导，建立综合协调机制", false⟩
theorem rule_017f367cf7cb_5 (xs : List Entry) :
    review check_017f367cf7cb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_017f367cf7cb_5 x :=
  witness _ _
example : tests check_017f367cf7cb_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十四条（节选）　任何单位和个人不得破坏或者擅自移动重要湿地保护界标。
普遍禁止
-/
def check_017f367cf7cb_24 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自移动重要湿地保护界标", true⟩
theorem rule_017f367cf7cb_24 (xs : List Entry) :
    review check_017f367cf7cb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_017f367cf7cb_24 x :=
  witness _ _
example : tests check_017f367cf7cb_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当负责本辖区的爱国卫生工作，确定专职或者兼职人员。
乡镇和街道职责
-/
def check_980be898e706_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "负责本辖区的爱国卫生工作，确定专职或者兼职人员", false⟩
theorem rule_980be898e706_7 (xs : List Entry) :
    review check_980be898e706_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_980be898e706_7 x :=
  witness _ _
example : tests check_980be898e706_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十二条（节选）　各级人民政府应当将环境卫生治理纳入城市更新和乡村振兴工作，加强公共卫生基础设施建设。
各级职责
-/
def check_980be898e706_12 : Rule := ⟨.localLevels, "各级人民政府", "将环境卫生治理纳入城市更新和乡村振兴工作，加强公共卫生基础设施建设", false⟩
theorem rule_980be898e706_12 (xs : List Entry) :
    review check_980be898e706_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_980be898e706_12 x :=
  witness _ _
example : tests check_980be898e706_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十七条（节选）　各级人民政府应当推进农村户用卫生厕所建设改造，加强厕所粪污无害化处理和资源化利用。
各级职责
-/
def check_980be898e706_17 : Rule := ⟨.localLevels, "各级人民政府", "推进农村户用卫生厕所建设改造，加强厕所粪污无害化处理和资源化利用", false⟩
theorem rule_980be898e706_17 (xs : List Entry) :
    review check_980be898e706_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_980be898e706_17 x :=
  witness _ _
example : tests check_980be898e706_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区献血相关组织、协调工作。
乡镇和街道职责
-/
def check_4cf6228e3d8f_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区献血相关组织、协调工作", false⟩
theorem rule_4cf6228e3d8f_4 (xs : List Entry) :
    review check_4cf6228e3d8f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cf6228e3d8f_4 x :=
  witness _ _
example : tests check_4cf6228e3d8f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十四条（节选）　村（居）民委员会应当组织动员本居住区符合献血条件的个人参加献血。
村居委员会职责
-/
def check_4cf6228e3d8f_14 : Rule := ⟨.committees, "村（居）民委员会", "组织动员本居住区符合献血条件的个人参加献血", false⟩
theorem rule_4cf6228e3d8f_14 (xs : List Entry) :
    review check_4cf6228e3d8f_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cf6228e3d8f_14 x :=
  witness _ _
example : tests check_4cf6228e3d8f_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十条（节选）　县级以上人民政府应当通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网，提高本行政区域城镇污水的收集率和处理率。
县级以上职责
-/
def check_d9d8aef24565_30 : Rule := ⟨.countyUp, "县级以上人民政府", "通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网，提高本行政区域城镇污水的收集率和处理率", false⟩
theorem rule_d9d8aef24565_30 (xs : List Entry) :
    review check_d9d8aef24565_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9d8aef24565_30 x :=
  witness _ _
example : tests check_d9d8aef24565_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第七条（节选）　县级以上人民政府及有关部门应当保障环境卫生工作人员劳动报酬和福利待遇，改善其工作条件，维护其合法权益。
县级以上职责
-/
def check_65e1f07e5d9b_7 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "保障环境卫生工作人员劳动报酬和福利待遇，改善其工作条件，维护其合法权益", false⟩
theorem rule_65e1f07e5d9b_7 (xs : List Entry) :
    review check_65e1f07e5d9b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65e1f07e5d9b_7 x :=
  witness _ _
example : tests check_65e1f07e5d9b_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十四条（节选）　县级以上人民政府商务、市场监督管理等部门以及邮政管理部门应当加强监督管理，引导消费者使用绿色包装，减少包装用量。
县级以上职责
-/
def check_65e1f07e5d9b_24 : Rule := ⟨.countyUp, "县级以上人民政府商务、市场监督管理等部门以及邮政管理部门", "加强监督管理，引导消费者使用绿色包装，减少包装用量", false⟩
theorem rule_65e1f07e5d9b_24 (xs : List Entry) :
    review check_65e1f07e5d9b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65e1f07e5d9b_24 x :=
  witness _ _
example : tests check_65e1f07e5d9b_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十七条（节选）　县级以上人民政府农业农村、市场监督管理、商务等部门应当加强农业生产基地、农贸市场、超市、农产品销售平台等的管理，组织净菜上市。
县级以上职责
-/
def check_65e1f07e5d9b_27 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理、商务等部门", "加强农业生产基地、农贸市场、超市、农产品销售平台等的管理，组织净菜上市", false⟩
theorem rule_65e1f07e5d9b_27 (xs : List Entry) :
    review check_65e1f07e5d9b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65e1f07e5d9b_27 x :=
  witness _ _
example : tests check_65e1f07e5d9b_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十四条（节选）　乡（镇）人民政府和街道办事处应当建立健全共同参与的工作机制，指导村（居）民开展生活垃圾分类，推进生活垃圾管理工作。
乡镇和街道职责
-/
def check_65e1f07e5d9b_44 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "建立健全共同参与的工作机制，指导村（居）民开展生活垃圾分类，推进生活垃圾管理工作", false⟩
theorem rule_65e1f07e5d9b_44 (xs : List Entry) :
    review check_65e1f07e5d9b_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65e1f07e5d9b_44 x :=
  witness _ _
example : tests check_65e1f07e5d9b_44 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第十四条（节选）　任何单位和个人不得销售、赠送或者使用未获得进网许可证或者改变了进网使用功能的电信终端设备、无线电通信设备和涉及网间互联的设备。
普遍禁止
-/
def check_e12f1ac97a7b_14 : Rule := ⟨.publicActors, "任何单位和个人", "销售、赠送或者使用未获得进网许可证或者改变了进网使用功能的电信终端设备、无线电通信设备和涉及网间互联的设备", true⟩
theorem rule_e12f1ac97a7b_14 (xs : List Entry) :
    review check_e12f1ac97a7b_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e12f1ac97a7b_14 x :=
  witness _ _
example : tests check_e12f1ac97a7b_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第四条（节选）　县级以上人民政府应当加强对电动自行车消防安全管理工作的领导，及时研究解决重大问题，保障工作所需经费，统筹推进电动自行车停放场所和充电设施建设，督促有关部门依法履行职责。
县级以上职责
-/
def check_f06651661462_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对电动自行车消防安全管理工作的领导，及时研究解决重大问题，保障工作所需经费，统筹推进电动自行车停放场所和充电设施建设，督促有关部门依法履行职责", false⟩
theorem rule_f06651661462_4 (xs : List Entry) :
    review check_f06651661462_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f06651661462_4 x :=
  witness _ _
example : tests check_f06651661462_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十二条（节选）　县级以上人民政府工业和信息化、生态环境主管部门应当会同有关部门按照国家规定推动电动自行车用蓄电池健康评估、回收处理网点建设，加强废旧锂离子蓄电池、铅蓄电池报废回收处理监督管理。
县级以上职责
-/
def check_f06651661462_12 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、生态环境主管部门", "会同有关部门按照国家规定推动电动自行车用蓄电池健康评估、回收处理网点建设，加强废旧锂离子蓄电池、铅蓄电池报废回收处理监督管理", false⟩
theorem rule_f06651661462_12 (xs : List Entry) :
    review check_f06651661462_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f06651661462_12 x :=
  witness _ _
example : tests check_f06651661462_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第二十条（节选）　县级以上人民政府消防救援、公安、市场监督管理、住房城乡建设等部门应当建立健全信息共享和执法协作机制，加强电动自行车消防安全监督管理，将电动自行车消防安全严重违法行为以及产品质量问题等信息依法纳入信用管理。
县级以上职责
-/
def check_f06651661462_20 : Rule := ⟨.countyUp, "县级以上人民政府消防救援、公安、市场监督管理、住房城乡建设等部门", "建立健全信息共享和执法协作机制，加强电动自行车消防安全监督管理，将电动自行车消防安全严重违法行为以及产品质量问题等信息依法纳入信用管理", false⟩
theorem rule_f06651661462_20 (xs : List Entry) :
    review check_f06651661462_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f06651661462_20 x :=
  witness _ _
example : tests check_f06651661462_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十九条（节选）　县级以上人民政府地质矿产等有关部门应当加强对矿产品进入流通领域的监督管理。
县级以上职责
-/
def check_bf45389dc0e3_69 : Rule := ⟨.countyUp, "县级以上人民政府地质矿产等有关部门", "加强对矿产品进入流通领域的监督管理", false⟩
theorem rule_bf45389dc0e3_69 (xs : List Entry) :
    review check_bf45389dc0e3_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf45389dc0e3_69 x :=
  witness _ _
example : tests check_bf45389dc0e3_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当明确机构和人员做好社会科学普及工作，并指导村（居）民委员会开展多种形式的社会科学普及活动。
乡镇和街道职责
-/
def check_3812f88f3c4d_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确机构和人员做好社会科学普及工作，并指导村（居）民委员会开展多种形式的社会科学普及活动", false⟩
theorem rule_3812f88f3c4d_9 (xs : List Entry) :
    review check_3812f88f3c4d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3812f88f3c4d_9 x :=
  witness _ _
example : tests check_3812f88f3c4d_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当根据禁毒工作需要，开展禁毒宣传教育和社区戒毒、社区康复等工作。
乡镇和街道职责
-/
def check_e7b1b9dea823_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据禁毒工作需要，开展禁毒宣传教育和社区戒毒、社区康复等工作", false⟩
theorem rule_e7b1b9dea823_4 (xs : List Entry) :
    review check_e7b1b9dea823_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7b1b9dea823_4 x :=
  witness _ _
example : tests check_e7b1b9dea823_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第四条（节选）　任何单位和个人不得以科普为名从事危害国家安全、有损社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_3e9b7ef3c1a1_4 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名从事危害国家安全、有损社会公共利益或者他人合法权益的活动", true⟩
theorem rule_3e9b7ef3c1a1_4 (xs : List Entry) :
    review check_3e9b7ef3c1a1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e9b7ef3c1a1_4 x :=
  witness _ _
example : tests check_3e9b7ef3c1a1_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第三十三条（节选）　县级以上人民政府科学技术主管部门应当加强对科技创新人才评价工作的指导。
县级以上职责
-/
def check_c0971a342a03_33 : Rule := ⟨.countyUp, "县级以上人民政府科学技术主管部门", "加强对科技创新人才评价工作的指导", false⟩
theorem rule_c0971a342a03_33 (xs : List Entry) :
    review check_c0971a342a03_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0971a342a03_33 x :=
  witness _ _
example : tests check_c0971a342a03_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第四十八条（节选）　县级以上人民政府财政主管部门应当将科技支出作为重点优先安排，发挥财政性科技投入的引导作用，提高财政性科学技术资金使用绩效，激励各类创新主体加大科技创新研发投入。
县级以上职责
-/
def check_c0971a342a03_48 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "将科技支出作为重点优先安排，发挥财政性科技投入的引导作用，提高财政性科学技术资金使用绩效，激励各类创新主体加大科技创新研发投入", false⟩
theorem rule_c0971a342a03_48 (xs : List Entry) :
    review check_c0971a342a03_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0971a342a03_48 x :=
  witness _ _
example : tests check_c0971a342a03_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十七条（节选）　县级以上人民政府财政、科学技术主管部门应当会同有关部门加强财政性科学技术资金的绩效管理，提高财政性科学技术资金的配置效率和使用效益。
县级以上职责
-/
def check_c0971a342a03_57 : Rule := ⟨.countyUp, "县级以上人民政府财政、科学技术主管部门", "会同有关部门加强财政性科学技术资金的绩效管理，提高财政性科学技术资金的配置效率和使用效益", false⟩
theorem rule_c0971a342a03_57 (xs : List Entry) :
    review check_c0971a342a03_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0971a342a03_57 x :=
  witness _ _
example : tests check_c0971a342a03_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第八条（节选）　县级以上人民政府应当支持应急管理领域科技创新与安全应急产业发展，鼓励、扶持教学科研机构、企业培养应急管理人才和科技人才，研发、推广新技术、新材料、新设备、新工具，开展基础研究、关键核心技术攻关与成果转化。
县级以上职责
-/
def check_1732def05704_8 : Rule := ⟨.countyUp, "县级以上人民政府", "支持应急管理领域科技创新与安全应急产业发展，鼓励、扶持教学科研机构、企业培养应急管理人才和科技人才，研发、推广新技术、新材料、新设备、新工具，开展基础研究、关键核心技术攻关与成果转化", false⟩
theorem rule_1732def05704_8 (xs : List Entry) :
    review check_1732def05704_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1732def05704_8 x :=
  witness _ _
example : tests check_1732def05704_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十六条（节选）　县级以上人民政府应当根据情况变化，及时调整危险源、危险区域的登记。
县级以上职责
-/
def check_1732def05704_16 : Rule := ⟨.countyUp, "县级以上人民政府", "根据情况变化，及时调整危险源、危险区域的登记", false⟩
theorem rule_1732def05704_16 (xs : List Entry) :
    review check_1732def05704_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1732def05704_16 x :=
  witness _ _
example : tests check_1732def05704_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十一条（节选）　各级人民政府及县级以上人民政府有关部门应当加强河湖行洪空间管控和水源统一管理和调度，及时对江河湖泊、病险水库等开展风险隐患排查整治，做好应急救援准备工作。
县级以上职责
-/
def check_1732def05704_21 : Rule := ⟨.countyUp, "各级人民政府及县级以上人民政府有关部门", "加强河湖行洪空间管控和水源统一管理和调度，及时对江河湖泊、病险水库等开展风险隐患排查整治，做好应急救援准备工作", false⟩
theorem rule_1732def05704_21 (xs : List Entry) :
    review check_1732def05704_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1732def05704_21 x :=
  witness _ _
example : tests check_1732def05704_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十二条（节选）　各级人民政府及县级以上人民政府有关部门应当按照国家和省有关规定报送突发事件信息。
县级以上职责
-/
def check_1732def05704_22 : Rule := ⟨.countyUp, "各级人民政府及县级以上人民政府有关部门", "按照国家和省有关规定报送突发事件信息", false⟩
theorem rule_1732def05704_22 (xs : List Entry) :
    review check_1732def05704_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1732def05704_22 x :=
  witness _ _
example : tests check_1732def05704_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当根据国家突发事件应急响应级别划分标准，在突发事件应急预案中确定应急响应级别，并根据本地区、本部门实际情况，细化突发事件应急响应制度。
县级以上职责
-/
def check_1732def05704_24 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "根据国家突发事件应急响应级别划分标准，在突发事件应急预案中确定应急响应级别，并根据本地区、本部门实际情况，细化突发事件应急响应制度", false⟩
theorem rule_1732def05704_24 (xs : List Entry) :
    review check_1732def05704_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1732def05704_24 x :=
  witness _ _
example : tests check_1732def05704_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三条（节选）　村民委员会、居民委员会应当指定人员负责统计工作。
村居委员会职责
-/
def check_a56f8a6a5c0d_3 : Rule := ⟨.committees, "村民委员会、居民委员会", "指定人员负责统计工作", false⟩
theorem rule_a56f8a6a5c0d_3 (xs : List Entry) :
    review check_a56f8a6a5c0d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a56f8a6a5c0d_3 x :=
  witness _ _
example : tests check_a56f8a6a5c0d_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十五条（节选）　任何单位和个人不得截留、挪用和擅自减免水费。
普遍禁止
-/
def check_8b6d3b098901_25 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用和擅自减免水费", true⟩
theorem rule_8b6d3b098901_25 (xs : List Entry) :
    review check_8b6d3b098901_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b6d3b098901_25 x :=
  witness _ _
example : tests check_8b6d3b098901_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十三条（节选）　县级以上人民政府交通运输、公安等部门和道路运输管理机构应当按照各自职责，加强道路运输安全宣传教育，督促、检查道路运输及相关业务经营者落实道路运输安全责任制度，提高道路运输安全的规范化水平。
县级以上职责
-/
def check_27675f8628bd_53 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、公安等部门和道路运输管理机构", "按照各自职责，加强道路运输安全宣传教育，督促、检查道路运输及相关业务经营者落实道路运输安全责任制度，提高道路运输安全的规范化水平", false⟩
theorem rule_27675f8628bd_53 (xs : List Entry) :
    review check_27675f8628bd_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27675f8628bd_53 x :=
  witness _ _
example : tests check_27675f8628bd_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第五条（节选）　任何组织和个人不得利用遗体捐献牟取经济利益。
普遍禁止
-/
def check_81daaf1c6ef2_5 : Rule := ⟨.publicActors, "任何组织和个人", "利用遗体捐献牟取经济利益", true⟩
theorem rule_81daaf1c6ef2_5 (xs : List Entry) :
    review check_81daaf1c6ef2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81daaf1c6ef2_5 x :=
  witness _ _
example : tests check_81daaf1c6ef2_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四条（节选）　各级人民政府应当对邮政普遍服务给予财力、物力和政策扶持。
各级职责
-/
def check_16f0dc247c9c_4 : Rule := ⟨.localLevels, "各级人民政府", "对邮政普遍服务给予财力、物力和政策扶持", false⟩
theorem rule_16f0dc247c9c_4 (xs : List Entry) :
    review check_16f0dc247c9c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16f0dc247c9c_4 x :=
  witness _ _
example : tests check_16f0dc247c9c_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第七条（节选）　各级人民政府应当将邮政设施建设专项规划纳入当地城乡规划。
各级职责
-/
def check_16f0dc247c9c_7 : Rule := ⟨.localLevels, "各级人民政府", "将邮政设施建设专项规划纳入当地城乡规划", false⟩
theorem rule_16f0dc247c9c_7 (xs : List Entry) :
    review check_16f0dc247c9c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16f0dc247c9c_7 x :=
  witness _ _
example : tests check_16f0dc247c9c_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第九条（节选）　县级以上人民政府及其农业农村、林业等有关部门和机构应当推动发展绿色种植，推广测土配方施肥技术，指导农、林业生产经营者科学使用农业投入品，减少化肥、农药施用，提高磷肥利用效率。
县级以上职责
-/
def check_cee3b18c0e6e_9 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业等有关部门和机构", "推动发展绿色种植，推广测土配方施肥技术，指导农、林业生产经营者科学使用农业投入品，减少化肥、农药施用，提高磷肥利用效率", false⟩
theorem rule_cee3b18c0e6e_9 (xs : List Entry) :
    review check_cee3b18c0e6e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cee3b18c0e6e_9 x :=
  witness _ _
example : tests check_cee3b18c0e6e_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第十二条（节选）　县级以上人民政府住房和城乡建设或者城市管理部门应当加强对新建住宅阳台、露台污水收集系统设计、施工的监督管理。
县级以上职责
-/
def check_cee3b18c0e6e_12 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设或者城市管理部门", "加强对新建住宅阳台、露台污水收集系统设计、施工的监督管理", false⟩
theorem rule_cee3b18c0e6e_12 (xs : List Entry) :
    review check_cee3b18c0e6e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cee3b18c0e6e_12 x :=
  witness _ _
example : tests check_cee3b18c0e6e_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第十四条（节选）　县级以上人民政府交通运输或者港口航运主管部门应当推进船舶污染物收集、接收、转运及处理处置设施改造。
县级以上职责
-/
def check_cee3b18c0e6e_14 : Rule := ⟨.countyUp, "县级以上人民政府交通运输或者港口航运主管部门", "推进船舶污染物收集、接收、转运及处理处置设施改造", false⟩
theorem rule_cee3b18c0e6e_14 (xs : List Entry) :
    review check_cee3b18c0e6e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cee3b18c0e6e_14 x :=
  witness _ _
example : tests check_cee3b18c0e6e_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十六条（节选）　县级以上人民政府应当加强地震应急指挥技术系统、灾情速报系统和应急救灾基础数据库系统建设，保证应急救援工作协调、有序和高效地开展。
县级以上职责
-/
def check_ee0c0e3e8790_36 : Rule := ⟨.countyUp, "县级以上人民政府", "加强地震应急指挥技术系统、灾情速报系统和应急救灾基础数据库系统建设，保证应急救援工作协调、有序和高效地开展", false⟩
theorem rule_ee0c0e3e8790_36 (xs : List Entry) :
    review check_ee0c0e3e8790_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee0c0e3e8790_36 x :=
  witness _ _
example : tests check_ee0c0e3e8790_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十五条（节选）　各级人民政府应当加强对救灾资金和物资的管理，做到专款专用、专物专用，登记造册，张榜公布。
各级职责
-/
def check_ee0c0e3e8790_45 : Rule := ⟨.localLevels, "各级人民政府", "加强对救灾资金和物资的管理，做到专款专用、专物专用，登记造册，张榜公布", false⟩
theorem rule_ee0c0e3e8790_45 (xs : List Entry) :
    review check_ee0c0e3e8790_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee0c0e3e8790_45 x :=
  witness _ _
example : tests check_ee0c0e3e8790_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当协助做好非物质文化遗产的保护、保存工作。
乡镇和街道职责
-/
def check_116bace29055_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好非物质文化遗产的保护、保存工作", false⟩
theorem rule_116bace29055_6 (xs : List Entry) :
    review check_116bace29055_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_116bace29055_6 x :=
  witness _ _
example : tests check_116bace29055_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第二十五条（节选）　县级以上人民政府应当加强对文化生态保护区的保护和建设，在政策优惠、资金投入、基础设施建设等方面予以倾斜。
县级以上职责
-/
def check_116bace29055_25 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对文化生态保护区的保护和建设，在政策优惠、资金投入、基础设施建设等方面予以倾斜", false⟩
theorem rule_116bace29055_25 (xs : List Entry) :
    review check_116bace29055_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_116bace29055_25 x :=
  witness _ _
example : tests check_116bace29055_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当安排人员，做好本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的安全隐患排查、信息报告、宣传教育工作，协助市场监督管理部门做好本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的监督管理工作。
乡镇和街道职责
-/
def check_b335a1bc4d0c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "安排人员，做好本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的安全隐患排查、信息报告、宣传教育工作，协助市场监督管理部门做好本行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的监督管理工作", false⟩
theorem rule_b335a1bc4d0c_4 (xs : List Entry) :
    review check_b335a1bc4d0c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b335a1bc4d0c_4 x :=
  witness _ _
example : tests check_b335a1bc4d0c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十一条（节选）　任何单位和个人不得伪造、变造、冒用、出租、出借或者以其他形式转让登记证、备案卡。
普遍禁止
-/
def check_b335a1bc4d0c_11 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、冒用、出租、出借或者以其他形式转让登记证、备案卡", true⟩
theorem rule_b335a1bc4d0c_11 (xs : List Entry) :
    review check_b335a1bc4d0c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b335a1bc4d0c_11 x :=
  witness _ _
example : tests check_b335a1bc4d0c_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十六条（节选）　各级人民政府必须保证长期供应碘盐。
各级职责
-/
def check_b01f28c022a5_16 : Rule := ⟨.localLevels, "各级人民政府", "保证长期供应碘盐", false⟩
theorem rule_b01f28c022a5_16 (xs : List Entry) :
    review check_b01f28c022a5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b01f28c022a5_16 x :=
  witness _ _
example : tests check_b01f28c022a5_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
