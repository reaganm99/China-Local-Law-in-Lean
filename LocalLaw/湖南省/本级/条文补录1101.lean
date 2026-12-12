import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第七条（节选）　省人民政府农业农村、林业主管部门应当加强种质资源保护和管理，建立种质资源库、种质资源保护区、种质资源保护地，设立保护标志，制定保护措施并予以公告。
并列四项任务
-/
def check_9e61bd5e16bb_7 : Rule := ⟨"省人民政府农业农村、林业主管部门", "加强种质资源保护和管理", "建立种质资源库、种质资源保护区、种质资源保护地", ["设立保护标志", "制定保护措施并予以公告"]⟩
theorem rule_9e61bd5e16bb_7 (x : Record) :
    review check_9e61bd5e16bb_7 x = .missing ↔ gap check_9e61bd5e16bb_7 x :=
  missing_iff check_9e61bd5e16bb_7 x
example : tests check_9e61bd5e16bb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十三条（节选）　省人民政府农业农村、林业主管部门应当建立已审定、登记、引种备案的农作物品种和林木品种用种安全监督管理评价体系，组织开展用种安全监督管理评价工作，公布评价结果。
并列三项任务
-/
def check_9e61bd5e16bb_13 : Rule := ⟨"省人民政府农业农村、林业主管部门", "建立已审定、登记、引种备案的农作物品种和林木品种用种安全监督管理评价体系", "组织开展用种安全监督管理评价工作", ["公布评价结果"]⟩
theorem rule_9e61bd5e16bb_13 (x : Record) :
    review check_9e61bd5e16bb_13 x = .missing ↔ gap check_9e61bd5e16bb_13 x :=
  missing_iff check_9e61bd5e16bb_13 x
example : tests check_9e61bd5e16bb_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十五条（节选）　郴州市人民政府应当采取措施，组织对东江湖水资源进行合理开发利用；
并列两项任务
-/
def check_1194d1dd4b28_25 : Rule := ⟨"郴州市人民政府", "采取措施", "组织对东江湖水资源进行合理开发利用", []⟩
theorem rule_1194d1dd4b28_25 (x : Record) :
    review check_1194d1dd4b28_25 x = .missing ↔ gap check_1194d1dd4b28_25 x :=
  missing_iff check_1194d1dd4b28_25 x
example : tests check_1194d1dd4b28_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第十二条（节选）　村民委员会、农村集体经济组织应当依法办理公共事务和公益事业，实施乡村振兴项目，发展新型农村集体经济，保障村民合法权益，组织村民积极参与乡村振兴具体工作。
并列五项任务
-/
def check_6454d1955f5a_12 : Rule := ⟨"村民委员会、农村集体经济组织", "依法办理公共事务和公益事业", "实施乡村振兴项目", ["发展新型农村集体经济", "保障村民合法权益", "组织村民积极参与乡村振兴具体工作"]⟩
theorem rule_6454d1955f5a_12 (x : Record) :
    review check_6454d1955f5a_12 x = .missing ↔ gap check_6454d1955f5a_12 x :=
  missing_iff check_6454d1955f5a_12 x
example : tests check_6454d1955f5a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十四条（节选）　监理单位应当审查施工组织设计和工程开工报告中的安全技术措施，审查桥梁、隧道、水上和水下工程等危险性较大工程的专项施工方案，审查施工单位的生产安全事故应急预案和应急救援组织建立情况；
并列三项任务
-/
def check_402b560b7c07_14 : Rule := ⟨"监理单位", "审查施工组织设计和工程开工报告中的安全技术措施", "审查桥梁、隧道、水上和水下工程等危险性较大工程的专项施工方案", ["审查施工单位的生产安全事故应急预案和应急救援组织建立情况"]⟩
theorem rule_402b560b7c07_14 (x : Record) :
    review check_402b560b7c07_14 x = .missing ↔ gap check_402b560b7c07_14 x :=
  missing_iff check_402b560b7c07_14 x
example : tests check_402b560b7c07_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二十条（节选）　省人民政府及其有关部门应当健全能源建设、运行、价格调控工作机制，建立多元化能源供应和完备的能源储备体系，探索综合能源管理新模式；
并列三项任务
-/
def check_383ee5cc2574_20 : Rule := ⟨"省人民政府及其有关部门", "健全能源建设、运行、价格调控工作机制", "建立多元化能源供应和完备的能源储备体系", ["探索综合能源管理新模式"]⟩
theorem rule_383ee5cc2574_20 (x : Record) :
    review check_383ee5cc2574_20 x = .missing ↔ gap check_383ee5cc2574_20 x :=
  missing_iff check_383ee5cc2574_20 x
example : tests check_383ee5cc2574_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四十条（节选）　省、设区的市、自治州人民政府及其有关部门应当健全行政裁量权基准制度，建立行政裁量权基准动态调整机制。
并列两项任务
-/
def check_383ee5cc2574_40 : Rule := ⟨"省、设区的市、自治州人民政府及其有关部门", "健全行政裁量权基准制度", "建立行政裁量权基准动态调整机制", []⟩
theorem rule_383ee5cc2574_40 (x : Record) :
    review check_383ee5cc2574_40 x = .missing ↔ gap check_383ee5cc2574_40 x :=
  missing_iff check_383ee5cc2574_40 x
example : tests check_383ee5cc2574_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第二十三条（节选）　县（市、区）人民政府应当统筹安排建设用地，保障传统村落保护传承利用需要。
并列两项任务
-/
def check_a313fc5eb6e1_23 : Rule := ⟨"县（市、区）人民政府", "统筹安排建设用地", "保障传统村落保护传承利用需要", []⟩
theorem rule_a313fc5eb6e1_23 (x : Record) :
    review check_a313fc5eb6e1_23 x = .missing ↔ gap check_a313fc5eb6e1_23 x :=
  missing_iff check_a313fc5eb6e1_23 x
example : tests check_a313fc5eb6e1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第二条（节选）　省人民政府及其有关部门应当统筹科技创新资源配置，建立以企业为主体、市场为导向、产学研推用融合的农机装备协同创新体系；
并列两项任务
-/
def check_3e930aa49a6e_2 : Rule := ⟨"省人民政府及其有关部门", "统筹科技创新资源配置", "建立以企业为主体、市场为导向、产学研推用融合的农机装备协同创新体系", []⟩
theorem rule_3e930aa49a6e_2 (x : Record) :
    review check_3e930aa49a6e_2 x = .missing ↔ gap check_3e930aa49a6e_2 x :=
  missing_iff check_3e930aa49a6e_2 x
example : tests check_3e930aa49a6e_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第四条（节选）　农机装备重点发展区域设区的市（自治州）、县（市、区）人民政府应当引导和支持农机装备生产企业应用新技术、新材料、新工艺、新设备和新能源，统筹推进新一代信息技术与农机装备制造融合，支持农机装备生产企业实施智能改造、工艺流程升级和管理模式创新，加快农机装备生产技术和设施设备更新，推进农机装备数字化、智能化、绿色化转型。
并列五项任务
-/
def check_3e930aa49a6e_4 : Rule := ⟨"农机装备重点发展区域设区的市（自治州）、县（市、区）人民政府", "引导和支持农机装备生产企业应用新技术、新材料、新工艺、新设备和新能源", "统筹推进新一代信息技术与农机装备制造融合", ["支持农机装备生产企业实施智能改造、工艺流程升级和管理模式创新", "加快农机装备生产技术和设施设备更新", "推进农机装备数字化、智能化、绿色化转型"]⟩
theorem rule_3e930aa49a6e_4 (x : Record) :
    review check_3e930aa49a6e_4 x = .missing ↔ gap check_3e930aa49a6e_4 x :=
  missing_iff check_3e930aa49a6e_4 x
example : tests check_3e930aa49a6e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第五条（节选）　省人民政府及其有关部门应当加强农机装备试验鉴定、检验检测服务保障，支持农机装备鉴定机构、检验检测机构提升鉴定检测能力，拓展鉴定检测范围，优化急需急用创新机具鉴定程序；
并列四项任务
-/
def check_3e930aa49a6e_5 : Rule := ⟨"省人民政府及其有关部门", "加强农机装备试验鉴定、检验检测服务保障", "支持农机装备鉴定机构、检验检测机构提升鉴定检测能力", ["拓展鉴定检测范围", "优化急需急用创新机具鉴定程序"]⟩
theorem rule_3e930aa49a6e_5 (x : Record) :
    review check_3e930aa49a6e_5 x = .missing ↔ gap check_3e930aa49a6e_5 x :=
  missing_iff check_3e930aa49a6e_5 x
example : tests check_3e930aa49a6e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第六条（节选）　农机装备重点发展区域设区的市（自治州）、县（市、区）人民政府应当建立健全农机装备品牌发展机制，加强农机装备品牌的培育、推介、利用和知识产权保护；
并列两项任务
-/
def check_3e930aa49a6e_6 : Rule := ⟨"农机装备重点发展区域设区的市（自治州）、县（市、区）人民政府", "建立健全农机装备品牌发展机制", "加强农机装备品牌的培育、推介、利用和知识产权保护", []⟩
theorem rule_3e930aa49a6e_6 (x : Record) :
    review check_3e930aa49a6e_6 x = .missing ↔ gap check_3e930aa49a6e_6 x :=
  missing_iff check_3e930aa49a6e_6 x
example : tests check_3e930aa49a6e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第二条（节选）　省人民政府应当建设油茶产业发展信息公共服务平台，确定油茶产业发展重点县（市、区）。
并列两项任务
-/
def check_0fc39a930393_2 : Rule := ⟨"省人民政府", "建设油茶产业发展信息公共服务平台", "确定油茶产业发展重点县（市、区）", []⟩
theorem rule_0fc39a930393_2 (x : Record) :
    review check_0fc39a930393_2 x = .missing ↔ gap check_0fc39a930393_2 x :=
  missing_iff check_0fc39a930393_2 x
example : tests check_0fc39a930393_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第三条（节选）　省、设区的市（自治州）人民政府应当建立健全符合创业投资行业特点和发展规律的国资创业投资管理体制机制，推动国有创业投资机构加大对种子期、初创期科技型中小企业的支持。
并列两项任务
-/
def check_1e4949aef3e2_3 : Rule := ⟨"省、设区的市（自治州）人民政府", "建立健全符合创业投资行业特点和发展规律的国资创业投资管理体制机制", "推动国有创业投资机构加大对种子期、初创期科技型中小企业的支持", []⟩
theorem rule_1e4949aef3e2_3 (x : Record) :
    review check_1e4949aef3e2_3 x = .missing ↔ gap check_1e4949aef3e2_3 x :=
  missing_iff check_1e4949aef3e2_3 x
example : tests check_1e4949aef3e2_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第五条（节选）　省、设区的市（自治州）人民政府应当建立研发支持、应用鼓励、风险代偿机制，扶持基础零部件以及元器件、基础软件、基础材料、基础工艺和产业技术基础等领域的重点企业、重点项目、重点产品，推进产业基础再造。
并列三项任务
-/
def check_c4e9f33397ec_5 : Rule := ⟨"省、设区的市（自治州）人民政府", "建立研发支持、应用鼓励、风险代偿机制", "扶持基础零部件以及元器件、基础软件、基础材料、基础工艺和产业技术基础等领域的重点企业、重点项目、重点产品", ["推进产业基础再造"]⟩
theorem rule_c4e9f33397ec_5 (x : Record) :
    review check_c4e9f33397ec_5 x = .missing ↔ gap check_c4e9f33397ec_5 x :=
  missing_iff check_c4e9f33397ec_5 x
example : tests check_c4e9f33397ec_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第十三条（节选）　省人民政府工业和信息化主管部门应当建立健全数字化公共服务生态，制定分级分类规范，支持制造业数字化、网络化、智能化改造试点项目，培育示范应用场景和标杆企业。
并列四项任务
-/
def check_c4e9f33397ec_13 : Rule := ⟨"省人民政府工业和信息化主管部门", "建立健全数字化公共服务生态", "制定分级分类规范", ["支持制造业数字化、网络化、智能化改造试点项目", "培育示范应用场景和标杆企业"]⟩
theorem rule_c4e9f33397ec_13 (x : Record) :
    review check_c4e9f33397ec_13 x = .missing ↔ gap check_c4e9f33397ec_13 x :=
  missing_iff check_c4e9f33397ec_13 x
example : tests check_c4e9f33397ec_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第十条（节选）　县级人大常委会应当加强人大街道工委信息化建设，指导推动人大街道工委充分利用现代信息技术开展工作。
并列两项任务
-/
def check_40e638a27259_10 : Rule := ⟨"县级人大常委会", "加强人大街道工委信息化建设", "指导推动人大街道工委充分利用现代信息技术开展工作", []⟩
theorem rule_40e638a27259_10 (x : Record) :
    review check_40e638a27259_10 x = .missing ↔ gap check_40e638a27259_10 x :=
  missing_iff check_40e638a27259_10 x
example : tests check_40e638a27259_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第三条（节选）　县级以上人民代表大会常务委员会应当听取同级人民政府关于土地利用总体规划编制和实施情况的报告，加强对土地利用总体规划工作的监督。
并列两项任务
-/
def check_7d17c1adf523_3 : Rule := ⟨"县级以上人民代表大会常务委员会", "听取同级人民政府关于土地利用总体规划编制和实施情况的报告", "加强对土地利用总体规划工作的监督", []⟩
theorem rule_7d17c1adf523_3 (x : Record) :
    review check_7d17c1adf523_3 x = .missing ↔ gap check_7d17c1adf523_3 x :=
  missing_iff check_7d17c1adf523_3 x
example : tests check_7d17c1adf523_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十二条（节选）　地方金融组织应当建立完善争议处理机制，及时处理与金融消费者的争议。
并列两项任务
-/
def check_3267d4dc36fb_12 : Rule := ⟨"地方金融组织", "建立完善争议处理机制", "及时处理与金融消费者的争议", []⟩
theorem rule_3267d4dc36fb_12 (x : Record) :
    review check_3267d4dc36fb_12 x = .missing ↔ gap check_3267d4dc36fb_12 x :=
  missing_iff check_3267d4dc36fb_12 x
example : tests check_3267d4dc36fb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第八条（节选）　设区的市、县（市、区）人民政府应当建立和完善数字化城市综合管理平台，提高城市综合管理信息化水平。
并列两项任务
-/
def check_c80f74b9c063_8 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立和完善数字化城市综合管理平台", "提高城市综合管理信息化水平", []⟩
theorem rule_c80f74b9c063_8 (x : Record) :
    review check_c80f74b9c063_8 x = .missing ↔ gap check_c80f74b9c063_8 x :=
  missing_iff check_c80f74b9c063_8 x
example : tests check_c80f74b9c063_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十条（节选）　设区的市、自治州、县（市、区）人民政府应当加强城市公共空间管理，明确公共空间管理范围，统筹城市公共设施规划建设。
并列三项任务
-/
def check_c80f74b9c063_30 : Rule := ⟨"设区的市、自治州、县（市、区）人民政府", "加强城市公共空间管理", "明确公共空间管理范围", ["统筹城市公共设施规划建设"]⟩
theorem rule_c80f74b9c063_30 (x : Record) :
    review check_c80f74b9c063_30 x = .missing ↔ gap check_c80f74b9c063_30 x :=
  missing_iff check_c80f74b9c063_30 x
example : tests check_c80f74b9c063_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十七条（节选）　市、县人民政府应当建立蔬菜基地监督检查制度，定期组织蔬菜行政管理部门和其他有关部门对本行政区域内的蔬菜基地的保护情况进行检查。
并列两项任务
-/
def check_5265bac1856e_17 : Rule := ⟨"市、县人民政府", "建立蔬菜基地监督检查制度", "定期组织蔬菜行政管理部门和其他有关部门对本行政区域内的蔬菜基地的保护情况进行检查", []⟩
theorem rule_5265bac1856e_17 (x : Record) :
    review check_5265bac1856e_17 x = .missing ↔ gap check_5265bac1856e_17 x :=
  missing_iff check_5265bac1856e_17 x
example : tests check_5265bac1856e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十五条（节选）　产生挥发性有机物的企业应当建立台账，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。
并列两项任务
-/
def check_f247cf0f2efd_15 : Rule := ⟨"产生挥发性有机物的企业", "建立台账", "记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量", []⟩
theorem rule_f247cf0f2efd_15 (x : Record) :
    review check_f247cf0f2efd_15 x = .missing ↔ gap check_f247cf0f2efd_15 x :=
  missing_iff check_f247cf0f2efd_15 x
example : tests check_f247cf0f2efd_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十一条（节选）　县级人民政府公安机关应当加强学校周边治安巡逻，维护学校周边治安秩序，保护学生安全。
并列三项任务
-/
def check_86fa7b368847_21 : Rule := ⟨"县级人民政府公安机关", "加强学校周边治安巡逻", "维护学校周边治安秩序", ["保护学生安全"]⟩
theorem rule_86fa7b368847_21 (x : Record) :
    review check_86fa7b368847_21 x = .missing ↔ gap check_86fa7b368847_21 x :=
  missing_iff check_86fa7b368847_21 x
example : tests check_86fa7b368847_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十一条（节选）　各级人民政府应当统筹城乡公共文化设施布局、服务提供、资金保障、队伍建设，推进均衡配置城乡公共文化资源；
并列两项任务
-/
def check_09ac27ab7732_21 : Rule := ⟨"各级人民政府", "统筹城乡公共文化设施布局、服务提供、资金保障、队伍建设", "推进均衡配置城乡公共文化资源", []⟩
theorem rule_09ac27ab7732_21 (x : Record) :
    review check_09ac27ab7732_21 x = .missing ↔ gap check_09ac27ab7732_21 x :=
  missing_iff check_09ac27ab7732_21 x
example : tests check_09ac27ab7732_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第七条（节选）　农业科研单位应当积极开展农业技术开发和推广工作，培训农业技术人员；
并列两项任务
-/
def check_0850954ee4bd_7 : Rule := ⟨"农业科研单位", "积极开展农业技术开发和推广工作", "培训农业技术人员", []⟩
theorem rule_0850954ee4bd_7 (x : Record) :
    review check_0850954ee4bd_7 x = .missing ↔ gap check_0850954ee4bd_7 x :=
  missing_iff check_0850954ee4bd_7 x
example : tests check_0850954ee4bd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第十条（节选）　县级和乡镇农业技术推广机构应当采取多种形式，组织农业劳动者学习农业科学技术知识，提高农业劳动者的科技素质和应用农业技术的能力。
并列三项任务
-/
def check_0850954ee4bd_10 : Rule := ⟨"县级和乡镇农业技术推广机构", "采取多种形式", "组织农业劳动者学习农业科学技术知识", ["提高农业劳动者的科技素质和应用农业技术的能力"]⟩
theorem rule_0850954ee4bd_10 (x : Record) :
    review check_0850954ee4bd_10 x = .missing ↔ gap check_0850954ee4bd_10 x :=
  missing_iff check_0850954ee4bd_10 x
example : tests check_0850954ee4bd_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第八条（节选）　国家机关、企业事业单位、人民团体、村（居）民委员会以及其他组织应当采取多种形式开展反家庭暴力宣传教育，普及反家庭暴力知识。
并列两项任务
-/
def check_953d6b5ac9f7_8 : Rule := ⟨"国家机关、企业事业单位、人民团体、村（居）民委员会以及其他组织", "采取多种形式开展反家庭暴力宣传教育", "普及反家庭暴力知识", []⟩
theorem rule_953d6b5ac9f7_8 (x : Record) :
    review check_953d6b5ac9f7_8 x = .missing ↔ gap check_953d6b5ac9f7_8 x :=
  missing_iff check_953d6b5ac9f7_8 x
example : tests check_953d6b5ac9f7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第七条（节选）　各级人民政府及生态环境、住房和城乡建设、农业农村、卫生健康、城市管理、教育、广播电视等部门应当加强固体废物污染环境防治宣传教育工作，组织开展固体废物污染环境防治的科学知识普及，倡导文明、绿色、低碳、环保的生产和生活方式。
并列三项任务
-/
def check_fc4674586c53_7 : Rule := ⟨"各级人民政府及生态环境、住房和城乡建设、农业农村、卫生健康、城市管理、教育、广播电视等部门", "加强固体废物污染环境防治宣传教育工作", "组织开展固体废物污染环境防治的科学知识普及", ["倡导文明、绿色、低碳、环保的生产和生活方式"]⟩
theorem rule_fc4674586c53_7 (x : Record) :
    review check_fc4674586c53_7 x = .missing ↔ gap check_fc4674586c53_7 x :=
  missing_iff check_fc4674586c53_7 x
example : tests check_fc4674586c53_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四十二条（节选）　省人民政府应当建立城乡规划督察制度，加强对城市、县人民政府城乡规划工作的监督检查。
并列两项任务
-/
def check_b1c5fb2e22f5_42 : Rule := ⟨"省人民政府", "建立城乡规划督察制度", "加强对城市、县人民政府城乡规划工作的监督检查", []⟩
theorem rule_b1c5fb2e22f5_42 (x : Record) :
    review check_b1c5fb2e22f5_42 x = .missing ↔ gap check_b1c5fb2e22f5_42 x :=
  missing_iff check_b1c5fb2e22f5_42 x
example : tests check_b1c5fb2e22f5_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当健全生育支持政策体系，完善财政补贴、税收减免、育儿补贴等与生育相关的保障制度，督促用人单位落实婚假、产假、育儿假等制度；
并列三项任务
-/
def check_e1ec24e0b964_16 : Rule := ⟨"县级以上人民政府及其有关部门", "健全生育支持政策体系", "完善财政补贴、税收减免、育儿补贴等与生育相关的保障制度", ["督促用人单位落实婚假、产假、育儿假等制度"]⟩
theorem rule_e1ec24e0b964_16 (x : Record) :
    review check_e1ec24e0b964_16 x = .missing ↔ gap check_e1ec24e0b964_16 x :=
  missing_iff check_e1ec24e0b964_16 x
example : tests check_e1ec24e0b964_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第四条（节选）　旅游行业组织应当制定行业服务规范，加强行业自律，引导会员遵纪守法、诚信经营，维护旅游市场公平竞争秩序和会员合法权益，促进旅游业健康发展。
并列五项任务
-/
def check_bfc04408d493_4 : Rule := ⟨"旅游行业组织", "制定行业服务规范", "加强行业自律", ["引导会员遵纪守法、诚信经营", "维护旅游市场公平竞争秩序和会员合法权益", "促进旅游业健康发展"]⟩
theorem rule_bfc04408d493_4 (x : Record) :
    review check_bfc04408d493_4 x = .missing ↔ gap check_bfc04408d493_4 x :=
  missing_iff check_bfc04408d493_4 x
example : tests check_bfc04408d493_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十九条（节选）　网络相关行业组织应当加强行业自律，指导行业内市场主体依法履行未成年人网络保护义务，加强对未成年人的网络保护。
并列三项任务
-/
def check_b35fcc6b4aaa_19 : Rule := ⟨"网络相关行业组织", "加强行业自律", "指导行业内市场主体依法履行未成年人网络保护义务", ["加强对未成年人的网络保护"]⟩
theorem rule_b35fcc6b4aaa_19 (x : Record) :
    review check_b35fcc6b4aaa_19 x = .missing ↔ gap check_b35fcc6b4aaa_19 x :=
  missing_iff check_b35fcc6b4aaa_19 x
example : tests check_b35fcc6b4aaa_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当加强对残疾预防工作的领导，制定实施残疾预防计划；
并列两项任务
-/
def check_8ff6bb81b949_8 : Rule := ⟨"县级以上人民政府及其有关部门", "加强对残疾预防工作的领导", "制定实施残疾预防计划", []⟩
theorem rule_8ff6bb81b949_8 (x : Record) :
    review check_8ff6bb81b949_8 x = .missing ↔ gap check_8ff6bb81b949_8 x :=
  missing_iff check_8ff6bb81b949_8 x
example : tests check_8ff6bb81b949_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第九条（节选）　县级以上人民政府卫生和计生部门应当完善出生缺陷技术防治体系，建立健全出生缺陷筛查、干预和救治相关工作制度；
并列两项任务
-/
def check_8ff6bb81b949_9 : Rule := ⟨"县级以上人民政府卫生和计生部门", "完善出生缺陷技术防治体系", "建立健全出生缺陷筛查、干预和救治相关工作制度", []⟩
theorem rule_8ff6bb81b949_9 (x : Record) :
    review check_8ff6bb81b949_9 x = .missing ↔ gap check_8ff6bb81b949_9 x :=
  missing_iff check_8ff6bb81b949_9 x
example : tests check_8ff6bb81b949_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十六条（节选）　设区的市、自治州和县级人民政府及其有关部门应当组织农村残疾人参加实用技术培训，扶持农村残疾人从事种植业、养殖业、手工业和其他形式的生产劳动；
并列两项任务
-/
def check_8ff6bb81b949_26 : Rule := ⟨"设区的市、自治州和县级人民政府及其有关部门", "组织农村残疾人参加实用技术培训", "扶持农村残疾人从事种植业、养殖业、手工业和其他形式的生产劳动", []⟩
theorem rule_8ff6bb81b949_26 (x : Record) :
    review check_8ff6bb81b949_26 x = .missing ↔ gap check_8ff6bb81b949_26 x :=
  missing_iff check_8ff6bb81b949_26 x
example : tests check_8ff6bb81b949_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十四条（节选）　上级人民政府应当帮助民族自治地方办好中小学寄宿制学校，鼓励经济发达地区学校对口扶持民族自治地方的薄弱学校。
并列两项任务
-/
def check_643b93908dd5_24 : Rule := ⟨"上级人民政府", "帮助民族自治地方办好中小学寄宿制学校", "鼓励经济发达地区学校对口扶持民族自治地方的薄弱学校", []⟩
theorem rule_643b93908dd5_24 (x : Record) :
    review check_643b93908dd5_24 x = .missing ↔ gap check_643b93908dd5_24 x :=
  missing_iff check_643b93908dd5_24 x
example : tests check_643b93908dd5_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第二十七条（节选）　各级人民政府应当加强对少数民族非物质文化遗产和历史文化名城名镇名村、特色民居、名胜古迹、文物等物质文化遗产的保护和抢救，支持少数民族古籍的收集、整理、翻译、出版；
并列两项任务
-/
def check_643b93908dd5_27 : Rule := ⟨"各级人民政府", "加强对少数民族非物质文化遗产和历史文化名城名镇名村、特色民居、名胜古迹、文物等物质文化遗产的保护和抢救", "支持少数民族古籍的收集、整理、翻译、出版", []⟩
theorem rule_643b93908dd5_27 (x : Record) :
    review check_643b93908dd5_27 x = .missing ↔ gap check_643b93908dd5_27 x :=
  missing_iff check_643b93908dd5_27 x
example : tests check_643b93908dd5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十二条（节选）　企业应当加强法治文化建设，建立并实施管理人员学法用法制度，提升企业管理法治化水平；
并列三项任务
-/
def check_2eaf0377d442_12 : Rule := ⟨"企业", "加强法治文化建设", "建立并实施管理人员学法用法制度", ["提升企业管理法治化水平"]⟩
theorem rule_2eaf0377d442_12 (x : Record) :
    review check_2eaf0377d442_12 x = .missing ↔ gap check_2eaf0377d442_12 x :=
  missing_iff check_2eaf0377d442_12 x
example : tests check_2eaf0377d442_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十条（节选）　城市街道办事处、居民委员会应当加强社区禁毒宣传教育，落实禁毒防范措施，促进和谐社区建设；
并列三项任务
-/
def check_796b1feae33f_10 : Rule := ⟨"城市街道办事处、居民委员会", "加强社区禁毒宣传教育", "落实禁毒防范措施", ["促进和谐社区建设"]⟩
theorem rule_796b1feae33f_10 (x : Record) :
    review check_796b1feae33f_10 x = .missing ↔ gap check_796b1feae33f_10 x :=
  missing_iff check_796b1feae33f_10 x
example : tests check_796b1feae33f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会和慈善会、红十字会等社会组织应当组织、指导社会力量开展应急服务，协助人民政府做好突发事件应对工作。
并列两项任务
-/
def check_29affa43c86a_11 : Rule := ⟨"工会、共产主义青年团、妇女联合会和慈善会、红十字会等社会组织", "组织、指导社会力量开展应急服务", "协助人民政府做好突发事件应对工作", []⟩
theorem rule_29affa43c86a_11 (x : Record) :
    review check_29affa43c86a_11 x = .missing ↔ gap check_29affa43c86a_11 x :=
  missing_iff check_29affa43c86a_11 x
example : tests check_29affa43c86a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第十七条（节选）　交通运输、住房和城乡建设行政管理部门应当督促道路管理单位加强道路养护，保障道路处于良好的技术状态；
并列两项任务
-/
def check_bd2f37a387fe_17 : Rule := ⟨"交通运输、住房和城乡建设行政管理部门", "督促道路管理单位加强道路养护", "保障道路处于良好的技术状态", []⟩
theorem rule_bd2f37a387fe_17 (x : Record) :
    review check_bd2f37a387fe_17 x = .missing ↔ gap check_bd2f37a387fe_17 x :=
  missing_iff check_bd2f37a387fe_17 x
example : tests check_bd2f37a387fe_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十一条（节选）　新闻出版、广播电视、文化和旅游、网信等行政部门应当采取措施，鼓励、支持有利于未成年人身心健康的读物、音像制品、电子出版物的创作、制作和出版。
并列两项任务
-/
def check_edab4d55ca21_11 : Rule := ⟨"新闻出版、广播电视、文化和旅游、网信等行政部门", "采取措施", "鼓励、支持有利于未成年人身心健康的读物、音像制品、电子出版物的创作、制作和出版", []⟩
theorem rule_edab4d55ca21_11 (x : Record) :
    review check_edab4d55ca21_11 x = .missing ↔ gap check_edab4d55ca21_11 x :=
  missing_iff check_edab4d55ca21_11 x
example : tests check_edab4d55ca21_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第十四条（节选）　省、设区的市、自治州人民政府应当做好中央财政重点支持区域的小型农田水利建设，发挥其在小型农田水利工作中的示范作用。
并列两项任务
-/
def check_1dfa1eef3b32_14 : Rule := ⟨"省、设区的市、自治州人民政府", "做好中央财政重点支持区域的小型农田水利建设", "发挥其在小型农田水利工作中的示范作用", []⟩
theorem rule_1dfa1eef3b32_14 (x : Record) :
    review check_1dfa1eef3b32_14 x = .missing ↔ gap check_1dfa1eef3b32_14 x :=
  missing_iff check_1dfa1eef3b32_14 x
example : tests check_1dfa1eef3b32_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十七条（节选）　省、设区的市（自治州）人民政府知识产权主管部门应当建立健全海外知识产权维权和风险预警机制，建立快速审查、确权、维权保护措施。
并列两项任务
-/
def check_30369ea3c088_37 : Rule := ⟨"省、设区的市（自治州）人民政府知识产权主管部门", "建立健全海外知识产权维权和风险预警机制", "建立快速审查、确权、维权保护措施", []⟩
theorem rule_30369ea3c088_37 (x : Record) :
    review check_30369ea3c088_37 x = .missing ↔ gap check_30369ea3c088_37 x :=
  missing_iff check_30369ea3c088_37 x
example : tests check_30369ea3c088_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第四条（节选）　省、设区的市、自治州、革命老区县（市、区）人民政府应当建立扶持革命老区发展领导机制和联席会议制度，制定扶持革命老区发展的总体规划，研究解决扶持革命老区发展的重大问题，协调推动扶持革命老区发展工作。
并列四项任务
-/
def check_6e03cfe2ca23_4 : Rule := ⟨"省、设区的市、自治州、革命老区县（市、区）人民政府", "建立扶持革命老区发展领导机制和联席会议制度", "制定扶持革命老区发展的总体规划", ["研究解决扶持革命老区发展的重大问题", "协调推动扶持革命老区发展工作"]⟩
theorem rule_6e03cfe2ca23_4 (x : Record) :
    review check_6e03cfe2ca23_4 x = .missing ↔ gap check_6e03cfe2ca23_4 x :=
  missing_iff check_6e03cfe2ca23_4 x
example : tests check_6e03cfe2ca23_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十二条（节选）　省、设区的市、自治州、革命老区县（市、区）人民政府应当完善革命老区贫困地区人才引进、培养、使用和奖励机制，鼓励人才向革命老区贫困地区流动。
并列两项任务
-/
def check_6e03cfe2ca23_12 : Rule := ⟨"省、设区的市、自治州、革命老区县（市、区）人民政府", "完善革命老区贫困地区人才引进、培养、使用和奖励机制", "鼓励人才向革命老区贫困地区流动", []⟩
theorem rule_6e03cfe2ca23_12 (x : Record) :
    review check_6e03cfe2ca23_12 x = .missing ↔ gap check_6e03cfe2ca23_12 x :=
  missing_iff check_6e03cfe2ca23_12 x
example : tests check_6e03cfe2ca23_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第八条（节选）　住房城乡建设、交通运输、水利、国防动员（人民防空）等行业主管部门应当加强对工程造价咨询企业和注册造价工程师执业行为的监督管理，加强信用监管。
并列两项任务
-/
def check_e135cb7ebf43_8 : Rule := ⟨"住房城乡建设、交通运输、水利、国防动员（人民防空）等行业主管部门", "加强对工程造价咨询企业和注册造价工程师执业行为的监督管理", "加强信用监管", []⟩
theorem rule_e135cb7ebf43_8 (x : Record) :
    review check_e135cb7ebf43_8 x = .missing ↔ gap check_e135cb7ebf43_8 x :=
  missing_iff check_e135cb7ebf43_8 x
example : tests check_e135cb7ebf43_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当支持工业企业数字化转型，鼓励实施制造工位、产线、车间、工厂的智能化改造和产品的智能化升级；
并列两项任务
-/
def check_c2d46740049a_12 : Rule := ⟨"县级以上人民政府及其有关部门", "支持工业企业数字化转型", "鼓励实施制造工位、产线、车间、工厂的智能化改造和产品的智能化升级", []⟩
theorem rule_c2d46740049a_12 (x : Record) :
    review check_c2d46740049a_12 x = .missing ↔ gap check_c2d46740049a_12 x :=
  missing_iff check_c2d46740049a_12 x
example : tests check_c2d46740049a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第四条（节选）　县级以上人民政府及其相关职能部门和森林防火区的乡镇人民政府、街道办事处、村（居）民委员会应当组织开展经常性的森林防火宣传教育工作，普及森林防火相关法律、法规和森林防火安全知识，提高全民的森林防火意识。
并列三项任务
-/
def check_fed5621a1f4d_4 : Rule := ⟨"县级以上人民政府及其相关职能部门和森林防火区的乡镇人民政府、街道办事处、村（居）民委员会", "组织开展经常性的森林防火宣传教育工作", "普及森林防火相关法律、法规和森林防火安全知识", ["提高全民的森林防火意识"]⟩
theorem rule_fed5621a1f4d_4 (x : Record) :
    review check_fed5621a1f4d_4 x = .missing ↔ gap check_fed5621a1f4d_4 x :=
  missing_iff check_fed5621a1f4d_4 x
example : tests check_fed5621a1f4d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第八条（节选）　区人民政府应当组织有关部门对武陵源世界自然遗产资源进行普查，建立动态档案；
并列两项任务
-/
def check_74947b0dd3d5_8 : Rule := ⟨"区人民政府", "组织有关部门对武陵源世界自然遗产资源进行普查", "建立动态档案", []⟩
theorem rule_74947b0dd3d5_8 (x : Record) :
    review check_74947b0dd3d5_8 x = .missing ↔ gap check_74947b0dd3d5_8 x :=
  missing_iff check_74947b0dd3d5_8 x
example : tests check_74947b0dd3d5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第十二条（节选）　县级以上人民政府应当建立健全人工影响天气工作机制，加强人工影响天气作业能力建设，组织气象主管机构在防灾减灾救灾、生态环境保护与修复、重大活动保障、重大突发事件应急保障等方面开展人工影响天气作业；
并列三项任务
-/
def check_079f02ecaa64_12 : Rule := ⟨"县级以上人民政府", "建立健全人工影响天气工作机制", "加强人工影响天气作业能力建设", ["组织气象主管机构在防灾减灾救灾、生态环境保护与修复、重大活动保障、重大突发事件应急保障等方面开展人工影响天气作业"]⟩
theorem rule_079f02ecaa64_12 (x : Record) :
    review check_079f02ecaa64_12 x = .missing ↔ gap check_079f02ecaa64_12 x :=
  missing_iff check_079f02ecaa64_12 x
example : tests check_079f02ecaa64_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第四条（节选）　省人民政府应当采取扶持措施，支持革命老区、民族地区和欠发达地区水文基础设施的建设、运行和维护。
并列两项任务
-/
def check_989158f71ca5_4 : Rule := ⟨"省人民政府", "采取扶持措施", "支持革命老区、民族地区和欠发达地区水文基础设施的建设、运行和维护", []⟩
theorem rule_989158f71ca5_4 (x : Record) :
    review check_989158f71ca5_4 x = .missing ↔ gap check_989158f71ca5_4 x :=
  missing_iff check_989158f71ca5_4 x
example : tests check_989158f71ca5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第十五条（节选）　县级以上人民政府应当加强对在建和运行中矿山的监督管理，督促矿山企业在矿产资源开发、利用、退出过程中落实水污染防治要求；
并列两项任务
-/
def check_dae270e2313d_15 : Rule := ⟨"县级以上人民政府", "加强对在建和运行中矿山的监督管理", "督促矿山企业在矿产资源开发、利用、退出过程中落实水污染防治要求", []⟩
theorem rule_dae270e2313d_15 (x : Record) :
    review check_dae270e2313d_15 x = .missing ↔ gap check_dae270e2313d_15 x :=
  missing_iff check_dae270e2313d_15 x
example : tests check_dae270e2313d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十五条（节选）　交界水域县级人民政府应当加强区域合作，建立健全交界水域联管联治机制，开展交界水域非法采砂联合整治。
并列三项任务
-/
def check_21f949f58c39_25 : Rule := ⟨"交界水域县级人民政府", "加强区域合作", "建立健全交界水域联管联治机制", ["开展交界水域非法采砂联合整治"]⟩
theorem rule_21f949f58c39_25 (x : Record) :
    review check_21f949f58c39_25 x = .missing ↔ gap check_21f949f58c39_25 x :=
  missing_iff check_21f949f58c39_25 x
example : tests check_21f949f58c39_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第六条（节选）　湖区村（居）民委员会应当协助开展洞庭湖保护工作，鼓励将洞庭湖保护要求纳入村规民约，引导村（居）民遵守洞庭湖保护相关法律法规，参加洞庭湖保护活动。
并列四项任务
-/
def check_d5d34d1941fb_6 : Rule := ⟨"湖区村（居）民委员会", "协助开展洞庭湖保护工作", "鼓励将洞庭湖保护要求纳入村规民约", ["引导村（居）民遵守洞庭湖保护相关法律法规", "参加洞庭湖保护活动"]⟩
theorem rule_d5d34d1941fb_6 (x : Record) :
    review check_d5d34d1941fb_6 x = .missing ↔ gap check_d5d34d1941fb_6 x :=
  missing_iff check_d5d34d1941fb_6 x
example : tests check_d5d34d1941fb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十九条（节选）　湖区市、县（市、区）人民政府应当实施生活废弃物分类处理制度，建设生活废弃物分类投放、收集、中转和运输设施，完善城乡垃圾收集转运体系，推进城乡垃圾一体化处理，实行综合利用和无害化处理。
并列五项任务
-/
def check_d5d34d1941fb_29 : Rule := ⟨"湖区市、县（市、区）人民政府", "实施生活废弃物分类处理制度", "建设生活废弃物分类投放、收集、中转和运输设施", ["完善城乡垃圾收集转运体系", "推进城乡垃圾一体化处理", "实行综合利用和无害化处理"]⟩
theorem rule_d5d34d1941fb_29 (x : Record) :
    review check_d5d34d1941fb_29 x = .missing ↔ gap check_d5d34d1941fb_29 x :=
  missing_iff check_d5d34d1941fb_29 x
example : tests check_d5d34d1941fb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十一条（节选）　湖区市、县（市、区）人民政府应当发挥临江临湖区位优势，建立湖区特有的生态产业和合理的经济结构，发展绿色品牌农业、滨水产业、港口经济，培育新材料、新能源、电子信息、医疗健康、高端制造、数字经济产业等战略性新兴产业集群和先进制造业集群。
并列四项任务
-/
def check_d5d34d1941fb_41 : Rule := ⟨"湖区市、县（市、区）人民政府", "发挥临江临湖区位优势", "建立湖区特有的生态产业和合理的经济结构", ["发展绿色品牌农业、滨水产业、港口经济", "培育新材料、新能源、电子信息、医疗健康、高端制造、数字经济产业等战略性新兴产业集群和先进制造业集群"]⟩
theorem rule_d5d34d1941fb_41 (x : Record) :
    review check_d5d34d1941fb_41 x = .missing ↔ gap check_d5d34d1941fb_41 x :=
  missing_iff check_d5d34d1941fb_41 x
example : tests check_d5d34d1941fb_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六条（节选）　行业组织应当建立健全行业自律机制，加强行业自律，督促本行业经营者依法经营；
并列三项任务
-/
def check_9719d3949c56_6 : Rule := ⟨"行业组织", "建立健全行业自律机制", "加强行业自律", ["督促本行业经营者依法经营"]⟩
theorem rule_9719d3949c56_6 (x : Record) :
    review check_9719d3949c56_6 x = .missing ↔ gap check_9719d3949c56_6 x :=
  missing_iff check_9719d3949c56_6 x
example : tests check_9719d3949c56_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十八条（节选）　湘江流域县级以上人民政府及其水利、经济和信息化、住房和城乡建设、农业等部门应当建立健全节水投入保障和激励机制，加强节水定额管理，引导用水单位和个人对雨水资源进行综合利用，提高用水效率，推进节水型社会建设。
并列五项任务
-/
def check_e44140fc931c_18 : Rule := ⟨"湘江流域县级以上人民政府及其水利、经济和信息化、住房和城乡建设、农业等部门", "建立健全节水投入保障和激励机制", "加强节水定额管理", ["引导用水单位和个人对雨水资源进行综合利用", "提高用水效率", "推进节水型社会建设"]⟩
theorem rule_e44140fc931c_18 (x : Record) :
    review check_e44140fc931c_18 x = .missing ↔ gap check_e44140fc931c_18 x :=
  missing_iff check_e44140fc931c_18 x
example : tests check_e44140fc931c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十四条（节选）　省人民政府、洞庭湖区设区的市、县（市、区）人民政府应当加大对洞庭湖湿地生态系统的保护力度，提高野生动物栖息地质量，加强对麋鹿、江豚等重点保护动物以及候鸟的保护。
并列三项任务
-/
def check_9e7caa90ef8e_14 : Rule := ⟨"省人民政府、洞庭湖区设区的市、县（市、区）人民政府", "加大对洞庭湖湿地生态系统的保护力度", "提高野生动物栖息地质量", ["加强对麋鹿、江豚等重点保护动物以及候鸟的保护"]⟩
theorem rule_9e7caa90ef8e_14 (x : Record) :
    review check_9e7caa90ef8e_14 x = .missing ↔ gap check_9e7caa90ef8e_14 x :=
  missing_iff check_9e7caa90ef8e_14 x
example : tests check_9e7caa90ef8e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五十八条（节选）　设区的市、自治州、县（市、区）人民政府应当采取措施，支持老旧住宅小区内的道路、照明、绿地及文化体育、安全防范、物业服务用房等配套建筑及设施设备的改造建设。
并列两项任务
-/
def check_f6cb45b649f8_58 : Rule := ⟨"设区的市、自治州、县（市、区）人民政府", "采取措施", "支持老旧住宅小区内的道路、照明、绿地及文化体育、安全防范、物业服务用房等配套建筑及设施设备的改造建设", []⟩
theorem rule_f6cb45b649f8_58 (x : Record) :
    review check_f6cb45b649f8_58 x = .missing ↔ gap check_f6cb45b649f8_58 x :=
  missing_iff check_f6cb45b649f8_58 x
example : tests check_f6cb45b649f8_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十二条（节选）　街道办事处或乡镇人民政府、居（村）民委员会、企业事业单位、社会团体和其他组织应当支持城乡社区人民调解组织及时调解物业纠纷，鼓励社会工作者、人民调解员、法律专业人士等参加物业纠纷调解。
并列两项任务
-/
def check_f6cb45b649f8_62 : Rule := ⟨"街道办事处或乡镇人民政府、居（村）民委员会、企业事业单位、社会团体和其他组织", "支持城乡社区人民调解组织及时调解物业纠纷", "鼓励社会工作者、人民调解员、法律专业人士等参加物业纠纷调解", []⟩
theorem rule_f6cb45b649f8_62 (x : Record) :
    review check_f6cb45b649f8_62 x = .missing ↔ gap check_f6cb45b649f8_62 x :=
  missing_iff check_f6cb45b649f8_62 x
example : tests check_f6cb45b649f8_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第五条（节选）　企业事业单位和其他生产经营者应当建立健全环境保护责任制度，明确责任人和环境保护岗位等相关工作人员的责任；
并列两项任务
-/
def check_42e9a6b7bb1e_5 : Rule := ⟨"企业事业单位和其他生产经营者", "建立健全环境保护责任制度", "明确责任人和环境保护岗位等相关工作人员的责任", []⟩
theorem rule_42e9a6b7bb1e_5 (x : Record) :
    review check_42e9a6b7bb1e_5 x = .missing ↔ gap check_42e9a6b7bb1e_5 x :=
  missing_iff check_42e9a6b7bb1e_5 x
example : tests check_42e9a6b7bb1e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十八条（节选）　各级人民政府以及有关部门、有关单位应当规范执法权力运行，做好规范性文件、行政协议、合同和行政执法行为等合法性审查工作；
并列两项任务
-/
def check_5972eb4140d5_18 : Rule := ⟨"各级人民政府以及有关部门、有关单位", "规范执法权力运行", "做好规范性文件、行政协议、合同和行政执法行为等合法性审查工作", []⟩
theorem rule_5972eb4140d5_18 (x : Record) :
    review check_5972eb4140d5_18 x = .missing ↔ gap check_5972eb4140d5_18 x :=
  missing_iff check_5972eb4140d5_18 x
example : tests check_5972eb4140d5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当采取措施，支持知识产权代理、运营、评估、法律服务等知识产权服务机构发展，培育知识产权品牌服务机构；
并列三项任务
-/
def check_e35dfb48d30c_38 : Rule := ⟨"县级以上人民政府及其有关部门", "采取措施", "支持知识产权代理、运营、评估、法律服务等知识产权服务机构发展", ["培育知识产权品牌服务机构"]⟩
theorem rule_e35dfb48d30c_38 (x : Record) :
    review check_e35dfb48d30c_38 x = .missing ↔ gap check_e35dfb48d30c_38 x :=
  missing_iff check_e35dfb48d30c_38 x
example : tests check_e35dfb48d30c_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十四条（节选）　社会保险经办机构、社会保险基金财政专户管理机构、税务机关应当建立健全内控管理制度，防范社会保险基金收支、管理和投资运营中存在的风险。
并列两项任务
-/
def check_6201debd981a_14 : Rule := ⟨"社会保险经办机构、社会保险基金财政专户管理机构、税务机关", "建立健全内控管理制度", "防范社会保险基金收支、管理和投资运营中存在的风险", []⟩
theorem rule_6201debd981a_14 (x : Record) :
    review check_6201debd981a_14 x = .missing ↔ gap check_6201debd981a_14 x :=
  missing_iff check_6201debd981a_14 x
example : tests check_6201debd981a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当建立健全市场主体全生命周期信用管理制度，加强安全生产、食品药品、商贸流通、金融、税务等领域的信用管理和服务；
并列两项任务
-/
def check_891491d45673_8 : Rule := ⟨"县级以上人民政府及其有关部门", "建立健全市场主体全生命周期信用管理制度", "加强安全生产、食品药品、商贸流通、金融、税务等领域的信用管理和服务", []⟩
theorem rule_891491d45673_8 (x : Record) :
    review check_891491d45673_8 x = .missing ↔ gap check_891491d45673_8 x :=
  missing_iff check_891491d45673_8 x
example : tests check_891491d45673_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十二条（节选）　省人民政府科学技术、工业和信息化、教育等行政部门应当支持科技成果转化概念验证中心、中试基地、技术市场等公共科学技术创新服务平台建设，提供政策指导、信息查询和发布、技术咨询等科技成果转化公共服务，推动科技成果转化和应用推广。
并列三项任务
-/
def check_93489db5f353_12 : Rule := ⟨"省人民政府科学技术、工业和信息化、教育等行政部门", "支持科技成果转化概念验证中心、中试基地、技术市场等公共科学技术创新服务平台建设", "提供政策指导、信息查询和发布、技术咨询等科技成果转化公共服务", ["推动科技成果转化和应用推广"]⟩
theorem rule_93489db5f353_12 (x : Record) :
    review check_93489db5f353_12 x = .missing ↔ gap check_93489db5f353_12 x :=
  missing_iff check_93489db5f353_12 x
example : tests check_93489db5f353_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四十九条（节选）　县级以上人民政府财政部门应当加强财政性科学技术资金的统筹，建立和完善财政性科学技术资金绩效管理和财会监督制度；
并列两项任务
-/
def check_93489db5f353_49 : Rule := ⟨"县级以上人民政府财政部门", "加强财政性科学技术资金的统筹", "建立和完善财政性科学技术资金绩效管理和财会监督制度", []⟩
theorem rule_93489db5f353_49 (x : Record) :
    review check_93489db5f353_49 x = .missing ↔ gap check_93489db5f353_49 x :=
  missing_iff check_93489db5f353_49 x
example : tests check_93489db5f353_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第四条（节选）　县级以上人民政府及其科学技术主管部门应当支持高等院校、科研单位、企业等机构研发、应用秸秆综合利用技术、设备，推进秸秆综合利用科技创新和成果转化应用；
并列两项任务
-/
def check_021985285fb8_4 : Rule := ⟨"县级以上人民政府及其科学技术主管部门", "支持高等院校、科研单位、企业等机构研发、应用秸秆综合利用技术、设备", "推进秸秆综合利用科技创新和成果转化应用", []⟩
theorem rule_021985285fb8_4 (x : Record) :
    review check_021985285fb8_4 x = .missing ↔ gap check_021985285fb8_4 x :=
  missing_iff check_021985285fb8_4 x
example : tests check_021985285fb8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十九条（节选）　省和设区的市、自治州人民政府公共数据管理部门应当建立和完善本行政区域的公共数据共享交换平台和开放平台，促进公共数据共享和开发利用。
并列两项任务
-/
def check_b68416f482f4_39 : Rule := ⟨"省和设区的市、自治州人民政府公共数据管理部门", "建立和完善本行政区域的公共数据共享交换平台和开放平台", "促进公共数据共享和开发利用", []⟩
theorem rule_b68416f482f4_39 (x : Record) :
    review check_b68416f482f4_39 x = .missing ↔ gap check_b68416f482f4_39 x :=
  missing_iff check_b68416f482f4_39 x
example : tests check_b68416f482f4_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十一条（节选）　省人民政府应当统筹全省政务网络基础设施建设，推动建设全省统一的政务基础网络，提升政务网络承载能力，统筹规划全省统一的政务云平台和政务大数据中心。
并列四项任务
-/
def check_b68416f482f4_51 : Rule := ⟨"省人民政府", "统筹全省政务网络基础设施建设", "推动建设全省统一的政务基础网络", ["提升政务网络承载能力", "统筹规划全省统一的政务云平台和政务大数据中心"]⟩
theorem rule_b68416f482f4_51 (x : Record) :
    review check_b68416f482f4_51 x = .missing ↔ gap check_b68416f482f4_51 x :=
  missing_iff check_b68416f482f4_51 x
example : tests check_b68416f482f4_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十三条（节选）　教育部门应当加强教育领域数字基础设施和数字校园建设，加强数字教育资源开发与应用。
并列两项任务
-/
def check_b68416f482f4_53 : Rule := ⟨"教育部门", "加强教育领域数字基础设施和数字校园建设", "加强数字教育资源开发与应用", []⟩
theorem rule_b68416f482f4_53 (x : Record) :
    review check_b68416f482f4_53 x = .missing ↔ gap check_b68416f482f4_53 x :=
  missing_iff check_b68416f482f4_53 x
example : tests check_b68416f482f4_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第八条（节选）　村（居）民委员会、农村集体经济组织应当加强耕地质量的保护和管理，督促耕地使用者合理利用耕地，提高耕地质量。
并列三项任务
-/
def check_76716ab7445e_8 : Rule := ⟨"村（居）民委员会、农村集体经济组织", "加强耕地质量的保护和管理", "督促耕地使用者合理利用耕地", ["提高耕地质量"]⟩
theorem rule_76716ab7445e_8 (x : Record) :
    review check_76716ab7445e_8 x = .missing ↔ gap check_76716ab7445e_8 x :=
  missing_iff check_76716ab7445e_8 x
example : tests check_76716ab7445e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十二条（节选）　村（居）民委员会、农村集体经济组织应当组织耕地使用者维护田间基础设施，改善耕作条件。
并列两项任务
-/
def check_76716ab7445e_12 : Rule := ⟨"村（居）民委员会、农村集体经济组织", "组织耕地使用者维护田间基础设施", "改善耕作条件", []⟩
theorem rule_76716ab7445e_12 (x : Record) :
    review check_76716ab7445e_12 x = .missing ↔ gap check_76716ab7445e_12 x :=
  missing_iff check_76716ab7445e_12 x
example : tests check_76716ab7445e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第十二条（节选）　县级以上人民政府应当建立健全职业技能竞赛制度，完善政府、学校、工会组织、行业企业和社会多方参与机制；
并列两项任务
-/
def check_387dd6040a52_12 : Rule := ⟨"县级以上人民政府", "建立健全职业技能竞赛制度", "完善政府、学校、工会组织、行业企业和社会多方参与机制", []⟩
theorem rule_387dd6040a52_12 (x : Record) :
    review check_387dd6040a52_12 x = .missing ↔ gap check_387dd6040a52_12 x :=
  missing_iff check_387dd6040a52_12 x
example : tests check_387dd6040a52_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第六条（节选）　企业、事业单位应当支持职工代表大会依法开展工作，接受职工代表大会的监督。
并列两项任务
-/
def check_ea90f1dccf19_6 : Rule := ⟨"企业、事业单位", "支持职工代表大会依法开展工作", "接受职工代表大会的监督", []⟩
theorem rule_ea90f1dccf19_6 (x : Record) :
    review check_ea90f1dccf19_6 x = .missing ↔ gap check_ea90f1dccf19_6 x :=
  missing_iff check_ea90f1dccf19_6 x
example : tests check_ea90f1dccf19_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第七条（节选）　行政执法机关应当加强行政执法队伍建设，做好对本系统行政执法人员的日常管理、教育培训、监督考核等工作，提升其行政执法能力和水平。
并列三项任务
-/
def check_2212b37bff8f_7 : Rule := ⟨"行政执法机关", "加强行政执法队伍建设", "做好对本系统行政执法人员的日常管理、教育培训、监督考核等工作", ["提升其行政执法能力和水平"]⟩
theorem rule_2212b37bff8f_7 (x : Record) :
    review check_2212b37bff8f_7 x = .missing ↔ gap check_2212b37bff8f_7 x :=
  missing_iff check_2212b37bff8f_7 x
example : tests check_2212b37bff8f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十条（节选）　行政执法监督机构应当健全与公安机关、检察机关、审判机关的信息沟通、线索移送、结果共享等机制，完善行政处罚和刑事处罚双向衔接制度，强化行政执法监督与行政诉讼、检察监督等的协作配合。
并列三项任务
-/
def check_2212b37bff8f_20 : Rule := ⟨"行政执法监督机构", "健全与公安机关、检察机关、审判机关的信息沟通、线索移送、结果共享等机制", "完善行政处罚和刑事处罚双向衔接制度", ["强化行政执法监督与行政诉讼、检察监督等的协作配合"]⟩
theorem rule_2212b37bff8f_20 (x : Record) :
    review check_2212b37bff8f_20 x = .missing ↔ gap check_2212b37bff8f_20 x :=
  missing_iff check_2212b37bff8f_20 x
example : tests check_2212b37bff8f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十三条（节选）　省人民政府应当加强统筹规划，建设全省行政执法和行政执法监督一体化信息平台，组织推动全省行政执法数据归集共享和有效利用，提高行政执法和行政执法监督工作的数字化、专业化、规范化、智能化水平，并推进与全国行政执法监督信息系统互联互通。
并列五项任务
-/
def check_2212b37bff8f_23 : Rule := ⟨"省人民政府", "加强统筹规划", "建设全省行政执法和行政执法监督一体化信息平台", ["组织推动全省行政执法数据归集共享和有效利用", "提高行政执法和行政执法监督工作的数字化、专业化、规范化、智能化水平", "并推进与全国行政执法监督信息系统互联互通"]⟩
theorem rule_2212b37bff8f_23 (x : Record) :
    review check_2212b37bff8f_23 x = .missing ↔ gap check_2212b37bff8f_23 x :=
  missing_iff check_2212b37bff8f_23 x
example : tests check_2212b37bff8f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十八条（节选）　县级以上人大常委会应当建立健全规范性文件备案审查衔接联动工作机制，加强与其他备案审查机关的沟通协作，发挥备案审查制度合力。
并列三项任务
-/
def check_2c926628545b_28 : Rule := ⟨"县级以上人大常委会", "建立健全规范性文件备案审查衔接联动工作机制", "加强与其他备案审查机关的沟通协作", ["发挥备案审查制度合力"]⟩
theorem rule_2c926628545b_28 (x : Record) :
    review check_2c926628545b_28 x = .missing ↔ gap check_2c926628545b_28 x :=
  missing_iff check_2c926628545b_28 x
example : tests check_2c926628545b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十六条（节选）　省、设区的市（自治州）人民政府及其相关部门应当加强产业优化布局，发挥区域特色优势，构建通用航空器整机、关键核心零部件研发制造产业体系，建设通用航空产业运营中心和产业集群。
并列四项任务
-/
def check_32d2c9be3bea_36 : Rule := ⟨"省、设区的市（自治州）人民政府及其相关部门", "加强产业优化布局", "发挥区域特色优势", ["构建通用航空器整机、关键核心零部件研发制造产业体系", "建设通用航空产业运营中心和产业集群"]⟩
theorem rule_32d2c9be3bea_36 (x : Record) :
    review check_32d2c9be3bea_36 x = .missing ↔ gap check_32d2c9be3bea_36 x :=
  missing_iff check_32d2c9be3bea_36 x
example : tests check_32d2c9be3bea_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二十五条（节选）　县级以上人民政府交通运输主管部门应当建立举报投诉制度，公开举报投诉电话、通信地址、电子信箱等，接受社会监督；
并列三项任务
-/
def check_64b038802951_25 : Rule := ⟨"县级以上人民政府交通运输主管部门", "建立举报投诉制度", "公开举报投诉电话、通信地址、电子信箱等", ["接受社会监督"]⟩
theorem rule_64b038802951_25 (x : Record) :
    review check_64b038802951_25 x = .missing ↔ gap check_64b038802951_25 x :=
  missing_iff check_64b038802951_25 x
example : tests check_64b038802951_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第五条（节选）　各级人民政府、铁路运输企业应当加强铁路安全宣传教育，普及铁路安全法律法规和铁路安全知识，提高公众、铁路从业人员的铁路安全意识，鼓励和引导公众参与铁路安全保护，防范危害铁路安全的行为。
并列五项任务
-/
def check_ae299a7a036a_5 : Rule := ⟨"各级人民政府、铁路运输企业", "加强铁路安全宣传教育", "普及铁路安全法律法规和铁路安全知识", ["提高公众、铁路从业人员的铁路安全意识", "鼓励和引导公众参与铁路安全保护", "防范危害铁路安全的行为"]⟩
theorem rule_ae299a7a036a_5 (x : Record) :
    review check_ae299a7a036a_5 x = .missing ↔ gap check_ae299a7a036a_5 x :=
  missing_iff check_ae299a7a036a_5 x
example : tests check_ae299a7a036a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十八条（节选）　省人民政府、长株潭三市人民政府和自创区内园区管理机构应当促进军民创新融合，构建军民融合协同创新机制、军民信息和设施共享机制，推进军民两用技术研发与科技成果转化。
并列三项任务
-/
def check_92f6502760a3_18 : Rule := ⟨"省人民政府、长株潭三市人民政府和自创区内园区管理机构", "促进军民创新融合", "构建军民融合协同创新机制、军民信息和设施共享机制", ["推进军民两用技术研发与科技成果转化"]⟩
theorem rule_92f6502760a3_18 (x : Record) :
    review check_92f6502760a3_18 x = .missing ↔ gap check_92f6502760a3_18 x :=
  missing_iff check_92f6502760a3_18 x
example : tests check_92f6502760a3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十九条（节选）　绿心基层群众性自治组织应当协助开展绿心保护、建设，组织制定完善绿心保护村规民约，加强对农村集体经济组织成员住宅建设的建房资格、用地选址初步审查和建房风貌规范引导。
并列三项任务
-/
def check_a82c2c0dc2e1_19 : Rule := ⟨"绿心基层群众性自治组织", "协助开展绿心保护、建设", "组织制定完善绿心保护村规民约", ["加强对农村集体经济组织成员住宅建设的建房资格、用地选址初步审查和建房风貌规范引导"]⟩
theorem rule_a82c2c0dc2e1_19 (x : Record) :
    review check_a82c2c0dc2e1_19 x = .missing ↔ gap check_a82c2c0dc2e1_19 x :=
  missing_iff check_a82c2c0dc2e1_19 x
example : tests check_a82c2c0dc2e1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二十三条（节选）　涉及绿心的各级人民政府应当建立领导干部绿心生态环境保护责任制和主要领导干部自然资源资产离任审计制度，强化绿心林长制、河湖长制、田长制，实行生态环境损害责任终身追究制。
并列三项任务
-/
def check_a82c2c0dc2e1_23 : Rule := ⟨"涉及绿心的各级人民政府", "建立领导干部绿心生态环境保护责任制和主要领导干部自然资源资产离任审计制度", "强化绿心林长制、河湖长制、田长制", ["实行生态环境损害责任终身追究制"]⟩
theorem rule_a82c2c0dc2e1_23 (x : Record) :
    review check_a82c2c0dc2e1_23 x = .missing ↔ gap check_a82c2c0dc2e1_23 x :=
  missing_iff check_a82c2c0dc2e1_23 x
example : tests check_a82c2c0dc2e1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十条（节选）　建设单位、施工单位应当制定污染防治和水土保持方案，采取有效措施，保护生态环境和周围景物。
并列三项任务
-/
def check_0810c7e216df_20 : Rule := ⟨"建设单位、施工单位", "制定污染防治和水土保持方案", "采取有效措施", ["保护生态环境和周围景物"]⟩
theorem rule_0810c7e216df_20 (x : Record) :
    review check_0810c7e216df_20 x = .missing ↔ gap check_0810c7e216df_20 x :=
  missing_iff check_0810c7e216df_20 x
example : tests check_0810c7e216df_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第六条（节选）　县级以上人民政府应当建立预防中小学生溺水管理体系，明确政府部门和相关责任主体的具体责任；
并列两项任务
-/
def check_e4035c4df3bb_6 : Rule := ⟨"县级以上人民政府", "建立预防中小学生溺水管理体系", "明确政府部门和相关责任主体的具体责任", []⟩
theorem rule_e4035c4df3bb_6 (x : Record) :
    review check_e4035c4df3bb_6 x = .missing ↔ gap check_e4035c4df3bb_6 x :=
  missing_iff check_e4035c4df3bb_6 x
example : tests check_e4035c4df3bb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十六条（节选）　风景名胜区管理机构应当加强安全设施的建设和维护，完善安全警示标志，配备安全保障人员，保障游客安全。
并列四项任务
-/
def check_5c502569772d_36 : Rule := ⟨"风景名胜区管理机构", "加强安全设施的建设和维护", "完善安全警示标志", ["配备安全保障人员", "保障游客安全"]⟩
theorem rule_5c502569772d_36 (x : Record) :
    review check_5c502569772d_36 x = .missing ↔ gap check_5c502569772d_36 x :=
  missing_iff check_5c502569772d_36 x
example : tests check_5c502569772d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十六条（节选）　乡（镇）人民政府应当督促和指导饮用水水源所在地村民委员会制定水源保护公约，明确保护范围。
并列两项任务
-/
def check_f37370784f9c_16 : Rule := ⟨"乡（镇）人民政府", "督促和指导饮用水水源所在地村民委员会制定水源保护公约", "明确保护范围", []⟩
theorem rule_f37370784f9c_16 (x : Record) :
    review check_f37370784f9c_16 x = .missing ↔ gap check_f37370784f9c_16 x :=
  missing_iff check_f37370784f9c_16 x
example : tests check_f37370784f9c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十三条（节选）　省人民政府生态环境、水行政等主管部门以及流域、区域有关人民政府应当建立健全执法协作机制，提高跨行政区域饮用水水污染防治监督管理水平。
并列两项任务
-/
def check_f37370784f9c_33 : Rule := ⟨"省人民政府生态环境、水行政等主管部门以及流域、区域有关人民政府", "建立健全执法协作机制", "提高跨行政区域饮用水水污染防治监督管理水平", []⟩
theorem rule_f37370784f9c_33 (x : Record) :
    review check_f37370784f9c_33 x = .missing ↔ gap check_f37370784f9c_33 x :=
  missing_iff check_f37370784f9c_33 x
example : tests check_f37370784f9c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十七条（节选）　省、设区的市（自治州）人民政府交通运输主管部门应当加强对高速公路建设的监督检查，督促高速公路建设单位履行工程进度、造价、质量和安全主体责任，及时处理建设过程中的工程质量问题和安全隐患。
并列三项任务
-/
def check_d85874de50f2_17 : Rule := ⟨"省、设区的市（自治州）人民政府交通运输主管部门", "加强对高速公路建设的监督检查", "督促高速公路建设单位履行工程进度、造价、质量和安全主体责任", ["及时处理建设过程中的工程质量问题和安全隐患"]⟩
theorem rule_d85874de50f2_17 (x : Record) :
    review check_d85874de50f2_17 x = .missing ↔ gap check_d85874de50f2_17 x :=
  missing_iff check_d85874de50f2_17 x
example : tests check_d85874de50f2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
