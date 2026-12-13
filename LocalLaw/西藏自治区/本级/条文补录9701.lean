import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十三条（节选）　经营性人力资源服务机构应当依法在服务场所显著位置，明示营业执照、人力资源服务许可证、服务项目、收费标准、监督机关和监督电话等信息。
应为事项正反记录核对
-/
def check_be873c80843f_33 : Rule :=
  ⟨"经营性人力资源服务机构", .duty, "依法在服务场所显著位置，明示营业执照、人力资源服务许可证、服务项目、收费标准、监督机关和监督电话等信息"⟩
theorem rule_be873c80843f_33 (e : Evidence) :
    (review check_be873c80843f_33 e = present check_be873c80843f_33.mode ↔ eligible check_be873c80843f_33 e ∧
      e.confirms check_be873c80843f_33.conduct = .yes ∧ e.refutes check_be873c80843f_33.conduct = .no) ∧
    (review check_be873c80843f_33 e = absent check_be873c80843f_33.mode ↔ eligible check_be873c80843f_33 e ∧
      e.confirms check_be873c80843f_33.conduct = .no ∧ e.refutes check_be873c80843f_33.conduct = .yes) ∧
    (review check_be873c80843f_33 e = .conflict ↔ eligible check_be873c80843f_33 e ∧
      e.confirms check_be873c80843f_33.conduct = .yes ∧ e.refutes check_be873c80843f_33.conduct = .yes) :=
  outcomes check_be873c80843f_33 e
example : tests check_be873c80843f_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十二条（节选）　对拟提请自治区人民代表大会常务委员会审议的地区中级人民法院法官、地区检察分院检察官的任免事项，人大地区工作委员会认为必要时，应当向自治区人民代表大会常务委员会主任会议报告意见。
应为事项正反记录核对
-/
def check_0e96f363da99_12 : Rule :=
  ⟨"对拟提请自治区人民代表大会常务委员会审议的地区中级人民法院法官、地区检察分院检察官的任免事项，人大地区工作委员会认为必要时，", .duty, "向自治区人民代表大会常务委员会主任会议报告意见"⟩
theorem rule_0e96f363da99_12 (e : Evidence) :
    (review check_0e96f363da99_12 e = present check_0e96f363da99_12.mode ↔ eligible check_0e96f363da99_12 e ∧
      e.confirms check_0e96f363da99_12.conduct = .yes ∧ e.refutes check_0e96f363da99_12.conduct = .no) ∧
    (review check_0e96f363da99_12 e = absent check_0e96f363da99_12.mode ↔ eligible check_0e96f363da99_12 e ∧
      e.confirms check_0e96f363da99_12.conduct = .no ∧ e.refutes check_0e96f363da99_12.conduct = .yes) ∧
    (review check_0e96f363da99_12 e = .conflict ↔ eligible check_0e96f363da99_12 e ∧
      e.confirms check_0e96f363da99_12.conduct = .yes ∧ e.refutes check_0e96f363da99_12.conduct = .yes) :=
  outcomes check_0e96f363da99_12 e
example : tests check_0e96f363da99_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十二条（节选）　常务委员会办事机构应当督促自治区人民政府及其有关部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院在规定期限内提供有关会议材料。
应为事项正反记录核对
-/
def check_fa0928595963_12 : Rule :=
  ⟨"常务委员会办事机构", .duty, "督促自治区人民政府及其有关部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院在规定期限内提供有关会议材料"⟩
theorem rule_fa0928595963_12 (e : Evidence) :
    (review check_fa0928595963_12 e = present check_fa0928595963_12.mode ↔ eligible check_fa0928595963_12 e ∧
      e.confirms check_fa0928595963_12.conduct = .yes ∧ e.refutes check_fa0928595963_12.conduct = .no) ∧
    (review check_fa0928595963_12 e = absent check_fa0928595963_12.mode ↔ eligible check_fa0928595963_12 e ∧
      e.confirms check_fa0928595963_12.conduct = .no ∧ e.refutes check_fa0928595963_12.conduct = .yes) ∧
    (review check_fa0928595963_12 e = .conflict ↔ eligible check_fa0928595963_12 e ∧
      e.confirms check_fa0928595963_12.conduct = .yes ∧ e.refutes check_fa0928595963_12.conduct = .yes) :=
  outcomes check_fa0928595963_12 e
example : tests check_fa0928595963_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十三条（节选）　大会秘书处和有关的代表团应当为少数民族代表准备必要的翻译。
应为事项正反记录核对
-/
def check_e0f536742ce6_23 : Rule :=
  ⟨"大会秘书处和有关的代表团", .duty, "为少数民族代表准备必要的翻译"⟩
theorem rule_e0f536742ce6_23 (e : Evidence) :
    (review check_e0f536742ce6_23 e = present check_e0f536742ce6_23.mode ↔ eligible check_e0f536742ce6_23 e ∧
      e.confirms check_e0f536742ce6_23.conduct = .yes ∧ e.refutes check_e0f536742ce6_23.conduct = .no) ∧
    (review check_e0f536742ce6_23 e = absent check_e0f536742ce6_23.mode ↔ eligible check_e0f536742ce6_23 e ∧
      e.confirms check_e0f536742ce6_23.conduct = .no ∧ e.refutes check_e0f536742ce6_23.conduct = .yes) ∧
    (review check_e0f536742ce6_23 e = .conflict ↔ eligible check_e0f536742ce6_23 e ∧
      e.confirms check_e0f536742ce6_23.conduct = .yes ∧ e.refutes check_e0f536742ce6_23.conduct = .yes) :=
  outcomes check_e0f536742ce6_23 e
example : tests check_e0f536742ce6_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十七条（节选）　各代表团审议议案和有关报告的时候，有关国家机关应当派负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_e0f536742ce6_47 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关国家机关", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_e0f536742ce6_47 (e : Evidence) :
    (review check_e0f536742ce6_47 e = present check_e0f536742ce6_47.mode ↔ eligible check_e0f536742ce6_47 e ∧
      e.confirms check_e0f536742ce6_47.conduct = .yes ∧ e.refutes check_e0f536742ce6_47.conduct = .no) ∧
    (review check_e0f536742ce6_47 e = absent check_e0f536742ce6_47.mode ↔ eligible check_e0f536742ce6_47 e ∧
      e.confirms check_e0f536742ce6_47.conduct = .no ∧ e.refutes check_e0f536742ce6_47.conduct = .yes) ∧
    (review check_e0f536742ce6_47 e = .conflict ↔ eligible check_e0f536742ce6_47 e ∧
      e.confirms check_e0f536742ce6_47.conduct = .yes ∧ e.refutes check_e0f536742ce6_47.conduct = .yes) :=
  outcomes check_e0f536742ce6_47 e
example : tests check_e0f536742ce6_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五十二条（节选）　县级以上人民政府及其有关部门在制定与市场主体经济活动密切相关的政策措施时，应当尊重市场经济规律，最大限度减少政府对市场资源的直接配置，最大限度减少政府对市场活动的直接干预，充分发挥市场在资源配置中的决定性作用。
应为事项正反记录核对
-/
def check_dcc6233eef38_52 : Rule :=
  ⟨"县级以上人民政府及其有关部门在制定与市场主体经济活动密切相关的政策措施时，", .duty, "尊重市场经济规律，最大限度减少政府对市场资源的直接配置，最大限度减少政府对市场活动的直接干预，充分发挥市场在资源配置中的决定性作用"⟩
theorem rule_dcc6233eef38_52 (e : Evidence) :
    (review check_dcc6233eef38_52 e = present check_dcc6233eef38_52.mode ↔ eligible check_dcc6233eef38_52 e ∧
      e.confirms check_dcc6233eef38_52.conduct = .yes ∧ e.refutes check_dcc6233eef38_52.conduct = .no) ∧
    (review check_dcc6233eef38_52 e = absent check_dcc6233eef38_52.mode ↔ eligible check_dcc6233eef38_52 e ∧
      e.confirms check_dcc6233eef38_52.conduct = .no ∧ e.refutes check_dcc6233eef38_52.conduct = .yes) ∧
    (review check_dcc6233eef38_52 e = .conflict ↔ eligible check_dcc6233eef38_52 e ∧
      e.confirms check_dcc6233eef38_52.conduct = .yes ∧ e.refutes check_dcc6233eef38_52.conduct = .yes) :=
  outcomes check_dcc6233eef38_52 e
example : tests check_dcc6233eef38_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十七条（节选）　公路建设应当按照国家规定的基本建设程序和自治区的有关规定进行，实行项目法人负责、招标投标、工程监理和质量监督管理制度。
应为事项正反记录核对
-/
def check_e82a8b2dd0b1_17 : Rule :=
  ⟨"公路建设", .duty, "按照国家规定的基本建设程序和自治区的有关规定进行，实行项目法人负责、招标投标、工程监理和质量监督管理制度"⟩
theorem rule_e82a8b2dd0b1_17 (e : Evidence) :
    (review check_e82a8b2dd0b1_17 e = present check_e82a8b2dd0b1_17.mode ↔ eligible check_e82a8b2dd0b1_17 e ∧
      e.confirms check_e82a8b2dd0b1_17.conduct = .yes ∧ e.refutes check_e82a8b2dd0b1_17.conduct = .no) ∧
    (review check_e82a8b2dd0b1_17 e = absent check_e82a8b2dd0b1_17.mode ↔ eligible check_e82a8b2dd0b1_17 e ∧
      e.confirms check_e82a8b2dd0b1_17.conduct = .no ∧ e.refutes check_e82a8b2dd0b1_17.conduct = .yes) ∧
    (review check_e82a8b2dd0b1_17 e = .conflict ↔ eligible check_e82a8b2dd0b1_17 e ∧
      e.confirms check_e82a8b2dd0b1_17.conduct = .yes ∧ e.refutes check_e82a8b2dd0b1_17.conduct = .yes) :=
  outcomes check_e82a8b2dd0b1_17 e
example : tests check_e82a8b2dd0b1_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十一条（节选）　电子商务、快递、外卖等行业应当减少包装物的使用，优先采用可重复使用、易回收利用的包装物，并积极回收利用。
应为事项正反记录核对
-/
def check_8ec04bb8721f_21 : Rule :=
  ⟨"电子商务、快递、外卖等行业", .duty, "减少包装物的使用，优先采用可重复使用、易回收利用的包装物，并积极回收利用"⟩
theorem rule_8ec04bb8721f_21 (e : Evidence) :
    (review check_8ec04bb8721f_21 e = present check_8ec04bb8721f_21.mode ↔ eligible check_8ec04bb8721f_21 e ∧
      e.confirms check_8ec04bb8721f_21.conduct = .yes ∧ e.refutes check_8ec04bb8721f_21.conduct = .no) ∧
    (review check_8ec04bb8721f_21 e = absent check_8ec04bb8721f_21.mode ↔ eligible check_8ec04bb8721f_21 e ∧
      e.confirms check_8ec04bb8721f_21.conduct = .no ∧ e.refutes check_8ec04bb8721f_21.conduct = .yes) ∧
    (review check_8ec04bb8721f_21 e = .conflict ↔ eligible check_8ec04bb8721f_21 e ∧
      e.confirms check_8ec04bb8721f_21.conduct = .yes ∧ e.refutes check_8ec04bb8721f_21.conduct = .yes) :=
  outcomes check_8ec04bb8721f_21 e
example : tests check_8ec04bb8721f_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第三十二条（节选）　边境地区县级以上人民政府及其发展改革、商务等部门应当持续优化营商环境，拓宽招商引资渠道，创新招商引资方式，加大招商引资力度，强化政策协同、资金投入、技术支撑、人才培养。
应为事项正反记录核对
-/
def check_a6a525d62e0b_32 : Rule :=
  ⟨"边境地区县级以上人民政府及其发展改革、商务等部门", .duty, "持续优化营商环境，拓宽招商引资渠道，创新招商引资方式，加大招商引资力度，强化政策协同、资金投入、技术支撑、人才培养"⟩
theorem rule_a6a525d62e0b_32 (e : Evidence) :
    (review check_a6a525d62e0b_32 e = present check_a6a525d62e0b_32.mode ↔ eligible check_a6a525d62e0b_32 e ∧
      e.confirms check_a6a525d62e0b_32.conduct = .yes ∧ e.refutes check_a6a525d62e0b_32.conduct = .no) ∧
    (review check_a6a525d62e0b_32 e = absent check_a6a525d62e0b_32.mode ↔ eligible check_a6a525d62e0b_32 e ∧
      e.confirms check_a6a525d62e0b_32.conduct = .no ∧ e.refutes check_a6a525d62e0b_32.conduct = .yes) ∧
    (review check_a6a525d62e0b_32 e = .conflict ↔ eligible check_a6a525d62e0b_32 e ∧
      e.confirms check_a6a525d62e0b_32.conduct = .yes ∧ e.refutes check_a6a525d62e0b_32.conduct = .yes) :=
  outcomes check_a6a525d62e0b_32 e
example : tests check_a6a525d62e0b_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十二条（节选）　县级以上人民政府应当将义务教育经费纳入财政预算，实行预算单列，核定到校，并及时足额拨付。
应为事项正反记录核对
-/
def check_b7c3d480147a_42 : Rule :=
  ⟨"县级以上人民政府", .duty, "将义务教育经费纳入财政预算，实行预算单列，核定到校，并及时足额拨付"⟩
theorem rule_b7c3d480147a_42 (e : Evidence) :
    (review check_b7c3d480147a_42 e = present check_b7c3d480147a_42.mode ↔ eligible check_b7c3d480147a_42 e ∧
      e.confirms check_b7c3d480147a_42.conduct = .yes ∧ e.refutes check_b7c3d480147a_42.conduct = .no) ∧
    (review check_b7c3d480147a_42 e = absent check_b7c3d480147a_42.mode ↔ eligible check_b7c3d480147a_42 e ∧
      e.confirms check_b7c3d480147a_42.conduct = .no ∧ e.refutes check_b7c3d480147a_42.conduct = .yes) ∧
    (review check_b7c3d480147a_42 e = .conflict ↔ eligible check_b7c3d480147a_42 e ∧
      e.confirms check_b7c3d480147a_42.conduct = .yes ∧ e.refutes check_b7c3d480147a_42.conduct = .yes) :=
  outcomes check_b7c3d480147a_42 e
example : tests check_b7c3d480147a_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十七条（节选）　通过协议定价的，应当在本单位公示科技成果名称和拟交易价格。
应为事项正反记录核对
-/
def check_62a7c8aac3fc_17 : Rule :=
  ⟨"通过协议定价的，", .duty, "在本单位公示科技成果名称和拟交易价格"⟩
theorem rule_62a7c8aac3fc_17 (e : Evidence) :
    (review check_62a7c8aac3fc_17 e = present check_62a7c8aac3fc_17.mode ↔ eligible check_62a7c8aac3fc_17 e ∧
      e.confirms check_62a7c8aac3fc_17.conduct = .yes ∧ e.refutes check_62a7c8aac3fc_17.conduct = .no) ∧
    (review check_62a7c8aac3fc_17 e = absent check_62a7c8aac3fc_17.mode ↔ eligible check_62a7c8aac3fc_17 e ∧
      e.confirms check_62a7c8aac3fc_17.conduct = .no ∧ e.refutes check_62a7c8aac3fc_17.conduct = .yes) ∧
    (review check_62a7c8aac3fc_17 e = .conflict ↔ eligible check_62a7c8aac3fc_17 e ∧
      e.confirms check_62a7c8aac3fc_17.conduct = .yes ∧ e.refutes check_62a7c8aac3fc_17.conduct = .yes) :=
  outcomes check_62a7c8aac3fc_17 e
example : tests check_62a7c8aac3fc_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第三条（节选）　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。
应为事项正反记录核对
-/
def check_0dd80e945d31_3 : Rule :=
  ⟨"代表", .duty, "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督"⟩
theorem rule_0dd80e945d31_3 (e : Evidence) :
    (review check_0dd80e945d31_3 e = present check_0dd80e945d31_3.mode ↔ eligible check_0dd80e945d31_3 e ∧
      e.confirms check_0dd80e945d31_3.conduct = .yes ∧ e.refutes check_0dd80e945d31_3.conduct = .no) ∧
    (review check_0dd80e945d31_3 e = absent check_0dd80e945d31_3.mode ↔ eligible check_0dd80e945d31_3 e ∧
      e.confirms check_0dd80e945d31_3.conduct = .no ∧ e.refutes check_0dd80e945d31_3.conduct = .yes) ∧
    (review check_0dd80e945d31_3 e = .conflict ↔ eligible check_0dd80e945d31_3 e ∧
      e.confirms check_0dd80e945d31_3.conduct = .yes ∧ e.refutes check_0dd80e945d31_3.conduct = .yes) :=
  outcomes check_0dd80e945d31_3 e
example : tests check_0dd80e945d31_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十五条（节选）　有关部门应当将处理结果及时报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团。
应为事项正反记录核对
-/
def check_0dd80e945d31_25 : Rule :=
  ⟨"有关部门", .duty, "将处理结果及时报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团"⟩
theorem rule_0dd80e945d31_25 (e : Evidence) :
    (review check_0dd80e945d31_25 e = present check_0dd80e945d31_25.mode ↔ eligible check_0dd80e945d31_25 e ∧
      e.confirms check_0dd80e945d31_25.conduct = .yes ∧ e.refutes check_0dd80e945d31_25.conduct = .no) ∧
    (review check_0dd80e945d31_25 e = absent check_0dd80e945d31_25.mode ↔ eligible check_0dd80e945d31_25 e ∧
      e.confirms check_0dd80e945d31_25.conduct = .no ∧ e.refutes check_0dd80e945d31_25.conduct = .yes) ∧
    (review check_0dd80e945d31_25 e = .conflict ↔ eligible check_0dd80e945d31_25 e ∧
      e.confirms check_0dd80e945d31_25.conduct = .yes ∧ e.refutes check_0dd80e945d31_25.conduct = .yes) :=
  outcomes check_0dd80e945d31_25 e
example : tests check_0dd80e945d31_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十八条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_758e72528b0c_38 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_758e72528b0c_38 (e : Evidence) :
    (review check_758e72528b0c_38 e = present check_758e72528b0c_38.mode ↔ eligible check_758e72528b0c_38 e ∧
      e.confirms check_758e72528b0c_38.conduct = .yes ∧ e.refutes check_758e72528b0c_38.conduct = .no) ∧
    (review check_758e72528b0c_38 e = absent check_758e72528b0c_38.mode ↔ eligible check_758e72528b0c_38 e ∧
      e.confirms check_758e72528b0c_38.conduct = .no ∧ e.refutes check_758e72528b0c_38.conduct = .yes) ∧
    (review check_758e72528b0c_38 e = .conflict ↔ eligible check_758e72528b0c_38 e ∧
      e.confirms check_758e72528b0c_38.conduct = .yes ∧ e.refutes check_758e72528b0c_38.conduct = .yes) :=
  outcomes check_758e72528b0c_38 e
example : tests check_758e72528b0c_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第六条（节选）　人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人大常委会的监督。
应为事项正反记录核对
-/
def check_f88e84215aea_6 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", .duty, "严格依法行使职权、履行职责、开展工作，自觉接受本级人大常委会的监督"⟩
theorem rule_f88e84215aea_6 (e : Evidence) :
    (review check_f88e84215aea_6 e = present check_f88e84215aea_6.mode ↔ eligible check_f88e84215aea_6 e ∧
      e.confirms check_f88e84215aea_6.conduct = .yes ∧ e.refutes check_f88e84215aea_6.conduct = .no) ∧
    (review check_f88e84215aea_6 e = absent check_f88e84215aea_6.mode ↔ eligible check_f88e84215aea_6 e ∧
      e.confirms check_f88e84215aea_6.conduct = .no ∧ e.refutes check_f88e84215aea_6.conduct = .yes) ∧
    (review check_f88e84215aea_6 e = .conflict ↔ eligible check_f88e84215aea_6 e ∧
      e.confirms check_f88e84215aea_6.conduct = .yes ∧ e.refutes check_f88e84215aea_6.conduct = .yes) :=
  outcomes check_f88e84215aea_6 e
example : tests check_f88e84215aea_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十八条（节选）　土地管理监督检查人员应当熟悉土地管理法律法规，取得行政执法证件，忠于职守、秉公执法。
应为事项正反记录核对
-/
def check_b0e19c782bc7_48 : Rule :=
  ⟨"土地管理监督检查人员", .duty, "熟悉土地管理法律法规，取得行政执法证件，忠于职守、秉公执法"⟩
theorem rule_b0e19c782bc7_48 (e : Evidence) :
    (review check_b0e19c782bc7_48 e = present check_b0e19c782bc7_48.mode ↔ eligible check_b0e19c782bc7_48 e ∧
      e.confirms check_b0e19c782bc7_48.conduct = .yes ∧ e.refutes check_b0e19c782bc7_48.conduct = .no) ∧
    (review check_b0e19c782bc7_48 e = absent check_b0e19c782bc7_48.mode ↔ eligible check_b0e19c782bc7_48 e ∧
      e.confirms check_b0e19c782bc7_48.conduct = .no ∧ e.refutes check_b0e19c782bc7_48.conduct = .yes) ∧
    (review check_b0e19c782bc7_48 e = .conflict ↔ eligible check_b0e19c782bc7_48 e ∧
      e.confirms check_b0e19c782bc7_48.conduct = .yes ∧ e.refutes check_b0e19c782bc7_48.conduct = .yes) :=
  outcomes check_b0e19c782bc7_48 e
example : tests check_b0e19c782bc7_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十条（节选）　居民委员会兴办的各种服务业、福利业等经济实体属于居民集体所有，任何单位和个人不得平调或无偿挤占。
禁止事项正反记录核对
-/
def check_67c994c5df06_20 : Rule :=
  ⟨"居民委员会兴办的各种服务业、福利业等经济实体属于居民集体所有，任何单位和个人", .ban, "平调或无偿挤占"⟩
theorem rule_67c994c5df06_20 (e : Evidence) :
    (review check_67c994c5df06_20 e = present check_67c994c5df06_20.mode ↔ eligible check_67c994c5df06_20 e ∧
      e.confirms check_67c994c5df06_20.conduct = .yes ∧ e.refutes check_67c994c5df06_20.conduct = .no) ∧
    (review check_67c994c5df06_20 e = absent check_67c994c5df06_20.mode ↔ eligible check_67c994c5df06_20 e ∧
      e.confirms check_67c994c5df06_20.conduct = .no ∧ e.refutes check_67c994c5df06_20.conduct = .yes) ∧
    (review check_67c994c5df06_20 e = .conflict ↔ eligible check_67c994c5df06_20 e ∧
      e.confirms check_67c994c5df06_20.conduct = .yes ∧ e.refutes check_67c994c5df06_20.conduct = .yes) :=
  outcomes check_67c994c5df06_20 e
example : tests check_67c994c5df06_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十三条（节选）　用人单位招用人员，应当依法对少数民族劳动者给予适当照顾。
应为事项正反记录核对
-/
def check_c2c340bb3ca0_33 : Rule :=
  ⟨"用人单位招用人员，", .duty, "依法对少数民族劳动者给予适当照顾"⟩
theorem rule_c2c340bb3ca0_33 (e : Evidence) :
    (review check_c2c340bb3ca0_33 e = present check_c2c340bb3ca0_33.mode ↔ eligible check_c2c340bb3ca0_33 e ∧
      e.confirms check_c2c340bb3ca0_33.conduct = .yes ∧ e.refutes check_c2c340bb3ca0_33.conduct = .no) ∧
    (review check_c2c340bb3ca0_33 e = absent check_c2c340bb3ca0_33.mode ↔ eligible check_c2c340bb3ca0_33 e ∧
      e.confirms check_c2c340bb3ca0_33.conduct = .no ∧ e.refutes check_c2c340bb3ca0_33.conduct = .yes) ∧
    (review check_c2c340bb3ca0_33 e = .conflict ↔ eligible check_c2c340bb3ca0_33 e ∧
      e.confirms check_c2c340bb3ca0_33.conduct = .yes ∧ e.refutes check_c2c340bb3ca0_33.conduct = .yes) :=
  outcomes check_c2c340bb3ca0_33 e
example : tests check_c2c340bb3ca0_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十五条（节选）　用人单位录用女职工，不得在劳动合同中规定限制女职工结婚、生育等内容。
禁止事项正反记录核对
-/
def check_c2c340bb3ca0_35 : Rule :=
  ⟨"用人单位录用女职工，", .ban, "在劳动合同中规定限制女职工结婚、生育等内容"⟩
theorem rule_c2c340bb3ca0_35 (e : Evidence) :
    (review check_c2c340bb3ca0_35 e = present check_c2c340bb3ca0_35.mode ↔ eligible check_c2c340bb3ca0_35 e ∧
      e.confirms check_c2c340bb3ca0_35.conduct = .yes ∧ e.refutes check_c2c340bb3ca0_35.conduct = .no) ∧
    (review check_c2c340bb3ca0_35 e = absent check_c2c340bb3ca0_35.mode ↔ eligible check_c2c340bb3ca0_35 e ∧
      e.confirms check_c2c340bb3ca0_35.conduct = .no ∧ e.refutes check_c2c340bb3ca0_35.conduct = .yes) ∧
    (review check_c2c340bb3ca0_35 e = .conflict ↔ eligible check_c2c340bb3ca0_35 e ∧
      e.confirms check_c2c340bb3ca0_35.conduct = .yes ∧ e.refutes check_c2c340bb3ca0_35.conduct = .yes) :=
  outcomes check_c2c340bb3ca0_35 e
example : tests check_c2c340bb3ca0_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队及其他人民团体、有关社会组织，应当发挥各自优势，协助各级人民政府、有关部门、人民检察院、人民法院做好未成年人保护工作，维护未成年人的合法权益。
应为事项正反记录核对
-/
def check_4bf38e4a815f_36 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队及其他人民团体、有关社会组织，", .duty, "发挥各自优势，协助各级人民政府、有关部门、人民检察院、人民法院做好未成年人保护工作，维护未成年人的合法权益"⟩
theorem rule_4bf38e4a815f_36 (e : Evidence) :
    (review check_4bf38e4a815f_36 e = present check_4bf38e4a815f_36.mode ↔ eligible check_4bf38e4a815f_36 e ∧
      e.confirms check_4bf38e4a815f_36.conduct = .yes ∧ e.refutes check_4bf38e4a815f_36.conduct = .no) ∧
    (review check_4bf38e4a815f_36 e = absent check_4bf38e4a815f_36.mode ↔ eligible check_4bf38e4a815f_36 e ∧
      e.confirms check_4bf38e4a815f_36.conduct = .no ∧ e.refutes check_4bf38e4a815f_36.conduct = .yes) ∧
    (review check_4bf38e4a815f_36 e = .conflict ↔ eligible check_4bf38e4a815f_36 e ∧
      e.confirms check_4bf38e4a815f_36.conduct = .yes ∧ e.refutes check_4bf38e4a815f_36.conduct = .yes) :=
  outcomes check_4bf38e4a815f_36 e
example : tests check_4bf38e4a815f_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十七条（节选）　选举时，应当设立秘密写票处。
应为事项正反记录核对
-/
def check_d25459ebc595_17 : Rule :=
  ⟨"选举时，", .duty, "设立秘密写票处"⟩
theorem rule_d25459ebc595_17 (e : Evidence) :
    (review check_d25459ebc595_17 e = present check_d25459ebc595_17.mode ↔ eligible check_d25459ebc595_17 e ∧
      e.confirms check_d25459ebc595_17.conduct = .yes ∧ e.refutes check_d25459ebc595_17.conduct = .no) ∧
    (review check_d25459ebc595_17 e = absent check_d25459ebc595_17.mode ↔ eligible check_d25459ebc595_17 e ∧
      e.confirms check_d25459ebc595_17.conduct = .no ∧ e.refutes check_d25459ebc595_17.conduct = .yes) ∧
    (review check_d25459ebc595_17 e = .conflict ↔ eligible check_d25459ebc595_17 e ∧
      e.confirms check_d25459ebc595_17.conduct = .yes ∧ e.refutes check_d25459ebc595_17.conduct = .yes) :=
  outcomes check_d25459ebc595_17 e
example : tests check_d25459ebc595_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十一条（节选）　县级以上人民政府和有关部门、残疾人所在单位应当多渠道、多层次，采取分散与集中、长期或短期等方式对残疾人开展扫除文盲教育和培训，鼓励残疾人自学成才。
应为事项正反记录核对
-/
def check_1dfd55235607_31 : Rule :=
  ⟨"县级以上人民政府和有关部门、残疾人所在单位", .duty, "多渠道、多层次，采取分散与集中、长期或短期等方式对残疾人开展扫除文盲教育和培训，鼓励残疾人自学成才"⟩
theorem rule_1dfd55235607_31 (e : Evidence) :
    (review check_1dfd55235607_31 e = present check_1dfd55235607_31.mode ↔ eligible check_1dfd55235607_31 e ∧
      e.confirms check_1dfd55235607_31.conduct = .yes ∧ e.refutes check_1dfd55235607_31.conduct = .no) ∧
    (review check_1dfd55235607_31 e = absent check_1dfd55235607_31.mode ↔ eligible check_1dfd55235607_31 e ∧
      e.confirms check_1dfd55235607_31.conduct = .no ∧ e.refutes check_1dfd55235607_31.conduct = .yes) ∧
    (review check_1dfd55235607_31 e = .conflict ↔ eligible check_1dfd55235607_31 e ∧
      e.confirms check_1dfd55235607_31.conduct = .yes ∧ e.refutes check_1dfd55235607_31.conduct = .yes) :=
  outcomes check_1dfd55235607_31 e
example : tests check_1dfd55235607_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十四条（节选）　残疾人参加县级以上人民政府和有关部门组织的文化、体育活动，所在单位应当给予支持和帮助。
应为事项正反记录核对
-/
def check_1dfd55235607_44 : Rule :=
  ⟨"残疾人参加县级以上人民政府和有关部门组织的文化、体育活动，所在单位", .duty, "给予支持和帮助"⟩
theorem rule_1dfd55235607_44 (e : Evidence) :
    (review check_1dfd55235607_44 e = present check_1dfd55235607_44.mode ↔ eligible check_1dfd55235607_44 e ∧
      e.confirms check_1dfd55235607_44.conduct = .yes ∧ e.refutes check_1dfd55235607_44.conduct = .no) ∧
    (review check_1dfd55235607_44 e = absent check_1dfd55235607_44.mode ↔ eligible check_1dfd55235607_44 e ∧
      e.confirms check_1dfd55235607_44.conduct = .no ∧ e.refutes check_1dfd55235607_44.conduct = .yes) ∧
    (review check_1dfd55235607_44 e = .conflict ↔ eligible check_1dfd55235607_44 e ∧
      e.confirms check_1dfd55235607_44.conduct = .yes ∧ e.refutes check_1dfd55235607_44.conduct = .yes) :=
  outcomes check_1dfd55235607_44 e
example : tests check_1dfd55235607_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十条（节选）　商品交易市场的经营管理者和柜台、场地的出租者、展销会的举办者、广播电视购物平台经营者，应当核验进入场内或者平台内经营者的营业执照、许可证等资料，保存复印件，并向查询上述情况的消费者提供真实信息。
应为事项正反记录核对
-/
def check_eb986fca3ed3_20 : Rule :=
  ⟨"商品交易市场的经营管理者和柜台、场地的出租者、展销会的举办者、广播电视购物平台经营者，", .duty, "核验进入场内或者平台内经营者的营业执照、许可证等资料，保存复印件，并向查询上述情况的消费者提供真实信息"⟩
theorem rule_eb986fca3ed3_20 (e : Evidence) :
    (review check_eb986fca3ed3_20 e = present check_eb986fca3ed3_20.mode ↔ eligible check_eb986fca3ed3_20 e ∧
      e.confirms check_eb986fca3ed3_20.conduct = .yes ∧ e.refutes check_eb986fca3ed3_20.conduct = .no) ∧
    (review check_eb986fca3ed3_20 e = absent check_eb986fca3ed3_20.mode ↔ eligible check_eb986fca3ed3_20 e ∧
      e.confirms check_eb986fca3ed3_20.conduct = .no ∧ e.refutes check_eb986fca3ed3_20.conduct = .yes) ∧
    (review check_eb986fca3ed3_20 e = .conflict ↔ eligible check_eb986fca3ed3_20 e ∧
      e.confirms check_eb986fca3ed3_20.conduct = .yes ∧ e.refutes check_eb986fca3ed3_20.conduct = .yes) :=
  outcomes check_eb986fca3ed3_20 e
example : tests check_eb986fca3ed3_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十五条（节选）　价格变动时，应当及时调整。
应为事项正反记录核对
-/
def check_eb986fca3ed3_25 : Rule :=
  ⟨"价格变动时，", .duty, "及时调整"⟩
theorem rule_eb986fca3ed3_25 (e : Evidence) :
    (review check_eb986fca3ed3_25 e = present check_eb986fca3ed3_25.mode ↔ eligible check_eb986fca3ed3_25 e ∧
      e.confirms check_eb986fca3ed3_25.conduct = .yes ∧ e.refutes check_eb986fca3ed3_25.conduct = .no) ∧
    (review check_eb986fca3ed3_25 e = absent check_eb986fca3ed3_25.mode ↔ eligible check_eb986fca3ed3_25 e ∧
      e.confirms check_eb986fca3ed3_25.conduct = .no ∧ e.refutes check_eb986fca3ed3_25.conduct = .yes) ∧
    (review check_eb986fca3ed3_25 e = .conflict ↔ eligible check_eb986fca3ed3_25 e ∧
      e.confirms check_eb986fca3ed3_25.conduct = .yes ∧ e.refutes check_eb986fca3ed3_25.conduct = .yes) :=
  outcomes check_eb986fca3ed3_25 e
example : tests check_eb986fca3ed3_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十九条（节选）　审批部门应当自接到申请之日起10个工作日以内，作出决定。
应为事项正反记录核对
-/
def check_aa2f8c3a4e9c_19 : Rule :=
  ⟨"审批部门", .duty, "自接到申请之日起10个工作日以内，作出决定"⟩
theorem rule_aa2f8c3a4e9c_19 (e : Evidence) :
    (review check_aa2f8c3a4e9c_19 e = present check_aa2f8c3a4e9c_19.mode ↔ eligible check_aa2f8c3a4e9c_19 e ∧
      e.confirms check_aa2f8c3a4e9c_19.conduct = .yes ∧ e.refutes check_aa2f8c3a4e9c_19.conduct = .no) ∧
    (review check_aa2f8c3a4e9c_19 e = absent check_aa2f8c3a4e9c_19.mode ↔ eligible check_aa2f8c3a4e9c_19 e ∧
      e.confirms check_aa2f8c3a4e9c_19.conduct = .no ∧ e.refutes check_aa2f8c3a4e9c_19.conduct = .yes) ∧
    (review check_aa2f8c3a4e9c_19 e = .conflict ↔ eligible check_aa2f8c3a4e9c_19 e ∧
      e.confirms check_aa2f8c3a4e9c_19.conduct = .yes ∧ e.refutes check_aa2f8c3a4e9c_19.conduct = .yes) :=
  outcomes check_aa2f8c3a4e9c_19 e
example : tests check_aa2f8c3a4e9c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第九条（节选）　自治区人民政府农业农村、林业和草原主管部门应当有计划地组织开展农作物、林木、草种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用等工作，建立种质资源信息数据库，制定自治区种质资源名录，定期公布可供利用的种质资源目录和自治区重点保护的天然种质资源目录。
应为事项正反记录核对
-/
def check_ff32757226c4_9 : Rule :=
  ⟨"自治区人民政府农业农村、林业和草原主管部门", .duty, "有计划地组织开展农作物、林木、草种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用等工作，建立种质资源信息数据库，制定自治区种质资源名录，定期公布可供利用的种质资源目录和自治区重点保护的天然种质资源目录"⟩
theorem rule_ff32757226c4_9 (e : Evidence) :
    (review check_ff32757226c4_9 e = present check_ff32757226c4_9.mode ↔ eligible check_ff32757226c4_9 e ∧
      e.confirms check_ff32757226c4_9.conduct = .yes ∧ e.refutes check_ff32757226c4_9.conduct = .no) ∧
    (review check_ff32757226c4_9 e = absent check_ff32757226c4_9.mode ↔ eligible check_ff32757226c4_9 e ∧
      e.confirms check_ff32757226c4_9.conduct = .no ∧ e.refutes check_ff32757226c4_9.conduct = .yes) ∧
    (review check_ff32757226c4_9 e = .conflict ↔ eligible check_ff32757226c4_9 e ∧
      e.confirms check_ff32757226c4_9.conduct = .yes ∧ e.refutes check_ff32757226c4_9.conduct = .yes) :=
  outcomes check_ff32757226c4_9 e
example : tests check_ff32757226c4_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十八条（节选）　县级以上人民政府农业农村、林业和草原主管部门或者其所属的执法机构、受委托的种子管理机构，应当加强种子执法，依法查处生产经营假、劣种子和侵犯品种权等违法行为，保障农业、林草业用种安全。
应为事项正反记录核对
-/
def check_ff32757226c4_38 : Rule :=
  ⟨"县级以上人民政府农业农村、林业和草原主管部门或者其所属的执法机构、受委托的种子管理机构，", .duty, "加强种子执法，依法查处生产经营假、劣种子和侵犯品种权等违法行为，保障农业、林草业用种安全"⟩
theorem rule_ff32757226c4_38 (e : Evidence) :
    (review check_ff32757226c4_38 e = present check_ff32757226c4_38.mode ↔ eligible check_ff32757226c4_38 e ∧
      e.confirms check_ff32757226c4_38.conduct = .yes ∧ e.refutes check_ff32757226c4_38.conduct = .no) ∧
    (review check_ff32757226c4_38 e = absent check_ff32757226c4_38.mode ↔ eligible check_ff32757226c4_38 e ∧
      e.confirms check_ff32757226c4_38.conduct = .no ∧ e.refutes check_ff32757226c4_38.conduct = .yes) ∧
    (review check_ff32757226c4_38 e = .conflict ↔ eligible check_ff32757226c4_38 e ∧
      e.confirms check_ff32757226c4_38.conduct = .yes ∧ e.refutes check_ff32757226c4_38.conduct = .yes) :=
  outcomes check_ff32757226c4_38 e
example : tests check_ff32757226c4_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十条（节选）　自治区人民政府农业农村、林业和草原主管部门应当在统一的政府信息发布平台发布农作物、林木、草品种审定、登记、认定以及新品种保护、种子生产经营许可、监督管理等信息。
应为事项正反记录核对
-/
def check_ff32757226c4_40 : Rule :=
  ⟨"自治区人民政府农业农村、林业和草原主管部门", .duty, "在统一的政府信息发布平台发布农作物、林木、草品种审定、登记、认定以及新品种保护、种子生产经营许可、监督管理等信息"⟩
theorem rule_ff32757226c4_40 (e : Evidence) :
    (review check_ff32757226c4_40 e = present check_ff32757226c4_40.mode ↔ eligible check_ff32757226c4_40 e ∧
      e.confirms check_ff32757226c4_40.conduct = .yes ∧ e.refutes check_ff32757226c4_40.conduct = .no) ∧
    (review check_ff32757226c4_40 e = absent check_ff32757226c4_40.mode ↔ eligible check_ff32757226c4_40 e ∧
      e.confirms check_ff32757226c4_40.conduct = .no ∧ e.refutes check_ff32757226c4_40.conduct = .yes) ∧
    (review check_ff32757226c4_40 e = .conflict ↔ eligible check_ff32757226c4_40 e ∧
      e.confirms check_ff32757226c4_40.conduct = .yes ∧ e.refutes check_ff32757226c4_40.conduct = .yes) :=
  outcomes check_ff32757226c4_40 e
example : tests check_ff32757226c4_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第五条（节选）　企业事业单位以及有关团体通过申请可以成为红十字会团体会员。
可选事项正反记录核对
-/
def check_6a78d5be8e88_5 : Rule :=
  ⟨"企业事业单位以及有关团体通过申请", .choice, "成为红十字会团体会员"⟩
theorem rule_6a78d5be8e88_5 (e : Evidence) :
    (review check_6a78d5be8e88_5 e = present check_6a78d5be8e88_5.mode ↔ eligible check_6a78d5be8e88_5 e ∧
      e.confirms check_6a78d5be8e88_5.conduct = .yes ∧ e.refutes check_6a78d5be8e88_5.conduct = .no) ∧
    (review check_6a78d5be8e88_5 e = absent check_6a78d5be8e88_5.mode ↔ eligible check_6a78d5be8e88_5 e ∧
      e.confirms check_6a78d5be8e88_5.conduct = .no ∧ e.refutes check_6a78d5be8e88_5.conduct = .yes) ∧
    (review check_6a78d5be8e88_5 e = .conflict ↔ eligible check_6a78d5be8e88_5 e ∧
      e.confirms check_6a78d5be8e88_5.conduct = .yes ∧ e.refutes check_6a78d5be8e88_5.conduct = .yes) :=
  outcomes check_6a78d5be8e88_5 e
example : tests check_6a78d5be8e88_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十七条（节选）　负责管理地震工作的部门或者机构应当尽快书面答复。
应为事项正反记录核对
-/
def check_c8a4fd7ea7a5_27 : Rule :=
  ⟨"负责管理地震工作的部门或者机构", .duty, "尽快书面答复"⟩
theorem rule_c8a4fd7ea7a5_27 (e : Evidence) :
    (review check_c8a4fd7ea7a5_27 e = present check_c8a4fd7ea7a5_27.mode ↔ eligible check_c8a4fd7ea7a5_27 e ∧
      e.confirms check_c8a4fd7ea7a5_27.conduct = .yes ∧ e.refutes check_c8a4fd7ea7a5_27.conduct = .no) ∧
    (review check_c8a4fd7ea7a5_27 e = absent check_c8a4fd7ea7a5_27.mode ↔ eligible check_c8a4fd7ea7a5_27 e ∧
      e.confirms check_c8a4fd7ea7a5_27.conduct = .no ∧ e.refutes check_c8a4fd7ea7a5_27.conduct = .yes) ∧
    (review check_c8a4fd7ea7a5_27 e = .conflict ↔ eligible check_c8a4fd7ea7a5_27 e ∧
      e.confirms check_c8a4fd7ea7a5_27.conduct = .yes ∧ e.refutes check_c8a4fd7ea7a5_27.conduct = .yes) :=
  outcomes check_c8a4fd7ea7a5_27 e
example : tests check_c8a4fd7ea7a5_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十七条（节选）　实行邀请招标的建筑工程项目，招标人应当向三个以上具备承担招标项目能力、资信良好的特定法人或者其他组织发出投标邀请书。
应为事项正反记录核对
-/
def check_06ac4c5cfcec_17 : Rule :=
  ⟨"实行邀请招标的建筑工程项目，招标人", .duty, "向三个以上具备承担招标项目能力、资信良好的特定法人或者其他组织发出投标邀请书"⟩
theorem rule_06ac4c5cfcec_17 (e : Evidence) :
    (review check_06ac4c5cfcec_17 e = present check_06ac4c5cfcec_17.mode ↔ eligible check_06ac4c5cfcec_17 e ∧
      e.confirms check_06ac4c5cfcec_17.conduct = .yes ∧ e.refutes check_06ac4c5cfcec_17.conduct = .no) ∧
    (review check_06ac4c5cfcec_17 e = absent check_06ac4c5cfcec_17.mode ↔ eligible check_06ac4c5cfcec_17 e ∧
      e.confirms check_06ac4c5cfcec_17.conduct = .no ∧ e.refutes check_06ac4c5cfcec_17.conduct = .yes) ∧
    (review check_06ac4c5cfcec_17 e = .conflict ↔ eligible check_06ac4c5cfcec_17 e ∧
      e.confirms check_06ac4c5cfcec_17.conduct = .yes ∧ e.refutes check_06ac4c5cfcec_17.conduct = .yes) :=
  outcomes check_06ac4c5cfcec_17 e
example : tests check_06ac4c5cfcec_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十八条（节选）　工程监理单位在签订委托监理合同时，应当指定具有相应资格的项目总监理工程师和现场监理工程师进驻施工现场，对建设活动实行全过程监理。
应为事项正反记录核对
-/
def check_06ac4c5cfcec_28 : Rule :=
  ⟨"工程监理单位在签订委托监理合同时，", .duty, "指定具有相应资格的项目总监理工程师和现场监理工程师进驻施工现场，对建设活动实行全过程监理"⟩
theorem rule_06ac4c5cfcec_28 (e : Evidence) :
    (review check_06ac4c5cfcec_28 e = present check_06ac4c5cfcec_28.mode ↔ eligible check_06ac4c5cfcec_28 e ∧
      e.confirms check_06ac4c5cfcec_28.conduct = .yes ∧ e.refutes check_06ac4c5cfcec_28.conduct = .no) ∧
    (review check_06ac4c5cfcec_28 e = absent check_06ac4c5cfcec_28.mode ↔ eligible check_06ac4c5cfcec_28 e ∧
      e.confirms check_06ac4c5cfcec_28.conduct = .no ∧ e.refutes check_06ac4c5cfcec_28.conduct = .yes) ∧
    (review check_06ac4c5cfcec_28 e = .conflict ↔ eligible check_06ac4c5cfcec_28 e ∧
      e.confirms check_06ac4c5cfcec_28.conduct = .yes ∧ e.refutes check_06ac4c5cfcec_28.conduct = .yes) :=
  outcomes check_06ac4c5cfcec_28 e
example : tests check_06ac4c5cfcec_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十一条（节选）　县级以上人民政府对本级人民政府有关部门和下一级人民政府，应当每五年至少实施一次专项督导或者综合督导。
应为事项正反记录核对
-/
def check_23ef6a56e9fa_21 : Rule :=
  ⟨"县级以上人民政府对本级人民政府有关部门和下一级人民政府，", .duty, "每五年至少实施一次专项督导或者综合督导"⟩
theorem rule_23ef6a56e9fa_21 (e : Evidence) :
    (review check_23ef6a56e9fa_21 e = present check_23ef6a56e9fa_21.mode ↔ eligible check_23ef6a56e9fa_21 e ∧
      e.confirms check_23ef6a56e9fa_21.conduct = .yes ∧ e.refutes check_23ef6a56e9fa_21.conduct = .no) ∧
    (review check_23ef6a56e9fa_21 e = absent check_23ef6a56e9fa_21.mode ↔ eligible check_23ef6a56e9fa_21 e ∧
      e.confirms check_23ef6a56e9fa_21.conduct = .no ∧ e.refutes check_23ef6a56e9fa_21.conduct = .yes) ∧
    (review check_23ef6a56e9fa_21 e = .conflict ↔ eligible check_23ef6a56e9fa_21 e ∧
      e.confirms check_23ef6a56e9fa_21.conduct = .yes ∧ e.refutes check_23ef6a56e9fa_21.conduct = .yes) :=
  outcomes check_23ef6a56e9fa_21 e
example : tests check_23ef6a56e9fa_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十八条（节选）　对教育督导发现的问题整改不力、不作为、没有完成整改任务的被督导单位，教育督导机构应当将教育督导结果和整改情况通报其所在地党委、政府以及上级部门。
应为事项正反记录核对
-/
def check_23ef6a56e9fa_28 : Rule :=
  ⟨"对教育督导发现的问题整改不力、不作为、没有完成整改任务的被督导单位，教育督导机构", .duty, "将教育督导结果和整改情况通报其所在地党委、政府以及上级部门"⟩
theorem rule_23ef6a56e9fa_28 (e : Evidence) :
    (review check_23ef6a56e9fa_28 e = present check_23ef6a56e9fa_28.mode ↔ eligible check_23ef6a56e9fa_28 e ∧
      e.confirms check_23ef6a56e9fa_28.conduct = .yes ∧ e.refutes check_23ef6a56e9fa_28.conduct = .no) ∧
    (review check_23ef6a56e9fa_28 e = absent check_23ef6a56e9fa_28.mode ↔ eligible check_23ef6a56e9fa_28 e ∧
      e.confirms check_23ef6a56e9fa_28.conduct = .no ∧ e.refutes check_23ef6a56e9fa_28.conduct = .yes) ∧
    (review check_23ef6a56e9fa_28 e = .conflict ↔ eligible check_23ef6a56e9fa_28 e ∧
      e.confirms check_23ef6a56e9fa_28.conduct = .yes ∧ e.refutes check_23ef6a56e9fa_28.conduct = .yes) :=
  outcomes check_23ef6a56e9fa_28 e
example : tests check_23ef6a56e9fa_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第五条（节选）　文化市场经营应当坚持为人民服务，为社会主义服务的方向。
应为事项正反记录核对
-/
def check_b62d991f8e76_5 : Rule :=
  ⟨"文化市场经营", .duty, "坚持为人民服务，为社会主义服务的方向"⟩
theorem rule_b62d991f8e76_5 (e : Evidence) :
    (review check_b62d991f8e76_5 e = present check_b62d991f8e76_5.mode ↔ eligible check_b62d991f8e76_5 e ∧
      e.confirms check_b62d991f8e76_5.conduct = .yes ∧ e.refutes check_b62d991f8e76_5.conduct = .no) ∧
    (review check_b62d991f8e76_5 e = absent check_b62d991f8e76_5.mode ↔ eligible check_b62d991f8e76_5 e ∧
      e.confirms check_b62d991f8e76_5.conduct = .no ∧ e.refutes check_b62d991f8e76_5.conduct = .yes) ∧
    (review check_b62d991f8e76_5 e = .conflict ↔ eligible check_b62d991f8e76_5 e ∧
      e.confirms check_b62d991f8e76_5.conduct = .yes ∧ e.refutes check_b62d991f8e76_5.conduct = .yes) :=
  outcomes check_b62d991f8e76_5 e
example : tests check_b62d991f8e76_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十八条（节选）　从事营业性艺术培训的单位和个人应当经相关行政主管部门的批准。
应为事项正反记录核对
-/
def check_b62d991f8e76_38 : Rule :=
  ⟨"从事营业性艺术培训的单位和个人", .duty, "经相关行政主管部门的批准"⟩
theorem rule_b62d991f8e76_38 (e : Evidence) :
    (review check_b62d991f8e76_38 e = present check_b62d991f8e76_38.mode ↔ eligible check_b62d991f8e76_38 e ∧
      e.confirms check_b62d991f8e76_38.conduct = .yes ∧ e.refutes check_b62d991f8e76_38.conduct = .no) ∧
    (review check_b62d991f8e76_38 e = absent check_b62d991f8e76_38.mode ↔ eligible check_b62d991f8e76_38 e ∧
      e.confirms check_b62d991f8e76_38.conduct = .no ∧ e.refutes check_b62d991f8e76_38.conduct = .yes) ∧
    (review check_b62d991f8e76_38 e = .conflict ↔ eligible check_b62d991f8e76_38 e ∧
      e.confirms check_b62d991f8e76_38.conduct = .yes ∧ e.refutes check_b62d991f8e76_38.conduct = .yes) :=
  outcomes check_b62d991f8e76_38 e
example : tests check_b62d991f8e76_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十二条（节选）　广播电台、电视台、广播电视网络经营单位不得播放未经文化市场行政主管部门审查批准的电影、电视节目。
禁止事项正反记录核对
-/
def check_b62d991f8e76_42 : Rule :=
  ⟨"广播电台、电视台、广播电视网络经营单位", .ban, "播放未经文化市场行政主管部门审查批准的电影、电视节目"⟩
theorem rule_b62d991f8e76_42 (e : Evidence) :
    (review check_b62d991f8e76_42 e = present check_b62d991f8e76_42.mode ↔ eligible check_b62d991f8e76_42 e ∧
      e.confirms check_b62d991f8e76_42.conduct = .yes ∧ e.refutes check_b62d991f8e76_42.conduct = .no) ∧
    (review check_b62d991f8e76_42 e = absent check_b62d991f8e76_42.mode ↔ eligible check_b62d991f8e76_42 e ∧
      e.confirms check_b62d991f8e76_42.conduct = .no ∧ e.refutes check_b62d991f8e76_42.conduct = .yes) ∧
    (review check_b62d991f8e76_42 e = .conflict ↔ eligible check_b62d991f8e76_42 e ∧
      e.confirms check_b62d991f8e76_42.conduct = .yes ∧ e.refutes check_b62d991f8e76_42.conduct = .yes) :=
  outcomes check_b62d991f8e76_42 e
example : tests check_b62d991f8e76_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十五条（节选）　在可能存在地下文物的区域，县级以上人民政府进行土地出让或者划拨前，自治区人民政府文物行政部门应当组织从事考古发掘的单位进行考古调查、勘探。
应为事项正反记录核对
-/
def check_51bd77633b37_25 : Rule :=
  ⟨"在可能存在地下文物的区域，县级以上人民政府进行土地出让或者划拨前，自治区人民政府文物行政部门", .duty, "组织从事考古发掘的单位进行考古调查、勘探"⟩
theorem rule_51bd77633b37_25 (e : Evidence) :
    (review check_51bd77633b37_25 e = present check_51bd77633b37_25.mode ↔ eligible check_51bd77633b37_25 e ∧
      e.confirms check_51bd77633b37_25.conduct = .yes ∧ e.refutes check_51bd77633b37_25.conduct = .no) ∧
    (review check_51bd77633b37_25 e = absent check_51bd77633b37_25.mode ↔ eligible check_51bd77633b37_25 e ∧
      e.confirms check_51bd77633b37_25.conduct = .no ∧ e.refutes check_51bd77633b37_25.conduct = .yes) ∧
    (review check_51bd77633b37_25 e = .conflict ↔ eligible check_51bd77633b37_25 e ∧
      e.confirms check_51bd77633b37_25.conduct = .yes ∧ e.refutes check_51bd77633b37_25.conduct = .yes) :=
  outcomes check_51bd77633b37_25 e
example : tests check_51bd77633b37_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四条（节选）　开发旅游资源应当统一规划、突出特色、融合发展、合理利用、惠民利民、科学保护和可持续发展，实现经济效益、社会效益和生态效益相统一。
应为事项正反记录核对
-/
def check_88912db05c36_4 : Rule :=
  ⟨"开发旅游资源", .duty, "统一规划、突出特色、融合发展、合理利用、惠民利民、科学保护和可持续发展，实现经济效益、社会效益和生态效益相统一"⟩
theorem rule_88912db05c36_4 (e : Evidence) :
    (review check_88912db05c36_4 e = present check_88912db05c36_4.mode ↔ eligible check_88912db05c36_4 e ∧
      e.confirms check_88912db05c36_4.conduct = .yes ∧ e.refutes check_88912db05c36_4.conduct = .no) ∧
    (review check_88912db05c36_4 e = absent check_88912db05c36_4.mode ↔ eligible check_88912db05c36_4 e ∧
      e.confirms check_88912db05c36_4.conduct = .no ∧ e.refutes check_88912db05c36_4.conduct = .yes) ∧
    (review check_88912db05c36_4 e = .conflict ↔ eligible check_88912db05c36_4 e ∧
      e.confirms check_88912db05c36_4.conduct = .yes ∧ e.refutes check_88912db05c36_4.conduct = .yes) :=
  outcomes check_88912db05c36_4 e
example : tests check_88912db05c36_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十四条（节选）　自无线电频率使用许可发放之日起，无线电主管部门应当定期对频率使用率进行核查和管理。
应为事项正反记录核对
-/
def check_0bb85db506d1_14 : Rule :=
  ⟨"自无线电频率使用许可发放之日起，无线电主管部门", .duty, "定期对频率使用率进行核查和管理"⟩
theorem rule_0bb85db506d1_14 (e : Evidence) :
    (review check_0bb85db506d1_14 e = present check_0bb85db506d1_14.mode ↔ eligible check_0bb85db506d1_14 e ∧
      e.confirms check_0bb85db506d1_14.conduct = .yes ∧ e.refutes check_0bb85db506d1_14.conduct = .no) ∧
    (review check_0bb85db506d1_14 e = absent check_0bb85db506d1_14.mode ↔ eligible check_0bb85db506d1_14 e ∧
      e.confirms check_0bb85db506d1_14.conduct = .no ∧ e.refutes check_0bb85db506d1_14.conduct = .yes) ∧
    (review check_0bb85db506d1_14 e = .conflict ↔ eligible check_0bb85db506d1_14 e ∧
      e.confirms check_0bb85db506d1_14.conduct = .yes ∧ e.refutes check_0bb85db506d1_14.conduct = .yes) :=
  outcomes check_0bb85db506d1_14 e
example : tests check_0bb85db506d1_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十五条（节选）　泥炭沼泽湿地所在地县级以上人民政府应当加强泥炭沼泽湿地整体保护，制定泥炭沼泽湿地保护专项规划，将符合重要湿地标准的泥炭沼泽湿地列入重要湿地名录。
应为事项正反记录核对
-/
def check_78fb7a790ec8_25 : Rule :=
  ⟨"泥炭沼泽湿地所在地县级以上人民政府", .duty, "加强泥炭沼泽湿地整体保护，制定泥炭沼泽湿地保护专项规划，将符合重要湿地标准的泥炭沼泽湿地列入重要湿地名录"⟩
theorem rule_78fb7a790ec8_25 (e : Evidence) :
    (review check_78fb7a790ec8_25 e = present check_78fb7a790ec8_25.mode ↔ eligible check_78fb7a790ec8_25 e ∧
      e.confirms check_78fb7a790ec8_25.conduct = .yes ∧ e.refutes check_78fb7a790ec8_25.conduct = .no) ∧
    (review check_78fb7a790ec8_25 e = absent check_78fb7a790ec8_25.mode ↔ eligible check_78fb7a790ec8_25 e ∧
      e.confirms check_78fb7a790ec8_25.conduct = .no ∧ e.refutes check_78fb7a790ec8_25.conduct = .yes) ∧
    (review check_78fb7a790ec8_25 e = .conflict ↔ eligible check_78fb7a790ec8_25 e ∧
      e.confirms check_78fb7a790ec8_25.conduct = .yes ∧ e.refutes check_78fb7a790ec8_25.conduct = .yes) :=
  outcomes check_78fb7a790ec8_25 e
example : tests check_78fb7a790ec8_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十六条（节选）　探矿权人在勘查主要矿种的同时，应当对其共生或伴生矿产做出综合勘查评价。
应为事项正反记录核对
-/
def check_94352a7cabee_16 : Rule :=
  ⟨"探矿权人在勘查主要矿种的同时，", .duty, "对其共生或伴生矿产做出综合勘查评价"⟩
theorem rule_94352a7cabee_16 (e : Evidence) :
    (review check_94352a7cabee_16 e = present check_94352a7cabee_16.mode ↔ eligible check_94352a7cabee_16 e ∧
      e.confirms check_94352a7cabee_16.conduct = .yes ∧ e.refutes check_94352a7cabee_16.conduct = .no) ∧
    (review check_94352a7cabee_16 e = absent check_94352a7cabee_16.mode ↔ eligible check_94352a7cabee_16 e ∧
      e.confirms check_94352a7cabee_16.conduct = .no ∧ e.refutes check_94352a7cabee_16.conduct = .yes) ∧
    (review check_94352a7cabee_16 e = .conflict ↔ eligible check_94352a7cabee_16 e ∧
      e.confirms check_94352a7cabee_16.conduct = .yes ∧ e.refutes check_94352a7cabee_16.conduct = .yes) :=
  outcomes check_94352a7cabee_16 e
example : tests check_94352a7cabee_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十条（节选）　见义勇为人员申请从事个体经营的，工商、税务等有关部门应当优先依法办理证照，有关费用依法给予减免。
应为事项正反记录核对
-/
def check_9964549933cd_30 : Rule :=
  ⟨"见义勇为人员申请从事个体经营的，工商、税务等有关部门", .duty, "优先依法办理证照，有关费用依法给予减免"⟩
theorem rule_9964549933cd_30 (e : Evidence) :
    (review check_9964549933cd_30 e = present check_9964549933cd_30.mode ↔ eligible check_9964549933cd_30 e ∧
      e.confirms check_9964549933cd_30.conduct = .yes ∧ e.refutes check_9964549933cd_30.conduct = .no) ∧
    (review check_9964549933cd_30 e = absent check_9964549933cd_30.mode ↔ eligible check_9964549933cd_30 e ∧
      e.confirms check_9964549933cd_30.conduct = .no ∧ e.refutes check_9964549933cd_30.conduct = .yes) ∧
    (review check_9964549933cd_30 e = .conflict ↔ eligible check_9964549933cd_30 e ∧
      e.confirms check_9964549933cd_30.conduct = .yes ∧ e.refutes check_9964549933cd_30.conduct = .yes) :=
  outcomes check_9964549933cd_30 e
example : tests check_9964549933cd_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十八条（节选）　附挂通信线路或者设置小型天线、移动通信基站等公用通信设施应当符合环境保护规定，满足建筑物的荷载要求，保证建筑物安全、正常使用。
应为事项正反记录核对
-/
def check_6c815ebee569_18 : Rule :=
  ⟨"附挂通信线路或者设置小型天线、移动通信基站等公用通信设施", .duty, "符合环境保护规定，满足建筑物的荷载要求，保证建筑物安全、正常使用"⟩
theorem rule_6c815ebee569_18 (e : Evidence) :
    (review check_6c815ebee569_18 e = present check_6c815ebee569_18.mode ↔ eligible check_6c815ebee569_18 e ∧
      e.confirms check_6c815ebee569_18.conduct = .yes ∧ e.refutes check_6c815ebee569_18.conduct = .no) ∧
    (review check_6c815ebee569_18 e = absent check_6c815ebee569_18.mode ↔ eligible check_6c815ebee569_18 e ∧
      e.confirms check_6c815ebee569_18.conduct = .no ∧ e.refutes check_6c815ebee569_18.conduct = .yes) ∧
    (review check_6c815ebee569_18 e = .conflict ↔ eligible check_6c815ebee569_18 e ∧
      e.confirms check_6c815ebee569_18.conduct = .yes ∧ e.refutes check_6c815ebee569_18.conduct = .yes) :=
  outcomes check_6c815ebee569_18 e
example : tests check_6c815ebee569_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
