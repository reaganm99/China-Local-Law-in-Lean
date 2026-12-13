import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十七条（节选）　自治区加强铸牢中华民族共同体意识理论研究，传承好各族人民始终心向党、心向党中央的红色基因，传承好各族人民识大体、顾大局、讲风格、求奉献、有担当的宝贵品质。
公共政策、机构分工与行政管理事项
-/
-- 原文明列加强的研究工作。第一项取「自治区」这类主体或条件，第二项取「铸牢中华民族共同体意识理论研究」这类对应事项。
def listedPair_930d1af38599_57 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["铸牢中华民族共同体意识理论研究"] : List String).contains item
theorem rule_930d1af38599_57 (s i : String) :
    listedPair_930d1af38599_57 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["铸牢中华民族共同体意识理论研究"] : List String) := by
  simp only [listedPair_930d1af38599_57, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930d1af38599_57 "自治区" "铸牢中华民族共同体意识理论研究" = true := by decide
example : listedPair_930d1af38599_57 "自治区" "铸牢中华民族共同体意识理论研究" = true := by decide
example : listedPair_930d1af38599_57 "自治区" "未列事项" = false := by decide
example : listedPair_930d1af38599_57 "未列对象" "铸牢中华民族共同体意识理论研究" = false := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十一条（节选）　技防产品和技防系统的使用单位，应当建立落实公共安全技术防范装置的使用、维护制度，保障技防产品、技防系统的正常运行。
公共政策、机构分工与行政管理事项
-/
-- 仅限依法建立落实的制度范围。第一项取「使用单位」这类主体或条件，第二项取「使用」这类对应事项。
def listedPair_6747831494dc_11 (scope item : String) : Bool :=
  (["使用单位"] : List String).contains scope && (["使用", "维护"] : List String).contains item
theorem rule_6747831494dc_11 (s i : String) :
    listedPair_6747831494dc_11 s i = true ↔ s ∈ (["使用单位"] : List String) ∧ i ∈ (["使用", "维护"] : List String) := by
  simp only [listedPair_6747831494dc_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6747831494dc_11 "使用单位" "使用" = true := by decide
example : listedPair_6747831494dc_11 "使用单位" "维护" = true := by decide
example : listedPair_6747831494dc_11 "使用单位" "未列事项" = false := by decide
example : listedPair_6747831494dc_11 "未列对象" "维护" = false := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十条（节选）　未列入国家非主要农作物登记目录的品种在推广应用前，种子生产经营者必须在推广地区经过试验，证明其具有适用性和安全性，在推广过程中应当提供配套的栽培技术和风险提示。
公共政策、机构分工与行政管理事项
-/
-- 限未列入所述登记目录品种推广过程中的信息提供责任。第一项取「推广过程中」这类主体或条件，第二项取「配套的栽培技术」这类对应事项。
def listedPair_f5708e579131_20 (scope item : String) : Bool :=
  (["推广过程中"] : List String).contains scope && (["配套的栽培技术", "风险提示"] : List String).contains item
theorem rule_f5708e579131_20 (s i : String) :
    listedPair_f5708e579131_20 s i = true ↔ s ∈ (["推广过程中"] : List String) ∧ i ∈ (["配套的栽培技术", "风险提示"] : List String) := by
  simp only [listedPair_f5708e579131_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f5708e579131_20 "推广过程中" "配套的栽培技术" = true := by decide
example : listedPair_f5708e579131_20 "推广过程中" "风险提示" = true := by decide
example : listedPair_f5708e579131_20 "推广过程中" "未列事项" = false := by decide
example : listedPair_f5708e579131_20 "未列对象" "风险提示" = false := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十六条（节选）　交通运输、人民防空、邮政、网络通信、无线电、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、电力供应、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，组织训练、演练。
公共政策、机构分工与行政管理事项
-/
-- 仅列组建工作应遵循的组织原则。第一项取「依法担负国防勤务的单位」这类主体或条件，第二项取「专业对口」这类对应事项。
def listedPair_12c85ed2d521_26 (scope item : String) : Bool :=
  (["依法担负国防勤务的单位"] : List String).contains scope && (["专业对口", "人员精干", "应急有效"] : List String).contains item
theorem rule_12c85ed2d521_26 (s i : String) :
    listedPair_12c85ed2d521_26 s i = true ↔ s ∈ (["依法担负国防勤务的单位"] : List String) ∧ i ∈ (["专业对口", "人员精干", "应急有效"] : List String) := by
  simp only [listedPair_12c85ed2d521_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_12c85ed2d521_26 "依法担负国防勤务的单位" "专业对口" = true := by decide
example : listedPair_12c85ed2d521_26 "依法担负国防勤务的单位" "应急有效" = true := by decide
example : listedPair_12c85ed2d521_26 "依法担负国防勤务的单位" "未列事项" = false := by decide
example : listedPair_12c85ed2d521_26 "未列对象" "应急有效" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十一条（节选）　群众防空组织的训练，依据人民防空主管部门制定的训练大纲和训练计划进行，由组建单位组织实施，并接受人民防空主管部门的指导和检查。
公共政策、机构分工与行政管理事项
-/
-- 本条的组织责任主体，不处理具体训练。第一项取「组建单位」这类主体或条件，第二项取「组织实施」这类对应事项。
def listedPair_1ea174deb3c7_31 (scope item : String) : Bool :=
  (["组建单位"] : List String).contains scope && (["组织实施"] : List String).contains item
theorem rule_1ea174deb3c7_31 (s i : String) :
    listedPair_1ea174deb3c7_31 s i = true ↔ s ∈ (["组建单位"] : List String) ∧ i ∈ (["组织实施"] : List String) := by
  simp only [listedPair_1ea174deb3c7_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ea174deb3c7_31 "组建单位" "组织实施" = true := by decide
example : listedPair_1ea174deb3c7_31 "组建单位" "组织实施" = true := by decide
example : listedPair_1ea174deb3c7_31 "组建单位" "未列事项" = false := by decide
example : listedPair_1ea174deb3c7_31 "未列对象" "组织实施" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十五条（节选）　献血者及其配偶、直系亲属医疗临床用血时，自献血之日起三个月后按照下列规定供血：（一）献血者本人五年内医疗临床用血时，无限量免费用血。
公共政策、机构分工与行政管理事项
-/
-- 亲属和本人可涉及的待遇事项，起算及限额另核。第一项取「献血者」这类主体或条件，第二项取「医疗临床用血」这类对应事项。
def listedPair_e00354ccbff2_15 (scope item : String) : Bool :=
  (["献血者", "配偶", "直系亲属"] : List String).contains scope && (["医疗临床用血"] : List String).contains item
theorem rule_e00354ccbff2_15 (s i : String) :
    listedPair_e00354ccbff2_15 s i = true ↔ s ∈ (["献血者", "配偶", "直系亲属"] : List String) ∧ i ∈ (["医疗临床用血"] : List String) := by
  simp only [listedPair_e00354ccbff2_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e00354ccbff2_15 "献血者" "医疗临床用血" = true := by decide
example : listedPair_e00354ccbff2_15 "直系亲属" "医疗临床用血" = true := by decide
example : listedPair_e00354ccbff2_15 "献血者" "未列事项" = false := by decide
example : listedPair_e00354ccbff2_15 "未列对象" "医疗临床用血" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第十六条（节选）　公民临床用血时只交付用于血液采集、储存、分离、检验等费用。
公共政策、机构分工与行政管理事项
-/
-- 公民临床用血的费用类别，不处理医疗程序。第一项取「血液采集」这类主体或条件，第二项取「费用」这类对应事项。
def listedPair_e00354ccbff2_16 (scope item : String) : Bool :=
  (["血液采集", "储存", "分离", "检验"] : List String).contains scope && (["费用"] : List String).contains item
theorem rule_e00354ccbff2_16 (s i : String) :
    listedPair_e00354ccbff2_16 s i = true ↔ s ∈ (["血液采集", "储存", "分离", "检验"] : List String) ∧ i ∈ (["费用"] : List String) := by
  simp only [listedPair_e00354ccbff2_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e00354ccbff2_16 "血液采集" "费用" = true := by decide
example : listedPair_e00354ccbff2_16 "检验" "费用" = true := by decide
example : listedPair_e00354ccbff2_16 "血液采集" "未列事项" = false := by decide
example : listedPair_e00354ccbff2_16 "未列对象" "费用" = false := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十六条（节选）　无线电管理机构所属的无线电监测站负责对无线电信号实施监测，对设置、使用的无线电发射设备进行测定，对电磁环境进行测试。
公共政策、机构分工与行政管理事项
-/
-- 限所属机构依法承担的监测和测试对象。第一项取「无线电监测站」这类主体或条件，第二项取「无线电信号」这类对应事项。
def listedPair_d214ececace4_26 (scope item : String) : Bool :=
  (["无线电监测站"] : List String).contains scope && (["无线电信号", "电磁环境"] : List String).contains item
theorem rule_d214ececace4_26 (s i : String) :
    listedPair_d214ececace4_26 s i = true ↔ s ∈ (["无线电监测站"] : List String) ∧ i ∈ (["无线电信号", "电磁环境"] : List String) := by
  simp only [listedPair_d214ececace4_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d214ececace4_26 "无线电监测站" "无线电信号" = true := by decide
example : listedPair_d214ececace4_26 "无线电监测站" "电磁环境" = true := by decide
example : listedPair_d214ececace4_26 "无线电监测站" "未列事项" = false := by decide
example : listedPair_d214ececace4_26 "未列对象" "电磁环境" = false := by decide

end LocalLaw.Supplement
