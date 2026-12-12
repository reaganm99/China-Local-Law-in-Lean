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

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第十四条（节选）　县级以上人民政府有关部门应当加强对工业、农业面源和城镇生活污水污染、大气污染和固体废弃物污染的防治，强化对污染治理设施的运行监管，严格实行入海河流、直排污染源环境监测，加强应对海洋环境灾害和突发事件的应急监测能力建设。
县级以上职责
-/
def check_9227e2f3ffe9_14 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对工业、农业面源和城镇生活污水污染、大气污染和固体废弃物污染的防治，强化对污染治理设施的运行监管，严格实行入海河流、直排污染源环境监测，加强应对海洋环境灾害和突发事件的应急监测能力建设", false⟩
theorem rule_9227e2f3ffe9_14 (xs : List Entry) :
    review check_9227e2f3ffe9_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9227e2f3ffe9_14 x :=
  witness _ _
example : tests check_9227e2f3ffe9_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十九条（节选）　县级以上人民政府应当加大旅游交通基础设施的投入，完善旅游交通网络，开通交通主干道连接旅游景区及景区之间的通道，配套完善景区设施。
县级以上职责
-/
def check_9227e2f3ffe9_29 : Rule := ⟨.countyUp, "县级以上人民政府", "加大旅游交通基础设施的投入，完善旅游交通网络，开通交通主干道连接旅游景区及景区之间的通道，配套完善景区设施", false⟩
theorem rule_9227e2f3ffe9_29 (xs : List Entry) :
    review check_9227e2f3ffe9_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9227e2f3ffe9_29 x :=
  witness _ _
example : tests check_9227e2f3ffe9_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第四十六条（节选）　县级以上人民政府价格管理部门应当落实宾馆饭店等现代服务业企业用水、用电、用气与一般工业企业同等的价格政策。
县级以上职责
-/
def check_9227e2f3ffe9_46 : Rule := ⟨.countyUp, "县级以上人民政府价格管理部门", "落实宾馆饭店等现代服务业企业用水、用电、用气与一般工业企业同等的价格政策", false⟩
theorem rule_9227e2f3ffe9_46 (xs : List Entry) :
    review check_9227e2f3ffe9_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9227e2f3ffe9_46 x :=
  witness _ _
example : tests check_9227e2f3ffe9_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十七条（节选）　县级以上人民政府应当将东坡文化保护传承纳入本地基本公共服务标准和公共文化服务目录。
县级以上职责
-/
def check_bdd693a2f082_17 : Rule := ⟨.countyUp, "县级以上人民政府", "将东坡文化保护传承纳入本地基本公共服务标准和公共文化服务目录", false⟩
theorem rule_bdd693a2f082_17 (xs : List Entry) :
    review check_bdd693a2f082_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdd693a2f082_17 x :=
  witness _ _
example : tests check_bdd693a2f082_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第七条（节选）　县级以上人民政府应当提供休闲渔业产业发展所需的公共基础设施、公共服务，加强休闲渔业从业人员培训，培育热带休闲渔业品牌，推动休闲渔业高质量发展。
县级以上职责
-/
def check_06db1280a219_7 : Rule := ⟨.countyUp, "县级以上人民政府", "提供休闲渔业产业发展所需的公共基础设施、公共服务，加强休闲渔业从业人员培训，培育热带休闲渔业品牌，推动休闲渔业高质量发展", false⟩
theorem rule_06db1280a219_7 (xs : List Entry) :
    review check_06db1280a219_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06db1280a219_7 x :=
  witness _ _
example : tests check_06db1280a219_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第十六条（节选）　县级以上人民政府应当按照国家和本省有关规定，通过财政、税收、金融、土地、人才以及产业政策等扶持措施培育发展农村集体经济，加强农村集体资产、资金、资源的监督管理，支持引导农村集体经济组织盘活利用集体土地、房屋、设施等资源资产发展乡村产业，加大集体经济薄弱村帮扶力度。
县级以上职责
-/
def check_06db1280a219_16 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和本省有关规定，通过财政、税收、金融、土地、人才以及产业政策等扶持措施培育发展农村集体经济，加强农村集体资产、资金、资源的监督管理，支持引导农村集体经济组织盘活利用集体土地、房屋、设施等资源资产发展乡村产业，加大集体经济薄弱村帮扶力度", false⟩
theorem rule_06db1280a219_16 (xs : List Entry) :
    review check_06db1280a219_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06db1280a219_16 x :=
  witness _ _
example : tests check_06db1280a219_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三条（节选）　村（居）民委员会应当协助人民政府和有关部门做好本村村道建设、养护的相关工作。
村居委员会职责
-/
def check_d41770e9370c_3 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府和有关部门做好本村村道建设、养护的相关工作", false⟩
theorem rule_d41770e9370c_3 (xs : List Entry) :
    review check_d41770e9370c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d41770e9370c_3 x :=
  witness _ _
example : tests check_d41770e9370c_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十条（节选）　任何单位和个人不得在公路建筑控制区范围内修建建筑物和地面构筑物。
普遍禁止
-/
def check_d41770e9370c_30 : Rule := ⟨.publicActors, "任何单位和个人", "在公路建筑控制区范围内修建建筑物和地面构筑物", true⟩
theorem rule_d41770e9370c_30 (xs : List Entry) :
    review check_d41770e9370c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d41770e9370c_30 x :=
  witness _ _
example : tests check_d41770e9370c_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第四十五条（节选）　县级以上人民政府交通运输主管部门、公路管理机构应当建立举报制度，在公路沿线、办公场所及相关网站公布举报电话号码、通信地址或者电子邮件信箱，及时受理公民、法人和其他组织对公路违法行为的检举，并依法查处违法行为。
县级以上职责
-/
def check_d41770e9370c_45 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门、公路管理机构", "建立举报制度，在公路沿线、办公场所及相关网站公布举报电话号码、通信地址或者电子邮件信箱，及时受理公民、法人和其他组织对公路违法行为的检举，并依法查处违法行为", false⟩
theorem rule_d41770e9370c_45 (xs : List Entry) :
    review check_d41770e9370c_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d41770e9370c_45 x :=
  witness _ _
example : tests check_d41770e9370c_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第六条（节选）　村（居）民委员会应当协助做好养老服务工作。
村居委员会职责
-/
def check_0fd56186d8c8_6 : Rule := ⟨.committees, "村（居）民委员会", "协助做好养老服务工作", false⟩
theorem rule_0fd56186d8c8_6 (xs : List Entry) :
    review check_0fd56186d8c8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fd56186d8c8_6 x :=
  witness _ _
example : tests check_0fd56186d8c8_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第四十八条（节选）　县级以上人民政府和公安、民政等有关部门应当对养老服务领域非法集资、诈骗、传销等违法犯罪行为的有关情况进行监测分析，强化风险防范、预警工作。
县级以上职责
-/
def check_0fd56186d8c8_48 : Rule := ⟨.countyUp, "县级以上人民政府和公安、民政等有关部门", "对养老服务领域非法集资、诈骗、传销等违法犯罪行为的有关情况进行监测分析，强化风险防范、预警工作", false⟩
theorem rule_0fd56186d8c8_48 (xs : List Entry) :
    review check_0fd56186d8c8_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fd56186d8c8_48 x :=
  witness _ _
example : tests check_0fd56186d8c8_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第四十九条（节选）　县级以上人民政府民政、市场监督管理、卫生健康、住房和城乡建设、应急管理等部门应当建立跨部门的联合监督管理和联合执法机制，定期对养老服务机构的质量安全、从业人员、涉及资金、运营秩序、应急处置和服务退出等相应事务进行监管。
县级以上职责
-/
def check_0fd56186d8c8_49 : Rule := ⟨.countyUp, "县级以上人民政府民政、市场监督管理、卫生健康、住房和城乡建设、应急管理等部门", "建立跨部门的联合监督管理和联合执法机制，定期对养老服务机构的质量安全、从业人员、涉及资金、运营秩序、应急处置和服务退出等相应事务进行监管", false⟩
theorem rule_0fd56186d8c8_49 (xs : List Entry) :
    review check_0fd56186d8c8_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fd56186d8c8_49 x :=
  witness _ _
example : tests check_0fd56186d8c8_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门和有关部门应当采取措施为企业提供出口农产品质量安全检测技术支持、技术性贸易措施咨询等服务，提升出口农产品质量安全水平和竞争力。
县级以上职责
-/
def check_bd1d39290ad4_6 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门和有关部门", "采取措施为企业提供出口农产品质量安全检测技术支持、技术性贸易措施咨询等服务，提升出口农产品质量安全水平和竞争力", false⟩
theorem rule_bd1d39290ad4_6 (xs : List Entry) :
    review check_bd1d39290ad4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd1d39290ad4_6 x :=
  witness _ _
example : tests check_bd1d39290ad4_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第九条（节选）　任何单位和个人不得擅自移动或者破坏保护设施和保护标志。
普遍禁止
-/
def check_d9e6a14006ed_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏保护设施和保护标志", true⟩
theorem rule_d9e6a14006ed_9 (xs : List Entry) :
    review check_d9e6a14006ed_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e6a14006ed_9 x :=
  witness _ _
example : tests check_d9e6a14006ed_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十三条（节选）　任何单位和个人不得接受无种子生产经营许可证的单位和个人委托，为其生产或者代销种子。
普遍禁止
-/
def check_d9e6a14006ed_23 : Rule := ⟨.publicActors, "任何单位和个人", "接受无种子生产经营许可证的单位和个人委托，为其生产或者代销种子", true⟩
theorem rule_d9e6a14006ed_23 (xs : List Entry) :
    review check_d9e6a14006ed_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e6a14006ed_23 x :=
  witness _ _
example : tests check_d9e6a14006ed_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当在各自职责范围内做好华侨捐赠工作。
县级以上职责
-/
def check_cd9f468901c0_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自职责范围内做好华侨捐赠工作", false⟩
theorem rule_cd9f468901c0_4 (xs : List Entry) :
    review check_cd9f468901c0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd9f468901c0_4 x :=
  witness _ _
example : tests check_cd9f468901c0_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十条（节选）　县级以上人民政府侨务行政主管部门应当协助捐赠人办理有关手续，为捐赠人实施捐赠项目提供帮助。
县级以上职责
-/
def check_cd9f468901c0_20 : Rule := ⟨.countyUp, "县级以上人民政府侨务行政主管部门", "协助捐赠人办理有关手续，为捐赠人实施捐赠项目提供帮助", false⟩
theorem rule_cd9f468901c0_20 (xs : List Entry) :
    review check_cd9f468901c0_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd9f468901c0_20 x :=
  witness _ _
example : tests check_cd9f468901c0_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第四条（节选）　本省各级人民政府有关部门应当按照各自职责，为华侨参与本省经济社会建设以及在本省居住、生活提供便利，做好华侨权益保护工作。
各级职责
-/
def check_ce186ae79d0c_4 : Rule := ⟨.localLevels, "本省各级人民政府有关部门", "按照各自职责，为华侨参与本省经济社会建设以及在本省居住、生活提供便利，做好华侨权益保护工作", false⟩
theorem rule_ce186ae79d0c_4 (xs : List Entry) :
    review check_ce186ae79d0c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce186ae79d0c_4 x :=
  witness _ _
example : tests check_ce186ae79d0c_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十条（节选）　任何组织和个人不得非法截留、扣缴或者以其他方式侵占华侨的土地流转收益。
普遍禁止
-/
def check_ce186ae79d0c_20 : Rule := ⟨.publicActors, "任何组织和个人", "非法截留、扣缴或者以其他方式侵占华侨的土地流转收益", true⟩
theorem rule_ce186ae79d0c_20 (xs : List Entry) :
    review check_ce186ae79d0c_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce186ae79d0c_20 x :=
  witness _ _
example : tests check_ce186ae79d0c_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十六条（节选）　各级人民政府及其有关部门应当为华侨人才及其家属在办理户籍、医疗、金融、教育、出入境等手续以及项目申报、资格审定、科研等方面提供便利。
各级职责
-/
def check_ce186ae79d0c_26 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "为华侨人才及其家属在办理户籍、医疗、金融、教育、出入境等手续以及项目申报、资格审定、科研等方面提供便利", false⟩
theorem rule_ce186ae79d0c_26 (xs : List Entry) :
    review check_ce186ae79d0c_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce186ae79d0c_26 x :=
  witness _ _
example : tests check_ce186ae79d0c_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十八条（节选）　任何单位和个人不得擅自设立收费项目、提高收费标准或者重复收费。
普遍禁止
-/
def check_ce186ae79d0c_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立收费项目、提高收费标准或者重复收费", true⟩
theorem rule_ce186ae79d0c_28 (xs : List Entry) :
    review check_ce186ae79d0c_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce186ae79d0c_28 x :=
  witness _ _
example : tests check_ce186ae79d0c_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十七条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_0c99e12c1a6d_37 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_0c99e12c1a6d_37 (xs : List Entry) :
    review check_0c99e12c1a6d_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c99e12c1a6d_37 x :=
  witness _ _
example : tests check_0c99e12c1a6d_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府部署和国家安全机关的要求做好本辖区内反间谍安全防范工作。
乡镇和街道职责
-/
def check_6023e6f6b01e_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府部署和国家安全机关的要求做好本辖区内反间谍安全防范工作", false⟩
theorem rule_6023e6f6b01e_5 (xs : List Entry) :
    review check_6023e6f6b01e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6023e6f6b01e_5 x :=
  witness _ _
example : tests check_6023e6f6b01e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第八条（节选）　县级以上人民政府应当建立健全数据共享工作贯通协调机制，推进财政、税务、审计、发展改革、国有资产、自然资源、统计等相关主管部门数据与人大预算联网监督系统联通。
县级以上职责
-/
def check_3becb9c2f46d_8 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全数据共享工作贯通协调机制，推进财政、税务、审计、发展改革、国有资产、自然资源、统计等相关主管部门数据与人大预算联网监督系统联通", false⟩
theorem rule_3becb9c2f46d_8 (xs : List Entry) :
    review check_3becb9c2f46d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3becb9c2f46d_8 x :=
  witness _ _
example : tests check_3becb9c2f46d_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第九条（节选）　县级以上人民政府应当强化预算绩效管理，建立健全政策制度体系，优化完善相关工作机制，提高财政资源配置效率和使用效益。
县级以上职责
-/
def check_3becb9c2f46d_9 : Rule := ⟨.countyUp, "县级以上人民政府", "强化预算绩效管理，建立健全政策制度体系，优化完善相关工作机制，提高财政资源配置效率和使用效益", false⟩
theorem rule_3becb9c2f46d_9 (xs : List Entry) :
    review check_3becb9c2f46d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3becb9c2f46d_9 x :=
  witness _ _
example : tests check_3becb9c2f46d_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十六条（节选）　县级以上人民政府财政主管部门应当每半年向本级人大财政经济委员会和常委会预算工作机构口头或书面报告政府债务管理情况，同时提供政府债务报表，反映政府债券发行、资金安排下达、政府债务还本付息以及政府债券项目建设和资金使用等情况。
县级以上职责
-/
def check_3becb9c2f46d_26 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "每半年向本级人大财政经济委员会和常委会预算工作机构口头或书面报告政府债务管理情况，同时提供政府债务报表，反映政府债券发行、资金安排下达、政府债务还本付息以及政府债券项目建设和资金使用等情况", false⟩
theorem rule_3becb9c2f46d_26 (xs : List Entry) :
    review check_3becb9c2f46d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3becb9c2f46d_26 x :=
  witness _ _
example : tests check_3becb9c2f46d_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第五条（节选）　各级人民政府应当将其列入国民经济和社会发展计划，纳入国民教育体系。
各级职责
-/
def check_40bead4a1e9c_5 : Rule := ⟨.localLevels, "各级人民政府", "将其列入国民经济和社会发展计划，纳入国民教育体系", false⟩
theorem rule_40bead4a1e9c_5 (xs : List Entry) :
    review check_40bead4a1e9c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40bead4a1e9c_5 x :=
  witness _ _
example : tests check_40bead4a1e9c_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第九条（节选）　任何单位和个人不得要求编纂人员在地方志中作虚假记述。
普遍禁止
-/
def check_2cb58eb95cb1_9 : Rule := ⟨.publicActors, "任何单位和个人", "要求编纂人员在地方志中作虚假记述", true⟩
theorem rule_2cb58eb95cb1_9 (xs : List Entry) :
    review check_2cb58eb95cb1_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cb58eb95cb1_9 x :=
  witness _ _
example : tests check_2cb58eb95cb1_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第三条（节选）　居民委员会、村民委员会应当组织本居住区居民、村民开展城乡容貌和环境卫生社区服务，协助街道办事处、乡（镇）人民政府做好城乡容貌和环境卫生治理工作。
村居委员会职责
-/
def check_062b51c15ee9_3 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织本居住区居民、村民开展城乡容貌和环境卫生社区服务，协助街道办事处、乡（镇）人民政府做好城乡容貌和环境卫生治理工作", false⟩
theorem rule_062b51c15ee9_3 (xs : List Entry) :
    review check_062b51c15ee9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_062b51c15ee9_3 x :=
  witness _ _
example : tests check_062b51c15ee9_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十三条（节选）　居民委员会、村民委员会应当建立健全人民调解组织，组织人民调解员、社区工作者、法律顾问、心理工作者等及时、就地排查和化解纠纷。
村居委员会职责
-/
def check_efdd6ec6e3bf_13 : Rule := ⟨.committees, "居民委员会、村民委员会", "建立健全人民调解组织，组织人民调解员、社区工作者、法律顾问、心理工作者等及时、就地排查和化解纠纷", false⟩
theorem rule_efdd6ec6e3bf_13 (xs : List Entry) :
    review check_efdd6ec6e3bf_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efdd6ec6e3bf_13 x :=
  witness _ _
example : tests check_efdd6ec6e3bf_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四条（节选）　县级以上人民政府其他部门应当按照各自职责做好大数据开发应用相关工作。
县级以上职责
-/
def check_9693e8ff41f2_4 : Rule := ⟨.countyUp, "县级以上人民政府其他部门", "按照各自职责做好大数据开发应用相关工作", false⟩
theorem rule_9693e8ff41f2_4 (xs : List Entry) :
    review check_9693e8ff41f2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9693e8ff41f2_4 x :=
  witness _ _
example : tests check_9693e8ff41f2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当根据法律法规规定和上级人民政府的要求，结合本辖区实际，组织开展大气污染防治的具体工作。
乡镇和街道职责
-/
def check_2d7c3fc23df0_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据法律法规规定和上级人民政府的要求，结合本辖区实际，组织开展大气污染防治的具体工作", false⟩
theorem rule_2d7c3fc23df0_6 (xs : List Entry) :
    review check_2d7c3fc23df0_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d7c3fc23df0_6 x :=
  witness _ _
example : tests check_2d7c3fc23df0_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十二条（节选）　县级以上人民政府应当组织农业农村、林业主管部门调整农林作物种植结构，增加高效、无毒、低残留农药施用作物种植面积，减少农药化肥使用量。
县级以上职责
-/
def check_2d7c3fc23df0_32 : Rule := ⟨.countyUp, "县级以上人民政府", "组织农业农村、林业主管部门调整农林作物种植结构，增加高效、无毒、低残留农药施用作物种植面积，减少农药化肥使用量", false⟩
theorem rule_2d7c3fc23df0_32 (xs : List Entry) :
    review check_2d7c3fc23df0_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d7c3fc23df0_32 x :=
  witness _ _
example : tests check_2d7c3fc23df0_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门应当会同生态环境主管部门加强槟榔加工污染监管，引导槟榔加工业规模发展，推广节能环保型槟榔烘烤技术。
县级以上职责
-/
def check_2d7c3fc23df0_33 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "会同生态环境主管部门加强槟榔加工污染监管，引导槟榔加工业规模发展，推广节能环保型槟榔烘烤技术", false⟩
theorem rule_2d7c3fc23df0_33 (xs : List Entry) :
    review check_2d7c3fc23df0_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d7c3fc23df0_33 x :=
  witness _ _
example : tests check_2d7c3fc23df0_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十六条（节选）　县级以上人民政府应当采取措施，逐步淘汰开启式干洗机，减少挥发性有机气体排放。
县级以上职责
-/
def check_2d7c3fc23df0_36 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，逐步淘汰开启式干洗机，减少挥发性有机气体排放", false⟩
theorem rule_2d7c3fc23df0_36 (xs : List Entry) :
    review check_2d7c3fc23df0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d7c3fc23df0_36 x :=
  witness _ _
example : tests check_2d7c3fc23df0_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持学校的建设，并与教育行政部门共同做好组织和督促适龄儿童、少年入学，维护校园秩序及周边安全等工作。
乡镇和街道职责
-/
def check_ad1ec645f7f7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持学校的建设，并与教育行政部门共同做好组织和督促适龄儿童、少年入学，维护校园秩序及周边安全等工作", false⟩
theorem rule_ad1ec645f7f7_4 (xs : List Entry) :
    review check_ad1ec645f7f7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad1ec645f7f7_4 x :=
  witness _ _
example : tests check_ad1ec645f7f7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十条（节选）　县级以上人民政府及教育、公安等有关部门应当加强对学校安全工作的监督检查，指导学校落实安全工作措施，依法维护学校周边治安和交通安全秩序，为学校提供安全保障。
县级以上职责
-/
def check_ad1ec645f7f7_20 : Rule := ⟨.countyUp, "县级以上人民政府及教育、公安等有关部门", "加强对学校安全工作的监督检查，指导学校落实安全工作措施，依法维护学校周边治安和交通安全秩序，为学校提供安全保障", false⟩
theorem rule_ad1ec645f7f7_20 (xs : List Entry) :
    review check_ad1ec645f7f7_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad1ec645f7f7_20 x :=
  witness _ _
example : tests check_ad1ec645f7f7_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四十三条（节选）　县级以上人民政府应当按照确定的义务教育经费项目和分担比例标准，及时足额拨付公用经费、教职工工资、校舍维修改造资金、义务教育免收费用项目补助等各项义务教育经费，保障学校正常运转。
县级以上职责
-/
def check_ad1ec645f7f7_43 : Rule := ⟨.countyUp, "县级以上人民政府", "按照确定的义务教育经费项目和分担比例标准，及时足额拨付公用经费、教职工工资、校舍维修改造资金、义务教育免收费用项目补助等各项义务教育经费，保障学校正常运转", false⟩
theorem rule_ad1ec645f7f7_43 (xs : List Entry) :
    review check_ad1ec645f7f7_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad1ec645f7f7_43 x :=
  witness _ _
example : tests check_ad1ec645f7f7_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第四条（节选）　村民委员会、居民委员会应当设立人民调解委员会。
村居委员会职责
-/
def check_78e0ec4873ab_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "设立人民调解委员会", false⟩
theorem rule_78e0ec4873ab_4 (xs : List Entry) :
    review check_78e0ec4873ab_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78e0ec4873ab_4 x :=
  witness _ _
example : tests check_78e0ec4873ab_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十条（节选）　县级以上人民政府应当鼓励和支持人民调解委员会设置专职人民调解员。
县级以上职责
-/
def check_78e0ec4873ab_10 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持人民调解委员会设置专职人民调解员", false⟩
theorem rule_78e0ec4873ab_10 (xs : List Entry) :
    review check_78e0ec4873ab_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78e0ec4873ab_10 x :=
  witness _ _
example : tests check_78e0ec4873ab_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十二条（节选）　各级人民政府教育督导机构应当将学校，幼儿园及其他教育机构推广使用普通话和推行使用规范汉字工作，作为教育督导的重要内容。
各级职责
-/
def check_93a2bf78f879_12 : Rule := ⟨.localLevels, "各级人民政府教育督导机构", "将学校，幼儿园及其他教育机构推广使用普通话和推行使用规范汉字工作，作为教育督导的重要内容", false⟩
theorem rule_93a2bf78f879_12 (xs : List Entry) :
    review check_93a2bf78f879_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93a2bf78f879_12 x :=
  witness _ _
example : tests check_93a2bf78f879_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_b30070b3e33a_2 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_b30070b3e33a_2 (xs : List Entry) :
    review check_b30070b3e33a_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b30070b3e33a_2 x :=
  witness _ _
example : tests check_b30070b3e33a_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十八条（节选）　县级以上人民政府监察部门应当加强对参与政府采购活动的行政机关及其工作人员的监察。
县级以上职责
-/
def check_fcd4a79e07d1_38 : Rule := ⟨.countyUp, "县级以上人民政府监察部门", "加强对参与政府采购活动的行政机关及其工作人员的监察", false⟩
theorem rule_fcd4a79e07d1_38 (xs : List Entry) :
    review check_fcd4a79e07d1_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fcd4a79e07d1_38 x :=
  witness _ _
example : tests check_fcd4a79e07d1_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三十七条（节选）　县级以上人民政府应当将农村基层政权和自治组织建设纳入国民经济和社会发展规划。
县级以上职责
-/
def check_c0a2890281fb_37 : Rule := ⟨.countyUp, "县级以上人民政府", "将农村基层政权和自治组织建设纳入国民经济和社会发展规划", false⟩
theorem rule_c0a2890281fb_37 (xs : List Entry) :
    review check_c0a2890281fb_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0a2890281fb_37 x :=
  witness _ _
example : tests check_c0a2890281fb_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第七条（节选）　县级以上人民政府应当采取措施鼓励和扶持社会力量建立残疾人康复机构。
县级以上职责
-/
def check_557cbf929148_7 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施鼓励和扶持社会力量建立残疾人康复机构", false⟩
theorem rule_557cbf929148_7 (xs : List Entry) :
    review check_557cbf929148_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_557cbf929148_7 x :=
  witness _ _
example : tests check_557cbf929148_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十五条（节选）　各级人民政府应当鼓励、扶持兴办残疾人福利企业、盲人按摩机构、工疗或者农疗机构、辅助性就业工场或者农场等集中安置残疾人就业的福利性单位，依照有关规定减免税费。
各级职责
-/
def check_557cbf929148_15 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、扶持兴办残疾人福利企业、盲人按摩机构、工疗或者农疗机构、辅助性就业工场或者农场等集中安置残疾人就业的福利性单位，依照有关规定减免税费", false⟩
theorem rule_557cbf929148_15 (xs : List Entry) :
    review check_557cbf929148_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_557cbf929148_15 x :=
  witness _ _
example : tests check_557cbf929148_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十一条（节选）　各级人民政府和文化、体育等有关部门应当有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所。
各级职责
-/
def check_557cbf929148_21 : Rule := ⟨.localLevels, "各级人民政府和文化、体育等有关部门", "有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所", false⟩
theorem rule_557cbf929148_21 (xs : List Entry) :
    review check_557cbf929148_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_557cbf929148_21 x :=
  witness _ _
example : tests check_557cbf929148_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第十五条（节选）　各级人民政府及其有关部门应当办好民族中学、寄宿制少数民族班、少数民族高中班和民族预科班。
各级职责
-/
def check_682abff5c0bc_15 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "办好民族中学、寄宿制少数民族班、少数民族高中班和民族预科班", false⟩
theorem rule_682abff5c0bc_15 (xs : List Entry) :
    review check_682abff5c0bc_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_682abff5c0bc_15 x :=
  witness _ _
example : tests check_682abff5c0bc_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第四条（节选）　任何单位和个人不得干涉、压制有关保护消费者合法权益的真实报道。
普遍禁止
-/
def check_f748abf5ed92_4 : Rule := ⟨.publicActors, "任何单位和个人", "干涉、压制有关保护消费者合法权益的真实报道", true⟩
theorem rule_f748abf5ed92_4 (xs : List Entry) :
    review check_f748abf5ed92_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f748abf5ed92_4 x :=
  witness _ _
example : tests check_f748abf5ed92_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第五条（节选）　县级以上人民政府应当从财政、金融方面加大对渔业科研和技术推广、渔港等基础设施建设、水产品质量安全监管、渔业安全生产管理、渔业资源增殖养护等的扶持。
县级以上职责
-/
def check_0e1f08581592_5 : Rule := ⟨.countyUp, "县级以上人民政府", "从财政、金融方面加大对渔业科研和技术推广、渔港等基础设施建设、水产品质量安全监管、渔业安全生产管理、渔业资源增殖养护等的扶持", false⟩
theorem rule_0e1f08581592_5 (xs : List Entry) :
    review check_0e1f08581592_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e1f08581592_5 x :=
  witness _ _
example : tests check_0e1f08581592_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第五条（节选）　各级人民政府应当在办学用地、师资、教育信息、校办产业的税收减免等方面给予支持。
各级职责
-/
def check_467d15cffff0_5 : Rule := ⟨.localLevels, "各级人民政府", "在办学用地、师资、教育信息、校办产业的税收减免等方面给予支持", false⟩
theorem rule_467d15cffff0_5 (xs : List Entry) :
    review check_467d15cffff0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_467d15cffff0_5 x :=
  witness _ _
example : tests check_467d15cffff0_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十九条（节选）　县级以上人民政府应当在农村科技开发、技术推广等经费中，安排一部分用于农村职业教育。
县级以上职责
-/
def check_467d15cffff0_29 : Rule := ⟨.countyUp, "县级以上人民政府", "在农村科技开发、技术推广等经费中，安排一部分用于农村职业教育", false⟩
theorem rule_467d15cffff0_29 (xs : List Entry) :
    review check_467d15cffff0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_467d15cffff0_29 x :=
  witness _ _
example : tests check_467d15cffff0_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十六条（节选）　县级以上人民政府应当加强对电动自行车生产、销售和使用的监督管理。
县级以上职责
-/
def check_e83476478a4d_16 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对电动自行车生产、销售和使用的监督管理", false⟩
theorem rule_e83476478a4d_16 (xs : List Entry) :
    review check_e83476478a4d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e83476478a4d_16 x :=
  witness _ _
example : tests check_e83476478a4d_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十五条（节选）　任何单位或者个人不得在道路临时停车泊位处设置障碍。
普遍禁止
-/
def check_e83476478a4d_25 : Rule := ⟨.publicActors, "任何单位或者个人", "在道路临时停车泊位处设置障碍", true⟩
theorem rule_e83476478a4d_25 (xs : List Entry) :
    review check_e83476478a4d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e83476478a4d_25 x :=
  witness _ _
example : tests check_e83476478a4d_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第二条（节选）　县级以上人民政府应当加强对本行政区域内野生动物保护工作的领导，健全保护体系和目标责任制，纳入生态环境保护目标指标体系。
县级以上职责
-/
def check_a98e0f40762a_2 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内野生动物保护工作的领导，健全保护体系和目标责任制，纳入生态环境保护目标指标体系", false⟩
theorem rule_a98e0f40762a_2 (xs : List Entry) :
    review check_a98e0f40762a_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a98e0f40762a_2 x :=
  witness _ _
example : tests check_a98e0f40762a_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三条（节选）　县级以上人民政府应当加强对审计工作的领导，支持审计机关依法履行职责。
县级以上职责
-/
def check_c1ad6430e66b_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对审计工作的领导，支持审计机关依法履行职责", false⟩
theorem rule_c1ad6430e66b_3 (xs : List Entry) :
    review check_c1ad6430e66b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1ad6430e66b_3 x :=
  witness _ _
example : tests check_c1ad6430e66b_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二十二条（节选）　县级以上人民政府旅游、商务等主管部门应当鼓励和支持科研机构、企业事业单位及公民开发加工具有少数民族文化特色的传统工艺品及其他旅游纪念品。
县级以上职责
-/
def check_a301548b3d4d_22 : Rule := ⟨.countyUp, "县级以上人民政府旅游、商务等主管部门", "鼓励和支持科研机构、企业事业单位及公民开发加工具有少数民族文化特色的传统工艺品及其他旅游纪念品", false⟩
theorem rule_a301548b3d4d_22 (xs : List Entry) :
    review check_a301548b3d4d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a301548b3d4d_22 x :=
  witness _ _
example : tests check_a301548b3d4d_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二十九条（节选）　县级以上人民政府文化、民族、人力资源社会保障等部门应当加强少数民族文化人才培养，建立少数民族文化人才库。
县级以上职责
-/
def check_a301548b3d4d_29 : Rule := ⟨.countyUp, "县级以上人民政府文化、民族、人力资源社会保障等部门", "加强少数民族文化人才培养，建立少数民族文化人才库", false⟩
theorem rule_a301548b3d4d_29 (xs : List Entry) :
    review check_a301548b3d4d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a301548b3d4d_29 x :=
  witness _ _
example : tests check_a301548b3d4d_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当鼓励和支持在本地区开展志愿服务活动。
乡镇和街道职责
-/
def check_6f1dcee04ca7_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "鼓励和支持在本地区开展志愿服务活动", false⟩
theorem rule_6f1dcee04ca7_6 (xs : List Entry) :
    review check_6f1dcee04ca7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f1dcee04ca7_6 x :=
  witness _ _
example : tests check_6f1dcee04ca7_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十六条（节选）　任何单位和个人不得强行指派志愿服务组织或强迫他人从事志愿服务。
普遍禁止
-/
def check_6f1dcee04ca7_16 : Rule := ⟨.publicActors, "任何单位和个人", "强行指派志愿服务组织或强迫他人从事志愿服务", true⟩
theorem rule_6f1dcee04ca7_16 (xs : List Entry) :
    review check_6f1dcee04ca7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f1dcee04ca7_16 x :=
  witness _ _
example : tests check_6f1dcee04ca7_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第六条（节选）　任何单位和个人不得违反规定设立政府非税收入项目。
普遍禁止
-/
def check_0c926f0b3f59_6 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定设立政府非税收入项目", true⟩
theorem rule_0c926f0b3f59_6 (xs : List Entry) :
    review check_0c926f0b3f59_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c926f0b3f59_6 x :=
  witness _ _
example : tests check_0c926f0b3f59_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十四条（节选）　各级人民政府财政部门应当按照管理权限做好政府非税收入票据的保管、发放、审验、核销、销毁、稽查等工作。
各级职责
-/
def check_0c926f0b3f59_24 : Rule := ⟨.localLevels, "各级人民政府财政部门", "按照管理权限做好政府非税收入票据的保管、发放、审验、核销、销毁、稽查等工作", false⟩
theorem rule_0c926f0b3f59_24 (xs : List Entry) :
    review check_0c926f0b3f59_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c926f0b3f59_24 x :=
  witness _ _
example : tests check_0c926f0b3f59_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府及有关部门的要求，负责本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_d75aef215379_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府及有关部门的要求，负责本辖区文明行为促进工作", false⟩
theorem rule_d75aef215379_6 (xs : List Entry) :
    review check_d75aef215379_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d75aef215379_6 x :=
  witness _ _
example : tests check_d75aef215379_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三条（节选）　县级以上人民政府其他有关部门应当按照各自职责，负责旅游景区的相关管理、监督和服务工作。
县级以上职责
-/
def check_1b2cdf90fd3b_3 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，负责旅游景区的相关管理、监督和服务工作", false⟩
theorem rule_1b2cdf90fd3b_3 (xs : List Entry) :
    review check_1b2cdf90fd3b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b2cdf90fd3b_3 x :=
  witness _ _
example : tests check_1b2cdf90fd3b_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十五条（节选）　县级以上人民政府旅游主管部门应当在旅游景区推广使用门禁系统和导游身份识别准入系统。
县级以上职责
-/
def check_1b2cdf90fd3b_35 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "在旅游景区推广使用门禁系统和导游身份识别准入系统", false⟩
theorem rule_1b2cdf90fd3b_35 (xs : List Entry) :
    review check_1b2cdf90fd3b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b2cdf90fd3b_35 x :=
  witness _ _
example : tests check_1b2cdf90fd3b_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十九条（节选）　县级以上人民政府旅游、工商行政管理、质量技术监督、食品药品监督管理、价格等主管部门应当及时在本省主要媒体和政府网站向社会公告旅游景区的监督检查情况。
县级以上职责
-/
def check_1b2cdf90fd3b_39 : Rule := ⟨.countyUp, "县级以上人民政府旅游、工商行政管理、质量技术监督、食品药品监督管理、价格等主管部门", "及时在本省主要媒体和政府网站向社会公告旅游景区的监督检查情况", false⟩
theorem rule_1b2cdf90fd3b_39 (xs : List Entry) :
    review check_1b2cdf90fd3b_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b2cdf90fd3b_39 x :=
  witness _ _
example : tests check_1b2cdf90fd3b_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第五条（节选）　县级以上人民政府应当每五年至少组织一次无障碍环境建设专项规划实施情况评估。
县级以上职责
-/
def check_a5a87b670d7f_5 : Rule := ⟨.countyUp, "县级以上人民政府", "每五年至少组织一次无障碍环境建设专项规划实施情况评估", false⟩
theorem rule_a5a87b670d7f_5 (xs : List Entry) :
    review check_a5a87b670d7f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5a87b670d7f_5 x :=
  witness _ _
example : tests check_a5a87b670d7f_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十三条（节选）　县级以上人民政府有关部门应当安排资金用于道路的无障碍改造。
县级以上职责
-/
def check_a5a87b670d7f_13 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "安排资金用于道路的无障碍改造", false⟩
theorem rule_a5a87b670d7f_13 (xs : List Entry) :
    review check_a5a87b670d7f_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5a87b670d7f_13 x :=
  witness _ _
example : tests check_a5a87b670d7f_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十五条（节选）　县级以上人民政府教育行政部门应当监督、指导学校、幼儿园建立健全和落实安全管理制度。
县级以上职责
-/
def check_211c1696d7b9_15 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "监督、指导学校、幼儿园建立健全和落实安全管理制度", false⟩
theorem rule_211c1696d7b9_15 (xs : List Entry) :
    review check_211c1696d7b9_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_211c1696d7b9_15 x :=
  witness _ _
example : tests check_211c1696d7b9_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第十七条（节选）　县级以上人民政府教育行政部门应当将性侵害、性骚扰未成年人防控工作效果纳入学校年度考核内容。
县级以上职责
-/
def check_211c1696d7b9_17 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "将性侵害、性骚扰未成年人防控工作效果纳入学校年度考核内容", false⟩
theorem rule_211c1696d7b9_17 (xs : List Entry) :
    review check_211c1696d7b9_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_211c1696d7b9_17 x :=
  witness _ _
example : tests check_211c1696d7b9_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十六条（节选）　各级人民政府应当按照国家和本省有关规定建立健全留守未成年人、困境未成年人关爱服务体系，指导居民委员会、村民委员会、学校和其他社会团体、群众组织建立未成年人信息档案和开展改善学校寄宿条件、纳入社会救助和社会福利政策保障范围等关爱帮扶工作。
各级职责
-/
def check_211c1696d7b9_26 : Rule := ⟨.localLevels, "各级人民政府", "按照国家和本省有关规定建立健全留守未成年人、困境未成年人关爱服务体系，指导居民委员会、村民委员会、学校和其他社会团体、群众组织建立未成年人信息档案和开展改善学校寄宿条件、纳入社会救助和社会福利政策保障范围等关爱帮扶工作", false⟩
theorem rule_211c1696d7b9_26 (xs : List Entry) :
    review check_211c1696d7b9_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_211c1696d7b9_26 x :=
  witness _ _
example : tests check_211c1696d7b9_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十六条（节选）　县级以上人民政府应当鼓励和支持律师事务所、基层法律事务所的律师和基层法律工作者积极参与预防未成年人犯罪工作。
县级以上职责
-/
def check_211c1696d7b9_36 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持律师事务所、基层法律事务所的律师和基层法律工作者积极参与预防未成年人犯罪工作", false⟩
theorem rule_211c1696d7b9_36 (xs : List Entry) :
    review check_211c1696d7b9_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_211c1696d7b9_36 x :=
  witness _ _
example : tests check_211c1696d7b9_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十七条（节选）　县级以上人民政府应当推动建设专门从事预防未成年人犯罪工作的社会工作人才队伍，鼓励和支持高等院校、企业事业单位以及从事法律服务、心理服务等活动的社会组织和个人，发挥自身优势，通过进驻学校、社区等方式参与预防未成年人犯罪工作。
县级以上职责
-/
def check_211c1696d7b9_37 : Rule := ⟨.countyUp, "县级以上人民政府", "推动建设专门从事预防未成年人犯罪工作的社会工作人才队伍，鼓励和支持高等院校、企业事业单位以及从事法律服务、心理服务等活动的社会组织和个人，发挥自身优势，通过进驻学校、社区等方式参与预防未成年人犯罪工作", false⟩
theorem rule_211c1696d7b9_37 (xs : List Entry) :
    review check_211c1696d7b9_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_211c1696d7b9_37 x :=
  witness _ _
example : tests check_211c1696d7b9_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第六条（节选）　县级以上人民政府应当加强机动车排气污染防治法律法规以及科学知识日常宣传教育，鼓励和支持新闻媒体开展相关公益宣传。
县级以上职责
-/
def check_020c32d3a2f5_6 : Rule := ⟨.countyUp, "县级以上人民政府", "加强机动车排气污染防治法律法规以及科学知识日常宣传教育，鼓励和支持新闻媒体开展相关公益宣传", false⟩
theorem rule_020c32d3a2f5_6 (xs : List Entry) :
    review check_020c32d3a2f5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_020c32d3a2f5_6 x :=
  witness _ _
example : tests check_020c32d3a2f5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十三条（节选）　任何单位和个人不得违反规定要求机动车所有人到其指定的机动车排放检验机构进行排放检验。
普遍禁止
-/
def check_020c32d3a2f5_13 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定要求机动车所有人到其指定的机动车排放检验机构进行排放检验", true⟩
theorem rule_020c32d3a2f5_13 (xs : List Entry) :
    review check_020c32d3a2f5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_020c32d3a2f5_13 x :=
  witness _ _
example : tests check_020c32d3a2f5_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_95be9d924bec_2 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_95be9d924bec_2 (xs : List Entry) :
    review check_95be9d924bec_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95be9d924bec_2 x :=
  witness _ _
example : tests check_95be9d924bec_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十条（节选）　任何单位和个人不得擅自移动或者破坏保护设施和保护标志。
普遍禁止
-/
def check_b74b4ce88ee8_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏保护设施和保护标志", true⟩
theorem rule_b74b4ce88ee8_10 (xs : List Entry) :
    review check_b74b4ce88ee8_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b74b4ce88ee8_10 x :=
  witness _ _
example : tests check_b74b4ce88ee8_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十二条（节选）　任何单位和个人不得接受无林木种子生产经营许可证的单位和个人委托，为其生产或者代销种子。
普遍禁止
-/
def check_b74b4ce88ee8_22 : Rule := ⟨.publicActors, "任何单位和个人", "接受无林木种子生产经营许可证的单位和个人委托，为其生产或者代销种子", true⟩
theorem rule_b74b4ce88ee8_22 (xs : List Entry) :
    review check_b74b4ce88ee8_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b74b4ce88ee8_22 x :=
  witness _ _
example : tests check_b74b4ce88ee8_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第三条（节选）　各级人民政府应当加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入政府预算，确保档案事业发展与国民经济和社会发展水平相适应。
各级职责
-/
def check_68bc4ca3ed03_3 : Rule := ⟨.localLevels, "各级人民政府", "加强档案工作，把档案事业纳入国民经济和社会发展规划，将档案事业发展经费列入政府预算，确保档案事业发展与国民经济和社会发展水平相适应", false⟩
theorem rule_68bc4ca3ed03_3 (xs : List Entry) :
    review check_68bc4ca3ed03_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68bc4ca3ed03_3 x :=
  witness _ _
example : tests check_68bc4ca3ed03_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第十六条（节选）　各级人民政府、省农垦总局以及尖峰岭、霸王岭、吊罗山、黎母山林业管理机构应当组织开展森林防火应急演练，建立应急值守、应急响应和应急处置机制。
各级职责
-/
def check_e9152350f818_16 : Rule := ⟨.localLevels, "各级人民政府、省农垦总局以及尖峰岭、霸王岭、吊罗山、黎母山林业管理机构", "组织开展森林防火应急演练，建立应急值守、应急响应和应急处置机制", false⟩
theorem rule_e9152350f818_16 (xs : List Entry) :
    review check_e9152350f818_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9152350f818_16 x :=
  witness _ _
example : tests check_e9152350f818_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十条（节选）　县级以上人民政府以及林业主管部门应当加强对森林火灾专业扑救队伍、半专业扑救队伍和群众扑救队伍的培训和演练。
县级以上职责
-/
def check_e9152350f818_40 : Rule := ⟨.countyUp, "县级以上人民政府以及林业主管部门", "加强对森林火灾专业扑救队伍、半专业扑救队伍和群众扑救队伍的培训和演练", false⟩
theorem rule_e9152350f818_40 (xs : List Entry) :
    review check_e9152350f818_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9152350f818_40 x :=
  witness _ _
example : tests check_e9152350f818_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十三条（节选）　村（居）民委员会应当按照制定的应急方案，协助做好森林火灾应急处置工作。
村居委员会职责
-/
def check_e9152350f818_43 : Rule := ⟨.committees, "村（居）民委员会", "按照制定的应急方案，协助做好森林火灾应急处置工作", false⟩
theorem rule_e9152350f818_43 (xs : List Entry) :
    review check_e9152350f818_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9152350f818_43 x :=
  witness _ _
example : tests check_e9152350f818_43 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十一条（节选）　县级以上人民政府林业主管部门应当及时对森林火灾的有关情况建立档案。
县级以上职责
-/
def check_e9152350f818_51 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "及时对森林火灾的有关情况建立档案", false⟩
theorem rule_e9152350f818_51 (xs : List Entry) :
    review check_e9152350f818_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9152350f818_51 x :=
  witness _ _
example : tests check_e9152350f818_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配备气象灾害防御协理员。
乡镇和街道职责
-/
def check_8dff7c4621df_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配备气象灾害防御协理员", false⟩
theorem rule_8dff7c4621df_6 (xs : List Entry) :
    review check_8dff7c4621df_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8dff7c4621df_6 x :=
  witness _ _
example : tests check_8dff7c4621df_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害级别或者作出解除气象灾害应急措施的决定。
县级以上职责
-/
def check_8dff7c4621df_47 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，按照有关规定适时调整气象灾害级别或者作出解除气象灾害应急措施的决定", false⟩
theorem rule_8dff7c4621df_47 (xs : List Entry) :
    review check_8dff7c4621df_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8dff7c4621df_47 x :=
  witness _ _
example : tests check_8dff7c4621df_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十二条（节选）　县级以上人民政府应当通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网，提高城镇污水的收集率和处理率。
县级以上职责
-/
def check_92329498e39f_22 : Rule := ⟨.countyUp, "县级以上人民政府", "通过财政预算和其他渠道筹集资金，统筹安排建设城镇污水集中处理设施及配套管网，提高城镇污水的收集率和处理率", false⟩
theorem rule_92329498e39f_22 (xs : List Entry) :
    review check_92329498e39f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92329498e39f_22 x :=
  witness _ _
example : tests check_92329498e39f_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十五条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区及准保护区地理界标、宣传牌、警示标志。
普遍禁止
-/
def check_92329498e39f_35 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区及准保护区地理界标、宣传牌、警示标志", true⟩
theorem rule_92329498e39f_35 (xs : List Entry) :
    review check_92329498e39f_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92329498e39f_35 x :=
  witness _ _
example : tests check_92329498e39f_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当协助县级以上人民政府有关部门做好河道采砂的管理工作。
乡镇和街道职责
-/
def check_b021d08ccdaf_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协助县级以上人民政府有关部门做好河道采砂的管理工作", false⟩
theorem rule_b021d08ccdaf_4 (xs : List Entry) :
    review check_b021d08ccdaf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b021d08ccdaf_4 x :=
  witness _ _
example : tests check_b021d08ccdaf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第九条（节选）　县级以上人民政府水行政主管部门应当按照河道采砂分级管理权限实施许可，发放河道采砂许可证，自然资源主管部门不再核发采矿许可证。
县级以上职责
-/
def check_b021d08ccdaf_9 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照河道采砂分级管理权限实施许可，发放河道采砂许可证，自然资源主管部门不再核发采矿许可证", false⟩
theorem rule_b021d08ccdaf_9 (xs : List Entry) :
    review check_b021d08ccdaf_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b021d08ccdaf_9 x :=
  witness _ _
example : tests check_b021d08ccdaf_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第三条（节选）　任何单位和个人不得破坏或者移动沿海防护林带保护标志。
普遍禁止
-/
def check_8e65e8c1b75f_3 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者移动沿海防护林带保护标志", true⟩
theorem rule_8e65e8c1b75f_3 (xs : List Entry) :
    review check_8e65e8c1b75f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e65e8c1b75f_3 x :=
  witness _ _
example : tests check_8e65e8c1b75f_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十三条（节选）　任何单位和个人不得非法改变沿海防护林林地用途。
普遍禁止
-/
def check_8e65e8c1b75f_13 : Rule := ⟨.publicActors, "任何单位和个人", "非法改变沿海防护林林地用途", true⟩
theorem rule_8e65e8c1b75f_13 (xs : List Entry) :
    review check_8e65e8c1b75f_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e65e8c1b75f_13 x :=
  witness _ _
example : tests check_8e65e8c1b75f_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当组织、指导村（居）民委员会采取各种形式开展经常性的法制宣传教育。
乡镇和街道职责
-/
def check_5f1c1849c1ef_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、指导村（居）民委员会采取各种形式开展经常性的法制宣传教育", false⟩
theorem rule_5f1c1849c1ef_17 (xs : List Entry) :
    review check_5f1c1849c1ef_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f1c1849c1ef_17 x :=
  witness _ _
example : tests check_5f1c1849c1ef_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协同做好法律援助工作。
乡镇和街道职责
-/
def check_0b01b1ab2899_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协同做好法律援助工作", false⟩
theorem rule_0b01b1ab2899_3 (xs : List Entry) :
    review check_0b01b1ab2899_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b01b1ab2899_3 x :=
  witness _ _
example : tests check_0b01b1ab2899_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第五条（节选）　各级人民政府和测绘地理信息、新闻出版、民政、工信等部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识，促进公民自觉维护国家安全、主权和利益。
各级职责
-/
def check_259d9aa9d1dc_5 : Rule := ⟨.localLevels, "各级人民政府和测绘地理信息、新闻出版、民政、工信等部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识，促进公民自觉维护国家安全、主权和利益", false⟩
theorem rule_259d9aa9d1dc_5 (xs : List Entry) :
    review check_259d9aa9d1dc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_259d9aa9d1dc_5 x :=
  witness _ _
example : tests check_259d9aa9d1dc_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十一条（节选）　县级以上人民政府、省级业务主管部门应当加强对本地区、本领域检查计划的统筹。
县级以上职责
-/
def check_ea681ae97780_11 : Rule := ⟨.countyUp, "县级以上人民政府、省级业务主管部门", "加强对本地区、本领域检查计划的统筹", false⟩
theorem rule_ea681ae97780_11 (xs : List Entry) :
    review check_ea681ae97780_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea681ae97780_11 x :=
  witness _ _
example : tests check_ea681ae97780_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第七条（节选）　县级以上人民政府林业主管部门应当会同有关部门，依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报同级人民政府批准后实施。
县级以上职责
-/
def check_5ff4e28f3b90_7 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "会同有关部门，依据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报同级人民政府批准后实施", false⟩
theorem rule_5ff4e28f3b90_7 (xs : List Entry) :
    review check_5ff4e28f3b90_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ff4e28f3b90_7 x :=
  witness _ _
example : tests check_5ff4e28f3b90_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十六条（节选）　县级以上人民政府旅游文化主管部门应当会同林业主管部门根据湿地承载能力和对资源的监测评估结果，合理确定游客最大承载量并予以公布。
县级以上职责
-/
def check_5ff4e28f3b90_16 : Rule := ⟨.countyUp, "县级以上人民政府旅游文化主管部门", "会同林业主管部门根据湿地承载能力和对资源的监测评估结果，合理确定游客最大承载量并予以公布", false⟩
theorem rule_5ff4e28f3b90_16 (xs : List Entry) :
    review check_5ff4e28f3b90_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ff4e28f3b90_16 x :=
  witness _ _
example : tests check_5ff4e28f3b90_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当在职责范围内做好燃气管理工作，加强燃气相关法律、法规以及安全知识宣传。
乡镇和街道职责
-/
def check_1f668803a248_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内做好燃气管理工作，加强燃气相关法律、法规以及安全知识宣传", false⟩
theorem rule_1f668803a248_3 (xs : List Entry) :
    review check_1f668803a248_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f668803a248_3 x :=
  witness _ _
example : tests check_1f668803a248_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第十二条（节选）　县级以上人民政府应当建立健全燃气应急储备制度，组织编制燃气应急预案，落实气源，采取综合措施提高燃气应急保障能力。
县级以上职责
-/
def check_1f668803a248_12 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全燃气应急储备制度，组织编制燃气应急预案，落实气源，采取综合措施提高燃气应急保障能力", false⟩
theorem rule_1f668803a248_12 (xs : List Entry) :
    review check_1f668803a248_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f668803a248_12 x :=
  witness _ _
example : tests check_1f668803a248_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第十七条（节选）　县级以上人民政府应当组织燃气管理部门会同交通运输、公安、市场监督管理等部门制定瓶装燃气配送服务制度，明确配送服务的安全要求，加强对瓶装燃气配送服务的监督管理。
县级以上职责
-/
def check_1f668803a248_17 : Rule := ⟨.countyUp, "县级以上人民政府", "组织燃气管理部门会同交通运输、公安、市场监督管理等部门制定瓶装燃气配送服务制度，明确配送服务的安全要求，加强对瓶装燃气配送服务的监督管理", false⟩
theorem rule_1f668803a248_17 (xs : List Entry) :
    review check_1f668803a248_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f668803a248_17 x :=
  witness _ _
example : tests check_1f668803a248_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十一条（节选）　任何单位和个人都应当参加灭除病媒生物活动等爱国卫生专项治理活动。
普遍义务
-/
def check_1e8dbf9f5a46_11 : Rule := ⟨.publicActors, "任何单位和个人都", "参加灭除病媒生物活动等爱国卫生专项治理活动", false⟩
theorem rule_1e8dbf9f5a46_11 (xs : List Entry) :
    review check_1e8dbf9f5a46_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e8dbf9f5a46_11 x :=
  witness _ _
example : tests check_1e8dbf9f5a46_11 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十三条（节选）　村（居）民委员会应当组织发动社区居民，开展经常性的环境卫生大扫除活动，清理农贸市场、背街小巷、城中村、城乡结合部、窗口单位、居民区等重点区域的卫生死角。
村居委员会职责
-/
def check_1e8dbf9f5a46_13 : Rule := ⟨.committees, "村（居）民委员会", "组织发动社区居民，开展经常性的环境卫生大扫除活动，清理农贸市场、背街小巷、城中村、城乡结合部、窗口单位、居民区等重点区域的卫生死角", false⟩
theorem rule_1e8dbf9f5a46_13 (xs : List Entry) :
    review check_1e8dbf9f5a46_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e8dbf9f5a46_13 x :=
  witness _ _
example : tests check_1e8dbf9f5a46_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十六条（节选）　各级人民政府应当建立农村无害化卫生户厕粪液、粪渣等集中收集、清运的管护机制，推广粪肥资源化利用，促进农村生态环境的改善，提高农村环境卫生质量。
各级职责
-/
def check_1e8dbf9f5a46_16 : Rule := ⟨.localLevels, "各级人民政府", "建立农村无害化卫生户厕粪液、粪渣等集中收集、清运的管护机制，推广粪肥资源化利用，促进农村生态环境的改善，提高农村环境卫生质量", false⟩
theorem rule_1e8dbf9f5a46_16 (xs : List Entry) :
    review check_1e8dbf9f5a46_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e8dbf9f5a46_16 x :=
  witness _ _
example : tests check_1e8dbf9f5a46_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十四条（节选）　任何单位和个人不得占用、填毁珊瑚礁。
普遍禁止
-/
def check_d6b24cae87af_14 : Rule := ⟨.publicActors, "任何单位和个人", "占用、填毁珊瑚礁", true⟩
theorem rule_d6b24cae87af_14 (xs : List Entry) :
    review check_d6b24cae87af_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6b24cae87af_14 x :=
  witness _ _
example : tests check_d6b24cae87af_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当依法做好生态保护红线保护与管理相关工作。
乡镇和街道职责
-/
def check_5b94af03ea2b_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好生态保护红线保护与管理相关工作", false⟩
theorem rule_5b94af03ea2b_7 (xs : List Entry) :
    review check_5b94af03ea2b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b94af03ea2b_7 x :=
  witness _ _
example : tests check_5b94af03ea2b_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十五条（节选）　县级以上人民政府应当对所辖区域间的流域生态保护补偿活动加强指导和协调。
县级以上职责
-/
def check_edc8d98f497f_15 : Rule := ⟨.countyUp, "县级以上人民政府", "对所辖区域间的流域生态保护补偿活动加强指导和协调", false⟩
theorem rule_edc8d98f497f_15 (xs : List Entry) :
    review check_edc8d98f497f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_edc8d98f497f_15 x :=
  witness _ _
example : tests check_edc8d98f497f_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第七条（节选）　任何单位和个人不得阻碍和破坏依法进行的电信设施建设。
普遍禁止
-/
def check_9cae984094d0_7 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍和破坏依法进行的电信设施建设", true⟩
theorem rule_9cae984094d0_7 (xs : List Entry) :
    review check_9cae984094d0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9cae984094d0_7 x :=
  witness _ _
example : tests check_9cae984094d0_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第七条（节选）　县级以上人民政府应当将电力相关规划中的重点建设项目，纳入国土空间总体规划和详细规划，按照规划需求配置、预留相应的电力设施用地、架空电力线路走廊和地下电缆通道、水底电缆通道（含海底电缆）、综合管廊等空间资源，并做好定点定线等落实工作。
县级以上职责
-/
def check_b939f600d908_7 : Rule := ⟨.countyUp, "县级以上人民政府", "将电力相关规划中的重点建设项目，纳入国土空间总体规划和详细规划，按照规划需求配置、预留相应的电力设施用地、架空电力线路走廊和地下电缆通道、水底电缆通道（含海底电缆）、综合管廊等空间资源，并做好定点定线等落实工作", false⟩
theorem rule_b939f600d908_7 (xs : List Entry) :
    review check_b939f600d908_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b939f600d908_7 x :=
  witness _ _
example : tests check_b939f600d908_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十三条（节选）　任何单位和个人不得破坏电力设施安全警示标志。
普遍禁止
-/
def check_b939f600d908_13 : Rule := ⟨.publicActors, "任何单位和个人", "破坏电力设施安全警示标志", true⟩
theorem rule_b939f600d908_13 (xs : List Entry) :
    review check_b939f600d908_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b939f600d908_13 x :=
  witness _ _
example : tests check_b939f600d908_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十二条（节选）　县级以上人民政府发展改革、卫生健康、公安等有关部门应当开放有关信息平台和业务数据，将公民信用信息系统、健康信息系统、人口基础信息库以及有关用卡业务系统等，依托省电子政务外网信息共享交换平台与全省统一的社会保障卡一卡通服务管理系统、社会保障卡持卡人员基础信息库实现对接。
县级以上职责
-/
def check_9df6b84a995e_12 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、卫生健康、公安等有关部门", "开放有关信息平台和业务数据，将公民信用信息系统、健康信息系统、人口基础信息库以及有关用卡业务系统等，依托省电子政务外网信息共享交换平台与全省统一的社会保障卡一卡通服务管理系统、社会保障卡持卡人员基础信息库实现对接", false⟩
theorem rule_9df6b84a995e_12 (xs : List Entry) :
    review check_9df6b84a995e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df6b84a995e_12 x :=
  witness _ _
example : tests check_9df6b84a995e_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二条（节选）　各级人民政府必须动员和组织全社会的力量，运用政治、法律、行政、经济、文化、教育的手段，进行综合治理。
各级职责
-/
def check_87004d71769d_2 : Rule := ⟨.localLevels, "各级人民政府", "动员和组织全社会的力量，运用政治、法律、行政、经济、文化、教育的手段，进行综合治理", false⟩
theorem rule_87004d71769d_2 (xs : List Entry) :
    review check_87004d71769d_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87004d71769d_2 x :=
  witness _ _
example : tests check_87004d71769d_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第六条（节选）　各级人民政府应当将社会治安综合治理纳入社会主义物质文明和精神文明建设的总体规划，切实加强领导，并将社会治安综合治理工作所需经费，列入财政预算，专项下达。
各级职责
-/
def check_87004d71769d_6 : Rule := ⟨.localLevels, "各级人民政府", "将社会治安综合治理纳入社会主义物质文明和精神文明建设的总体规划，切实加强领导，并将社会治安综合治理工作所需经费，列入财政预算，专项下达", false⟩
theorem rule_87004d71769d_6 (xs : List Entry) :
    review check_87004d71769d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87004d71769d_6 x :=
  witness _ _
example : tests check_87004d71769d_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第九条（节选）　任何单位和个人不得破坏或者擅自移动红树林湿地界碑、保护标志。
普遍禁止
-/
def check_81c924884f23_9 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自移动红树林湿地界碑、保护标志", true⟩
theorem rule_81c924884f23_9 (xs : List Entry) :
    review check_81c924884f23_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c924884f23_9 x :=
  witness _ _
example : tests check_81c924884f23_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第二条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据国家有关规定，建立防范和惩治统计造假、弄虚作假机制，落实本地方、本部门、本单位防范和惩治统计造假、弄虚作假责任。
县级以上职责
-/
def check_e80af3bbafce_2 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "根据国家有关规定，建立防范和惩治统计造假、弄虚作假机制，落实本地方、本部门、本单位防范和惩治统计造假、弄虚作假责任", false⟩
theorem rule_e80af3bbafce_2 (xs : List Entry) :
    review check_e80af3bbafce_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e80af3bbafce_2 x :=
  witness _ _
example : tests check_e80af3bbafce_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第四条（节选）　县级以上人民政府统计机构应当制定统计信息安全应急处置预案，妥善备份保管统计资料。
县级以上职责
-/
def check_e80af3bbafce_4 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "制定统计信息安全应急处置预案，妥善备份保管统计资料", false⟩
theorem rule_e80af3bbafce_4 (xs : List Entry) :
    review check_e80af3bbafce_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e80af3bbafce_4 x :=
  witness _ _
example : tests check_e80af3bbafce_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当设置统计工作岗位，配备专职或者兼职统计人员，依法管理、开展统计工作，实施统计调查。
乡镇和街道职责
-/
def check_e80af3bbafce_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设置统计工作岗位，配备专职或者兼职统计人员，依法管理、开展统计工作，实施统计调查", false⟩
theorem rule_e80af3bbafce_5 (xs : List Entry) :
    review check_e80af3bbafce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e80af3bbafce_5 x :=
  witness _ _
example : tests check_e80af3bbafce_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十五条（节选）　县级以上人民政府统计机构应当加强对考核评价统计数据质量的审核与评估。
县级以上职责
-/
def check_e80af3bbafce_15 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "加强对考核评价统计数据质量的审核与评估", false⟩
theorem rule_e80af3bbafce_15 (xs : List Entry) :
    review check_e80af3bbafce_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e80af3bbafce_15 x :=
  witness _ _
example : tests check_e80af3bbafce_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十七条（节选）　县级以上人民政府工业和信息化、市场监督管理、住房和城乡建设等部门应当按照各自职责，建立健全绿色建材生产、认证和推广应用等工作机制，全面推广绿色建材。
县级以上职责
-/
def check_6f95e019e52d_27 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、市场监督管理、住房和城乡建设等部门", "按照各自职责，建立健全绿色建材生产、认证和推广应用等工作机制，全面推广绿色建材", false⟩
theorem rule_6f95e019e52d_27 (xs : List Entry) :
    review check_6f95e019e52d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f95e019e52d_27 x :=
  witness _ _
example : tests check_6f95e019e52d_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当在村（居）民主要活动场所或者显著位置公布网格名称、区域范围、监督电话和网格员的姓名、联系方式、工作职责等信息，并及时更新。
乡镇和街道职责
-/
def check_60bfad2c2212_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在村（居）民主要活动场所或者显著位置公布网格名称、区域范围、监督电话和网格员的姓名、联系方式、工作职责等信息，并及时更新", false⟩
theorem rule_60bfad2c2212_8 (xs : List Entry) :
    review check_60bfad2c2212_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60bfad2c2212_8 x :=
  witness _ _
example : tests check_60bfad2c2212_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第四十三条（节选）　县级以上人民政府有关自然保护区主管部门应当对其主管的自然保护区的管理加强监督检查。
县级以上职责
-/
def check_91fccf5c65b4_43 : Rule := ⟨.countyUp, "县级以上人民政府有关自然保护区主管部门", "对其主管的自然保护区的管理加强监督检查", false⟩
theorem rule_91fccf5c65b4_43 (xs : List Entry) :
    review check_91fccf5c65b4_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91fccf5c65b4_43 x :=
  witness _ _
example : tests check_91fccf5c65b4_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十一条（节选）　县级以上人民政府应当加强对利用船舶非法转移和倾倒固体废物行为的联防联控。
县级以上职责
-/
def check_3ea86ae5dc84_21 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对利用船舶非法转移和倾倒固体废物行为的联防联控", false⟩
theorem rule_3ea86ae5dc84_21 (xs : List Entry) :
    review check_3ea86ae5dc84_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ea86ae5dc84_21 x :=
  witness _ _
example : tests check_3ea86ae5dc84_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十条（节选）　县级以上人民政府工业和信息化、住房与城乡建设、交通运输等有关部门应当根据全省节能专项规划、年度计划，按照各自职责制定和组织实施工业、民用建筑、交通运输等领域的节能规划和年度计划，并报同级人民政府节能主管部门备案。
县级以上职责
-/
def check_2eb23fab9946_10 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、住房与城乡建设、交通运输等有关部门", "根据全省节能专项规划、年度计划，按照各自职责制定和组织实施工业、民用建筑、交通运输等领域的节能规划和年度计划，并报同级人民政府节能主管部门备案", false⟩
theorem rule_2eb23fab9946_10 (xs : List Entry) :
    review check_2eb23fab9946_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2eb23fab9946_10 x :=
  witness _ _
example : tests check_2eb23fab9946_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十八条（节选）　县级以上人民政府及其农业、渔业和科技等有关部门应当加强对农业和农村节能工作的资金投入，支持资源节约型生态农业发展，在农业生产、农产品加工储运等方面推广节能技术和节能产品，鼓励更新和淘汰高耗能的农业机械、农产品加工设备和渔船装备。
县级以上职责
-/
def check_2eb23fab9946_18 : Rule := ⟨.countyUp, "县级以上人民政府及其农业、渔业和科技等有关部门", "加强对农业和农村节能工作的资金投入，支持资源节约型生态农业发展，在农业生产、农产品加工储运等方面推广节能技术和节能产品，鼓励更新和淘汰高耗能的农业机械、农产品加工设备和渔船装备", false⟩
theorem rule_2eb23fab9946_18 (xs : List Entry) :
    review check_2eb23fab9946_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2eb23fab9946_18 x :=
  witness _ _
example : tests check_2eb23fab9946_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第四十五条（节选）　任何单位和个人不得冒用他人监制证号生产或者销售不符合国家标准或者行业标准的邮政用品用具。
普遍禁止
-/
def check_54f7ec134c97_45 : Rule := ⟨.publicActors, "任何单位和个人", "冒用他人监制证号生产或者销售不符合国家标准或者行业标准的邮政用品用具", true⟩
theorem rule_54f7ec134c97_45 (xs : List Entry) :
    review check_54f7ec134c97_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54f7ec134c97_45 x :=
  witness _ _
example : tests check_54f7ec134c97_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在县级以上人民政府地震工作主管部门及其他相关部门的指导下，做好防震减灾工作。
乡镇和街道职责
-/
def check_eb04e487786f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县级以上人民政府地震工作主管部门及其他相关部门的指导下，做好防震减灾工作", false⟩
theorem rule_eb04e487786f_4 (xs : List Entry) :
    review check_eb04e487786f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb04e487786f_4 x :=
  witness _ _
example : tests check_eb04e487786f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第九条（节选）　县级以上人民政府地震工作主管部门应当鼓励、支持各种形式的群测群防活动，完善地震宏观异常报送、调查核实机制，并给予指导。
县级以上职责
-/
def check_eb04e487786f_9 : Rule := ⟨.countyUp, "县级以上人民政府地震工作主管部门", "鼓励、支持各种形式的群测群防活动，完善地震宏观异常报送、调查核实机制，并给予指导", false⟩
theorem rule_eb04e487786f_9 (xs : List Entry) :
    review check_eb04e487786f_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb04e487786f_9 x :=
  witness _ _
example : tests check_eb04e487786f_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第五条（节选）　县级以上人民政府旅游和文化主管部门应当加强对少数民族文化、东坡文化、海瑞廉洁文化等体现中华民族优秀传统，具有历史、文学、艺术、科学价值的非物质文化遗产进行调查，并提出列入本级代表性项目名录的建议。
县级以上职责
-/
def check_bd265aa28a01_5 : Rule := ⟨.countyUp, "县级以上人民政府旅游和文化主管部门", "加强对少数民族文化、东坡文化、海瑞廉洁文化等体现中华民族优秀传统，具有历史、文学、艺术、科学价值的非物质文化遗产进行调查，并提出列入本级代表性项目名录的建议", false⟩
theorem rule_bd265aa28a01_5 (xs : List Entry) :
    review check_bd265aa28a01_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd265aa28a01_5 x :=
  witness _ _
example : tests check_bd265aa28a01_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第十条（节选）　县级以上人民政府相关主管部门应当统筹本地的国有剧场资源，通过免费或者低收费等方式，支持传统音乐、舞蹈、戏剧等代表性项目展示展演。
县级以上职责
-/
def check_bd265aa28a01_10 : Rule := ⟨.countyUp, "县级以上人民政府相关主管部门", "统筹本地的国有剧场资源，通过免费或者低收费等方式，支持传统音乐、舞蹈、戏剧等代表性项目展示展演", false⟩
theorem rule_bd265aa28a01_10 (xs : List Entry) :
    review check_bd265aa28a01_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd265aa28a01_10 x :=
  witness _ _
example : tests check_bd265aa28a01_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第十一条（节选）　县级以上人民政府应当采取定向资助、贷款贴息等政策措施予以支持。
县级以上职责
-/
def check_bd265aa28a01_11 : Rule := ⟨.countyUp, "县级以上人民政府", "采取定向资助、贷款贴息等政策措施予以支持", false⟩
theorem rule_bd265aa28a01_11 (xs : List Entry) :
    review check_bd265aa28a01_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd265aa28a01_11 x :=
  witness _ _
example : tests check_bd265aa28a01_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当依法做好饮用水水源保护相关工作。
乡镇和街道职责
-/
def check_b5843ebd5bd0_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好饮用水水源保护相关工作", false⟩
theorem rule_b5843ebd5bd0_7 (xs : List Entry) :
    review check_b5843ebd5bd0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5843ebd5bd0_7 x :=
  witness _ _
example : tests check_b5843ebd5bd0_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十一条（节选）　县级以上人民政府及其相关主管部门应当对在饮用水水源保护工作中做出显著成绩的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_b5843ebd5bd0_11 : Rule := ⟨.countyUp, "县级以上人民政府及其相关主管部门", "对在饮用水水源保护工作中做出显著成绩的单位和个人给予表彰和奖励", false⟩
theorem rule_b5843ebd5bd0_11 (xs : List Entry) :
    review check_b5843ebd5bd0_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5843ebd5bd0_11 x :=
  witness _ _
example : tests check_b5843ebd5bd0_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第二十九条（节选）　县级以上人民政府环境保护、水务、卫生主管部门应当建立饮用水监测档案，实行水质、水量信息共享，并由环境保护主管部门在县级以上人民政府网站和其他媒体上及时向社会公布水质信息。
县级以上职责
-/
def check_b5843ebd5bd0_29 : Rule := ⟨.countyUp, "县级以上人民政府环境保护、水务、卫生主管部门", "建立饮用水监测档案，实行水质、水量信息共享，并由环境保护主管部门在县级以上人民政府网站和其他媒体上及时向社会公布水质信息", false⟩
theorem rule_b5843ebd5bd0_29 (xs : List Entry) :
    review check_b5843ebd5bd0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5843ebd5bd0_29 x :=
  witness _ _
example : tests check_b5843ebd5bd0_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
