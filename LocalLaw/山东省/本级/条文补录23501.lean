import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第二十条（节选）　从事农业机械维修经营，应当有必要的维修场地、设施、设备和检测仪器，配备相应的维修技术人员，并采取必要的安全防护和环境保护措施。
同一事项的主体范围与履行义务
-/
def check_5717aae8232a_20 : Rule :=
  ⟨"从事农业机械维修经营", "依原条核实的行为主体或事项", "", "有必要的维修场地、设施、设备和检测仪器，配备相应的维修技术人员，并采取必要的安全防护和环境保护措施", .duty⟩
theorem rule_5717aae8232a_20 (e : Evidence) :
    review check_5717aae8232a_20 e = outcome check_5717aae8232a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5717aae8232a_20.context = .yes ∧ e.party check_5717aae8232a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5717aae8232a_20.action = .yes ∧ qualification check_5717aae8232a_20 e = .yes :=
  review_iff check_5717aae8232a_20 e
example : tests check_5717aae8232a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十四条（节选）　（三）严格管控类农用地，应当采取土壤和农产品协同监测，种植结构调整或者轮作休耕、退耕还林还草等风险管控措施，改良土壤环境质量。
同一事项的主体范围与履行义务
-/
def check_f1aa2e44d4e4_14 : Rule :=
  ⟨"（三）严格管控类农用地", "依原条核实的行为主体或事项", "", "采取土壤和农产品协同监测，种植结构调整或者轮作休耕、退耕还林还草等风险管控措施，改良土壤环境质量", .duty⟩
theorem rule_f1aa2e44d4e4_14 (e : Evidence) :
    review check_f1aa2e44d4e4_14 e = outcome check_f1aa2e44d4e4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_14.context = .yes ∧ e.party check_f1aa2e44d4e4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_14.action = .yes ∧ qualification check_f1aa2e44d4e4_14 e = .yes :=
  review_iff check_f1aa2e44d4e4_14 e
example : tests check_f1aa2e44d4e4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十九条（节选）　商品住宅的买受人应当在办理住宅交付手续前，一次性足额交存首期住宅专项维修资金。
同一事项的主体范围与履行义务
-/
def check_7ee3cbba4920_39 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "商品住宅的买受人", "", "在办理住宅交付手续前，一次性足额交存首期住宅专项维修资金", .duty⟩
theorem rule_7ee3cbba4920_39 (e : Evidence) :
    review check_7ee3cbba4920_39 e = outcome check_7ee3cbba4920_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ee3cbba4920_39.context = .yes ∧ e.party check_7ee3cbba4920_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ee3cbba4920_39.action = .yes ∧ qualification check_7ee3cbba4920_39 e = .yes :=
  review_iff check_7ee3cbba4920_39 e
example : tests check_7ee3cbba4920_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十条（节选）　对投资规模小、技术要求低的地块平整、沟渠涵闸、防护林网等工程，可以由乡（镇）人民政府、街道办事处组织项目所在地村民直接实施。
同一事项的主体范围与选择办理
-/
def check_e93f5c3223c4_20 : Rule :=
  ⟨"对投资规模小、技术要求低的地块平整、沟渠涵闸、防护林网等工程", "依原条核实的行为主体或事项", "", "由乡（镇）人民政府、街道办事处组织项目所在地村民直接实施", .choice⟩
theorem rule_e93f5c3223c4_20 (e : Evidence) :
    review check_e93f5c3223c4_20 e = outcome check_e93f5c3223c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e93f5c3223c4_20.context = .yes ∧ e.party check_e93f5c3223c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e93f5c3223c4_20.action = .yes ∧ qualification check_e93f5c3223c4_20 e = .yes :=
  review_iff check_e93f5c3223c4_20 e
example : tests check_e93f5c3223c4_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第三十六条（节选）　在本省行政区域内设立私募投资管理机构等地方金融组织，工商行政管理部门应当在办理工商登记后，及时将相关信息提供给地方金融监管机构。
同一事项的主体范围与履行义务
-/
def check_071ecaa0feff_36 : Rule :=
  ⟨"在本省行政区域内设立私募投资管理机构等地方金融组织", "工商行政管理部门", "", "在办理工商登记后，及时将相关信息提供给地方金融监管机构", .duty⟩
theorem rule_071ecaa0feff_36 (e : Evidence) :
    review check_071ecaa0feff_36 e = outcome check_071ecaa0feff_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_071ecaa0feff_36.context = .yes ∧ e.party check_071ecaa0feff_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_071ecaa0feff_36.action = .yes ∧ qualification check_071ecaa0feff_36 e = .yes :=
  review_iff check_071ecaa0feff_36 e
example : tests check_071ecaa0feff_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十五条（节选）　矿山企业的特种作业人员，必须按照国家《特种作业人员安全技术考核、管理规则》的规定，经矿山企业或者管理矿山企业的主管部门进行专门培训，劳动行政主管部门考核合格发给资格证书后，持证上岗。
同一事项的主体范围与履行义务
-/
def check_79f283f17670_25 : Rule :=
  ⟨"矿山企业的特种作业人员", "依原条核实的行为主体或事项", "", "按照国家《特种作业人员安全技术考核、管理规则》的规定，经矿山企业或者管理矿山企业的主管部门进行专门培训，劳动行政主管部门考核合格发给资格证书后，持证上岗", .duty⟩
theorem rule_79f283f17670_25 (e : Evidence) :
    review check_79f283f17670_25 e = outcome check_79f283f17670_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_79f283f17670_25.context = .yes ∧ e.party check_79f283f17670_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79f283f17670_25.action = .yes ∧ qualification check_79f283f17670_25 e = .yes :=
  review_iff check_79f283f17670_25 e
example : tests check_79f283f17670_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十五条（节选）　禁止猎捕、杀害省重点保护野生动物。
同一事项的主体范围与禁止行为
-/
def check_4f44749c8740_15 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "猎捕、杀害省重点保护野生动物", .ban⟩
theorem rule_4f44749c8740_15 (e : Evidence) :
    review check_4f44749c8740_15 e = outcome check_4f44749c8740_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f44749c8740_15.context = .yes ∧ e.party check_4f44749c8740_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f44749c8740_15.action = .yes ∧ qualification check_4f44749c8740_15 e = .yes :=
  review_iff check_4f44749c8740_15 e
example : tests check_4f44749c8740_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第五条（节选）　县（市、区）人民政府根据实际工作需要可以确定相关政府工作部门协助做好本行政区域内的无线电管理工作。
同一事项的主体范围与选择办理
-/
def check_64bbfdf49564_5 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "县（市、区）人民政府根据实际工作需要", "", "确定相关政府工作部门协助做好本行政区域内的无线电管理工作", .choice⟩
theorem rule_64bbfdf49564_5 (e : Evidence) :
    review check_64bbfdf49564_5 e = outcome check_64bbfdf49564_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_5.context = .yes ∧ e.party check_64bbfdf49564_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_5.action = .yes ∧ qualification check_64bbfdf49564_5 e = .yes :=
  review_iff check_64bbfdf49564_5 e
example : tests check_64bbfdf49564_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十四条（节选）　在电力线路保护区以及邻近区域使用和运输彩钢瓦、铁皮、塑料薄膜、反光膜、防尘（晒）网等轻质材料的，应当采取必要的安全防护措施，防止因掉落、脱落、飘浮影响电力运行安全。
同一事项的主体范围与履行义务
-/
def check_eb386d22c9e8_14 : Rule :=
  ⟨"在电力线路保护区以及邻近区域使用和运输彩钢瓦、铁皮、塑料薄膜、反光膜、防尘（晒）网等轻质材料的", "依原条核实的行为主体或事项", "", "采取必要的安全防护措施，防止因掉落、脱落、飘浮影响电力运行安全", .duty⟩
theorem rule_eb386d22c9e8_14 (e : Evidence) :
    review check_eb386d22c9e8_14 e = outcome check_eb386d22c9e8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb386d22c9e8_14.context = .yes ∧ e.party check_eb386d22c9e8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb386d22c9e8_14.action = .yes ∧ qualification check_eb386d22c9e8_14 e = .yes :=
  review_iff check_eb386d22c9e8_14 e
example : tests check_eb386d22c9e8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第四十七条（节选）　医疗卫生机构应当提高医疗救治设备和应急物资配备标准，按照有关规定合理确定储备数量，并适时更新。
同一事项的主体范围与履行义务
-/
def check_b3e14f148fa0_47 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "医疗卫生机构", "", "提高医疗救治设备和应急物资配备标准，按照有关规定合理确定储备数量，并适时更新", .duty⟩
theorem rule_b3e14f148fa0_47 (e : Evidence) :
    review check_b3e14f148fa0_47 e = outcome check_b3e14f148fa0_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_47.context = .yes ∧ e.party check_b3e14f148fa0_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_47.action = .yes ∧ qualification check_b3e14f148fa0_47 e = .yes :=
  review_iff check_b3e14f148fa0_47 e
example : tests check_b3e14f148fa0_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十一条（节选）　重要核设施所在设区的市、县(市、区)人民政府和核设施运营单位应当根据本级核应急预案和实际情况，负责组织协调核事故应急物资的供给，建立健全应急物资储备体系，重点加强核应急所需的辐射监测、医疗救治、人员安置和供电、供水、交通运输、通信等方面的物资储备。
同一事项的主体范围与履行义务
-/
def check_b3e14f148fa0_51 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "重要核设施所在设区的市、县(市、区)人民政府和核设施运营单位", "", "根据本级核应急预案和实际情况，负责组织协调核事故应急物资的供给，建立健全应急物资储备体系，重点加强核应急所需的辐射监测、医疗救治、人员安置和供电、供水、交通运输、通信等方面的物资储备", .duty⟩
theorem rule_b3e14f148fa0_51 (e : Evidence) :
    review check_b3e14f148fa0_51 e = outcome check_b3e14f148fa0_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_51.context = .yes ∧ e.party check_b3e14f148fa0_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_51.action = .yes ∧ qualification check_b3e14f148fa0_51 e = .yes :=
  review_iff check_b3e14f148fa0_51 e
example : tests check_b3e14f148fa0_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
