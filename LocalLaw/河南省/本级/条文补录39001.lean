import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十条（节选）　历史文化名城保护规划应当包括：保护的总体目标、保护内容、保护范围、保护标准、保护规划的实施保障措施等。
地方服务对象、资金分配和明列政策事项
-/
-- 核对强制列入的部分内容。第一项取「历史文化名城保护规划」这类主体或条件，第二项取「保护的总体目标」这类对应事项。
def listedPair_053fc9e6f8cb_10 (scope item : String) : Bool :=
  (["历史文化名城保护规划"] : List String).contains scope && (["保护的总体目标", "保护内容", "保护范围", "保护标准", "保护规划的实施保障措施"] : List String).contains item
theorem rule_053fc9e6f8cb_10 (s i : String) :
    listedPair_053fc9e6f8cb_10 s i = true ↔ s ∈ (["历史文化名城保护规划"] : List String) ∧ i ∈ (["保护的总体目标", "保护内容", "保护范围", "保护标准", "保护规划的实施保障措施"] : List String) := by
  simp only [listedPair_053fc9e6f8cb_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_053fc9e6f8cb_10 "历史文化名城保护规划" "保护的总体目标" = true := by decide
example : listedPair_053fc9e6f8cb_10 "历史文化名城保护规划" "保护规划的实施保障措施" = true := by decide
example : listedPair_053fc9e6f8cb_10 "历史文化名城保护规划" "未列事项" = false := by decide
example : listedPair_053fc9e6f8cb_10 "未列对象" "保护规划的实施保障措施" = false := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二十一条（节选）　台湾同胞投资者所得的利润、股息、红利、清算后的资金和其他合法所得，可依法汇回台湾或者汇往境外。
地方服务对象、资金分配和明列政策事项
-/
-- 核对可依法汇回台湾或者汇往境外的所得类型。第一项取「台湾同胞投资者」这类主体或条件，第二项取「利润」这类对应事项。
def listedPair_2ff30bc3e53e_21 (scope item : String) : Bool :=
  (["台湾同胞投资者"] : List String).contains scope && (["利润", "股息", "红利", "清算后的资金"] : List String).contains item
theorem rule_2ff30bc3e53e_21 (s i : String) :
    listedPair_2ff30bc3e53e_21 s i = true ↔ s ∈ (["台湾同胞投资者"] : List String) ∧ i ∈ (["利润", "股息", "红利", "清算后的资金"] : List String) := by
  simp only [listedPair_2ff30bc3e53e_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ff30bc3e53e_21 "台湾同胞投资者" "利润" = true := by decide
example : listedPair_2ff30bc3e53e_21 "台湾同胞投资者" "清算后的资金" = true := by decide
example : listedPair_2ff30bc3e53e_21 "台湾同胞投资者" "未列事项" = false := by decide
example : listedPair_2ff30bc3e53e_21 "未列对象" "清算后的资金" = false := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十七条（节选）　广播电视网是传送广播电视信号到用户的网络，包括广播电视发射台、转播台、差转台、广播电视卫星、卫星上行站、卫星收转站、微波台、监测台（站）及有线广播电视传输覆盖网络等。
地方服务对象、资金分配和明列政策事项
-/
-- 限传送信号到用户的网络，核对明列设施类型。第一项取「广播电视网」这类主体或条件，第二项取「广播电视发射台」这类对应事项。
def listedPair_ea0cb3dc4372_17 (scope item : String) : Bool :=
  (["广播电视网"] : List String).contains scope && (["广播电视发射台", "转播台", "差转台"] : List String).contains item
theorem rule_ea0cb3dc4372_17 (s i : String) :
    listedPair_ea0cb3dc4372_17 s i = true ↔ s ∈ (["广播电视网"] : List String) ∧ i ∈ (["广播电视发射台", "转播台", "差转台"] : List String) := by
  simp only [listedPair_ea0cb3dc4372_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea0cb3dc4372_17 "广播电视网" "广播电视发射台" = true := by decide
example : listedPair_ea0cb3dc4372_17 "广播电视网" "差转台" = true := by decide
example : listedPair_ea0cb3dc4372_17 "广播电视网" "未列事项" = false := by decide
example : listedPair_ea0cb3dc4372_17 "未列对象" "差转台" = false := by decide

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十四条（节选）　财政专项扶贫资金主要用于产业扶贫、扶贫贷款贴息、扶贫贷款风险补偿、扶贫产业政策性保险补助、扶贫对象基本生产生活条件改善、贫困人口技能培训等项目。
地方服务对象、资金分配和明列政策事项
-/
-- 限原文列举的主要用途。第一项取「财政专项扶贫资金」这类主体或条件，第二项取「产业扶贫」这类对应事项。
def listedPair_67d22869f36d_54 (scope item : String) : Bool :=
  (["财政专项扶贫资金"] : List String).contains scope && (["产业扶贫", "扶贫贷款贴息", "扶贫贷款风险补偿"] : List String).contains item
theorem rule_67d22869f36d_54 (s i : String) :
    listedPair_67d22869f36d_54 s i = true ↔ s ∈ (["财政专项扶贫资金"] : List String) ∧ i ∈ (["产业扶贫", "扶贫贷款贴息", "扶贫贷款风险补偿"] : List String) := by
  simp only [listedPair_67d22869f36d_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_67d22869f36d_54 "财政专项扶贫资金" "产业扶贫" = true := by decide
example : listedPair_67d22869f36d_54 "财政专项扶贫资金" "扶贫贷款风险补偿" = true := by decide
example : listedPair_67d22869f36d_54 "财政专项扶贫资金" "未列事项" = false := by decide
example : listedPair_67d22869f36d_54 "未列对象" "扶贫贷款风险补偿" = false := by decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十四条（节选）　鼓励和组织志愿者参与气象灾害应急救援，帮助群众做好防灾避灾工作。
地方服务对象、资金分配和明列政策事项
-/
-- 限鼓励参与救援和帮助群众的活动类型。第一项取「志愿者」这类主体或条件，第二项取「气象灾害应急救援」这类对应事项。
def listedPair_c040931188e8_34 (scope item : String) : Bool :=
  (["志愿者"] : List String).contains scope && (["气象灾害应急救援", "防灾避灾"] : List String).contains item
theorem rule_c040931188e8_34 (s i : String) :
    listedPair_c040931188e8_34 s i = true ↔ s ∈ (["志愿者"] : List String) ∧ i ∈ (["气象灾害应急救援", "防灾避灾"] : List String) := by
  simp only [listedPair_c040931188e8_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c040931188e8_34 "志愿者" "气象灾害应急救援" = true := by decide
example : listedPair_c040931188e8_34 "志愿者" "防灾避灾" = true := by decide
example : listedPair_c040931188e8_34 "志愿者" "未列事项" = false := by decide
example : listedPair_c040931188e8_34 "未列对象" "防灾避灾" = false := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三条（节选）　测绘事业坚持中国共产党领导，遵循规划引领、统筹推进，应用导向、数据赋能，创新驱动、服务发展，强化监管、注重安全的原则。
地方服务对象、资金分配和明列政策事项
-/
-- 核对测绘事业的部分原则。第一项取「测绘事业」这类主体或条件，第二项取「规划引领」这类对应事项。
def listedPair_8d56befcd458_3 (scope item : String) : Bool :=
  (["测绘事业"] : List String).contains scope && (["规划引领", "统筹推进", "应用导向", "数据赋能"] : List String).contains item
theorem rule_8d56befcd458_3 (s i : String) :
    listedPair_8d56befcd458_3 s i = true ↔ s ∈ (["测绘事业"] : List String) ∧ i ∈ (["规划引领", "统筹推进", "应用导向", "数据赋能"] : List String) := by
  simp only [listedPair_8d56befcd458_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d56befcd458_3 "测绘事业" "规划引领" = true := by decide
example : listedPair_8d56befcd458_3 "测绘事业" "数据赋能" = true := by decide
example : listedPair_8d56befcd458_3 "测绘事业" "未列事项" = false := by decide
example : listedPair_8d56befcd458_3 "未列对象" "数据赋能" = false := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五十四条（节选）　物业服务事项可以包括以下内容：物业共用部位的日常维护和管理；物业共用设施、设备及其运行、使用的日常维护和管理；环境卫生、美化绿化管理服务；物业管理区域公共秩序维护；车辆停放及场地管理；
地方服务对象、资金分配和明列政策事项
-/
-- 核对可纳入服务的项目，维护仅限共用部位或共用设施设备。第一项取「物业服务事项」这类主体或条件，第二项取「日常维护和管理」这类对应事项。
def listedPair_f97e84ca3def_54 (scope item : String) : Bool :=
  (["物业服务事项"] : List String).contains scope && (["日常维护和管理", "环境卫生", "美化绿化", "公共秩序维护", "车辆停放"] : List String).contains item
theorem rule_f97e84ca3def_54 (s i : String) :
    listedPair_f97e84ca3def_54 s i = true ↔ s ∈ (["物业服务事项"] : List String) ∧ i ∈ (["日常维护和管理", "环境卫生", "美化绿化", "公共秩序维护", "车辆停放"] : List String) := by
  simp only [listedPair_f97e84ca3def_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f97e84ca3def_54 "物业服务事项" "日常维护和管理" = true := by decide
example : listedPair_f97e84ca3def_54 "物业服务事项" "车辆停放" = true := by decide
example : listedPair_f97e84ca3def_54 "物业服务事项" "未列事项" = false := by decide
example : listedPair_f97e84ca3def_54 "未列对象" "车辆停放" = false := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十二条（节选）　着力构建以人民调解为基础，人民调解、行政调解、行业性专业性调解、司法调解优势互补、衔接联动的工作体系。
地方服务对象、资金分配和明列政策事项
-/
-- 核对以人民调解为基础的调解体系中的列举方式。第一项取「人民调解」这类主体或条件，第二项取「人民调解为基础」这类对应事项。
def listedPair_2b4ffb3c0643_22 (scope item : String) : Bool :=
  (["人民调解", "行政调解", "行业性专业性调解", "司法调解"] : List String).contains scope && (["人民调解为基础"] : List String).contains item
theorem rule_2b4ffb3c0643_22 (s i : String) :
    listedPair_2b4ffb3c0643_22 s i = true ↔ s ∈ (["人民调解", "行政调解", "行业性专业性调解", "司法调解"] : List String) ∧ i ∈ (["人民调解为基础"] : List String) := by
  simp only [listedPair_2b4ffb3c0643_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2b4ffb3c0643_22 "人民调解" "人民调解为基础" = true := by decide
example : listedPair_2b4ffb3c0643_22 "司法调解" "人民调解为基础" = true := by decide
example : listedPair_2b4ffb3c0643_22 "人民调解" "未列事项" = false := by decide
example : listedPair_2b4ffb3c0643_22 "未列对象" "人民调解为基础" = false := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第四条（节选）　职业培训应当在强化劳动者职业技能训练的同时，加强劳动者的社会公德、职业道德和法律意识培养，提高职业素养，弘扬和传承工匠精神。
地方服务对象、资金分配和明列政策事项
-/
-- 限在职业技能训练同时应加强的培养内容。第一项取「职业培训」这类主体或条件，第二项取「社会公德」这类对应事项。
def listedPair_04015588d653_4 (scope item : String) : Bool :=
  (["职业培训"] : List String).contains scope && (["社会公德", "职业道德", "法律意识"] : List String).contains item
theorem rule_04015588d653_4 (s i : String) :
    listedPair_04015588d653_4 s i = true ↔ s ∈ (["职业培训"] : List String) ∧ i ∈ (["社会公德", "职业道德", "法律意识"] : List String) := by
  simp only [listedPair_04015588d653_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_04015588d653_4 "职业培训" "社会公德" = true := by decide
example : listedPair_04015588d653_4 "职业培训" "法律意识" = true := by decide
example : listedPair_04015588d653_4 "职业培训" "未列事项" = false := by decide
example : listedPair_04015588d653_4 "未列对象" "法律意识" = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十八条（节选）　实验区应当依托电子口岸平台，建设国际贸易"单一窗口"服务体系，实现部门之间信息互换、监管互认、执法互助。
地方服务对象、资金分配和明列政策事项
-/
-- 限依托电子口岸平台建设的单一窗口服务体系。第一项取「实验区」这类主体或条件，第二项取「信息互换」这类对应事项。
def listedPair_06a9b1e47c9b_28 (scope item : String) : Bool :=
  (["实验区"] : List String).contains scope && (["信息互换", "监管互认", "执法互助"] : List String).contains item
theorem rule_06a9b1e47c9b_28 (s i : String) :
    listedPair_06a9b1e47c9b_28 s i = true ↔ s ∈ (["实验区"] : List String) ∧ i ∈ (["信息互换", "监管互认", "执法互助"] : List String) := by
  simp only [listedPair_06a9b1e47c9b_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06a9b1e47c9b_28 "实验区" "信息互换" = true := by decide
example : listedPair_06a9b1e47c9b_28 "实验区" "执法互助" = true := by decide
example : listedPair_06a9b1e47c9b_28 "实验区" "未列事项" = false := by decide
example : listedPair_06a9b1e47c9b_28 "未列对象" "执法互助" = false := by decide

end LocalLaw.Supplement
