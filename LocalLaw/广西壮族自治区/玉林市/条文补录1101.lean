import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第二十七条（节选）　市、县、乡镇人民政府和市、县环境保护行政主管部门应当制定突发环境事件应急预案，实施水环境风险防控制度。
并列两项任务
-/
def check_5958eb69a7e1_27 : Rule := ⟨"市、县、乡镇人民政府和市、县环境保护行政主管部门", "制定突发环境事件应急预案", "实施水环境风险防控制度", []⟩
theorem rule_5958eb69a7e1_27 (x : Record) :
    review check_5958eb69a7e1_27 x = .missing ↔ gap check_5958eb69a7e1_27 x :=
  missing_iff check_5958eb69a7e1_27 x
example : tests check_5958eb69a7e1_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立金融和保险服务实体经济的激励机制，鼓励金融机构开发支持特色产业以及科技创新的金融信贷产品，加大对市场主体的信贷投放，推动金融产品供需对接、信用信息共享等工作。
并列四项任务
-/
def check_5098b20a3cfb_6 : Rule := ⟨"市、县（市、区）人民政府", "建立金融和保险服务实体经济的激励机制", "鼓励金融机构开发支持特色产业以及科技创新的金融信贷产品", ["加大对市场主体的信贷投放", "推动金融产品供需对接、信用信息共享等工作"]⟩
theorem rule_5098b20a3cfb_6 (x : Record) :
    review check_5098b20a3cfb_6 x = .missing ↔ gap check_5098b20a3cfb_6 x :=
  missing_iff check_5098b20a3cfb_6 x
example : tests check_5098b20a3cfb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立科技研发、成果转化以及科技创新技术引进的激励机制，鼓励企业加大发明创造和知识产权投入，推动专利技术转化。
并列三项任务
-/
def check_5098b20a3cfb_8 : Rule := ⟨"市、县（市、区）人民政府", "建立科技研发、成果转化以及科技创新技术引进的激励机制", "鼓励企业加大发明创造和知识产权投入", ["推动专利技术转化"]⟩
theorem rule_5098b20a3cfb_8 (x : Record) :
    review check_5098b20a3cfb_8 x = .missing ↔ gap check_5098b20a3cfb_8 x :=
  missing_iff check_5098b20a3cfb_8 x
example : tests check_5098b20a3cfb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十五条（节选）　市、县（市、区）人民政府司法行政部门应当完善一体化公共法律服务平台，开展法律咨询、便民查询、法治宣传、法律援助、纠纷调解等服务。
并列两项任务
-/
def check_5098b20a3cfb_15 : Rule := ⟨"市、县（市、区）人民政府司法行政部门", "完善一体化公共法律服务平台", "开展法律咨询、便民查询、法治宣传、法律援助、纠纷调解等服务", []⟩
theorem rule_5098b20a3cfb_15 (x : Record) :
    review check_5098b20a3cfb_15 x = .missing ↔ gap check_5098b20a3cfb_15 x :=
  missing_iff check_5098b20a3cfb_15 x
example : tests check_5098b20a3cfb_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全南流江流域水环境保护协作联动机制和事故联合应急处置机制，协调处理南流江水环境保护中的重大问题。
并列两项任务
-/
def check_1a77aa2fed82_7 : Rule := ⟨"市、县（市、区）人民政府", "建立健全南流江流域水环境保护协作联动机制和事故联合应急处置机制", "协调处理南流江水环境保护中的重大问题", []⟩
theorem rule_1a77aa2fed82_7 (x : Record) :
    review check_1a77aa2fed82_7 x = .missing ↔ gap check_1a77aa2fed82_7 x :=
  missing_iff check_1a77aa2fed82_7 x
example : tests check_1a77aa2fed82_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强南流江流域生态公益林的建设、保护和管理，加强植树造林和森林抚育管护，提升水源涵养和水土保持能力。
并列三项任务
-/
def check_1a77aa2fed82_19 : Rule := ⟨"市、县（市、区）人民政府", "加强南流江流域生态公益林的建设、保护和管理", "加强植树造林和森林抚育管护", ["提升水源涵养和水土保持能力"]⟩
theorem rule_1a77aa2fed82_19 (x : Record) :
    review check_1a77aa2fed82_19 x = .missing ↔ gap check_1a77aa2fed82_19 x :=
  missing_iff check_1a77aa2fed82_19 x
example : tests check_1a77aa2fed82_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第三十条（节选）　住房城乡建设主管部门应当加强对城镇污水集中处理设施运营的监督管理，提高污水的收集率和处理率。
并列两项任务
-/
def check_1a77aa2fed82_30 : Rule := ⟨"住房城乡建设主管部门", "加强对城镇污水集中处理设施运营的监督管理", "提高污水的收集率和处理率", []⟩
theorem rule_1a77aa2fed82_30 (x : Record) :
    review check_1a77aa2fed82_30 x = .missing ↔ gap check_1a77aa2fed82_30 x :=
  missing_iff check_1a77aa2fed82_30 x
example : tests check_1a77aa2fed82_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十二条（节选）　城市市容和环境卫生作业人员应当遵守职业道德，规范作业。
并列两项任务
-/
def check_cd9587d1fa35_12 : Rule := ⟨"城市市容和环境卫生作业人员", "遵守职业道德", "规范作业", []⟩
theorem rule_cd9587d1fa35_12 (x : Record) :
    review check_cd9587d1fa35_12 x = .missing ↔ gap check_cd9587d1fa35_12 x :=
  missing_iff check_cd9587d1fa35_12 x
example : tests check_cd9587d1fa35_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第四条（节选）　市、城区人民政府应当建立健全城市绿化工作的目标管理责任制和协调联动机制，协调处理城市绿化工作中的重大问题。
并列两项任务
-/
def check_0b0dd09056fd_4 : Rule := ⟨"市、城区人民政府", "建立健全城市绿化工作的目标管理责任制和协调联动机制", "协调处理城市绿化工作中的重大问题", []⟩
theorem rule_0b0dd09056fd_4 (x : Record) :
    review check_0b0dd09056fd_4 x = .missing ↔ gap check_0b0dd09056fd_4 x :=
  missing_iff check_0b0dd09056fd_4 x
example : tests check_0b0dd09056fd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当推动演艺产业发展，鼓励和支持举办文艺演出，支持传统文化表演、非物质文化遗产展演技术迭代升级，培育具有地方特色的演艺品牌。
并列四项任务
-/
def check_7fd1e2458ee1_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推动演艺产业发展", "鼓励和支持举办文艺演出", ["支持传统文化表演、非物质文化遗产展演技术迭代升级", "培育具有地方特色的演艺品牌"]⟩
theorem rule_7fd1e2458ee1_21 (x : Record) :
    review check_7fd1e2458ee1_21 x = .missing ↔ gap check_7fd1e2458ee1_21 x :=
  missing_iff check_7fd1e2458ee1_21 x
example : tests check_7fd1e2458ee1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当推动博物馆、纪念馆、展示馆以及文物保护单位等文化资源纳入旅游线路，引导各类文化活动场馆拓展导览讲解、文化创意、教育体验等服务功能，促进文化服务与旅游深度融合。
并列三项任务
-/
def check_7fd1e2458ee1_27 : Rule := ⟨"市、县（市、区）人民政府", "推动博物馆、纪念馆、展示馆以及文物保护单位等文化资源纳入旅游线路", "引导各类文化活动场馆拓展导览讲解、文化创意、教育体验等服务功能", ["促进文化服务与旅游深度融合"]⟩
theorem rule_7fd1e2458ee1_27 (x : Record) :
    review check_7fd1e2458ee1_27 x = .missing ↔ gap check_7fd1e2458ee1_27 x :=
  missing_iff check_7fd1e2458ee1_27 x
example : tests check_7fd1e2458ee1_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第三十条（节选）　市、县（市、区）人民政府应当完善文化和旅游职业教育和培训体系，鼓励和支持高等学校、职业学校以及各类职业技能培训机构与文化和旅游企业开展人才培养、技能培训和产学研合作。
并列两项任务
-/
def check_7fd1e2458ee1_30 : Rule := ⟨"市、县（市、区）人民政府", "完善文化和旅游职业教育和培训体系", "鼓励和支持高等学校、职业学校以及各类职业技能培训机构与文化和旅游企业开展人才培养、技能培训和产学研合作", []⟩
theorem rule_7fd1e2458ee1_30 (x : Record) :
    review check_7fd1e2458ee1_30 x = .missing ↔ gap check_7fd1e2458ee1_30 x :=
  missing_iff check_7fd1e2458ee1_30 x
example : tests check_7fd1e2458ee1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十一条（节选）　市、县（市、区）有关部门、单位应当推动乡村治理网格化管理，整合优化基层网格设置，加强网格员队伍建设。
并列三项任务
-/
def check_64aa5dbb1016_11 : Rule := ⟨"市、县（市、区）有关部门、单位", "推动乡村治理网格化管理", "整合优化基层网格设置", ["加强网格员队伍建设"]⟩
theorem rule_64aa5dbb1016_11 (x : Record) :
    review check_64aa5dbb1016_11 x = .missing ↔ gap check_64aa5dbb1016_11 x :=
  missing_iff check_64aa5dbb1016_11 x
example : tests check_64aa5dbb1016_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门、镇人民政府应当加强乡村公共安全视频防控等系统的规划建设，推动全面覆盖和共享应用，提升乡村治理智能化、精细化水平。
并列三项任务
-/
def check_64aa5dbb1016_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、镇人民政府", "加强乡村公共安全视频防控等系统的规划建设", "推动全面覆盖和共享应用", ["提升乡村治理智能化、精细化水平"]⟩
theorem rule_64aa5dbb1016_12 (x : Record) :
    review check_64aa5dbb1016_12 x = .missing ↔ gap check_64aa5dbb1016_12 x :=
  missing_iff check_64aa5dbb1016_12 x
example : tests check_64aa5dbb1016_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十五条（节选）　人民检察院应当加强检察环节矛盾化解，加大涉农公益诉讼案件办理力度，加强对涉农领域的法律监督工作。
并列三项任务
-/
def check_64aa5dbb1016_15 : Rule := ⟨"人民检察院", "加强检察环节矛盾化解", "加大涉农公益诉讼案件办理力度", ["加强对涉农领域的法律监督工作"]⟩
theorem rule_64aa5dbb1016_15 (x : Record) :
    review check_64aa5dbb1016_15 x = .missing ↔ gap check_64aa5dbb1016_15 x :=
  missing_iff check_64aa5dbb1016_15 x
example : tests check_64aa5dbb1016_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十六条（节选）　市、县（市、区）人民政府应当培育乡村法治带头人、法律明白人、学法用法示范户，发挥其在宣传法律知识、参与乡村治理中的示范引领作用。
并列两项任务
-/
def check_64aa5dbb1016_16 : Rule := ⟨"市、县（市、区）人民政府", "培育乡村法治带头人、法律明白人、学法用法示范户", "发挥其在宣传法律知识、参与乡村治理中的示范引领作用", []⟩
theorem rule_64aa5dbb1016_16 (x : Record) :
    review check_64aa5dbb1016_16 x = .missing ↔ gap check_64aa5dbb1016_16 x :=
  missing_iff check_64aa5dbb1016_16 x
example : tests check_64aa5dbb1016_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立健全激励机制，加大财政、信贷、用地、用电、交通、保险、政府采购等政策扶持力度，统筹推进秸秆肥料化、饲料化、能源化、原料化和基料化利用。
并列三项任务
-/
def check_3d3bfb6d609e_14 : Rule := ⟨"市、县（市、区）人民政府", "建立健全激励机制", "加大财政、信贷、用地、用电、交通、保险、政府采购等政策扶持力度", ["统筹推进秸秆肥料化、饲料化、能源化、原料化和基料化利用"]⟩
theorem rule_3d3bfb6d609e_14 (x : Record) :
    review check_3d3bfb6d609e_14 x = .missing ↔ gap check_3d3bfb6d609e_14 x :=
  missing_iff check_3d3bfb6d609e_14 x
example : tests check_3d3bfb6d609e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十六条（节选）　市、县（市、区）人民政府应当采取扶持政策措施，推进秸秆肥料化利用。
并列两项任务
-/
def check_3d3bfb6d609e_16 : Rule := ⟨"市、县（市、区）人民政府", "采取扶持政策措施", "推进秸秆肥料化利用", []⟩
theorem rule_3d3bfb6d609e_16 (x : Record) :
    review check_3d3bfb6d609e_16 x = .missing ↔ gap check_3d3bfb6d609e_16 x :=
  missing_iff check_3d3bfb6d609e_16 x
example : tests check_3d3bfb6d609e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十七条（节选）　市、县（市、区）人民政府应当支持开展秸秆饲料化技术研究开发，引导秸秆饲料加工企业和养殖场（户）等开发利用秸秆饲料。
并列两项任务
-/
def check_3d3bfb6d609e_17 : Rule := ⟨"市、县（市、区）人民政府", "支持开展秸秆饲料化技术研究开发", "引导秸秆饲料加工企业和养殖场（户）等开发利用秸秆饲料", []⟩
theorem rule_3d3bfb6d609e_17 (x : Record) :
    review check_3d3bfb6d609e_17 x = .missing ↔ gap check_3d3bfb6d609e_17 x :=
  missing_iff check_3d3bfb6d609e_17 x
example : tests check_3d3bfb6d609e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当采取有效措施，支持秸秆综合利用科学技术研究、创新，推进秸秆综合利用科技成果转化应用，推广应用秸秆综合利用新技术、新工艺和新设备，开展秸秆综合利用技术培训。
并列五项任务
-/
def check_3d3bfb6d609e_21 : Rule := ⟨"市、县（市、区）人民政府", "采取有效措施", "支持秸秆综合利用科学技术研究、创新", ["推进秸秆综合利用科技成果转化应用", "推广应用秸秆综合利用新技术、新工艺和新设备", "开展秸秆综合利用技术培训"]⟩
theorem rule_3d3bfb6d609e_21 (x : Record) :
    review check_3d3bfb6d609e_21 x = .missing ↔ gap check_3d3bfb6d609e_21 x :=
  missing_iff check_3d3bfb6d609e_21 x
example : tests check_3d3bfb6d609e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第五条（节选）　绩效管理工作机构、绩效管理考评单位、绩效责任单位应当加强绩效管理全过程各环节的沟通配合，保障绩效管理工作有序推进。
并列两项任务
-/
def check_9e157b928472_5 : Rule := ⟨"绩效管理工作机构、绩效管理考评单位、绩效责任单位", "加强绩效管理全过程各环节的沟通配合", "保障绩效管理工作有序推进", []⟩
theorem rule_9e157b928472_5 (x : Record) :
    review check_9e157b928472_5 x = .missing ↔ gap check_9e157b928472_5 x :=
  missing_iff check_9e157b928472_5 x
example : tests check_9e157b928472_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十二条（节选）　绩效管理工作机构、绩效管理考评单位应当制定责任分解、任务推进、监测预警、督促整改等措施，实行监督管理。
并列两项任务
-/
def check_9e157b928472_12 : Rule := ⟨"绩效管理工作机构、绩效管理考评单位", "制定责任分解、任务推进、监测预警、督促整改等措施", "实行监督管理", []⟩
theorem rule_9e157b928472_12 (x : Record) :
    review check_9e157b928472_12 x = .missing ↔ gap check_9e157b928472_12 x :=
  missing_iff check_9e157b928472_12 x
example : tests check_9e157b928472_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对烟花爆竹销售、燃放监督管理工作的组织领导，统筹协调处理烟花爆竹销售、燃放管理工作中的重大事项。
并列两项任务
-/
def check_5d82162787d4_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对烟花爆竹销售、燃放监督管理工作的组织领导", "统筹协调处理烟花爆竹销售、燃放管理工作中的重大事项", []⟩
theorem rule_5d82162787d4_3 (x : Record) :
    review check_5d82162787d4_3 x = .missing ↔ gap check_5d82162787d4_3 x :=
  missing_iff check_5d82162787d4_3 x
example : tests check_5d82162787d4_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
