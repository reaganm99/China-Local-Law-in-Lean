import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对农村自建房管理工作的组织领导，建立农村自建房管理工作联席会议制度，统筹研究解决工作中的重大问题；
并列三项任务
-/
def check_32cec86be6e9_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对农村自建房管理工作的组织领导", "建立农村自建房管理工作联席会议制度", ["统筹研究解决工作中的重大问题"]⟩
theorem rule_32cec86be6e9_3 (x : Record) :
    review check_32cec86be6e9_3 x = .missing ↔ gap check_32cec86be6e9_3 x :=
  missing_iff check_32cec86be6e9_3 x
example : tests check_32cec86be6e9_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十一条（节选）　市、县（市、区）人民政府应当统筹规划本行政区域各类固体废物利用、处置设施所需建设用地，优化固体废物集中贮存、填埋处置设施布局，加强固体废物利用和处置设施的监督管理。
并列三项任务
-/
def check_ed87aab0dcb2_11 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划本行政区域各类固体废物利用、处置设施所需建设用地", "优化固体废物集中贮存、填埋处置设施布局", ["加强固体废物利用和处置设施的监督管理"]⟩
theorem rule_ed87aab0dcb2_11 (x : Record) :
    review check_ed87aab0dcb2_11 x = .missing ↔ gap check_ed87aab0dcb2_11 x :=
  missing_iff check_ed87aab0dcb2_11 x
example : tests check_ed87aab0dcb2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立城市生活垃圾分类投放、分类收集、分类运输、分类处理管理系统，提高综合利用和无害化处置水平。
并列两项任务
-/
def check_266a91480f88_4 : Rule := ⟨"市、县（市、区）人民政府", "建立城市生活垃圾分类投放、分类收集、分类运输、分类处理管理系统", "提高综合利用和无害化处置水平", []⟩
theorem rule_266a91480f88_4 (x : Record) :
    review check_266a91480f88_4 x = .missing ↔ gap check_266a91480f88_4 x :=
  missing_iff check_266a91480f88_4 x
example : tests check_266a91480f88_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第六条（节选）　市、县（市、区）人民政府以及有关部门、街道办事处、居民委员会应当组织开展生活垃圾科学分类宣传活动，引导和培养公众养成生活垃圾分类习惯。
并列两项任务
-/
def check_266a91480f88_6 : Rule := ⟨"市、县（市、区）人民政府以及有关部门、街道办事处、居民委员会", "组织开展生活垃圾科学分类宣传活动", "引导和培养公众养成生活垃圾分类习惯", []⟩
theorem rule_266a91480f88_6 (x : Record) :
    review check_266a91480f88_6 x = .missing ↔ gap check_266a91480f88_6 x :=
  missing_iff check_266a91480f88_6 x
example : tests check_266a91480f88_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立健全大气污染防治协调机制，明确大气污染防治协调机构，加强整体统筹协调。
并列三项任务
-/
def check_65fbfef5b1cd_5 : Rule := ⟨"市、县（市、区）人民政府", "建立健全大气污染防治协调机制", "明确大气污染防治协调机构", ["加强整体统筹协调"]⟩
theorem rule_65fbfef5b1cd_5 (x : Record) :
    review check_65fbfef5b1cd_5 x = .missing ↔ gap check_65fbfef5b1cd_5 x :=
  missing_iff check_65fbfef5b1cd_5 x
example : tests check_65fbfef5b1cd_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强大气环境保护宣传、教育工作，鼓励基层群众性组织、社会组织、新闻媒体开展大气污染防治法律法规和科学知识普及工作，提高公众的大气环境保护意识。
并列三项任务
-/
def check_65fbfef5b1cd_7 : Rule := ⟨"市、县（市、区）人民政府", "加强大气环境保护宣传、教育工作", "鼓励基层群众性组织、社会组织、新闻媒体开展大气污染防治法律法规和科学知识普及工作", ["提高公众的大气环境保护意识"]⟩
theorem rule_65fbfef5b1cd_7 (x : Record) :
    review check_65fbfef5b1cd_7 x = .missing ↔ gap check_65fbfef5b1cd_7 x :=
  missing_iff check_65fbfef5b1cd_7 x
example : tests check_65fbfef5b1cd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立并逐步完善民用优质煤采购、储存、供应机制，保障民用优质煤供应。
并列两项任务
-/
def check_65fbfef5b1cd_14 : Rule := ⟨"市、县（市、区）人民政府", "建立并逐步完善民用优质煤采购、储存、供应机制", "保障民用优质煤供应", []⟩
theorem rule_65fbfef5b1cd_14 (x : Record) :
    review check_65fbfef5b1cd_14 x = .missing ↔ gap check_65fbfef5b1cd_14 x :=
  missing_iff check_65fbfef5b1cd_14 x
example : tests check_65fbfef5b1cd_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十三条（节选）　市、县（市、区）人民政府应当整合扬尘污染防治信息资源，加强网络化、数字化建设，推进扬尘污染防治监测网络和数字化管理的信息共享。
并列三项任务
-/
def check_3aa44e4adc25_13 : Rule := ⟨"市、县（市、区）人民政府", "整合扬尘污染防治信息资源", "加强网络化、数字化建设", ["推进扬尘污染防治监测网络和数字化管理的信息共享"]⟩
theorem rule_3aa44e4adc25_13 (x : Record) :
    review check_3aa44e4adc25_13 x = .missing ↔ gap check_3aa44e4adc25_13 x :=
  missing_iff check_3aa44e4adc25_13 x
example : tests check_3aa44e4adc25_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立桑干河流域生态修复与保护多元化投融资机制，鼓励和支持社会资本参与流域生态修复与保护项目。
并列两项任务
-/
def check_adbd0f335c7d_7 : Rule := ⟨"市、县（市、区）人民政府", "建立桑干河流域生态修复与保护多元化投融资机制", "鼓励和支持社会资本参与流域生态修复与保护项目", []⟩
theorem rule_adbd0f335c7d_7 (x : Record) :
    review check_adbd0f335c7d_7 x = .missing ↔ gap check_adbd0f335c7d_7 x :=
  missing_iff check_adbd0f335c7d_7 x
example : tests check_adbd0f335c7d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立并实施流域生态保护责任制，保护流域生态环境，提高流域生态承载能力。
并列三项任务
-/
def check_adbd0f335c7d_28 : Rule := ⟨"市、县（市、区）人民政府", "建立并实施流域生态保护责任制", "保护流域生态环境", ["提高流域生态承载能力"]⟩
theorem rule_adbd0f335c7d_28 (x : Record) :
    review check_adbd0f335c7d_28 x = .missing ↔ gap check_adbd0f335c7d_28 x :=
  missing_iff check_adbd0f335c7d_28 x
example : tests check_adbd0f335c7d_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当推进雨污合流制排水管网分流改造、污水管网混错接改造、管网更新、破损修复改造等工程，实施清污分流，提升生活污水集中收集效能。
并列三项任务
-/
def check_adbd0f335c7d_39 : Rule := ⟨"市、县（市、区）人民政府", "推进雨污合流制排水管网分流改造、污水管网混错接改造、管网更新、破损修复改造等工程", "实施清污分流", ["提升生活污水集中收集效能"]⟩
theorem rule_adbd0f335c7d_39 (x : Record) :
    review check_adbd0f335c7d_39 x = .missing ↔ gap check_adbd0f335c7d_39 x :=
  missing_iff check_adbd0f335c7d_39 x
example : tests check_adbd0f335c7d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当完善流域生态环境监测体系，保障流域生态环境监测和调查评价所需经费，健全流域生态环境调查和资源环境承载能力预警机制。
并列三项任务
-/
def check_adbd0f335c7d_45 : Rule := ⟨"市、县（市、区）人民政府", "完善流域生态环境监测体系", "保障流域生态环境监测和调查评价所需经费", ["健全流域生态环境调查和资源环境承载能力预警机制"]⟩
theorem rule_adbd0f335c7d_45 (x : Record) :
    review check_adbd0f335c7d_45 x = .missing ↔ gap check_adbd0f335c7d_45 x :=
  missing_iff check_adbd0f335c7d_45 x
example : tests check_adbd0f335c7d_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立护林组织，明确其护林工作职责和任务。
并列两项任务
-/
def check_dc6d3b0dbf17_11 : Rule := ⟨"市、县（市、区）人民政府", "建立护林组织", "明确其护林工作职责和任务", []⟩
theorem rule_dc6d3b0dbf17_11 (x : Record) :
    review check_dc6d3b0dbf17_11 x = .missing ↔ gap check_dc6d3b0dbf17_11 x :=
  missing_iff check_dc6d3b0dbf17_11 x
example : tests check_dc6d3b0dbf17_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十二条（节选）　市、县（市、区）人民政府林业主管部门应当组织、督促公益林经营者采取林分改造、森林抚育等措施，提高公益林质量和生态服务功能。
并列两项任务
-/
def check_dc6d3b0dbf17_22 : Rule := ⟨"市、县（市、区）人民政府林业主管部门", "组织、督促公益林经营者采取林分改造、森林抚育等措施", "提高公益林质量和生态服务功能", []⟩
theorem rule_dc6d3b0dbf17_22 (x : Record) :
    review check_dc6d3b0dbf17_22 x = .missing ↔ gap check_dc6d3b0dbf17_22 x :=
  missing_iff check_dc6d3b0dbf17_22 x
example : tests check_dc6d3b0dbf17_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励公民、法人和其他组织捐赠资金参与湿地公园保护活动，鼓励和支持单位和个人从事与湿地公园保护相关的科研、教育、宣传等活动。
并列两项任务
-/
def check_e0fcf0415bfe_7 : Rule := ⟨"市、县（市、区）人民政府", "鼓励公民、法人和其他组织捐赠资金参与湿地公园保护活动", "鼓励和支持单位和个人从事与湿地公园保护相关的科研、教育、宣传等活动", []⟩
theorem rule_e0fcf0415bfe_7 (x : Record) :
    review check_e0fcf0415bfe_7 x = .missing ↔ gap check_e0fcf0415bfe_7 x :=
  missing_iff check_e0fcf0415bfe_7 x
example : tests check_e0fcf0415bfe_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十五条（节选）　市、县（市、区）人民政府及其相关部门和乡（镇）人民政府应当加强湿地公园内的植树造林和林业有害生物监测防治工作，保护植被和动植物物种的生长栖息条件。
并列两项任务
-/
def check_e0fcf0415bfe_15 : Rule := ⟨"市、县（市、区）人民政府及其相关部门和乡（镇）人民政府", "加强湿地公园内的植树造林和林业有害生物监测防治工作", "保护植被和动植物物种的生长栖息条件", []⟩
theorem rule_e0fcf0415bfe_15 (x : Record) :
    review check_e0fcf0415bfe_15 x = .missing ↔ gap check_e0fcf0415bfe_15 x :=
  missing_iff check_e0fcf0415bfe_15 x
example : tests check_e0fcf0415bfe_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第八条（节选）　市人民政府应当建立神头泉域水资源保护联席会议制度，实行泉域保护联动工作机制，统筹协调泉域保护与管理工作的重大事项。
并列三项任务
-/
def check_06ea2ab4fc2d_8 : Rule := ⟨"市人民政府", "建立神头泉域水资源保护联席会议制度", "实行泉域保护联动工作机制", ["统筹协调泉域保护与管理工作的重大事项"]⟩
theorem rule_06ea2ab4fc2d_8 (x : Record) :
    review check_06ea2ab4fc2d_8 x = .missing ↔ gap check_06ea2ab4fc2d_8 x :=
  missing_iff check_06ea2ab4fc2d_8 x
example : tests check_06ea2ab4fc2d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建设城镇中水、污水、垃圾集中收集、运输和无害化处置设施，保障水环境安全。
并列两项任务
-/
def check_98f323d8612d_20 : Rule := ⟨"市、县（市、区）人民政府", "建设城镇中水、污水、垃圾集中收集、运输和无害化处置设施", "保障水环境安全", []⟩
theorem rule_98f323d8612d_20 (x : Record) :
    review check_98f323d8612d_20 x = .missing ↔ gap check_98f323d8612d_20 x :=
  missing_iff check_98f323d8612d_20 x
example : tests check_98f323d8612d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
