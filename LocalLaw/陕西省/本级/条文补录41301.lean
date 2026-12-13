import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十六条（节选）　主席团设办公室，作为主席团的办事机构。
制度、人员、事项和地区的法定对应
-/
-- 主席团设立的办事机构。第一项取「主席团」这类主体或条件，第二项取「办公室」这类对应事项。
def listedPair_3a51a5bc3d4f_26 (scope item : String) : Bool :=
  (["主席团"] : List String).contains scope && (["办公室"] : List String).contains item
theorem rule_3a51a5bc3d4f_26 (s i : String) :
    listedPair_3a51a5bc3d4f_26 s i = true ↔ s ∈ (["主席团"] : List String) ∧ i ∈ (["办公室"] : List String) := by
  simp only [listedPair_3a51a5bc3d4f_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3a51a5bc3d4f_26 "主席团" "办公室" = true := by decide
example : listedPair_3a51a5bc3d4f_26 "主席团" "办公室" = true := by decide
example : listedPair_3a51a5bc3d4f_26 "主席团" "未列事项" = false := by decide
example : listedPair_3a51a5bc3d4f_26 "未列对象" "办公室" = false := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第三十条（节选）　省人民代表大会常务委员会通过的决定和任免职人员名单，在《陕西省人民代表大会常务委员会公报》、《陕西日报》和陕西人大网上公布。
制度、人员、事项和地区的法定对应
-/
-- 省人大常委会通过后公布的载体。第一项取「决定」这类主体或条件，第二项取「陕西省人民代表大会常务委员会公报」这类对应事项。
def listedPair_c57462ae784f_30 (scope item : String) : Bool :=
  (["决定", "任免职人员名单"] : List String).contains scope && (["陕西省人民代表大会常务委员会公报", "陕西日报", "陕西人大网"] : List String).contains item
theorem rule_c57462ae784f_30 (s i : String) :
    listedPair_c57462ae784f_30 s i = true ↔ s ∈ (["决定", "任免职人员名单"] : List String) ∧ i ∈ (["陕西省人民代表大会常务委员会公报", "陕西日报", "陕西人大网"] : List String) := by
  simp only [listedPair_c57462ae784f_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c57462ae784f_30 "决定" "陕西省人民代表大会常务委员会公报" = true := by decide
example : listedPair_c57462ae784f_30 "任免职人员名单" "陕西人大网" = true := by decide
example : listedPair_c57462ae784f_30 "决定" "未列事项" = false := by decide
example : listedPair_c57462ae784f_30 "未列对象" "陕西人大网" = false := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第六十八条（节选）　鼓励企业在健康监测、康复护理、辅助器具、智能看护、应急救援、食品药品等领域，推进老年人适用产品和技术的研发、创新和应用，提高老年人适用产品的供给质量和水平。
制度、人员、事项和地区的法定对应
-/
-- 鼓励开发适老产品和技术的领域。第一项取「企业」这类主体或条件，第二项取「健康监测」这类对应事项。
def listedPair_a2b3d4085241_68 (scope item : String) : Bool :=
  (["企业"] : List String).contains scope && (["健康监测", "康复护理", "辅助器具", "智能看护", "应急救援", "食品药品"] : List String).contains item
theorem rule_a2b3d4085241_68 (s i : String) :
    listedPair_a2b3d4085241_68 s i = true ↔ s ∈ (["企业"] : List String) ∧ i ∈ (["健康监测", "康复护理", "辅助器具", "智能看护", "应急救援", "食品药品"] : List String) := by
  simp only [listedPair_a2b3d4085241_68, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a2b3d4085241_68 "企业" "健康监测" = true := by decide
example : listedPair_a2b3d4085241_68 "企业" "食品药品" = true := by decide
example : listedPair_a2b3d4085241_68 "企业" "未列事项" = false := by decide
example : listedPair_a2b3d4085241_68 "未列对象" "食品药品" = false := by decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第九条（节选）　碘缺乏病的防治采取食用碘盐为主的措施；
制度、人员、事项和地区的法定对应
-/
-- 原文首项公共卫生政策对应，不涉及个体建议。第一项取「碘缺乏病」这类主体或条件，第二项取「食用碘盐」这类对应事项。
def listedPair_b07df037f05a_9 (scope item : String) : Bool :=
  (["碘缺乏病"] : List String).contains scope && (["食用碘盐"] : List String).contains item
theorem rule_b07df037f05a_9 (s i : String) :
    listedPair_b07df037f05a_9 s i = true ↔ s ∈ (["碘缺乏病"] : List String) ∧ i ∈ (["食用碘盐"] : List String) := by
  simp only [listedPair_b07df037f05a_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b07df037f05a_9 "碘缺乏病" "食用碘盐" = true := by decide
example : listedPair_b07df037f05a_9 "碘缺乏病" "食用碘盐" = true := by decide
example : listedPair_b07df037f05a_9 "碘缺乏病" "未列事项" = false := by decide
example : listedPair_b07df037f05a_9 "未列对象" "食用碘盐" = false := by decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十条（节选）　大骨节病、克山病的防治采取改换水源、改善饮食结构和卫生条件等综合措施。
制度、人员、事项和地区的法定对应
-/
-- 原文公共卫生政策的适用范围。第一项取「大骨节病」这类主体或条件，第二项取「改换水源」这类对应事项。
def listedPair_b07df037f05a_10 (scope item : String) : Bool :=
  (["大骨节病", "克山病"] : List String).contains scope && (["改换水源", "改善饮食结构和卫生条件"] : List String).contains item
theorem rule_b07df037f05a_10 (s i : String) :
    listedPair_b07df037f05a_10 s i = true ↔ s ∈ (["大骨节病", "克山病"] : List String) ∧ i ∈ (["改换水源", "改善饮食结构和卫生条件"] : List String) := by
  simp only [listedPair_b07df037f05a_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b07df037f05a_10 "大骨节病" "改换水源" = true := by decide
example : listedPair_b07df037f05a_10 "克山病" "改善饮食结构和卫生条件" = true := by decide
example : listedPair_b07df037f05a_10 "大骨节病" "未列事项" = false := by decide
example : listedPair_b07df037f05a_10 "未列对象" "改善饮食结构和卫生条件" = false := by decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十一条（节选）　饮水型地方性氟、砷中毒的防治采取改水降氟、砷的措施，燃煤污染型地方性氟、砷中毒的防治采取控制高氟、砷石煤生活燃用的措施。
制度、人员、事项和地区的法定对应
-/
-- 限饮水型地方性氟砷中毒防治的治理方向。第一项取「饮水型」这类主体或条件，第二项取「改水」这类对应事项。
def listedPair_b07df037f05a_11 (scope item : String) : Bool :=
  (["饮水型"] : List String).contains scope && (["改水"] : List String).contains item
theorem rule_b07df037f05a_11 (s i : String) :
    listedPair_b07df037f05a_11 s i = true ↔ s ∈ (["饮水型"] : List String) ∧ i ∈ (["改水"] : List String) := by
  simp only [listedPair_b07df037f05a_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b07df037f05a_11 "饮水型" "改水" = true := by decide
example : listedPair_b07df037f05a_11 "饮水型" "改水" = true := by decide
example : listedPair_b07df037f05a_11 "饮水型" "未列事项" = false := by decide
example : listedPair_b07df037f05a_11 "未列对象" "改水" = false := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第七条（节选）　地下管线产权单位和由政府投资建设的管线管理使用单位（以下简称地下管线产权、管理单位），负责所属地下管线及其附属设施的日常管理和维护工作，及时修复破损、老化、缺失的地下管线及其附属设施。
制度、人员、事项和地区的法定对应
-/
-- 对应所属管线及其附属设施，管理使用单位限政府投资管线。第一项取「地下管线产权单位」这类主体或条件，第二项取「日常管理」这类对应事项。
def listedPair_9243aba48f93_7 (scope item : String) : Bool :=
  (["地下管线产权单位", "管线管理使用单位"] : List String).contains scope && (["日常管理", "维护"] : List String).contains item
theorem rule_9243aba48f93_7 (s i : String) :
    listedPair_9243aba48f93_7 s i = true ↔ s ∈ (["地下管线产权单位", "管线管理使用单位"] : List String) ∧ i ∈ (["日常管理", "维护"] : List String) := by
  simp only [listedPair_9243aba48f93_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9243aba48f93_7 "地下管线产权单位" "日常管理" = true := by decide
example : listedPair_9243aba48f93_7 "管线管理使用单位" "维护" = true := by decide
example : listedPair_9243aba48f93_7 "地下管线产权单位" "未列事项" = false := by decide
example : listedPair_9243aba48f93_7 "未列对象" "维护" = false := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十二条（节选）　一九九八年六月三十日以前退休的人员，基本养老金仍按国家和本省原规定的退休费计发标准执行。
制度、人员、事项和地区的法定对应
-/
-- 基本养老金继续适用的国家及本省计发标准。第一项取「一九九八年六月三十日以前退休的人员」这类主体或条件，第二项取「原规定的退休费计发标准」这类对应事项。
def listedPair_2445d4f8a228_32 (scope item : String) : Bool :=
  (["一九九八年六月三十日以前退休的人员"] : List String).contains scope && (["原规定的退休费计发标准"] : List String).contains item
theorem rule_2445d4f8a228_32 (s i : String) :
    listedPair_2445d4f8a228_32 s i = true ↔ s ∈ (["一九九八年六月三十日以前退休的人员"] : List String) ∧ i ∈ (["原规定的退休费计发标准"] : List String) := by
  simp only [listedPair_2445d4f8a228_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2445d4f8a228_32 "一九九八年六月三十日以前退休的人员" "原规定的退休费计发标准" = true := by decide
example : listedPair_2445d4f8a228_32 "一九九八年六月三十日以前退休的人员" "原规定的退休费计发标准" = true := by decide
example : listedPair_2445d4f8a228_32 "一九九八年六月三十日以前退休的人员" "未列事项" = false := by decide
example : listedPair_2445d4f8a228_32 "未列对象" "原规定的退休费计发标准" = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第二十三条（节选）　新闻、出版、广播、电影、电视、文化等部门应当协助开展人民防空宣传教育。
制度、人员、事项和地区的法定对应
-/
-- 有关部门承担协助职责。第一项取「新闻」这类主体或条件，第二项取「人民防空宣传教育」这类对应事项。
def listedPair_b125842349c3_23 (scope item : String) : Bool :=
  (["新闻", "出版", "广播", "电影", "电视", "文化"] : List String).contains scope && (["人民防空宣传教育"] : List String).contains item
theorem rule_b125842349c3_23 (s i : String) :
    listedPair_b125842349c3_23 s i = true ↔ s ∈ (["新闻", "出版", "广播", "电影", "电视", "文化"] : List String) ∧ i ∈ (["人民防空宣传教育"] : List String) := by
  simp only [listedPair_b125842349c3_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b125842349c3_23 "新闻" "人民防空宣传教育" = true := by decide
example : listedPair_b125842349c3_23 "文化" "人民防空宣传教育" = true := by decide
example : listedPair_b125842349c3_23 "新闻" "未列事项" = false := by decide
example : listedPair_b125842349c3_23 "未列对象" "人民防空宣传教育" = false := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十五条（节选）　未成年人保护相关协会通过建立健全、推广未成年人保护相关标准及培训专业人才等方式，履行未成年人保护的社会责任，提高未成年人保护水平。
制度、人员、事项和地区的法定对应
-/
-- 履行社会责任的方式。第一项取「未成年人保护相关协会」这类主体或条件，第二项取「推广未成年人保护相关标准」这类对应事项。
def listedPair_22c5cd8c48b6_35 (scope item : String) : Bool :=
  (["未成年人保护相关协会"] : List String).contains scope && (["推广未成年人保护相关标准", "培训专业人才"] : List String).contains item
theorem rule_22c5cd8c48b6_35 (s i : String) :
    listedPair_22c5cd8c48b6_35 s i = true ↔ s ∈ (["未成年人保护相关协会"] : List String) ∧ i ∈ (["推广未成年人保护相关标准", "培训专业人才"] : List String) := by
  simp only [listedPair_22c5cd8c48b6_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_22c5cd8c48b6_35 "未成年人保护相关协会" "推广未成年人保护相关标准" = true := by decide
example : listedPair_22c5cd8c48b6_35 "未成年人保护相关协会" "培训专业人才" = true := by decide
example : listedPair_22c5cd8c48b6_35 "未成年人保护相关协会" "未列事项" = false := by decide
example : listedPair_22c5cd8c48b6_35 "未列对象" "培训专业人才" = false := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三条（节选）　对残疾军人、因公致残人员以及其他为维护国家和人民利益致残的人员实行特别保障，给予抚恤和优待。
制度、人员、事项和地区的法定对应
-/
-- 享受特别保障的对象。第一项取「残疾军人」这类主体或条件，第二项取「抚恤」这类对应事项。
def listedPair_bed25dc007e5_3 (scope item : String) : Bool :=
  (["残疾军人", "因公致残人员", "其他为维护国家和人民利益致残的人员"] : List String).contains scope && (["抚恤", "优待"] : List String).contains item
theorem rule_bed25dc007e5_3 (s i : String) :
    listedPair_bed25dc007e5_3 s i = true ↔ s ∈ (["残疾军人", "因公致残人员", "其他为维护国家和人民利益致残的人员"] : List String) ∧ i ∈ (["抚恤", "优待"] : List String) := by
  simp only [listedPair_bed25dc007e5_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed25dc007e5_3 "残疾军人" "抚恤" = true := by decide
example : listedPair_bed25dc007e5_3 "其他为维护国家和人民利益致残的人员" "优待" = true := by decide
example : listedPair_bed25dc007e5_3 "残疾军人" "未列事项" = false := by decide
example : listedPair_bed25dc007e5_3 "未列对象" "优待" = false := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十六条（节选）　高速公路沿车辆行驶方向最右侧车道与护栏之间部分为应急车道。
制度、人员、事项和地区的法定对应
-/
-- 沿高速公路行驶方向的车道归类。第一项取「最右侧车道与护栏之间部分」这类主体或条件，第二项取「应急车道」这类对应事项。
def listedPair_d4eb0b0ee6bd_56 (scope item : String) : Bool :=
  (["最右侧车道与护栏之间部分"] : List String).contains scope && (["应急车道"] : List String).contains item
theorem rule_d4eb0b0ee6bd_56 (s i : String) :
    listedPair_d4eb0b0ee6bd_56 s i = true ↔ s ∈ (["最右侧车道与护栏之间部分"] : List String) ∧ i ∈ (["应急车道"] : List String) := by
  simp only [listedPair_d4eb0b0ee6bd_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d4eb0b0ee6bd_56 "最右侧车道与护栏之间部分" "应急车道" = true := by decide
example : listedPair_d4eb0b0ee6bd_56 "最右侧车道与护栏之间部分" "应急车道" = true := by decide
example : listedPair_d4eb0b0ee6bd_56 "最右侧车道与护栏之间部分" "未列事项" = false := by decide
example : listedPair_d4eb0b0ee6bd_56 "未列对象" "应急车道" = false := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十二条（节选）　工程咨询单位受委托单位委托，按合同约定向委托单位提供资料信息和咨询意见。
制度、人员、事项和地区的法定对应
-/
-- 接受委托后按合同提供的内容。第一项取「工程咨询单位」这类主体或条件，第二项取「资料信息」这类对应事项。
def listedPair_7e62a9b07b49_42 (scope item : String) : Bool :=
  (["工程咨询单位"] : List String).contains scope && (["资料信息", "咨询意见"] : List String).contains item
theorem rule_7e62a9b07b49_42 (s i : String) :
    listedPair_7e62a9b07b49_42 s i = true ↔ s ∈ (["工程咨询单位"] : List String) ∧ i ∈ (["资料信息", "咨询意见"] : List String) := by
  simp only [listedPair_7e62a9b07b49_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7e62a9b07b49_42 "工程咨询单位" "资料信息" = true := by decide
example : listedPair_7e62a9b07b49_42 "工程咨询单位" "咨询意见" = true := by decide
example : listedPair_7e62a9b07b49_42 "工程咨询单位" "未列事项" = false := by decide
example : listedPair_7e62a9b07b49_42 "未列对象" "咨询意见" = false := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十四条（节选）　勘察单位在勘察作业现场应当采取有效安全防范措施，保证各类管线、设施和周边建筑物、构筑物的安全。
制度、人员、事项和地区的法定对应
-/
-- 在勘察作业现场应保障安全的对象。第一项取「勘察单位」这类主体或条件，第二项取「管线」这类对应事项。
def listedPair_942a65b11222_24 (scope item : String) : Bool :=
  (["勘察单位"] : List String).contains scope && (["管线", "设施", "周边建筑物", "构筑物"] : List String).contains item
theorem rule_942a65b11222_24 (s i : String) :
    listedPair_942a65b11222_24 s i = true ↔ s ∈ (["勘察单位"] : List String) ∧ i ∈ (["管线", "设施", "周边建筑物", "构筑物"] : List String) := by
  simp only [listedPair_942a65b11222_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_942a65b11222_24 "勘察单位" "管线" = true := by decide
example : listedPair_942a65b11222_24 "勘察单位" "构筑物" = true := by decide
example : listedPair_942a65b11222_24 "勘察单位" "未列事项" = false := by decide
example : listedPair_942a65b11222_24 "未列对象" "构筑物" = false := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十八条（节选）　对不同自然地带的典型森林生态地区、珍贵动物和植物生长繁殖的林区和具有特殊保护价值的其他天然林区，纳入自然保护地体系管理。
制度、人员、事项和地区的法定对应
-/
-- 明列纳入管理的部分对象。第一项取「典型森林生态地区」这类主体或条件，第二项取「自然保护地体系管理」这类对应事项。
def listedPair_d5a3e04a9e1a_18 (scope item : String) : Bool :=
  (["典型森林生态地区", "具有特殊保护价值的其他天然林区"] : List String).contains scope && (["自然保护地体系管理"] : List String).contains item
theorem rule_d5a3e04a9e1a_18 (s i : String) :
    listedPair_d5a3e04a9e1a_18 s i = true ↔ s ∈ (["典型森林生态地区", "具有特殊保护价值的其他天然林区"] : List String) ∧ i ∈ (["自然保护地体系管理"] : List String) := by
  simp only [listedPair_d5a3e04a9e1a_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d5a3e04a9e1a_18 "典型森林生态地区" "自然保护地体系管理" = true := by decide
example : listedPair_d5a3e04a9e1a_18 "具有特殊保护价值的其他天然林区" "自然保护地体系管理" = true := by decide
example : listedPair_d5a3e04a9e1a_18 "典型森林生态地区" "未列事项" = false := by decide
example : listedPair_d5a3e04a9e1a_18 "未列对象" "自然保护地体系管理" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第七条（节选）　依法参加民兵组织、预备役部队服兵役是适龄公民应尽的义务。
制度、人员、事项和地区的法定对应
-/
-- 依法参加相应组织服兵役的义务范围。第一项取「适龄公民」这类主体或条件，第二项取「民兵组织」这类对应事项。
def listedPair_44d0d7093bf8_7 (scope item : String) : Bool :=
  (["适龄公民"] : List String).contains scope && (["民兵组织", "预备役部队"] : List String).contains item
theorem rule_44d0d7093bf8_7 (s i : String) :
    listedPair_44d0d7093bf8_7 s i = true ↔ s ∈ (["适龄公民"] : List String) ∧ i ∈ (["民兵组织", "预备役部队"] : List String) := by
  simp only [listedPair_44d0d7093bf8_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_7 "适龄公民" "民兵组织" = true := by decide
example : listedPair_44d0d7093bf8_7 "适龄公民" "预备役部队" = true := by decide
example : listedPair_44d0d7093bf8_7 "适龄公民" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_7 "未列对象" "预备役部队" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十一条（节选）　民兵、预备役部队政治工作的主要任务是保证中国共产党对民兵、预备役部队的领导，保证民兵、预备役人员政治合格，保证民兵、预备役工作任务的完成。
制度、人员、事项和地区的法定对应
-/
-- 政治工作首项任务所涉领导关系，后者领导前者。第一项取「民兵」这类主体或条件，第二项取「中国共产党」这类对应事项。
def listedPair_44d0d7093bf8_21 (scope item : String) : Bool :=
  (["民兵", "预备役部队"] : List String).contains scope && (["中国共产党"] : List String).contains item
theorem rule_44d0d7093bf8_21 (s i : String) :
    listedPair_44d0d7093bf8_21 s i = true ↔ s ∈ (["民兵", "预备役部队"] : List String) ∧ i ∈ (["中国共产党"] : List String) := by
  simp only [listedPair_44d0d7093bf8_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_21 "民兵" "中国共产党" = true := by decide
example : listedPair_44d0d7093bf8_21 "预备役部队" "中国共产党" = true := by decide
example : listedPair_44d0d7093bf8_21 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_21 "未列对象" "中国共产党" = false := by decide

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十三条（节选）　禁止在汉江、丹江流域通过水路运输油类、剧毒化学品和国家规定禁止通过内河运输的其他危险化学品。
制度、人员、事项和地区的法定对应
-/
-- 流域禁止水路运输的部分品类。第一项取「汉江」这类主体或条件，第二项取「油类」这类对应事项。
def listedPair_57107dad1d56_13 (scope item : String) : Bool :=
  (["汉江", "丹江"] : List String).contains scope && (["油类", "剧毒化学品"] : List String).contains item
theorem rule_57107dad1d56_13 (s i : String) :
    listedPair_57107dad1d56_13 s i = true ↔ s ∈ (["汉江", "丹江"] : List String) ∧ i ∈ (["油类", "剧毒化学品"] : List String) := by
  simp only [listedPair_57107dad1d56_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_57107dad1d56_13 "汉江" "油类" = true := by decide
example : listedPair_57107dad1d56_13 "丹江" "剧毒化学品" = true := by decide
example : listedPair_57107dad1d56_13 "汉江" "未列事项" = false := by decide
example : listedPair_57107dad1d56_13 "未列对象" "剧毒化学品" = false := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十条（节选）　**物业服务人应当建立和保存与业主权益相关的下列物业服务档案和资料：（一）小区共有部分经营管理档案；
制度、人员、事项和地区的法定对应
-/
-- 应建立并保存的第一类档案。第一项取「物业服务人」这类主体或条件，第二项取「小区共有部分经营管理档案」这类对应事项。
def listedPair_8fbd45f5ed53_70 (scope item : String) : Bool :=
  (["物业服务人"] : List String).contains scope && (["小区共有部分经营管理档案"] : List String).contains item
theorem rule_8fbd45f5ed53_70 (s i : String) :
    listedPair_8fbd45f5ed53_70 s i = true ↔ s ∈ (["物业服务人"] : List String) ∧ i ∈ (["小区共有部分经营管理档案"] : List String) := by
  simp only [listedPair_8fbd45f5ed53_70, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8fbd45f5ed53_70 "物业服务人" "小区共有部分经营管理档案" = true := by decide
example : listedPair_8fbd45f5ed53_70 "物业服务人" "小区共有部分经营管理档案" = true := by decide
example : listedPair_8fbd45f5ed53_70 "物业服务人" "未列事项" = false := by decide
example : listedPair_8fbd45f5ed53_70 "未列对象" "小区共有部分经营管理档案" = false := by decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二条（节选）　社会治安综合治理的基本任务是，动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、文化的、教育的多种手段，整治社会治安，打击犯罪和预防犯罪，保障社会稳定。
制度、人员、事项和地区的法定对应
-/
-- 基本任务涉及的手段类别。第一项取「社会治安综合治理」这类主体或条件，第二项取「政治的」这类对应事项。
def listedPair_ef23a25d815c_2 (scope item : String) : Bool :=
  (["社会治安综合治理"] : List String).contains scope && (["政治的", "法律的", "行政的", "经济的", "文化的"] : List String).contains item
theorem rule_ef23a25d815c_2 (s i : String) :
    listedPair_ef23a25d815c_2 s i = true ↔ s ∈ (["社会治安综合治理"] : List String) ∧ i ∈ (["政治的", "法律的", "行政的", "经济的", "文化的"] : List String) := by
  simp only [listedPair_ef23a25d815c_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ef23a25d815c_2 "社会治安综合治理" "政治的" = true := by decide
example : listedPair_ef23a25d815c_2 "社会治安综合治理" "文化的" = true := by decide
example : listedPair_ef23a25d815c_2 "社会治安综合治理" "未列事项" = false := by decide
example : listedPair_ef23a25d815c_2 "未列对象" "文化的" = false := by decide

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第七条（节选）　本省加强军用与民用科学技术协调发展，推动军民共用重大科研基地和基础设施布局建设，支持军民创新资源共享、技术交流和成果双向转化应用。
制度、人员、事项和地区的法定对应
-/
-- 本省推动军民共用的公共建设事项。第一项取「重大科研基地」这类主体或条件，第二项取「布局建设」这类对应事项。
def listedPair_44af9bd304ee_7 (scope item : String) : Bool :=
  (["重大科研基地", "基础设施"] : List String).contains scope && (["布局建设"] : List String).contains item
theorem rule_44af9bd304ee_7 (s i : String) :
    listedPair_44af9bd304ee_7 s i = true ↔ s ∈ (["重大科研基地", "基础设施"] : List String) ∧ i ∈ (["布局建设"] : List String) := by
  simp only [listedPair_44af9bd304ee_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44af9bd304ee_7 "重大科研基地" "布局建设" = true := by decide
example : listedPair_44af9bd304ee_7 "基础设施" "布局建设" = true := by decide
example : listedPair_44af9bd304ee_7 "重大科研基地" "未列事项" = false := by decide
example : listedPair_44af9bd304ee_7 "未列对象" "布局建设" = false := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十二条（节选）　股份合作企业的公积金主要用于弥补亏损或者用于转增企业资本；
制度、人员、事项和地区的法定对应
-/
-- 股份合作企业公积金主要用途，公益金另计。第一项取「公积金」这类主体或条件，第二项取「弥补亏损」这类对应事项。
def listedPair_10fc39ce3a38_32 (scope item : String) : Bool :=
  (["公积金"] : List String).contains scope && (["弥补亏损", "转增企业资本"] : List String).contains item
theorem rule_10fc39ce3a38_32 (s i : String) :
    listedPair_10fc39ce3a38_32 s i = true ↔ s ∈ (["公积金"] : List String) ∧ i ∈ (["弥补亏损", "转增企业资本"] : List String) := by
  simp only [listedPair_10fc39ce3a38_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_10fc39ce3a38_32 "公积金" "弥补亏损" = true := by decide
example : listedPair_10fc39ce3a38_32 "公积金" "转增企业资本" = true := by decide
example : listedPair_10fc39ce3a38_32 "公积金" "未列事项" = false := by decide
example : listedPair_10fc39ce3a38_32 "未列对象" "转增企业资本" = false := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六十五条（节选）　抗震救灾所需资金和物资，通过国家救助、生产自救、社会捐赠、公民互助、保险理赔和自筹、信贷等方式解决。
制度、人员、事项和地区的法定对应
-/
-- 抗震救灾所需资源的解决渠道。第一项取「资金」这类主体或条件，第二项取「国家救助」这类对应事项。
def listedPair_0e4ea36d8450_65 (scope item : String) : Bool :=
  (["资金", "物资"] : List String).contains scope && (["国家救助", "生产自救", "社会捐赠", "公民互助", "保险理赔", "自筹", "信贷"] : List String).contains item
theorem rule_0e4ea36d8450_65 (s i : String) :
    listedPair_0e4ea36d8450_65 s i = true ↔ s ∈ (["资金", "物资"] : List String) ∧ i ∈ (["国家救助", "生产自救", "社会捐赠", "公民互助", "保险理赔", "自筹", "信贷"] : List String) := by
  simp only [listedPair_0e4ea36d8450_65, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e4ea36d8450_65 "资金" "国家救助" = true := by decide
example : listedPair_0e4ea36d8450_65 "物资" "信贷" = true := by decide
example : listedPair_0e4ea36d8450_65 "资金" "未列事项" = false := by decide
example : listedPair_0e4ea36d8450_65 "未列对象" "信贷" = false := by decide

end LocalLaw.Supplement
