import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立健全专利保护与促进工作机制、专利工作考核指标体系，加大专利事业投入，促进专利实施和产业化。
并列三项任务
-/
def check_d30c9db2523d_3 : Rule := ⟨"市、县（市、区）人民政府", "建立健全专利保护与促进工作机制、专利工作考核指标体系", "加大专利事业投入", ["促进专利实施和产业化"]⟩
theorem rule_d30c9db2523d_3 (x : Record) :
    review check_d30c9db2523d_3 x = .missing ↔ gap check_d30c9db2523d_3 x :=
  missing_iff check_d30c9db2523d_3 x
example : tests check_d30c9db2523d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第三十一条（节选）　承办单位应当建立内部督查制度，加强对代表建议、批评和意见办理工作的督促检查。
并列两项任务
-/
def check_a35e949f4005_31 : Rule := ⟨"承办单位", "建立内部督查制度", "加强对代表建议、批评和意见办理工作的督促检查", []⟩
theorem rule_a35e949f4005_31 (x : Record) :
    review check_a35e949f4005_31 x = .missing ↔ gap check_a35e949f4005_31 x :=
  missing_iff check_a35e949f4005_31 x
example : tests check_a35e949f4005_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立旱情监测网络，加强对干旱灾害的监测。
并列两项任务
-/
def check_7b43cc60864e_21 : Rule := ⟨"市、县（市、区）人民政府", "建立旱情监测网络", "加强对干旱灾害的监测", []⟩
theorem rule_7b43cc60864e_21 (x : Record) :
    review check_7b43cc60864e_21 x = .missing ↔ gap check_7b43cc60864e_21 x :=
  missing_iff check_7b43cc60864e_21 x
example : tests check_7b43cc60864e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当提高城镇污水收集率和处理率，组织制定并实施城镇污水集中处理设施建设规划，统筹建设城镇污水集中处理设施和配套管网。
并列三项任务
-/
def check_7b43cc60864e_27 : Rule := ⟨"市、县（市、区）人民政府", "提高城镇污水收集率和处理率", "组织制定并实施城镇污水集中处理设施建设规划", ["统筹建设城镇污水集中处理设施和配套管网"]⟩
theorem rule_7b43cc60864e_27 (x : Record) :
    review check_7b43cc60864e_27 x = .missing ↔ gap check_7b43cc60864e_27 x :=
  missing_iff check_7b43cc60864e_27 x
example : tests check_7b43cc60864e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十九条（节选）　市、沿海县（市、区）人民政府应当制定防治赤潮工作计划，加强赤潮信息管理和预警、预报工作。
并列两项任务
-/
def check_7b43cc60864e_39 : Rule := ⟨"市、沿海县（市、区）人民政府", "制定防治赤潮工作计划", "加强赤潮信息管理和预警、预报工作", []⟩
theorem rule_7b43cc60864e_39 (x : Record) :
    review check_7b43cc60864e_39 x = .missing ↔ gap check_7b43cc60864e_39 x :=
  missing_iff check_7b43cc60864e_39 x
example : tests check_7b43cc60864e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十条（节选）　市、沿海县（市、区）人民政府应当采取定期监测海洋环境质量等措施，加强对具有经济价值和遗传育种价值的海蚌、海带、花蛤等水产种质资源的主要生长繁育区域的保护。
并列两项任务
-/
def check_7b43cc60864e_40 : Rule := ⟨"市、沿海县（市、区）人民政府", "采取定期监测海洋环境质量等措施", "加强对具有经济价值和遗传育种价值的海蚌、海带、花蛤等水产种质资源的主要生长繁育区域的保护", []⟩
theorem rule_7b43cc60864e_40 (x : Record) :
    review check_7b43cc60864e_40 x = .missing ↔ gap check_7b43cc60864e_40 x :=
  missing_iff check_7b43cc60864e_40 x
example : tests check_7b43cc60864e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十一条（节选）　市、沿海县（市、区）人民政府应当统筹规划重点养殖海域的养殖生产，优化水产养殖空间布局。
并列两项任务
-/
def check_7b43cc60864e_41 : Rule := ⟨"市、沿海县（市、区）人民政府", "统筹规划重点养殖海域的养殖生产", "优化水产养殖空间布局", []⟩
theorem rule_7b43cc60864e_41 (x : Record) :
    review check_7b43cc60864e_41 x = .missing ↔ gap check_7b43cc60864e_41 x :=
  missing_iff check_7b43cc60864e_41 x
example : tests check_7b43cc60864e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第四条（节选）　市、县(市、区)、乡(镇)人民政府应当加强对农业技术推广的领导，组织、协调和监督有关部门和单位采取有效措施，促进农业技术推广。
并列三项任务
-/
def check_10ebe3a58610_4 : Rule := ⟨"市、县(市、区)、乡(镇)人民政府", "加强对农业技术推广的领导", "组织、协调和监督有关部门和单位采取有效措施", ["促进农业技术推广"]⟩
theorem rule_10ebe3a58610_4 (x : Record) :
    review check_10ebe3a58610_4 x = .missing ↔ gap check_10ebe3a58610_4 x :=
  missing_iff check_10ebe3a58610_4 x
example : tests check_10ebe3a58610_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十三条（节选）　市、区人民政府应当保护历史文化街区的整体风貌特色及空间形态，保护和修复三坊七巷的坊巷结构，保护和延续朱紫坊街区河坊一体的整体空间格局，保护和延续上下杭街区传统商业街巷、建筑、会馆的历史风貌。
并列四项任务
-/
def check_25f57fdafde8_23 : Rule := ⟨"市、区人民政府", "保护历史文化街区的整体风貌特色及空间形态", "保护和修复三坊七巷的坊巷结构", ["保护和延续朱紫坊街区河坊一体的整体空间格局", "保护和延续上下杭街区传统商业街巷、建筑、会馆的历史风貌"]⟩
theorem rule_25f57fdafde8_23 (x : Record) :
    review check_25f57fdafde8_23 x = .missing ↔ gap check_25f57fdafde8_23 x :=
  missing_iff check_25f57fdafde8_23 x
example : tests check_25f57fdafde8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持对古树名木保护的科学技术研究，推广应用科研成果，提高保护管理的科技水平。
并列三项任务
-/
def check_b3096f3b2d62_7 : Rule := ⟨"市、县（市、区）人民政府", "支持对古树名木保护的科学技术研究", "推广应用科研成果", ["提高保护管理的科技水平"]⟩
theorem rule_b3096f3b2d62_7 (x : Record) :
    review check_b3096f3b2d62_7 x = .missing ↔ gap check_b3096f3b2d62_7 x :=
  missing_iff check_b3096f3b2d62_7 x
example : tests check_b3096f3b2d62_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第九条（节选）　市、区人民政府应当普及狂犬病防治知识，加强依法养犬、文明养犬宣传教育。
并列两项任务
-/
def check_a9d12d9a9870_9 : Rule := ⟨"市、区人民政府", "普及狂犬病防治知识", "加强依法养犬、文明养犬宣传教育", []⟩
theorem rule_a9d12d9a9870_9 (x : Record) :
    review check_a9d12d9a9870_9 x = .missing ↔ gap check_a9d12d9a9870_9 x :=
  missing_iff check_a9d12d9a9870_9 x
example : tests check_a9d12d9a9870_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第十五条（节选）　住房和城乡建设行政主管部门应当加强对城市内河建设管理责任单位的监督检查，督促管理、养护责任的落实。
并列两项任务
-/
def check_4b6be2c98b9b_15 : Rule := ⟨"住房和城乡建设行政主管部门", "加强对城市内河建设管理责任单位的监督检查", "督促管理、养护责任的落实", []⟩
theorem rule_4b6be2c98b9b_15 (x : Record) :
    review check_4b6be2c98b9b_15 x = .missing ↔ gap check_4b6be2c98b9b_15 x :=
  missing_iff check_4b6be2c98b9b_15 x
example : tests check_4b6be2c98b9b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第二十条（节选）　市、县（区）人民政府应当制定城市内河文旅融合发展规划，加强资源统筹和宣传推介，推动城市内河相关文化产业和旅游业的发展。
并列三项任务
-/
def check_4b6be2c98b9b_20 : Rule := ⟨"市、县（区）人民政府", "制定城市内河文旅融合发展规划", "加强资源统筹和宣传推介", ["推动城市内河相关文化产业和旅游业的发展"]⟩
theorem rule_4b6be2c98b9b_20 (x : Record) :
    review check_4b6be2c98b9b_20 x = .missing ↔ gap check_4b6be2c98b9b_20 x :=
  missing_iff check_4b6be2c98b9b_20 x
example : tests check_4b6be2c98b9b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当宣传、普及大气污染防治科学知识和法律、法规，推广大气污染防治的先进技术和设备，鼓励公民、社会组织参与大气环境保护，引导社会资本投资发展大气污染防治事业。
并列四项任务
-/
def check_d6b2df6b6a33_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "宣传、普及大气污染防治科学知识和法律、法规", "推广大气污染防治的先进技术和设备", ["鼓励公民、社会组织参与大气环境保护", "引导社会资本投资发展大气污染防治事业"]⟩
theorem rule_d6b2df6b6a33_7 (x : Record) :
    review check_d6b2df6b6a33_7 x = .missing ↔ gap check_d6b2df6b6a33_7 x :=
  missing_iff check_d6b2df6b6a33_7 x
example : tests check_d6b2df6b6a33_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第八条（节选）　市、县（市、区）人民政府应当鼓励和扶持企业事业单位和其他生产经营者执行严于国家和省规定的大气污染物排放和控制标准，实施清洁能源替代等节能减污降碳改造措施。
并列两项任务
-/
def check_d6b2df6b6a33_8 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和扶持企业事业单位和其他生产经营者执行严于国家和省规定的大气污染物排放和控制标准", "实施清洁能源替代等节能减污降碳改造措施", []⟩
theorem rule_d6b2df6b6a33_8 (x : Record) :
    review check_d6b2df6b6a33_8 x = .missing ↔ gap check_d6b2df6b6a33_8 x :=
  missing_iff check_d6b2df6b6a33_8 x
example : tests check_d6b2df6b6a33_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第四条（节选）　市和有关县（市、区）人民政府应当加强寿山石雕刻技艺保护工作的领导，编制寿山石雕刻技艺保护专项规划，建立健全寿山石雕刻技艺保护工作机制，促进寿山石雕产业发展。
并列四项任务
-/
def check_23bec4089733_4 : Rule := ⟨"市和有关县（市、区）人民政府", "加强寿山石雕刻技艺保护工作的领导", "编制寿山石雕刻技艺保护专项规划", ["建立健全寿山石雕刻技艺保护工作机制", "促进寿山石雕产业发展"]⟩
theorem rule_23bec4089733_4 (x : Record) :
    review check_23bec4089733_4 x = .missing ↔ gap check_23bec4089733_4 x :=
  missing_iff check_23bec4089733_4 x
example : tests check_23bec4089733_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第九条（节选）　国家机关、企事业单位、社会团体和其他组织应当宣传志愿服务精神，鼓励和支持志愿服务活动。
并列两项任务
-/
def check_7493a0f21be0_9 : Rule := ⟨"国家机关、企事业单位、社会团体和其他组织", "宣传志愿服务精神", "鼓励和支持志愿服务活动", []⟩
theorem rule_7493a0f21be0_9 (x : Record) :
    review check_7493a0f21be0_9 x = .missing ↔ gap check_7493a0f21be0_9 x :=
  missing_iff check_7493a0f21be0_9 x
example : tests check_7493a0f21be0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立摩崖石刻保护志愿服务制度，培训指导志愿者参与摩崖石刻安全巡查、保护、宣传、讲解等活动。
并列两项任务
-/
def check_f727615c6232_8 : Rule := ⟨"市、县（市、区）人民政府", "建立摩崖石刻保护志愿服务制度", "培训指导志愿者参与摩崖石刻安全巡查、保护、宣传、讲解等活动", []⟩
theorem rule_f727615c6232_8 (x : Record) :
    review check_f727615c6232_8 x = .missing ↔ gap check_f727615c6232_8 x :=
  missing_iff check_f727615c6232_8 x
example : tests check_f727615c6232_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十一条（节选）　民政、财政、发展与改革等部门应当支持志愿服务孵化基地建设，促进志愿服务组织的发展。
并列两项任务
-/
def check_f90cb62a7e56_31 : Rule := ⟨"民政、财政、发展与改革等部门", "支持志愿服务孵化基地建设", "促进志愿服务组织的发展", []⟩
theorem rule_f90cb62a7e56_31 (x : Record) :
    review check_f90cb62a7e56_31 x = .missing ↔ gap check_f90cb62a7e56_31 x :=
  missing_iff check_f90cb62a7e56_31 x
example : tests check_f90cb62a7e56_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当充分发挥海丝史迹的桥梁纽带作用，加强与海上丝绸之路沿线国家和地区的交流与合作。
并列两项任务
-/
def check_04200050cec4_22 : Rule := ⟨"市、县（市、区）人民政府", "充分发挥海丝史迹的桥梁纽带作用", "加强与海上丝绸之路沿线国家和地区的交流与合作", []⟩
theorem rule_04200050cec4_22 (x : Record) :
    review check_04200050cec4_22 x = .missing ↔ gap check_04200050cec4_22 x :=
  missing_iff check_04200050cec4_22 x
example : tests check_04200050cec4_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强对海丝史迹名称、标识、品牌的建设和传播，推动相关商标和域名注册等知识产权保护工作。
并列两项任务
-/
def check_04200050cec4_25 : Rule := ⟨"市、县（市、区）人民政府", "加强对海丝史迹名称、标识、品牌的建设和传播", "推动相关商标和域名注册等知识产权保护工作", []⟩
theorem rule_04200050cec4_25 (x : Record) :
    review check_04200050cec4_25 x = .missing ↔ gap check_04200050cec4_25 x :=
  missing_iff check_04200050cec4_25 x
example : tests check_04200050cec4_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十四条（节选）　乡镇人民政府应当保障乡镇专职消防队营房建设、人员、装备和执勤管理所需经费，支持村级微型消防站建设。
并列两项任务
-/
def check_31bbeea1599a_34 : Rule := ⟨"乡镇人民政府", "保障乡镇专职消防队营房建设、人员、装备和执勤管理所需经费", "支持村级微型消防站建设", []⟩
theorem rule_31bbeea1599a_34 (x : Record) :
    review check_31bbeea1599a_34 x = .missing ↔ gap check_31bbeea1599a_34 x :=
  missing_iff check_31bbeea1599a_34 x
example : tests check_31bbeea1599a_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强湿地保护专业技术人才培养，支持开展湿地生态保护修复、生物多样性等方面的科学研究以及科技成果转化应用，提高湿地保护科学技术水平。
并列三项任务
-/
def check_39f63e2f1184_8 : Rule := ⟨"市、县（市、区）人民政府", "加强湿地保护专业技术人才培养", "支持开展湿地生态保护修复、生物多样性等方面的科学研究以及科技成果转化应用", ["提高湿地保护科学技术水平"]⟩
theorem rule_39f63e2f1184_8 (x : Record) :
    review check_39f63e2f1184_8 x = .missing ↔ gap check_39f63e2f1184_8 x :=
  missing_iff check_39f63e2f1184_8 x
example : tests check_39f63e2f1184_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立湿地保护志愿者制度，组织公众通过志愿服务等方式积极参与湿地保护活动。
并列两项任务
-/
def check_39f63e2f1184_10 : Rule := ⟨"市、县（市、区）人民政府", "建立湿地保护志愿者制度", "组织公众通过志愿服务等方式积极参与湿地保护活动", []⟩
theorem rule_39f63e2f1184_10 (x : Record) :
    review check_39f63e2f1184_10 x = .missing ↔ gap check_39f63e2f1184_10 x :=
  missing_iff check_39f63e2f1184_10 x
example : tests check_39f63e2f1184_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立湿地野生生物资源保护机制，加强珍稀水禽栖息地修复。
并列两项任务
-/
def check_39f63e2f1184_37 : Rule := ⟨"市、县（市、区）人民政府", "建立湿地野生生物资源保护机制", "加强珍稀水禽栖息地修复", []⟩
theorem rule_39f63e2f1184_37 (x : Record) :
    review check_39f63e2f1184_37 x = .missing ↔ gap check_39f63e2f1184_37 x :=
  missing_iff check_39f63e2f1184_37 x
example : tests check_39f63e2f1184_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十三条（节选）　市场监管、邮政管理部门应当督促企业执行绿色包装相关标准，促进快递包装物的减量化和循环使用。
并列两项任务
-/
def check_f7489d76a3d3_33 : Rule := ⟨"市场监管、邮政管理部门", "督促企业执行绿色包装相关标准", "促进快递包装物的减量化和循环使用", []⟩
theorem rule_f7489d76a3d3_33 (x : Record) :
    review check_f7489d76a3d3_33 x = .missing ↔ gap check_f7489d76a3d3_33 x :=
  missing_iff check_f7489d76a3d3_33 x
example : tests check_f7489d76a3d3_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十一条（节选）　酒店、餐饮、旅游、家政、环境卫生、物业管理、再生资源回收利用等相关行业协会应当制定本行业生活垃圾分类和减量工作方案并组织实施，开展本行业生活垃圾源头减量和分类的培训、技术指导、实施评价，引导、督促会员单位参与生活垃圾源头减量和分类活动。
并列三项任务
-/
def check_f7489d76a3d3_41 : Rule := ⟨"酒店、餐饮、旅游、家政、环境卫生、物业管理、再生资源回收利用等相关行业协会", "制定本行业生活垃圾分类和减量工作方案并组织实施", "开展本行业生活垃圾源头减量和分类的培训、技术指导、实施评价", ["引导、督促会员单位参与生活垃圾源头减量和分类活动"]⟩
theorem rule_f7489d76a3d3_41 (x : Record) :
    review check_f7489d76a3d3_41 x = .missing ↔ gap check_f7489d76a3d3_41 x :=
  missing_iff check_f7489d76a3d3_41 x
example : tests check_f7489d76a3d3_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十六条（节选）　各级工商业联合会、私营企业协会应当维护私营企业的合法权益，接受私营企业的投诉、咨询、协调有关投诉、咨询事项的处理。
并列两项任务
-/
def check_25865606be1a_26 : Rule := ⟨"各级工商业联合会、私营企业协会", "维护私营企业的合法权益", "接受私营企业的投诉、咨询、协调有关投诉、咨询事项的处理", []⟩
theorem rule_25865606be1a_26 (x : Record) :
    review check_25865606be1a_26 x = .missing ↔ gap check_25865606be1a_26 x :=
  missing_iff check_25865606be1a_26 x
example : tests check_25865606be1a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立科技工作联席会议制度，完善科学技术进步工作的协调机制，建立财政性资金设立的科学技术公共平台资源共享使用制度，促进科学技术资源的整合和有效利用。
并列四项任务
-/
def check_22c06a0b0122_5 : Rule := ⟨"市、县（市、区）人民政府", "建立科技工作联席会议制度", "完善科学技术进步工作的协调机制", ["建立财政性资金设立的科学技术公共平台资源共享使用制度", "促进科学技术资源的整合和有效利用"]⟩
theorem rule_22c06a0b0122_5 (x : Record) :
    review check_22c06a0b0122_5 x = .missing ↔ gap check_22c06a0b0122_5 x :=
  missing_iff check_22c06a0b0122_5 x
example : tests check_22c06a0b0122_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持本行政区域内的高新技术产业开发区、经济技术开发区、科技园、软件园等各类园区发展，优化基础设施配套，提高服务管理水平，发挥其集聚和辐射带动作用。
并列四项任务
-/
def check_22c06a0b0122_7 : Rule := ⟨"市、县（市、区）人民政府", "支持本行政区域内的高新技术产业开发区、经济技术开发区、科技园、软件园等各类园区发展", "优化基础设施配套", ["提高服务管理水平", "发挥其集聚和辐射带动作用"]⟩
theorem rule_22c06a0b0122_7 (x : Record) :
    review check_22c06a0b0122_7 x = .missing ↔ gap check_22c06a0b0122_7 x :=
  missing_iff check_22c06a0b0122_7 x
example : tests check_22c06a0b0122_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当优化公共设施利用，推动教育、卫生健康、文体活动等场所与老年教育场所的统筹使用。
并列两项任务
-/
def check_d7bf4fdee09a_21 : Rule := ⟨"市、县（市、区）人民政府", "优化公共设施利用", "推动教育、卫生健康、文体活动等场所与老年教育场所的统筹使用", []⟩
theorem rule_d7bf4fdee09a_21 (x : Record) :
    review check_d7bf4fdee09a_21 x = .missing ↔ gap check_d7bf4fdee09a_21 x :=
  missing_iff check_d7bf4fdee09a_21 x
example : tests check_d7bf4fdee09a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第四条（节选）　市和有关县（市、区）人民政府应当加强对脱胎漆器技艺保护工作的领导，编制脱胎漆器技艺保护专项规划，促进脱胎漆器技艺的传承和发展。
并列三项任务
-/
def check_2ad1c08051fc_4 : Rule := ⟨"市和有关县（市、区）人民政府", "加强对脱胎漆器技艺保护工作的领导", "编制脱胎漆器技艺保护专项规划", ["促进脱胎漆器技艺的传承和发展"]⟩
theorem rule_2ad1c08051fc_4 (x : Record) :
    review check_2ad1c08051fc_4 x = .missing ↔ gap check_2ad1c08051fc_4 x :=
  missing_iff check_2ad1c08051fc_4 x
example : tests check_2ad1c08051fc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第九条（节选）　县级以上人民政府有关部门、轨道交通运营单位应当开展轨道交通安全教育和宣传，提高社会公众安全意识。
并列两项任务
-/
def check_c1c8ed7b74ac_9 : Rule := ⟨"县级以上人民政府有关部门、轨道交通运营单位", "开展轨道交通安全教育和宣传", "提高社会公众安全意识", []⟩
theorem rule_c1c8ed7b74ac_9 (x : Record) :
    review check_c1c8ed7b74ac_9 x = .missing ↔ gap check_c1c8ed7b74ac_9 x :=
  missing_iff check_c1c8ed7b74ac_9 x
example : tests check_c1c8ed7b74ac_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第五条（节选）　市和有关县（市、区）人民政府应当加强对软木画技艺保护工作的领导，编制软木画技艺保护专项规划以及行动计划，扶持和促进软木画产业的传承发展。
并列三项任务
-/
def check_458bcebead27_5 : Rule := ⟨"市和有关县（市、区）人民政府", "加强对软木画技艺保护工作的领导", "编制软木画技艺保护专项规划以及行动计划", ["扶持和促进软木画产业的传承发展"]⟩
theorem rule_458bcebead27_5 (x : Record) :
    review check_458bcebead27_5 x = .missing ↔ gap check_458bcebead27_5 x :=
  missing_iff check_458bcebead27_5 x
example : tests check_458bcebead27_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对闽剧保护传承工作的组织和领导，建立工作协调机制，统筹协调本行政区域内闽剧保护传承工作。
并列三项任务
-/
def check_1087593c9d7e_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对闽剧保护传承工作的组织和领导", "建立工作协调机制", ["统筹协调本行政区域内闽剧保护传承工作"]⟩
theorem rule_1087593c9d7e_5 (x : Record) :
    review check_1087593c9d7e_5 x = .missing ↔ gap check_1087593c9d7e_5 x :=
  missing_iff check_1087593c9d7e_5 x
example : tests check_1087593c9d7e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十四条（节选）　市、县（市、区）文化等有关主管部门应当建立市场巡查责任制度和演出信息发布平台，加强对闽剧演出市场的监管，规范闽剧演出市场经营秩序。
并列三项任务
-/
def check_1087593c9d7e_14 : Rule := ⟨"市、县（市、区）文化等有关主管部门", "建立市场巡查责任制度和演出信息发布平台", "加强对闽剧演出市场的监管", ["规范闽剧演出市场经营秩序"]⟩
theorem rule_1087593c9d7e_14 (x : Record) :
    review check_1087593c9d7e_14 x = .missing ↔ gap check_1087593c9d7e_14 x :=
  missing_iff check_1087593c9d7e_14 x
example : tests check_1087593c9d7e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十八条（节选）　市、县（市、区）人民政府以及有关部门应当推进闽剧的理论研究和艺术交流，鼓励设立与闽剧艺术相关的社会科学研究项目，支持高等院校建立闽剧艺术研究机构。
并列三项任务
-/
def check_1087593c9d7e_18 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "推进闽剧的理论研究和艺术交流", "鼓励设立与闽剧艺术相关的社会科学研究项目", ["支持高等院校建立闽剧艺术研究机构"]⟩
theorem rule_1087593c9d7e_18 (x : Record) :
    review check_1087593c9d7e_18 x = .missing ↔ gap check_1087593c9d7e_18 x :=
  missing_iff check_1087593c9d7e_18 x
example : tests check_1087593c9d7e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十九条（节选）　农业、渔业行政主管部门和质量技术监督、工商、贸易、卫生等行政主管部门应当加强食用农产品质量安全检测网络建设，完善对食用农产品质量安全的监督检测。
并列两项任务
-/
def check_f6bc89bb9f93_19 : Rule := ⟨"农业、渔业行政主管部门和质量技术监督、工商、贸易、卫生等行政主管部门", "加强食用农产品质量安全检测网络建设", "完善对食用农产品质量安全的监督检测", []⟩
theorem rule_f6bc89bb9f93_19 (x : Record) :
    review check_f6bc89bb9f93_19 x = .missing ↔ gap check_f6bc89bb9f93_19 x :=
  missing_iff check_f6bc89bb9f93_19 x
example : tests check_f6bc89bb9f93_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
