import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第一条（节选）　官井洋是我国著名的大黄鱼产卵场。
公共服务的适用对象、机构任务与政策范围
-/
-- 保护对象与原文指明的产卵场。第一项取「大黄鱼」这类主体或条件，第二项取「官井洋」这类对应事项。
def listedPair_2b5ab6ebacc1_1 (scope item : String) : Bool :=
  (["大黄鱼"] : List String).contains scope && (["官井洋"] : List String).contains item
theorem rule_2b5ab6ebacc1_1 (s i : String) :
    listedPair_2b5ab6ebacc1_1 s i = true ↔ s ∈ (["大黄鱼"] : List String) ∧ i ∈ (["官井洋"] : List String) := by
  simp only [listedPair_2b5ab6ebacc1_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2b5ab6ebacc1_1 "大黄鱼" "官井洋" = true := by decide
example : listedPair_2b5ab6ebacc1_1 "大黄鱼" "官井洋" = true := by decide
example : listedPair_2b5ab6ebacc1_1 "大黄鱼" "未列事项" = false := by decide
example : listedPair_2b5ab6ebacc1_1 "未列对象" "官井洋" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第三条（节选）　单位保卫工作的主要任务是：维护单位治安秩序，预防违法犯罪和治安灾害事故的发生，保护国家、集体和职工生命财产的安全。
公共服务的适用对象、机构任务与政策范围
-/
-- 主要工作目标。第一项取「单位保卫工作」这类主体或条件，第二项取「维护单位治安秩序」这类对应事项。
def listedPair_cb1dedc137d1_3 (scope item : String) : Bool :=
  (["单位保卫工作"] : List String).contains scope && (["维护单位治安秩序", "预防违法犯罪和治安灾害事故的发生"] : List String).contains item
theorem rule_cb1dedc137d1_3 (s i : String) :
    listedPair_cb1dedc137d1_3 s i = true ↔ s ∈ (["单位保卫工作"] : List String) ∧ i ∈ (["维护单位治安秩序", "预防违法犯罪和治安灾害事故的发生"] : List String) := by
  simp only [listedPair_cb1dedc137d1_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_3 "单位保卫工作" "维护单位治安秩序" = true := by decide
example : listedPair_cb1dedc137d1_3 "单位保卫工作" "预防违法犯罪和治安灾害事故的发生" = true := by decide
example : listedPair_cb1dedc137d1_3 "单位保卫工作" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_3 "未列对象" "预防违法犯罪和治安灾害事故的发生" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第九条（节选）　单位行政领导应结合任期目标责任制，部署保卫工作，做到业务活动与保卫工作同部署、同检查、同考核、同奖惩。
公共服务的适用对象、机构任务与政策范围
-/
-- 业务活动和保卫工作应当同步的事项。第一项取「单位行政领导」这类主体或条件，第二项取「同部署」这类对应事项。
def listedPair_cb1dedc137d1_9 (scope item : String) : Bool :=
  (["单位行政领导"] : List String).contains scope && (["同部署", "同检查", "同考核", "同奖惩"] : List String).contains item
theorem rule_cb1dedc137d1_9 (s i : String) :
    listedPair_cb1dedc137d1_9 s i = true ↔ s ∈ (["单位行政领导"] : List String) ∧ i ∈ (["同部署", "同检查", "同考核", "同奖惩"] : List String) := by
  simp only [listedPair_cb1dedc137d1_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_9 "单位行政领导" "同部署" = true := by decide
example : listedPair_cb1dedc137d1_9 "单位行政领导" "同奖惩" = true := by decide
example : listedPair_cb1dedc137d1_9 "单位行政领导" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_9 "未列对象" "同奖惩" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十一条（节选）　单位行政领导应定期组织人事、劳工、宣传、保卫、保密等部门，对职工进行法纪、安全、保密教育。
公共服务的适用对象、机构任务与政策范围
-/
-- 单位行政领导应定期组织开展的教育内容。第一项取「职工」这类主体或条件，第二项取「法纪」这类对应事项。
def listedPair_cb1dedc137d1_11 (scope item : String) : Bool :=
  (["职工"] : List String).contains scope && (["法纪", "安全", "保密"] : List String).contains item
theorem rule_cb1dedc137d1_11 (s i : String) :
    listedPair_cb1dedc137d1_11 s i = true ↔ s ∈ (["职工"] : List String) ∧ i ∈ (["法纪", "安全", "保密"] : List String) := by
  simp only [listedPair_cb1dedc137d1_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_11 "职工" "法纪" = true := by decide
example : listedPair_cb1dedc137d1_11 "职工" "保密" = true := by decide
example : listedPair_cb1dedc137d1_11 "职工" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_11 "未列对象" "保密" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十七条（节选）　单位保卫人员应忠于职守，履行职责，不徇私情，依法办事。
公共服务的适用对象、机构任务与政策范围
-/
-- 履职要求。第一项取「单位保卫人员」这类主体或条件，第二项取「忠于职守」这类对应事项。
def listedPair_cb1dedc137d1_17 (scope item : String) : Bool :=
  (["单位保卫人员"] : List String).contains scope && (["忠于职守", "履行职责", "不徇私情", "依法办事"] : List String).contains item
theorem rule_cb1dedc137d1_17 (s i : String) :
    listedPair_cb1dedc137d1_17 s i = true ↔ s ∈ (["单位保卫人员"] : List String) ∧ i ∈ (["忠于职守", "履行职责", "不徇私情", "依法办事"] : List String) := by
  simp only [listedPair_cb1dedc137d1_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_17 "单位保卫人员" "忠于职守" = true := by decide
example : listedPair_cb1dedc137d1_17 "单位保卫人员" "依法办事" = true := by decide
example : listedPair_cb1dedc137d1_17 "单位保卫人员" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_17 "未列对象" "依法办事" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十条（节选）　单位主管机关应组织单位搞好保卫工作，督促单位建立健全保卫工作制度，完善保卫工作体系。
公共服务的适用对象、机构任务与政策范围
-/
-- 主管机关的组织及督促职责。第一项取「单位主管机关」这类主体或条件，第二项取「组织单位搞好保卫工作」这类对应事项。
def listedPair_cb1dedc137d1_20 (scope item : String) : Bool :=
  (["单位主管机关"] : List String).contains scope && (["组织单位搞好保卫工作", "督促单位建立健全保卫工作制度"] : List String).contains item
theorem rule_cb1dedc137d1_20 (s i : String) :
    listedPair_cb1dedc137d1_20 s i = true ↔ s ∈ (["单位主管机关"] : List String) ∧ i ∈ (["组织单位搞好保卫工作", "督促单位建立健全保卫工作制度"] : List String) := by
  simp only [listedPair_cb1dedc137d1_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_20 "单位主管机关" "组织单位搞好保卫工作" = true := by decide
example : listedPair_cb1dedc137d1_20 "单位主管机关" "督促单位建立健全保卫工作制度" = true := by decide
example : listedPair_cb1dedc137d1_20 "单位主管机关" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_20 "未列对象" "督促单位建立健全保卫工作制度" = false := by decide

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第五条（节选）　出租人有依法出租房屋，收取租金，租赁期满收回自用或再出租的权利，有依法纳税及履行租赁合同约定的义务。
公共服务的适用对象、机构任务与政策范围
-/
-- 仅指权利事项，不含纳税及履约义务。第一项取「出租人」这类主体或条件，第二项取「依法出租房屋」这类对应事项。
def listedPair_6e78ac9ad7a7_5 (scope item : String) : Bool :=
  (["出租人"] : List String).contains scope && (["依法出租房屋", "收取租金", "租赁期满收回自用或再出租"] : List String).contains item
theorem rule_6e78ac9ad7a7_5 (s i : String) :
    listedPair_6e78ac9ad7a7_5 s i = true ↔ s ∈ (["出租人"] : List String) ∧ i ∈ (["依法出租房屋", "收取租金", "租赁期满收回自用或再出租"] : List String) := by
  simp only [listedPair_6e78ac9ad7a7_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6e78ac9ad7a7_5 "出租人" "依法出租房屋" = true := by decide
example : listedPair_6e78ac9ad7a7_5 "出租人" "租赁期满收回自用或再出租" = true := by decide
example : listedPair_6e78ac9ad7a7_5 "出租人" "未列事项" = false := by decide
example : listedPair_6e78ac9ad7a7_5 "未列对象" "租赁期满收回自用或再出租" = false := by decide

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十条（节选）　华侨投资者依法获得的税后收益和清算后的资金，可依法汇往境外。
公共服务的适用对象、机构任务与政策范围
-/
-- 以依法获得为前提，可依法汇往境外。第一项取「华侨投资者」这类主体或条件，第二项取「税后收益」这类对应事项。
def listedPair_00e72ec6a4c3_10 (scope item : String) : Bool :=
  (["华侨投资者"] : List String).contains scope && (["税后收益", "清算后的资金"] : List String).contains item
theorem rule_00e72ec6a4c3_10 (s i : String) :
    listedPair_00e72ec6a4c3_10 s i = true ↔ s ∈ (["华侨投资者"] : List String) ∧ i ∈ (["税后收益", "清算后的资金"] : List String) := by
  simp only [listedPair_00e72ec6a4c3_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00e72ec6a4c3_10 "华侨投资者" "税后收益" = true := by decide
example : listedPair_00e72ec6a4c3_10 "华侨投资者" "清算后的资金" = true := by decide
example : listedPair_00e72ec6a4c3_10 "华侨投资者" "未列事项" = false := by decide
example : listedPair_00e72ec6a4c3_10 "未列对象" "清算后的资金" = false := by decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十九条（节选）　加强全民健身对外交流合作，发挥本省地域优势，推进与港澳台、"海上丝绸之路"沿线地区开展特色健身赛事活动。
公共服务的适用对象、机构任务与政策范围
-/
-- 推进交流的对象，沿线限海上丝绸之路。第一项取「港澳台」这类主体或条件，第二项取「特色健身赛事活动」这类对应事项。
def listedPair_5c63d7728e3c_19 (scope item : String) : Bool :=
  (["港澳台", "沿线地区"] : List String).contains scope && (["特色健身赛事活动"] : List String).contains item
theorem rule_5c63d7728e3c_19 (s i : String) :
    listedPair_5c63d7728e3c_19 s i = true ↔ s ∈ (["港澳台", "沿线地区"] : List String) ∧ i ∈ (["特色健身赛事活动"] : List String) := by
  simp only [listedPair_5c63d7728e3c_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5c63d7728e3c_19 "港澳台" "特色健身赛事活动" = true := by decide
example : listedPair_5c63d7728e3c_19 "沿线地区" "特色健身赛事活动" = true := by decide
example : listedPair_5c63d7728e3c_19 "港澳台" "未列事项" = false := by decide
example : listedPair_5c63d7728e3c_19 "未列对象" "特色健身赛事活动" = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十九条（节选）　省、设区的市国防教育办公室应当从现役军人、退役军人、国家机关工作人员、离退休干部、宣传理论工作者和院校教师中，聘请国防教育兼职教员和组建国防教育讲师团，为普及和加强国防教育提供师资保障。
公共服务的适用对象、机构任务与政策范围
-/
-- 省与设区市教育办公室的师资选聘范围。第一项取「现役军人」这类主体或条件，第二项取「兼职教员」这类对应事项。
def listedPair_05f9d2d1a38a_29 (scope item : String) : Bool :=
  (["现役军人", "退役军人", "国家机关工作人员", "离退休干部", "宣传理论工作者", "院校教师"] : List String).contains scope && (["兼职教员", "讲师团"] : List String).contains item
theorem rule_05f9d2d1a38a_29 (s i : String) :
    listedPair_05f9d2d1a38a_29 s i = true ↔ s ∈ (["现役军人", "退役军人", "国家机关工作人员", "离退休干部", "宣传理论工作者", "院校教师"] : List String) ∧ i ∈ (["兼职教员", "讲师团"] : List String) := by
  simp only [listedPair_05f9d2d1a38a_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05f9d2d1a38a_29 "现役军人" "兼职教员" = true := by decide
example : listedPair_05f9d2d1a38a_29 "院校教师" "讲师团" = true := by decide
example : listedPair_05f9d2d1a38a_29 "现役军人" "未列事项" = false := by decide
example : listedPair_05f9d2d1a38a_29 "未列对象" "讲师团" = false := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第八条（节选）　矿山企业（含厂属矿山，下同）作业场所中的空气温度、噪声及粉尘等有毒有害物质应定期检测，超过国家标准或行业标准时，应采取防护措施。
公共服务的适用对象、机构任务与政策范围
-/
-- 作业场所须定期检测的项目。第一项取「矿山企业」这类主体或条件，第二项取「空气温度」这类对应事项。
def listedPair_536d3066d874_8 (scope item : String) : Bool :=
  (["矿山企业"] : List String).contains scope && (["空气温度", "噪声", "粉尘"] : List String).contains item
theorem rule_536d3066d874_8 (s i : String) :
    listedPair_536d3066d874_8 s i = true ↔ s ∈ (["矿山企业"] : List String) ∧ i ∈ (["空气温度", "噪声", "粉尘"] : List String) := by
  simp only [listedPair_536d3066d874_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_536d3066d874_8 "矿山企业" "空气温度" = true := by decide
example : listedPair_536d3066d874_8 "矿山企业" "粉尘" = true := by decide
example : listedPair_536d3066d874_8 "矿山企业" "未列事项" = false := by decide
example : listedPair_536d3066d874_8 "未列对象" "粉尘" = false := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第五条（节选）　省、设区的市、县（市、区）和乡（镇）、街道机关效能建设领导机构，领导本行政区域机关效能建设工作。
公共服务的适用对象、机构任务与政策范围
-/
-- 相应领导机构领导本行政区域内该项工作。第一项取「省」这类主体或条件，第二项取「机关效能建设工作」这类对应事项。
def listedPair_711703063382_5 (scope item : String) : Bool :=
  (["省", "设区的市", "县（市、区）", "乡（镇）", "街道"] : List String).contains scope && (["机关效能建设工作"] : List String).contains item
theorem rule_711703063382_5 (s i : String) :
    listedPair_711703063382_5 s i = true ↔ s ∈ (["省", "设区的市", "县（市、区）", "乡（镇）", "街道"] : List String) ∧ i ∈ (["机关效能建设工作"] : List String) := by
  simp only [listedPair_711703063382_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_711703063382_5 "省" "机关效能建设工作" = true := by decide
example : listedPair_711703063382_5 "街道" "机关效能建设工作" = true := by decide
example : listedPair_711703063382_5 "省" "未列事项" = false := by decide
example : listedPair_711703063382_5 "未列对象" "机关效能建设工作" = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第六条（节选）　林业生产经营者应当对其所有或者经营管理的林业植物及其产品做好有害生物防治工作，落实"谁经营、谁防治"的责任制度。
公共服务的适用对象、机构任务与政策范围
-/
-- 对所有或经营管理的对象承担防治责任。第一项取「林业生产经营者」这类主体或条件，第二项取「林业植物」这类对应事项。
def listedPair_cdf282c000bd_6 (scope item : String) : Bool :=
  (["林业生产经营者"] : List String).contains scope && (["林业植物", "产品"] : List String).contains item
theorem rule_cdf282c000bd_6 (s i : String) :
    listedPair_cdf282c000bd_6 s i = true ↔ s ∈ (["林业生产经营者"] : List String) ∧ i ∈ (["林业植物", "产品"] : List String) := by
  simp only [listedPair_cdf282c000bd_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cdf282c000bd_6 "林业生产经营者" "林业植物" = true := by decide
example : listedPair_cdf282c000bd_6 "林业生产经营者" "产品" = true := by decide
example : listedPair_cdf282c000bd_6 "林业生产经营者" "未列事项" = false := by decide
example : listedPair_cdf282c000bd_6 "未列对象" "产品" = false := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十五条（节选）　土地改革、合作化时期和"四固定"期间有关林木林地权属的其他有效凭证可以作为处理林木林地权属争议的参考。
公共服务的适用对象、机构任务与政策范围
-/
-- 相关时期其他有效凭证可以作为参考。第一项取「土地改革」这类主体或条件，第二项取「林木林地权属争议」这类对应事项。
def listedPair_4d05489d519a_15 (scope item : String) : Bool :=
  (["土地改革", "合作化时期", "四固定"] : List String).contains scope && (["林木林地权属争议"] : List String).contains item
theorem rule_4d05489d519a_15 (s i : String) :
    listedPair_4d05489d519a_15 s i = true ↔ s ∈ (["土地改革", "合作化时期", "四固定"] : List String) ∧ i ∈ (["林木林地权属争议"] : List String) := by
  simp only [listedPair_4d05489d519a_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4d05489d519a_15 "土地改革" "林木林地权属争议" = true := by decide
example : listedPair_4d05489d519a_15 "四固定" "林木林地权属争议" = true := by decide
example : listedPair_4d05489d519a_15 "土地改革" "未列事项" = false := by decide
example : listedPair_4d05489d519a_15 "未列对象" "林木林地权属争议" = false := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十七条（节选）　在武夷山世界遗产保护范围内，具有历史、艺术、科学价值的古建筑、纪念性建筑物、古文化遗址、古窑址、古墓葬、摩崖石刻等各类文物以及民俗、民间音乐舞蹈等传统文化，受本条例保护。
公共服务的适用对象、机构任务与政策范围
-/
-- 以符合原文价值限定为前提的受保护文物。第一项取「武夷山世界遗产保护范围」这类主体或条件，第二项取「古建筑」这类对应事项。
def listedPair_0bc4ca759e9e_17 (scope item : String) : Bool :=
  (["武夷山世界遗产保护范围"] : List String).contains scope && (["古建筑", "纪念性建筑物", "古文化遗址", "古窑址", "古墓葬", "摩崖石刻"] : List String).contains item
theorem rule_0bc4ca759e9e_17 (s i : String) :
    listedPair_0bc4ca759e9e_17 s i = true ↔ s ∈ (["武夷山世界遗产保护范围"] : List String) ∧ i ∈ (["古建筑", "纪念性建筑物", "古文化遗址", "古窑址", "古墓葬", "摩崖石刻"] : List String) := by
  simp only [listedPair_0bc4ca759e9e_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bc4ca759e9e_17 "武夷山世界遗产保护范围" "古建筑" = true := by decide
example : listedPair_0bc4ca759e9e_17 "武夷山世界遗产保护范围" "摩崖石刻" = true := by decide
example : listedPair_0bc4ca759e9e_17 "武夷山世界遗产保护范围" "未列事项" = false := by decide
example : listedPair_0bc4ca759e9e_17 "未列对象" "摩崖石刻" = false := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第三十二条（节选）　新建、改建公路应当按照规划将固定检测站点、技术监控设备作为公路附属设施一并列入工程预算，与公路主体工程同步设计、同步建设、同步验收运行。
公共服务的适用对象、机构任务与政策范围
-/
-- 按规划把所列公路附属设施列入预算。第一项取「新建」这类主体或条件，第二项取「工程预算」这类对应事项。
def listedPair_a068e8f87dec_32 (scope item : String) : Bool :=
  (["新建", "改建"] : List String).contains scope && (["工程预算"] : List String).contains item
theorem rule_a068e8f87dec_32 (s i : String) :
    listedPair_a068e8f87dec_32 s i = true ↔ s ∈ (["新建", "改建"] : List String) ∧ i ∈ (["工程预算"] : List String) := by
  simp only [listedPair_a068e8f87dec_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a068e8f87dec_32 "新建" "工程预算" = true := by decide
example : listedPair_a068e8f87dec_32 "改建" "工程预算" = true := by decide
example : listedPair_a068e8f87dec_32 "新建" "未列事项" = false := by decide
example : listedPair_a068e8f87dec_32 "未列对象" "工程预算" = false := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十五条（节选）　治理城市道路货物运输车辆超限超载适用《中华人民共和国道路交通安全法》《城市道路管理条例》，不适用本条例。
公共服务的适用对象、机构任务与政策范围
-/
-- 所列治理事项适用的其他规范，本条例排除。第一项取「城市道路货物运输车辆超限超载」这类主体或条件，第二项取「中华人民共和国道路交通安全法」这类对应事项。
def listedPair_a068e8f87dec_45 (scope item : String) : Bool :=
  (["城市道路货物运输车辆超限超载"] : List String).contains scope && (["中华人民共和国道路交通安全法", "城市道路管理条例"] : List String).contains item
theorem rule_a068e8f87dec_45 (s i : String) :
    listedPair_a068e8f87dec_45 s i = true ↔ s ∈ (["城市道路货物运输车辆超限超载"] : List String) ∧ i ∈ (["中华人民共和国道路交通安全法", "城市道路管理条例"] : List String) := by
  simp only [listedPair_a068e8f87dec_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a068e8f87dec_45 "城市道路货物运输车辆超限超载" "中华人民共和国道路交通安全法" = true := by decide
example : listedPair_a068e8f87dec_45 "城市道路货物运输车辆超限超载" "城市道路管理条例" = true := by decide
example : listedPair_a068e8f87dec_45 "城市道路货物运输车辆超限超载" "未列事项" = false := by decide
example : listedPair_a068e8f87dec_45 "未列对象" "城市道路管理条例" = false := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二十八条（节选）　渔业船舶经营者对其渔业船舶安全生产全面负责。船长对渔业船舶航行和作业的安全负直接责任。
公共服务的适用对象、机构任务与政策范围
-/
-- 渔业船舶船长对相应安全负直接责任。第一项取「船长」这类主体或条件，第二项取「航行」这类对应事项。
def listedPair_e15f6fdb746a_28 (scope item : String) : Bool :=
  (["船长"] : List String).contains scope && (["航行", "作业"] : List String).contains item
theorem rule_e15f6fdb746a_28 (s i : String) :
    listedPair_e15f6fdb746a_28 s i = true ↔ s ∈ (["船长"] : List String) ∧ i ∈ (["航行", "作业"] : List String) := by
  simp only [listedPair_e15f6fdb746a_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e15f6fdb746a_28 "船长" "航行" = true := by decide
example : listedPair_e15f6fdb746a_28 "船长" "作业" = true := by decide
example : listedPair_e15f6fdb746a_28 "船长" "未列事项" = false := by decide
example : listedPair_e15f6fdb746a_28 "未列对象" "作业" = false := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二十五条（节选）　燃气经营者受理用户用气申请，应当对用户的用气环境进行安全检查，发放用气手册，宣传使用常识，开展使用培训，指导安全使用燃气。
公共服务的适用对象、机构任务与政策范围
-/
-- 受理用气申请时的服务事项。第一项取「燃气经营者」这类主体或条件，第二项取「发放用气手册」这类对应事项。
def listedPair_1289ae3a3fe4_25 (scope item : String) : Bool :=
  (["燃气经营者"] : List String).contains scope && (["发放用气手册", "宣传使用常识", "开展使用培训"] : List String).contains item
theorem rule_1289ae3a3fe4_25 (s i : String) :
    listedPair_1289ae3a3fe4_25 s i = true ↔ s ∈ (["燃气经营者"] : List String) ∧ i ∈ (["发放用气手册", "宣传使用常识", "开展使用培训"] : List String) := by
  simp only [listedPair_1289ae3a3fe4_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1289ae3a3fe4_25 "燃气经营者" "发放用气手册" = true := by decide
example : listedPair_1289ae3a3fe4_25 "燃气经营者" "开展使用培训" = true := by decide
example : listedPair_1289ae3a3fe4_25 "燃气经营者" "未列事项" = false := by decide
example : listedPair_1289ae3a3fe4_25 "未列对象" "开展使用培训" = false := by decide

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第二条（节选）　爱国卫生工作是增强公众的社会卫生意识，消除危害健康因素，改善环境和生活质量，提高全民卫生素质和健康水平的社会性卫生活动。
公共服务的适用对象、机构任务与政策范围
-/
-- 社会性卫生活动的目标。第一项取「爱国卫生工作」这类主体或条件，第二项取「增强公众的社会卫生意识」这类对应事项。
def listedPair_25d68d00f837_2 (scope item : String) : Bool :=
  (["爱国卫生工作"] : List String).contains scope && (["增强公众的社会卫生意识", "消除危害健康因素", "改善环境和生活质量"] : List String).contains item
theorem rule_25d68d00f837_2 (s i : String) :
    listedPair_25d68d00f837_2 s i = true ↔ s ∈ (["爱国卫生工作"] : List String) ∧ i ∈ (["增强公众的社会卫生意识", "消除危害健康因素", "改善环境和生活质量"] : List String) := by
  simp only [listedPair_25d68d00f837_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_25d68d00f837_2 "爱国卫生工作" "增强公众的社会卫生意识" = true := by decide
example : listedPair_25d68d00f837_2 "爱国卫生工作" "改善环境和生活质量" = true := by decide
example : listedPair_25d68d00f837_2 "爱国卫生工作" "未列事项" = false := by decide
example : listedPair_25d68d00f837_2 "未列对象" "改善环境和生活质量" = false := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第三十七条（节选）　物业服务事项应当包括下列主要内容：（一）物业共用部位和共用设施设备的使用、管理和维护以及车位（库）、电梯、变配电房、发电机房、消防设施的日常安全管理；
公共服务的适用对象、机构任务与政策范围
-/
-- 物业服务主要内容中的事项。第一项取「物业共用部位」这类主体或条件，第二项取「使用」这类对应事项。
def listedPair_52156570acf2_37 (scope item : String) : Bool :=
  (["物业共用部位", "共用设施设备"] : List String).contains scope && (["使用", "管理", "维护"] : List String).contains item
theorem rule_52156570acf2_37 (s i : String) :
    listedPair_52156570acf2_37 s i = true ↔ s ∈ (["物业共用部位", "共用设施设备"] : List String) ∧ i ∈ (["使用", "管理", "维护"] : List String) := by
  simp only [listedPair_52156570acf2_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_52156570acf2_37 "物业共用部位" "使用" = true := by decide
example : listedPair_52156570acf2_37 "共用设施设备" "维护" = true := by decide
example : listedPair_52156570acf2_37 "物业共用部位" "未列事项" = false := by decide
example : listedPair_52156570acf2_37 "未列对象" "维护" = false := by decide

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第三条（节选）　常务委员会组成人员要努力学习马克思列宁主义、毛泽东思想和邓小平理论，学习党的方针、政策，学习宪法、法律、行政法规及本省地方性法规，掌握行使职权所必备的知识。
公共服务的适用对象、机构任务与政策范围
-/
-- 应学习的部分规范类别。第一项取「常务委员会组成人员」这类主体或条件，第二项取「宪法」这类对应事项。
def listedPair_8230a356aaac_3 (scope item : String) : Bool :=
  (["常务委员会组成人员"] : List String).contains scope && (["宪法", "法律", "行政法规"] : List String).contains item
theorem rule_8230a356aaac_3 (s i : String) :
    listedPair_8230a356aaac_3 s i = true ↔ s ∈ (["常务委员会组成人员"] : List String) ∧ i ∈ (["宪法", "法律", "行政法规"] : List String) := by
  simp only [listedPair_8230a356aaac_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8230a356aaac_3 "常务委员会组成人员" "宪法" = true := by decide
example : listedPair_8230a356aaac_3 "常务委员会组成人员" "行政法规" = true := by decide
example : listedPair_8230a356aaac_3 "常务委员会组成人员" "未列事项" = false := by decide
example : listedPair_8230a356aaac_3 "未列对象" "行政法规" = false := by decide

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第六条（节选）　加强闽台苗种、亲体繁殖和培育方面的合作与交流。鼓励、扶持台湾同胞投资者从事苗种、亲体的繁殖、培育和经营活动。
公共服务的适用对象、机构任务与政策范围
-/
-- 鼓励和扶持的苗种亲体相关投资领域。第一项取「台湾同胞投资者」这类主体或条件，第二项取「繁殖」这类对应事项。
def listedPair_5620425e5eb3_6 (scope item : String) : Bool :=
  (["台湾同胞投资者"] : List String).contains scope && (["繁殖", "培育", "经营活动"] : List String).contains item
theorem rule_5620425e5eb3_6 (s i : String) :
    listedPair_5620425e5eb3_6 s i = true ↔ s ∈ (["台湾同胞投资者"] : List String) ∧ i ∈ (["繁殖", "培育", "经营活动"] : List String) := by
  simp only [listedPair_5620425e5eb3_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5620425e5eb3_6 "台湾同胞投资者" "繁殖" = true := by decide
example : listedPair_5620425e5eb3_6 "台湾同胞投资者" "经营活动" = true := by decide
example : listedPair_5620425e5eb3_6 "台湾同胞投资者" "未列事项" = false := by decide
example : listedPair_5620425e5eb3_6 "未列对象" "经营活动" = false := by decide

end LocalLaw.Supplement
