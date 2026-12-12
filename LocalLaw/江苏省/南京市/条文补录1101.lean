import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第八条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当推动新技术、新方法在历史文化名城保护利用中的应用，发挥历史文化名城保护信息平台作用，整合历史文化资源的调查、规划、保护、管理等信息，提升保护管理效能。
并列四项任务
-/
def check_9c6f3c48c5e0_8 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门", "推动新技术、新方法在历史文化名城保护利用中的应用", "发挥历史文化名城保护信息平台作用", ["整合历史文化资源的调查、规划、保护、管理等信息", "提升保护管理效能"]⟩
theorem rule_9c6f3c48c5e0_8 (x : Record) :
    review check_9c6f3c48c5e0_8 x = .missing ↔ gap check_9c6f3c48c5e0_8 x :=
  missing_iff check_9c6f3c48c5e0_8 x
example : tests check_9c6f3c48c5e0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第十三条（节选）　市、区人民政府应当加强城墙保护范围内的园林绿化管理工作，建设与城墙景观和环境生态相协调的绿化带。
并列两项任务
-/
def check_36ace71d0dac_13 : Rule := ⟨"市、区人民政府", "加强城墙保护范围内的园林绿化管理工作", "建设与城墙景观和环境生态相协调的绿化带", []⟩
theorem rule_36ace71d0dac_13 (x : Record) :
    review check_36ace71d0dac_13 x = .missing ↔ gap check_36ace71d0dac_13 x :=
  missing_iff check_36ace71d0dac_13 x
example : tests check_36ace71d0dac_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第七十四条（节选）　人民法院应当健全诉讼与非诉讼衔接的解纷机制，加强对人民调解等渠道的业务指导，发挥司法诉讼的示范、引领功能，完善与相关调解组织的工作衔接。
并列四项任务
-/
def check_0d36b2fd5de1_74 : Rule := ⟨"人民法院", "健全诉讼与非诉讼衔接的解纷机制", "加强对人民调解等渠道的业务指导", ["发挥司法诉讼的示范、引领功能", "完善与相关调解组织的工作衔接"]⟩
theorem rule_0d36b2fd5de1_74 (x : Record) :
    review check_0d36b2fd5de1_74 x = .missing ↔ gap check_0d36b2fd5de1_74 x :=
  missing_iff check_0d36b2fd5de1_74 x
example : tests check_0d36b2fd5de1_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构应当引导和支持社会举办体育赛事活动，加强与省内外其他城市的体育赛事活动交流。
并列两项任务
-/
def check_74cb355ed501_6 : Rule := ⟨"市、区人民政府和江北新区管理机构", "引导和支持社会举办体育赛事活动", "加强与省内外其他城市的体育赛事活动交流", []⟩
theorem rule_74cb355ed501_6 (x : Record) :
    review check_74cb355ed501_6 x = .missing ↔ gap check_74cb355ed501_6 x :=
  missing_iff check_74cb355ed501_6 x
example : tests check_74cb355ed501_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第十八条（节选）　行业组织应当加强行业自律，引导会员依法从事体育经营活动；
并列两项任务
-/
def check_74cb355ed501_18 : Rule := ⟨"行业组织", "加强行业自律", "引导会员依法从事体育经营活动", []⟩
theorem rule_74cb355ed501_18 (x : Record) :
    review check_74cb355ed501_18 x = .missing ↔ gap check_74cb355ed501_18 x :=
  missing_iff check_74cb355ed501_18 x
example : tests check_74cb355ed501_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十一条（节选）　市、区人民政府和江北新区管理机构应当加强中医药文化宣传教育基地、中医药博物馆等中医药文化体验场所建设，支持开发创作具有地方特色的中医药文化科普创意产品和文艺作品，开展中医药文化科普宣传活动。
并列三项任务
-/
def check_afaf7c9fd468_21 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强中医药文化宣传教育基地、中医药博物馆等中医药文化体验场所建设", "支持开发创作具有地方特色的中医药文化科普创意产品和文艺作品", ["开展中医药文化科普宣传活动"]⟩
theorem rule_afaf7c9fd468_21 (x : Record) :
    review check_afaf7c9fd468_21 x = .missing ↔ gap check_afaf7c9fd468_21 x :=
  missing_iff check_afaf7c9fd468_21 x
example : tests check_afaf7c9fd468_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构应当制定中医药产业发展规划和扶持政策，发挥中医药的资源优势，加强中医药与养生保健、养老、旅游、体育等产业融合，推进中医药健康服务深度融合发展。
并列四项任务
-/
def check_afaf7c9fd468_24 : Rule := ⟨"市、区人民政府和江北新区管理机构", "制定中医药产业发展规划和扶持政策", "发挥中医药的资源优势", ["加强中医药与养生保健、养老、旅游、体育等产业融合", "推进中医药健康服务深度融合发展"]⟩
theorem rule_afaf7c9fd468_24 (x : Record) :
    review check_afaf7c9fd468_24 x = .missing ↔ gap check_afaf7c9fd468_24 x :=
  missing_iff check_afaf7c9fd468_24 x
example : tests check_afaf7c9fd468_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十七条（节选）　市、区人民政府和江北新区管理机构应当实施中医药人才战略，支持高等学校、科研机构与医疗机构开展合作，培育中医药领军人才和高层次复合型人才，定期开展名中医医师评选，建立中医药人才选拔、培养、激励制度，设立青年人才支持专项。
并列六项任务
-/
def check_afaf7c9fd468_37 : Rule := ⟨"市、区人民政府和江北新区管理机构", "实施中医药人才战略", "支持高等学校、科研机构与医疗机构开展合作", ["培育中医药领军人才和高层次复合型人才", "定期开展名中医医师评选", "建立中医药人才选拔、培养、激励制度", "设立青年人才支持专项"]⟩
theorem rule_afaf7c9fd468_37 (x : Record) :
    review check_afaf7c9fd468_37 x = .missing ↔ gap check_afaf7c9fd468_37 x :=
  missing_iff check_afaf7c9fd468_37 x
example : tests check_afaf7c9fd468_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十一条（节选）　市发展和改革、经济和信息化、金融管理等行政部门应当制定引导创业投资、鼓励金融创新、培育技术转移资本市场的政策措施，支持产业技术联盟等新型产业组织发展，扶持中小企业技术创新，提供资金支持，提升企业自主创新能力。
并列五项任务
-/
def check_69fd8b4c0f87_51 : Rule := ⟨"市发展和改革、经济和信息化、金融管理等行政部门", "制定引导创业投资、鼓励金融创新、培育技术转移资本市场的政策措施", "支持产业技术联盟等新型产业组织发展", ["扶持中小企业技术创新", "提供资金支持", "提升企业自主创新能力"]⟩
theorem rule_69fd8b4c0f87_51 (x : Record) :
    review check_69fd8b4c0f87_51 x = .missing ↔ gap check_69fd8b4c0f87_51 x :=
  missing_iff check_69fd8b4c0f87_51 x
example : tests check_69fd8b4c0f87_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十三条（节选）　人力资源和社会保障、科学技术等行政部门应当建立、完善高等院校、科研机构与企业人才双向流动机制，制定引进和培养技术转移人才的相关政策。
并列两项任务
-/
def check_69fd8b4c0f87_53 : Rule := ⟨"人力资源和社会保障、科学技术等行政部门", "建立、完善高等院校、科研机构与企业人才双向流动机制", "制定引进和培养技术转移人才的相关政策", []⟩
theorem rule_69fd8b4c0f87_53 (x : Record) :
    review check_69fd8b4c0f87_53 x = .missing ↔ gap check_69fd8b4c0f87_53 x :=
  missing_iff check_69fd8b4c0f87_53 x
example : tests check_69fd8b4c0f87_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十五条（节选）　市、区、县人民政府应当加强公共客运安全监督管理工作，督促有关部门依法履行公共客运安全监督管理职责。
并列两项任务
-/
def check_ea838167428b_45 : Rule := ⟨"市、区、县人民政府", "加强公共客运安全监督管理工作", "督促有关部门依法履行公共客运安全监督管理职责", []⟩
theorem rule_ea838167428b_45 (x : Record) :
    review check_ea838167428b_45 x = .missing ↔ gap check_ea838167428b_45 x :=
  missing_iff check_ea838167428b_45 x
example : tests check_ea838167428b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五十条（节选）　市、区、县人民政府及交通运输、公安等有关部门应当加强监督检查，依法查处扰乱公共客运秩序、危害公共客运安全的行为。
并列两项任务
-/
def check_ea838167428b_50 : Rule := ⟨"市、区、县人民政府及交通运输、公安等有关部门", "加强监督检查", "依法查处扰乱公共客运秩序、危害公共客运安全的行为", []⟩
theorem rule_ea838167428b_50 (x : Record) :
    review check_ea838167428b_50 x = .missing ↔ gap check_ea838167428b_50 x :=
  missing_iff check_ea838167428b_50 x
example : tests check_ea838167428b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十条（节选）　市、区人民政府和江北新区管理机构应当建立健全养老服务财政补贴制度，促进养老服务业可持续发展。
并列两项任务
-/
def check_bec7f38206cb_50 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立健全养老服务财政补贴制度", "促进养老服务业可持续发展", []⟩
theorem rule_bec7f38206cb_50 (x : Record) :
    review check_bec7f38206cb_50 x = .missing ↔ gap check_bec7f38206cb_50 x :=
  missing_iff check_bec7f38206cb_50 x
example : tests check_bec7f38206cb_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十三条（节选）　市、区人民政府和江北新区管理机构应当建立健全养老服务从业人员激励保障体系，促进其劳动报酬合理增长，维护养老服务从业人员合法权益。
并列三项任务
-/
def check_bec7f38206cb_53 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立健全养老服务从业人员激励保障体系", "促进其劳动报酬合理增长", ["维护养老服务从业人员合法权益"]⟩
theorem rule_bec7f38206cb_53 (x : Record) :
    review check_bec7f38206cb_53 x = .missing ↔ gap check_bec7f38206cb_53 x :=
  missing_iff check_bec7f38206cb_53 x
example : tests check_bec7f38206cb_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十二条（节选）　市人民政府及其有关部门应当加强对地方性法规的宣传、培训，提高法规的实施效果。
并列两项任务
-/
def check_6e31a4b6b7a9_72 : Rule := ⟨"市人民政府及其有关部门", "加强对地方性法规的宣传、培训", "提高法规的实施效果", []⟩
theorem rule_6e31a4b6b7a9_72 (x : Record) :
    review check_6e31a4b6b7a9_72 x = .missing ↔ gap check_6e31a4b6b7a9_72 x :=
  missing_iff check_6e31a4b6b7a9_72 x
example : tests check_6e31a4b6b7a9_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第七条（节选）　市、区人民政府和江北新区管理机构应当组织有关部门在用地安排、财政补贴、能耗指标、政府采购等方面，扶持和发展固体废物综合利用项目，促进固体废物综合利用园区化、规模化和产业化。
并列三项任务
-/
def check_121b064c85d5_7 : Rule := ⟨"市、区人民政府和江北新区管理机构", "组织有关部门在用地安排、财政补贴、能耗指标、政府采购等方面", "扶持和发展固体废物综合利用项目", ["促进固体废物综合利用园区化、规模化和产业化"]⟩
theorem rule_121b064c85d5_7 (x : Record) :
    review check_121b064c85d5_7 x = .missing ↔ gap check_121b064c85d5_7 x :=
  missing_iff check_121b064c85d5_7 x
example : tests check_121b064c85d5_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十一条（节选）　电力、冶金、矿山等行业的企业应当采取先进的生产工艺和设备减少粉煤灰、冶炼渣、尾矿、工业副产石膏等工业固体废物的产生量，采取有效措施减少贮存量。
并列两项任务
-/
def check_121b064c85d5_21 : Rule := ⟨"电力、冶金、矿山等行业的企业", "采取先进的生产工艺和设备减少粉煤灰、冶炼渣、尾矿、工业副产石膏等工业固体废物的产生量", "采取有效措施减少贮存量", []⟩
theorem rule_121b064c85d5_21 (x : Record) :
    review check_121b064c85d5_21 x = .missing ↔ gap check_121b064c85d5_21 x :=
  missing_iff check_121b064c85d5_21 x
example : tests check_121b064c85d5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当推进各部门之间空间关联数据共享运用，加强政府和社会之间空间关联数据信息交互。
并列两项任务
-/
def check_569a40208a01_9 : Rule := ⟨"市、区人民政府和江北新区管理机构", "推进各部门之间空间关联数据共享运用", "加强政府和社会之间空间关联数据信息交互", []⟩
theorem rule_569a40208a01_9 (x : Record) :
    review check_569a40208a01_9 x = .missing ↔ gap check_569a40208a01_9 x :=
  missing_iff check_569a40208a01_9 x
example : tests check_569a40208a01_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当组织开展城市数字治理宣传教育，指导、督促有关单位做好宣传教育工作；
并列两项任务
-/
def check_b209d5eb9e30_24 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门", "组织开展城市数字治理宣传教育", "指导、督促有关单位做好宣传教育工作", []⟩
theorem rule_b209d5eb9e30_24 (x : Record) :
    review check_b209d5eb9e30_24 x = .missing ↔ gap check_b209d5eb9e30_24 x :=
  missing_iff check_b209d5eb9e30_24 x
example : tests check_b209d5eb9e30_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十一条（节选）　市、区、县人民政府应当建立由城市管理行政执法、规划、住房和城乡建设、公安、国土资源等行政主管部门参加的查处违法建设指导协调机制，协调解决违法建设查处中的突出问题以及重点违法建设的强制拆除问题。
并列两项任务
-/
def check_d8a6dd6de064_21 : Rule := ⟨"市、区、县人民政府", "建立由城市管理行政执法、规划、住房和城乡建设、公安、国土资源等行政主管部门参加的查处违法建设指导协调机制", "协调解决违法建设查处中的突出问题以及重点违法建设的强制拆除问题", []⟩
theorem rule_d8a6dd6de064_21 (x : Record) :
    review check_d8a6dd6de064_21 x = .missing ↔ gap check_d8a6dd6de064_21 x :=
  missing_iff check_d8a6dd6de064_21 x
example : tests check_d8a6dd6de064_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十三条（节选）　市、区人民政府应当加强对餐饮服务业污染防治的统一领导，引导餐饮服务项目进入集聚经营区，提升餐饮服务业的污染防治水平。
并列三项任务
-/
def check_7be9f2a3a457_43 : Rule := ⟨"市、区人民政府", "加强对餐饮服务业污染防治的统一领导", "引导餐饮服务项目进入集聚经营区", ["提升餐饮服务业的污染防治水平"]⟩
theorem rule_7be9f2a3a457_43 (x : Record) :
    review check_7be9f2a3a457_43 x = .missing ↔ gap check_7be9f2a3a457_43 x :=
  missing_iff check_7be9f2a3a457_43 x
example : tests check_7be9f2a3a457_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五十三条（节选）　市人民政府应当发布秋冬季节大气环境质量保障管控方案，确定管控时间、管控范围和管控单位名单。
并列两项任务
-/
def check_7be9f2a3a457_53 : Rule := ⟨"市人民政府", "发布秋冬季节大气环境质量保障管控方案", "确定管控时间、管控范围和管控单位名单", []⟩
theorem rule_7be9f2a3a457_53 (x : Record) :
    review check_7be9f2a3a457_53 x = .missing ↔ gap check_7be9f2a3a457_53 x :=
  missing_iff check_7be9f2a3a457_53 x
example : tests check_7be9f2a3a457_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十六条（节选）　市人民政府、秦淮区人民政府应当完善通达风景名胜区的路标路牌、交通标识和指示系统，保障交通枢纽、地标性商业、文体旅游设施之间交通指示清晰明确。
并列两项任务
-/
def check_76c6519fcf02_16 : Rule := ⟨"市人民政府、秦淮区人民政府", "完善通达风景名胜区的路标路牌、交通标识和指示系统", "保障交通枢纽、地标性商业、文体旅游设施之间交通指示清晰明确", []⟩
theorem rule_76c6519fcf02_16 (x : Record) :
    review check_76c6519fcf02_16 x = .missing ↔ gap check_76c6519fcf02_16 x :=
  missing_iff check_76c6519fcf02_16 x
example : tests check_76c6519fcf02_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第八条（节选）　教育、公安等部门应当采取适当方式，教育和帮助未成年人增强实施见义勇为时的自我保护意识；
并列两项任务
-/
def check_7f7dfbdd987e_8 : Rule := ⟨"教育、公安等部门", "采取适当方式", "教育和帮助未成年人增强实施见义勇为时的自我保护意识", []⟩
theorem rule_7f7dfbdd987e_8 (x : Record) :
    review check_7f7dfbdd987e_8 x = .missing ↔ gap check_7f7dfbdd987e_8 x :=
  missing_iff check_7f7dfbdd987e_8 x
example : tests check_7f7dfbdd987e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十六条（节选）　有关部门应当开展青春期、育龄期、更年期、老年期以及经期、孕期、产期、哺乳期的健康知识普及、卫生保健和疾病防治，保障妇女特殊生理时期的健康需求。
并列两项任务
-/
def check_b4f23f7b5c93_26 : Rule := ⟨"有关部门", "开展青春期、育龄期、更年期、老年期以及经期、孕期、产期、哺乳期的健康知识普及、卫生保健和疾病防治", "保障妇女特殊生理时期的健康需求", []⟩
theorem rule_b4f23f7b5c93_26 (x : Record) :
    review check_b4f23f7b5c93_26 x = .missing ↔ gap check_b4f23f7b5c93_26 x :=
  missing_iff check_b4f23f7b5c93_26 x
example : tests check_b4f23f7b5c93_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十二条（节选）　保险机构应当强化事故预防技术服务，开展风险辨识评估、事故隐患排查、应急救援演练、安全管理培训、科技推广应用等事故预防工作，建立事故快速理赔和预赔付等机制。
并列三项任务
-/
def check_6ccc1caf355f_22 : Rule := ⟨"保险机构", "强化事故预防技术服务", "开展风险辨识评估、事故隐患排查、应急救援演练、安全管理培训、科技推广应用等事故预防工作", ["建立事故快速理赔和预赔付等机制"]⟩
theorem rule_6ccc1caf355f_22 (x : Record) :
    review check_6ccc1caf355f_22 x = .missing ↔ gap check_6ccc1caf355f_22 x :=
  missing_iff check_6ccc1caf355f_22 x
example : tests check_6ccc1caf355f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第五十条（节选）　市、区人民政府和江北新区管理机构应当组织有关部门制定本行政区域内生产安全事故应急救援预案，建立安全生产应急救援体系，定期开展应急救援演练。
并列三项任务
-/
def check_6ccc1caf355f_50 : Rule := ⟨"市、区人民政府和江北新区管理机构", "组织有关部门制定本行政区域内生产安全事故应急救援预案", "建立安全生产应急救援体系", ["定期开展应急救援演练"]⟩
theorem rule_6ccc1caf355f_50 (x : Record) :
    review check_6ccc1caf355f_50 x = .missing ↔ gap check_6ccc1caf355f_50 x :=
  missing_iff check_6ccc1caf355f_50 x
example : tests check_6ccc1caf355f_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第六条（节选）　家政服务行业组织应当加强行业自律和诚信建设，配合有关部门开展行业监管，促进家政服务行业交流合作；
并列三项任务
-/
def check_592ed8f3fb06_6 : Rule := ⟨"家政服务行业组织", "加强行业自律和诚信建设", "配合有关部门开展行业监管", ["促进家政服务行业交流合作"]⟩
theorem rule_592ed8f3fb06_6 (x : Record) :
    review check_592ed8f3fb06_6 x = .missing ↔ gap check_592ed8f3fb06_6 x :=
  missing_iff check_592ed8f3fb06_6 x
example : tests check_592ed8f3fb06_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十条（节选）　市市场监督管理、商务等主管部门应当组织开展家政服务地方标准研究，推进家政服务标准化建设，加强对家政服务标准的宣传和实施工作。
并列三项任务
-/
def check_592ed8f3fb06_20 : Rule := ⟨"市市场监督管理、商务等主管部门", "组织开展家政服务地方标准研究", "推进家政服务标准化建设", ["加强对家政服务标准的宣传和实施工作"]⟩
theorem rule_592ed8f3fb06_20 (x : Record) :
    review check_592ed8f3fb06_20 x = .missing ↔ gap check_592ed8f3fb06_20 x :=
  missing_iff check_592ed8f3fb06_20 x
example : tests check_592ed8f3fb06_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十一条（节选）　市商务、市场监督管理等相关部门和行业组织应当采取措施，支持品牌家政服务机构扩大家政品牌知名度和影响力，培育家政服务区域特色品牌。
并列三项任务
-/
def check_592ed8f3fb06_21 : Rule := ⟨"市商务、市场监督管理等相关部门和行业组织", "采取措施", "支持品牌家政服务机构扩大家政品牌知名度和影响力", ["培育家政服务区域特色品牌"]⟩
theorem rule_592ed8f3fb06_21 (x : Record) :
    review check_592ed8f3fb06_21 x = .missing ↔ gap check_592ed8f3fb06_21 x :=
  missing_iff check_592ed8f3fb06_21 x
example : tests check_592ed8f3fb06_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三十二条（节选）　家政服务机构应当建立方便、快捷的家政服务投诉处理机制，及时处理家政服务投诉。
并列两项任务
-/
def check_592ed8f3fb06_32 : Rule := ⟨"家政服务机构", "建立方便、快捷的家政服务投诉处理机制", "及时处理家政服务投诉", []⟩
theorem rule_592ed8f3fb06_32 (x : Record) :
    review check_592ed8f3fb06_32 x = .missing ↔ gap check_592ed8f3fb06_32 x :=
  missing_iff check_592ed8f3fb06_32 x
example : tests check_592ed8f3fb06_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十三条（节选）　司法行政部门应当健全法律援助案件指派机制，督促律师维护好服务对象合法权益。
并列两项任务
-/
def check_b837f99564d0_13 : Rule := ⟨"司法行政部门", "健全法律援助案件指派机制", "督促律师维护好服务对象合法权益", []⟩
theorem rule_b837f99564d0_13 (x : Record) :
    review check_b837f99564d0_13 x = .missing ↔ gap check_b837f99564d0_13 x :=
  missing_iff check_b837f99564d0_13 x
example : tests check_b837f99564d0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十条（节选）　律师协会应当加强业务指导，组织、引导律师开展企业合规法律研究。
并列两项任务
-/
def check_b837f99564d0_20 : Rule := ⟨"律师协会", "加强业务指导", "组织、引导律师开展企业合规法律研究", []⟩
theorem rule_b837f99564d0_20 (x : Record) :
    review check_b837f99564d0_20 x = .missing ↔ gap check_b837f99564d0_20 x :=
  missing_iff check_b837f99564d0_20 x
example : tests check_b837f99564d0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十一条（节选）　律师协会应当加强对律师涉外法律服务业务的指导和培训，组织开展与境外律师行业以及其他法律服务机构的合作交流活动，提高律师行业涉外法律服务能力。
并列三项任务
-/
def check_b837f99564d0_21 : Rule := ⟨"律师协会", "加强对律师涉外法律服务业务的指导和培训", "组织开展与境外律师行业以及其他法律服务机构的合作交流活动", ["提高律师行业涉外法律服务能力"]⟩
theorem rule_b837f99564d0_21 (x : Record) :
    review check_b837f99564d0_21 x = .missing ↔ gap check_b837f99564d0_21 x :=
  missing_iff check_b837f99564d0_21 x
example : tests check_b837f99564d0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十九条（节选）　人民法院、人民检察院、公安机关、司法行政部门、仲裁机构和律师协会应当加强工作协调，推动构建良性互动、规范有序的法律职业共同体。
并列两项任务
-/
def check_b837f99564d0_29 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门、仲裁机构和律师协会", "加强工作协调", "推动构建良性互动、规范有序的法律职业共同体", []⟩
theorem rule_b837f99564d0_29 (x : Record) :
    review check_b837f99564d0_29 x = .missing ↔ gap check_b837f99564d0_29 x :=
  missing_iff check_b837f99564d0_29 x
example : tests check_b837f99564d0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十二条（节选）　国家机关、社会团体、企业事业单位和其他组织应当鼓励和支持开展志愿服务活动，维护志愿者和志愿者组织的合法权益。
并列两项任务
-/
def check_da3237635d9a_22 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "鼓励和支持开展志愿服务活动", "维护志愿者和志愿者组织的合法权益", []⟩
theorem rule_da3237635d9a_22 (x : Record) :
    review check_da3237635d9a_22 x = .missing ↔ gap check_da3237635d9a_22 x :=
  missing_iff check_da3237635d9a_22 x
example : tests check_da3237635d9a_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第四条（节选）　市、区人民政府应当加强对政府投资建设项目审计监督工作的领导，协调解决审计监督工作中的重大问题。
并列两项任务
-/
def check_b57331b048d5_4 : Rule := ⟨"市、区人民政府", "加强对政府投资建设项目审计监督工作的领导", "协调解决审计监督工作中的重大问题", []⟩
theorem rule_b57331b048d5_4 (x : Record) :
    review check_b57331b048d5_4 x = .missing ↔ gap check_b57331b048d5_4 x :=
  missing_iff check_b57331b048d5_4 x
example : tests check_b57331b048d5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十一条（节选）　公安机关交通管理部门应当加强道路交通管理和文明出行宣传，落实交通管理相关工作；
并列两项任务
-/
def check_df0d94c62513_41 : Rule := ⟨"公安机关交通管理部门", "加强道路交通管理和文明出行宣传", "落实交通管理相关工作", []⟩
theorem rule_df0d94c62513_41 (x : Record) :
    review check_df0d94c62513_41 x = .missing ↔ gap check_df0d94c62513_41 x :=
  missing_iff check_df0d94c62513_41 x
example : tests check_df0d94c62513_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十六条（节选）　市、区人民政府应当制定旅游开发扶持政策，统筹安排用地计划。
并列两项任务
-/
def check_f4392cc579cb_16 : Rule := ⟨"市、区人民政府", "制定旅游开发扶持政策", "统筹安排用地计划", []⟩
theorem rule_f4392cc579cb_16 (x : Record) :
    review check_f4392cc579cb_16 x = .missing ↔ gap check_f4392cc579cb_16 x :=
  missing_iff check_f4392cc579cb_16 x
example : tests check_f4392cc579cb_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十八条（节选）　市、区人民政府应当建立旅游业投融资机制和平台，鼓励金融机构开发符合旅游业特点的信贷产品，加大信贷扶持力度。
并列三项任务
-/
def check_f4392cc579cb_18 : Rule := ⟨"市、区人民政府", "建立旅游业投融资机制和平台", "鼓励金融机构开发符合旅游业特点的信贷产品", ["加大信贷扶持力度"]⟩
theorem rule_f4392cc579cb_18 (x : Record) :
    review check_f4392cc579cb_18 x = .missing ↔ gap check_f4392cc579cb_18 x :=
  missing_iff check_f4392cc579cb_18 x
example : tests check_f4392cc579cb_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第五十六条（节选）　市、区人民政府应当建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理等综合监管机制，统筹旅游市场秩序整治工作。
并列两项任务
-/
def check_f4392cc579cb_56 : Rule := ⟨"市、区人民政府", "建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理等综合监管机制", "统筹旅游市场秩序整治工作", []⟩
theorem rule_f4392cc579cb_56 (x : Record) :
    review check_f4392cc579cb_56 x = .missing ↔ gap check_f4392cc579cb_56 x :=
  missing_iff check_f4392cc579cb_56 x
example : tests check_f4392cc579cb_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六条（节选）　市、区人民政府应当加强未成年人保护宣传工作，提高全社会依法保护未成年人的意识。
并列两项任务
-/
def check_5e2eff7eb2ce_6 : Rule := ⟨"市、区人民政府", "加强未成年人保护宣传工作", "提高全社会依法保护未成年人的意识", []⟩
theorem rule_5e2eff7eb2ce_6 (x : Record) :
    review check_5e2eff7eb2ce_6 x = .missing ↔ gap check_5e2eff7eb2ce_6 x :=
  missing_iff check_5e2eff7eb2ce_6 x
example : tests check_5e2eff7eb2ce_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第十四条（节选）　档案行政管理部门和有关业务主管部门应当加强监督、检查和指导，明确归档要求，检查验收档案。
并列三项任务
-/
def check_9e9aaedc9ae2_14 : Rule := ⟨"档案行政管理部门和有关业务主管部门", "加强监督、检查和指导", "明确归档要求", ["检查验收档案"]⟩
theorem rule_9e9aaedc9ae2_14 (x : Record) :
    review check_9e9aaedc9ae2_14 x = .missing ↔ gap check_9e9aaedc9ae2_14 x :=
  missing_iff check_9e9aaedc9ae2_14 x
example : tests check_9e9aaedc9ae2_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十八条（节选）　市、区人民政府和江北新区管理机构及其有关行政主管部门应当完善残疾人社会保障制度，改善残疾人生活，保障残疾人参加社会保险、接受社会救助和享受优惠的权利。
并列三项任务
-/
def check_b6dd69a2af10_38 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关行政主管部门", "完善残疾人社会保障制度", "改善残疾人生活", ["保障残疾人参加社会保险、接受社会救助和享受优惠的权利"]⟩
theorem rule_b6dd69a2af10_38 (x : Record) :
    review check_b6dd69a2af10_38 x = .missing ↔ gap check_b6dd69a2af10_38 x :=
  missing_iff check_b6dd69a2af10_38 x
example : tests check_b6dd69a2af10_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第四十一条（节选）　市、区人民政府和江北新区管理机构应当组织民用建筑节能知识的宣传，推动民用建筑节能技术的开发应用，推进政府投资建设项目的民用建筑节能示范工作。
并列三项任务
-/
def check_4ac63fd6c002_41 : Rule := ⟨"市、区人民政府和江北新区管理机构", "组织民用建筑节能知识的宣传", "推动民用建筑节能技术的开发应用", ["推进政府投资建设项目的民用建筑节能示范工作"]⟩
theorem rule_4ac63fd6c002_41 (x : Record) :
    review check_4ac63fd6c002_41 x = .missing ↔ gap check_4ac63fd6c002_41 x :=
  missing_iff check_4ac63fd6c002_41 x
example : tests check_4ac63fd6c002_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强水库的管理和保护工作，保障财政投入，落实安全责任，加强安全监督检查，保障水库安全运行。
并列五项任务
-/
def check_92795730f937_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强水库的管理和保护工作", "保障财政投入", ["落实安全责任", "加强安全监督检查", "保障水库安全运行"]⟩
theorem rule_92795730f937_4 (x : Record) :
    review check_92795730f937_4 x = .missing ↔ gap check_92795730f937_4 x :=
  missing_iff check_92795730f937_4 x
example : tests check_92795730f937_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三十二条（节选）　水库风景区管理机构应当加强水生态环境保护，培育和改善风景区自然生态系统和环境，促进水库合理利用。
并列三项任务
-/
def check_92795730f937_32 : Rule := ⟨"水库风景区管理机构", "加强水生态环境保护", "培育和改善风景区自然生态系统和环境", ["促进水库合理利用"]⟩
theorem rule_92795730f937_32 (x : Record) :
    review check_92795730f937_32 x = .missing ↔ gap check_92795730f937_32 x :=
  missing_iff check_92795730f937_32 x
example : tests check_92795730f937_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十六条（节选）　市、区人民政府应当组织编制本行政区域城镇污水集中处理设施和污水管网的建设规划，统筹安排建设，提高污水的收集率和处理率。
并列三项任务
-/
def check_ef787242ea2c_16 : Rule := ⟨"市、区人民政府", "组织编制本行政区域城镇污水集中处理设施和污水管网的建设规划", "统筹安排建设", ["提高污水的收集率和处理率"]⟩
theorem rule_ef787242ea2c_16 (x : Record) :
    review check_ef787242ea2c_16 x = .missing ↔ gap check_ef787242ea2c_16 x :=
  missing_iff check_ef787242ea2c_16 x
example : tests check_ef787242ea2c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十三条（节选）　水务、农业农村、城乡建设、生态环境等主管部门应当采取截污、清淤、岸线整治、绿化、植被恢复、水土保持等措施，建立水生态保护和修复工程的长效管理机制，加强日常维护管理，促进水生态功能的保护和修复，提高水体自然净化能力。
并列五项任务
-/
def check_ef787242ea2c_33 : Rule := ⟨"水务、农业农村、城乡建设、生态环境等主管部门", "采取截污、清淤、岸线整治、绿化、植被恢复、水土保持等措施", "建立水生态保护和修复工程的长效管理机制", ["加强日常维护管理", "促进水生态功能的保护和修复", "提高水体自然净化能力"]⟩
theorem rule_ef787242ea2c_33 (x : Record) :
    review check_ef787242ea2c_33 x = .missing ↔ gap check_ef787242ea2c_33 x :=
  missing_iff check_ef787242ea2c_33 x
example : tests check_ef787242ea2c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十八条（节选）　水行政主管部门应当运用远程监控等技术，加强对温泉取用水的监督。
并列两项任务
-/
def check_4e05b612cca1_18 : Rule := ⟨"水行政主管部门", "运用远程监控等技术", "加强对温泉取用水的监督", []⟩
theorem rule_4e05b612cca1_18 (x : Record) :
    review check_4e05b612cca1_18 x = .missing ↔ gap check_4e05b612cca1_18 x :=
  missing_iff check_4e05b612cca1_18 x
example : tests check_4e05b612cca1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六条（节选）　涉及消防工作的行业协会应当建立健全行业自律机制和管理制度，推广先进消防技术，促进消防公益事业发展。
并列三项任务
-/
def check_46663b52e1c9_6 : Rule := ⟨"涉及消防工作的行业协会", "建立健全行业自律机制和管理制度", "推广先进消防技术", ["促进消防公益事业发展"]⟩
theorem rule_46663b52e1c9_6 (x : Record) :
    review check_46663b52e1c9_6 x = .missing ↔ gap check_46663b52e1c9_6 x :=
  missing_iff check_46663b52e1c9_6 x
example : tests check_46663b52e1c9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十九条（节选）　市、区人民政府和江北新区管理机构应当统筹规划、因地制宜，发展以国家综合性消防救援队为主体、政府专职消防救援队为补充的多种形式的消防组织。
并列两项任务
-/
def check_46663b52e1c9_19 : Rule := ⟨"市、区人民政府和江北新区管理机构", "统筹规划、因地制宜", "发展以国家综合性消防救援队为主体、政府专职消防救援队为补充的多种形式的消防组织", []⟩
theorem rule_46663b52e1c9_19 (x : Record) :
    review check_46663b52e1c9_19 x = .missing ↔ gap check_46663b52e1c9_19 x :=
  missing_iff check_46663b52e1c9_19 x
example : tests check_46663b52e1c9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十一条（节选）　市、区人民政府和江北新区管理机构应当加强消防战勤保障基地和消防保障体系建设，完善基地指挥调度、消防救援保障基地、执勤训练等功能，提升应急响应效率、实战救援能力和综合保障水平。
并列三项任务
-/
def check_46663b52e1c9_21 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强消防战勤保障基地和消防保障体系建设", "完善基地指挥调度、消防救援保障基地、执勤训练等功能", ["提升应急响应效率、实战救援能力和综合保障水平"]⟩
theorem rule_46663b52e1c9_21 (x : Record) :
    review check_46663b52e1c9_21 x = .missing ↔ gap check_46663b52e1c9_21 x :=
  missing_iff check_46663b52e1c9_21 x
example : tests check_46663b52e1c9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十八条（节选）　卫生健康等行政主管部门和机构应当建立消防救援和院前医疗急救联动机制，实行119消防报警和120急救中心应急合作，提升救援救治效率。
并列三项任务
-/
def check_46663b52e1c9_58 : Rule := ⟨"卫生健康等行政主管部门和机构", "建立消防救援和院前医疗急救联动机制", "实行119消防报警和120急救中心应急合作", ["提升救援救治效率"]⟩
theorem rule_46663b52e1c9_58 (x : Record) :
    review check_46663b52e1c9_58 x = .missing ↔ gap check_46663b52e1c9_58 x :=
  missing_iff check_46663b52e1c9_58 x
example : tests check_46663b52e1c9_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六十七条（节选）　消防救援机构、城乡建设等行政主管部门应当加强消防安全信用体系建设，制定消防安全领域信用管理制度，实行分级分类监督管理，推动消防安全守信激励、失信惩戒。
并列四项任务
-/
def check_46663b52e1c9_67 : Rule := ⟨"消防救援机构、城乡建设等行政主管部门", "加强消防安全信用体系建设", "制定消防安全领域信用管理制度", ["实行分级分类监督管理", "推动消防安全守信激励、失信惩戒"]⟩
theorem rule_46663b52e1c9_67 (x : Record) :
    review check_46663b52e1c9_67 x = .missing ↔ gap check_46663b52e1c9_67 x :=
  missing_iff check_46663b52e1c9_67 x
example : tests check_46663b52e1c9_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第八条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当加强湿地保护的宣传教育，普及湿地保护法律知识和科学知识，推动湿地历史文化研究，提高全社会湿地保护意识。
并列四项任务
-/
def check_917950f65257_8 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门", "加强湿地保护的宣传教育", "普及湿地保护法律知识和科学知识", ["推动湿地历史文化研究", "提高全社会湿地保护意识"]⟩
theorem rule_917950f65257_8 (x : Record) :
    review check_917950f65257_8 x = .missing ↔ gap check_917950f65257_8 x :=
  missing_iff check_917950f65257_8 x
example : tests check_917950f65257_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十一条（节选）　市、区人民政府和江北新区管理机构应当加强对本区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。
并列四项任务
-/
def check_917950f65257_31 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强对本区域内城市湿地的管理和保护", "采取城市水系治理和生态修复等措施", ["提升城市湿地生态质量", "发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能"]⟩
theorem rule_917950f65257_31 (x : Record) :
    review check_917950f65257_31 x = .missing ↔ gap check_917950f65257_31 x :=
  missing_iff check_917950f65257_31 x
example : tests check_917950f65257_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第十五条（节选）　市、区人民政府和江北新区管理机构应当建立医疗临床用血应急保障机制，制定应急预案。
并列两项任务
-/
def check_64ce80d6b047_15 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立医疗临床用血应急保障机制", "制定应急预案", []⟩
theorem rule_64ce80d6b047_15 (x : Record) :
    review check_64ce80d6b047_15 x = .missing ↔ gap check_64ce80d6b047_15 x :=
  missing_iff check_64ce80d6b047_15 x
example : tests check_64ce80d6b047_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十七条（节选）　市、区人民政府和江北新区管理机构应当建立生活垃圾源头减量工作机制，采取生活垃圾源头减量和资源化利用各项措施，落实生活垃圾源头总量控制计划要求。
并列三项任务
-/
def check_ed9d801dc2e4_17 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立生活垃圾源头减量工作机制", "采取生活垃圾源头减量和资源化利用各项措施", ["落实生活垃圾源头总量控制计划要求"]⟩
theorem rule_ed9d801dc2e4_17 (x : Record) :
    review check_ed9d801dc2e4_17 x = .missing ↔ gap check_ed9d801dc2e4_17 x :=
  missing_iff check_ed9d801dc2e4_17 x
example : tests check_ed9d801dc2e4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十一条（节选）　城市管理行政主管部门应当加强对生活垃圾分类指导员的培训，提高生活垃圾分类指导员的业务能力。
并列两项任务
-/
def check_ed9d801dc2e4_31 : Rule := ⟨"城市管理行政主管部门", "加强对生活垃圾分类指导员的培训", "提高生活垃圾分类指导员的业务能力", []⟩
theorem rule_ed9d801dc2e4_31 (x : Record) :
    review check_ed9d801dc2e4_31 x = .missing ↔ gap check_ed9d801dc2e4_31 x :=
  missing_iff check_ed9d801dc2e4_31 x
example : tests check_ed9d801dc2e4_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第十一条（节选）　科技、财政、市场监督管理（知识产权）等部门应当建立完善财政资助科研项目形成知识产权的声明制度，促进成果的高效产出和实施。
并列两项任务
-/
def check_719bc0378481_11 : Rule := ⟨"科技、财政、市场监督管理（知识产权）等部门", "建立完善财政资助科研项目形成知识产权的声明制度", "促进成果的高效产出和实施", []⟩
theorem rule_719bc0378481_11 (x : Record) :
    review check_719bc0378481_11 x = .missing ↔ gap check_719bc0378481_11 x :=
  missing_iff check_719bc0378481_11 x
example : tests check_719bc0378481_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第十五条（节选）　市、区人民政府和江北新区管理机构应当推进商标品牌建设，建立健全产业集群品牌培育机制。
并列两项任务
-/
def check_719bc0378481_15 : Rule := ⟨"市、区人民政府和江北新区管理机构", "推进商标品牌建设", "建立健全产业集群品牌培育机制", []⟩
theorem rule_719bc0378481_15 (x : Record) :
    review check_719bc0378481_15 x = .missing ↔ gap check_719bc0378481_15 x :=
  missing_iff check_719bc0378481_15 x
example : tests check_719bc0378481_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当加强高校区域技术转移转化中心建设，提升科技成果转化全链条服务能力，推进知识产权供给与需求的有效衔接。
并列三项任务
-/
def check_719bc0378481_20 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门", "加强高校区域技术转移转化中心建设", "提升科技成果转化全链条服务能力", ["推进知识产权供给与需求的有效衔接"]⟩
theorem rule_719bc0378481_20 (x : Record) :
    review check_719bc0378481_20 x = .missing ↔ gap check_719bc0378481_20 x :=
  missing_iff check_719bc0378481_20 x
example : tests check_719bc0378481_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十三条（节选）　市、区人民政府和江北新区管理机构应当制定知识产权金融支持政策，鼓励金融机构提供知识产权质押融资、资产证券化、保险等金融服务。
并列两项任务
-/
def check_719bc0378481_23 : Rule := ⟨"市、区人民政府和江北新区管理机构", "制定知识产权金融支持政策", "鼓励金融机构提供知识产权质押融资、资产证券化、保险等金融服务", []⟩
theorem rule_719bc0378481_23 (x : Record) :
    review check_719bc0378481_23 x = .missing ↔ gap check_719bc0378481_23 x :=
  missing_iff check_719bc0378481_23 x
example : tests check_719bc0378481_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十五条（节选）　负有知识产权管理职责的部门应当强化联动机制，健全信息共享、线索通报、案件流转、鉴定互认等制度，加强跨部门、跨层级、跨区域指导与协作。
并列三项任务
-/
def check_719bc0378481_25 : Rule := ⟨"负有知识产权管理职责的部门", "强化联动机制", "健全信息共享、线索通报、案件流转、鉴定互认等制度", ["加强跨部门、跨层级、跨区域指导与协作"]⟩
theorem rule_719bc0378481_25 (x : Record) :
    review check_719bc0378481_25 x = .missing ↔ gap check_719bc0378481_25 x :=
  missing_iff check_719bc0378481_25 x
example : tests check_719bc0378481_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十七条（节选）　人民检察院应当加强知识产权专业化建设，完善知识产权刑事、民事、行政、公益诉讼检察综合履职机制，加强知识产权民事、行政诉讼监督，推进知识产权恶意诉讼专项监督，提升综合保护效能。
并列五项任务
-/
def check_719bc0378481_27 : Rule := ⟨"人民检察院", "加强知识产权专业化建设", "完善知识产权刑事、民事、行政、公益诉讼检察综合履职机制", ["加强知识产权民事、行政诉讼监督", "推进知识产权恶意诉讼专项监督", "提升综合保护效能"]⟩
theorem rule_719bc0378481_27 (x : Record) :
    review check_719bc0378481_27 x = .missing ↔ gap check_719bc0378481_27 x :=
  missing_iff check_719bc0378481_27 x
example : tests check_719bc0378481_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十八条（节选）　负有知识产权管理职责的部门与人民法院、人民检察院、公安机关应当建立知识产权行政执法和司法衔接机制，推动行政机关和司法机关共同开展典型案例研讨、违法趋势研判等会商工作，完善案件信息共享、线索通报、案件移送等工作制度。
并列三项任务
-/
def check_719bc0378481_28 : Rule := ⟨"负有知识产权管理职责的部门与人民法院、人民检察院、公安机关", "建立知识产权行政执法和司法衔接机制", "推动行政机关和司法机关共同开展典型案例研讨、违法趋势研判等会商工作", ["完善案件信息共享、线索通报、案件移送等工作制度"]⟩
theorem rule_719bc0378481_28 (x : Record) :
    review check_719bc0378481_28 x = .missing ↔ gap check_719bc0378481_28 x :=
  missing_iff check_719bc0378481_28 x
example : tests check_719bc0378481_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十七条（节选）　行业协会、商会等行业组织应当加强对成员的自律管理，提高知识产权保护意识、规范经营行为，指导并协助成员有序发展、促进合作、防范风险、解决纠纷。
并列三项任务
-/
def check_719bc0378481_47 : Rule := ⟨"行业协会、商会等行业组织", "加强对成员的自律管理", "提高知识产权保护意识、规范经营行为", ["指导并协助成员有序发展、促进合作、防范风险、解决纠纷"]⟩
theorem rule_719bc0378481_47 (x : Record) :
    review check_719bc0378481_47 x = .missing ↔ gap check_719bc0378481_47 x :=
  missing_iff check_719bc0378481_47 x
example : tests check_719bc0378481_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十四条（节选）　市、区人民政府、江北新区管理机构以及相关部门应当建立以信用监管为基础的新型市场监管机制，提高行政效能。
并列两项任务
-/
def check_515e0fb155dc_14 : Rule := ⟨"市、区人民政府、江北新区管理机构以及相关部门", "建立以信用监管为基础的新型市场监管机制", "提高行政效能", []⟩
theorem rule_515e0fb155dc_14 (x : Record) :
    review check_515e0fb155dc_14 x = .missing ↔ gap check_515e0fb155dc_14 x :=
  missing_iff check_515e0fb155dc_14 x
example : tests check_515e0fb155dc_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十八条（节选）　市、区人民政府、江北新区管理机构应当参与长三角地区社会信用合作示范区建设，开展合作交流，推动形成相对统一的区域信用制度框架体系。
并列三项任务
-/
def check_515e0fb155dc_18 : Rule := ⟨"市、区人民政府、江北新区管理机构", "参与长三角地区社会信用合作示范区建设", "开展合作交流", ["推动形成相对统一的区域信用制度框架体系"]⟩
theorem rule_515e0fb155dc_18 (x : Record) :
    review check_515e0fb155dc_18 x = .missing ↔ gap check_515e0fb155dc_18 x :=
  missing_iff check_515e0fb155dc_18 x
example : tests check_515e0fb155dc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十三条（节选）　市、区人民政府、江北新区管理机构应当制定社会信用服务产业发展政策，推动信用业态和信用产品创新，培育信用服务机构，发展信用经济。
并列四项任务
-/
def check_515e0fb155dc_63 : Rule := ⟨"市、区人民政府、江北新区管理机构", "制定社会信用服务产业发展政策", "推动信用业态和信用产品创新", ["培育信用服务机构", "发展信用经济"]⟩
theorem rule_515e0fb155dc_63 (x : Record) :
    review check_515e0fb155dc_63 x = .missing ↔ gap check_515e0fb155dc_63 x :=
  missing_iff check_515e0fb155dc_63 x
example : tests check_515e0fb155dc_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第十四条（节选）　文化、广播电视、新闻出版等行政主管部门应当建立大众传媒科普宣传体系，推进科普事业发展。
并列两项任务
-/
def check_f49981c16bb1_14 : Rule := ⟨"文化、广播电视、新闻出版等行政主管部门", "建立大众传媒科普宣传体系", "推进科普事业发展", []⟩
theorem rule_f49981c16bb1_14 (x : Record) :
    review check_f49981c16bb1_14 x = .missing ↔ gap check_f49981c16bb1_14 x :=
  missing_iff check_f49981c16bb1_14 x
example : tests check_f49981c16bb1_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十三条（节选）　工会、共产主义青年团、妇女联合会等社会团体应当组织开展多种形式的科普宣传和职业技能培训，提高职工、青少年和妇女的科学素质。
并列两项任务
-/
def check_f49981c16bb1_23 : Rule := ⟨"工会、共产主义青年团、妇女联合会等社会团体", "组织开展多种形式的科普宣传和职业技能培训", "提高职工、青少年和妇女的科学素质", []⟩
theorem rule_f49981c16bb1_23 (x : Record) :
    review check_f49981c16bb1_23 x = .missing ↔ gap check_f49981c16bb1_23 x :=
  missing_iff check_f49981c16bb1_23 x
example : tests check_f49981c16bb1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十五条（节选）　市、区人民政府和江北新区管理机构应当建立科技成果与技术需求对接机制，引导和促进技术市场发展，强化科学技术服务机构和技术经纪人员队伍建设，保障技术交易当事人的合法权益。
并列四项任务
-/
def check_3287e27298cb_15 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立科技成果与技术需求对接机制", "引导和促进技术市场发展", ["强化科学技术服务机构和技术经纪人员队伍建设", "保障技术交易当事人的合法权益"]⟩
theorem rule_3287e27298cb_15 (x : Record) :
    review check_3287e27298cb_15 x = .missing ↔ gap check_3287e27298cb_15 x :=
  missing_iff check_3287e27298cb_15 x
example : tests check_3287e27298cb_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十条（节选）　市、区人民政府和江北新区管理机构应当完善以企业为主体、市场为导向、产学研深度融合的创新体系，促进创新要素向企业集聚。
并列两项任务
-/
def check_3287e27298cb_20 : Rule := ⟨"市、区人民政府和江北新区管理机构", "完善以企业为主体、市场为导向、产学研深度融合的创新体系", "促进创新要素向企业集聚", []⟩
theorem rule_3287e27298cb_20 (x : Record) :
    review check_3287e27298cb_20 x = .missing ↔ gap check_3287e27298cb_20 x :=
  missing_iff check_3287e27298cb_20 x
example : tests check_3287e27298cb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构应当提升市场准入便利化水平，创新适合新技术、新产品、新业态、新模式发展的监管机制，实行包容审慎监管。
并列三项任务
-/
def check_3287e27298cb_24 : Rule := ⟨"市、区人民政府和江北新区管理机构", "提升市场准入便利化水平", "创新适合新技术、新产品、新业态、新模式发展的监管机制", ["实行包容审慎监管"]⟩
theorem rule_3287e27298cb_24 (x : Record) :
    review check_3287e27298cb_24 x = .missing ↔ gap check_3287e27298cb_24 x :=
  missing_iff check_3287e27298cb_24 x
example : tests check_3287e27298cb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十六条（节选）　市、区人民政府和江北新区管理机构应当加强科技企业全周期梯次孵化培育体系建设，实施专精特新企业和高新技术企业培育计划，建立和完善科技企业孵化器、众创空间等创新创业孵化平台的建设发展、绩效考评和动态调整机制，培育科技型企业集群。
并列四项任务
-/
def check_3287e27298cb_26 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强科技企业全周期梯次孵化培育体系建设", "实施专精特新企业和高新技术企业培育计划", ["建立和完善科技企业孵化器、众创空间等创新创业孵化平台的建设发展、绩效考评和动态调整机制", "培育科技型企业集群"]⟩
theorem rule_3287e27298cb_26 (x : Record) :
    review check_3287e27298cb_26 x = .missing ↔ gap check_3287e27298cb_26 x :=
  missing_iff check_3287e27298cb_26 x
example : tests check_3287e27298cb_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十七条（节选）　市、区人民政府和江北新区管理机构应当建立健全科技型企业家培养体系，探索建立科技型企业家参与创新决策、创新评价机制，建设科技型企业家队伍，推动开展生产组织创新、技术创新、市场创新。
并列四项任务
-/
def check_3287e27298cb_37 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立健全科技型企业家培养体系", "探索建立科技型企业家参与创新决策、创新评价机制", ["建设科技型企业家队伍", "推动开展生产组织创新、技术创新、市场创新"]⟩
theorem rule_3287e27298cb_37 (x : Record) :
    review check_3287e27298cb_37 x = .missing ↔ gap check_3287e27298cb_37 x :=
  missing_iff check_3287e27298cb_37 x
example : tests check_3287e27298cb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十九条（节选）　市、区人民政府和江北新区管理机构应当建立符合人才成长规律的青年科技人才、女性科技人员支持和培养机制，落实普惠性支持措施。
并列两项任务
-/
def check_3287e27298cb_39 : Rule := ⟨"市、区人民政府和江北新区管理机构", "建立符合人才成长规律的青年科技人才、女性科技人员支持和培养机制", "落实普惠性支持措施", []⟩
theorem rule_3287e27298cb_39 (x : Record) :
    review check_3287e27298cb_39 x = .missing ↔ gap check_3287e27298cb_39 x :=
  missing_iff check_3287e27298cb_39 x
example : tests check_3287e27298cb_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四十六条（节选）　市、区人民政府和江北新区管理机构应当支持科学技术服务机构的发展，推动公共技术服务平台、技术成果交易平台、科技成果中试工程化服务平台、概念验证中心建设，鼓励和支持从事技术评估、技术经纪和创新创业服务等活动的科学技术服务机构专业化、市场化发展。
并列三项任务
-/
def check_3287e27298cb_46 : Rule := ⟨"市、区人民政府和江北新区管理机构", "支持科学技术服务机构的发展", "推动公共技术服务平台、技术成果交易平台、科技成果中试工程化服务平台、概念验证中心建设", ["鼓励和支持从事技术评估、技术经纪和创新创业服务等活动的科学技术服务机构专业化、市场化发展"]⟩
theorem rule_3287e27298cb_46 (x : Record) :
    review check_3287e27298cb_46 x = .missing ↔ gap check_3287e27298cb_46 x :=
  missing_iff check_3287e27298cb_46 x
example : tests check_3287e27298cb_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十一条（节选）　财政、审计、科技等行政主管部门应当加强财会监督、审计监督与日常监督的贯通协调，实行监督检查信息共享、结果互认。
并列两项任务
-/
def check_3287e27298cb_61 : Rule := ⟨"财政、审计、科技等行政主管部门", "加强财会监督、审计监督与日常监督的贯通协调", "实行监督检查信息共享、结果互认", []⟩
theorem rule_3287e27298cb_61 (x : Record) :
    review check_3287e27298cb_61 x = .missing ↔ gap check_3287e27298cb_61 x :=
  missing_iff check_3287e27298cb_61 x
example : tests check_3287e27298cb_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十九条（节选）　市、区人民政府和江北新区管理机构以及有关部门应当建立健全科技创新宽容机制，建立宽容失败的绩效评价和救济机制。
并列两项任务
-/
def check_3287e27298cb_69 : Rule := ⟨"市、区人民政府和江北新区管理机构以及有关部门", "建立健全科技创新宽容机制", "建立宽容失败的绩效评价和救济机制", []⟩
theorem rule_3287e27298cb_69 (x : Record) :
    review check_3287e27298cb_69 x = .missing ↔ gap check_3287e27298cb_69 x :=
  missing_iff check_3287e27298cb_69 x
example : tests check_3287e27298cb_69 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第六条（节选）　管线行业主管部门应当加强对管线产权、管理单位的行业监管，组织实施专项检查和日常督查工作。
并列两项任务
-/
def check_6713cf1183f8_6 : Rule := ⟨"管线行业主管部门", "加强对管线产权、管理单位的行业监管", "组织实施专项检查和日常督查工作", []⟩
theorem rule_6713cf1183f8_6 (x : Record) :
    review check_6713cf1183f8_6 x = .missing ↔ gap check_6713cf1183f8_6 x :=
  missing_iff check_6713cf1183f8_6 x
example : tests check_6713cf1183f8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十五条（节选）　市、区人民政府和江北新区管理机构应当加强长三角区域、南京都市圈红色文化资源的交流合作、协同发展、共享共用，提升红色文化资源保护利用的整体水平。
并列两项任务
-/
def check_95c5d8b0a110_25 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强长三角区域、南京都市圈红色文化资源的交流合作、协同发展、共享共用", "提升红色文化资源保护利用的整体水平", []⟩
theorem rule_95c5d8b0a110_25 (x : Record) :
    review check_95c5d8b0a110_25 x = .missing ↔ gap check_95c5d8b0a110_25 x :=
  missing_iff check_95c5d8b0a110_25 x
example : tests check_95c5d8b0a110_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十二条（节选）　市、区人民政府应当统筹航道、水利、市政等工程建设，加强项目协调，提高建设资金的综合使用效益。
并列三项任务
-/
def check_24d951f38b16_12 : Rule := ⟨"市、区人民政府", "统筹航道、水利、市政等工程建设", "加强项目协调", ["提高建设资金的综合使用效益"]⟩
theorem rule_24d951f38b16_12 (x : Record) :
    review check_24d951f38b16_12 x = .missing ↔ gap check_24d951f38b16_12 x :=
  missing_iff check_24d951f38b16_12 x
example : tests check_24d951f38b16_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当加强对道路交通安全工作的领导，开展道路交通安全法律、法规的宣传教育，组织全社会参与维护道路交通秩序，提高公民的道路交通安全意识和交通文明素质，促进道路交通安全管理工作与经济建设和社会发展相适应。
并列五项任务
-/
def check_e3b6f3942ad4_4 : Rule := ⟨"市、区人民政府和江北新区管理机构", "加强对道路交通安全工作的领导", "开展道路交通安全法律、法规的宣传教育", ["组织全社会参与维护道路交通秩序", "提高公民的道路交通安全意识和交通文明素质", "促进道路交通安全管理工作与经济建设和社会发展相适应"]⟩
theorem rule_e3b6f3942ad4_4 (x : Record) :
    review check_e3b6f3942ad4_4 x = .missing ↔ gap check_e3b6f3942ad4_4 x :=
  missing_iff check_e3b6f3942ad4_4 x
example : tests check_e3b6f3942ad4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第五条（节选）　市、区人民政府应当加强对遗体和器官捐献工作的领导，做好遗体和器官捐献经费保障工作。
并列两项任务
-/
def check_54df3155a453_5 : Rule := ⟨"市、区人民政府", "加强对遗体和器官捐献工作的领导", "做好遗体和器官捐献经费保障工作", []⟩
theorem rule_54df3155a453_5 (x : Record) :
    review check_54df3155a453_5 x = .missing ↔ gap check_54df3155a453_5 x :=
  missing_iff check_54df3155a453_5 x
example : tests check_54df3155a453_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十条（节选）　市、区人民政府和江北新区管理机构应当鼓励支持快递服务与电子商务、农业、制造业、交通运输业等建立合作发展机制，促进快递服务与相关产业融合发展。
并列两项任务
-/
def check_263f170233a2_30 : Rule := ⟨"市、区人民政府和江北新区管理机构", "鼓励支持快递服务与电子商务、农业、制造业、交通运输业等建立合作发展机制", "促进快递服务与相关产业融合发展", []⟩
theorem rule_263f170233a2_30 (x : Record) :
    review check_263f170233a2_30 x = .missing ↔ gap check_263f170233a2_30 x :=
  missing_iff check_263f170233a2_30 x
example : tests check_263f170233a2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十六条（节选）　邮政企业、快递企业应当定期组织开展安全生产教育和专业培训，提高从业人员对危险物品的识别能力和处理能力。
并列两项任务
-/
def check_263f170233a2_36 : Rule := ⟨"邮政企业、快递企业", "定期组织开展安全生产教育和专业培训", "提高从业人员对危险物品的识别能力和处理能力", []⟩
theorem rule_263f170233a2_36 (x : Record) :
    review check_263f170233a2_36 x = .missing ↔ gap check_263f170233a2_36 x :=
  missing_iff check_263f170233a2_36 x
example : tests check_263f170233a2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十六条（节选）　文化行政主管部门应当组织有关单位对列入记忆性保护名录的项目开展调查，收集文字、图片、音像等相关资料和实物，并建立档案库、数据库。
并列三项任务
-/
def check_d17ffa001aa2_16 : Rule := ⟨"文化行政主管部门", "组织有关单位对列入记忆性保护名录的项目开展调查", "收集文字、图片、音像等相关资料和实物", ["并建立档案库、数据库"]⟩
theorem rule_d17ffa001aa2_16 (x : Record) :
    review check_d17ffa001aa2_16 x = .missing ↔ gap check_d17ffa001aa2_16 x :=
  missing_iff check_d17ffa001aa2_16 x
example : tests check_d17ffa001aa2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
