import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十八条（节选）　公积金管理中心应当建立住房公积金信息化管理运作系统，向职工发放住房公积金的缴存证明，为单位或者职工查询住房公积金账户信息提供便利服务，并对职工的住房公积金账户信息负有保密责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13fe8609b061_18 : Rule :=
  ⟨"公积金管理中心", "本分句依上下文确定的适用主体", "", "建立住房公积金信息化管理运作系统，向职工发放住房公积金的缴存证明，为单位或者职工查询住房公积金账户信息提供便利服务，并对职工的住房公积金账户信息负有保密责任", .duty⟩
theorem rule_13fe8609b061_18 (e : Evidence) :
    review check_13fe8609b061_18 e = outcome check_13fe8609b061_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_13fe8609b061_18.context = .yes ∧ e.party check_13fe8609b061_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13fe8609b061_18.action = .yes ∧ qualification check_13fe8609b061_18 e = .yes :=
  review_iff check_13fe8609b061_18 e
example : tests check_13fe8609b061_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第九条（节选）　区（市）县应当在本行政区域内规划一所县办综合医院。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4aac768808f1_9 : Rule :=
  ⟨"区（市）县", "本分句依上下文确定的适用主体", "", "在本行政区域内规划一所县办综合医院", .duty⟩
theorem rule_4aac768808f1_9 (e : Evidence) :
    review check_4aac768808f1_9 e = outcome check_4aac768808f1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aac768808f1_9.context = .yes ∧ e.party check_4aac768808f1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aac768808f1_9.action = .yes ∧ qualification check_4aac768808f1_9 e = .yes :=
  review_iff check_4aac768808f1_9 e
example : tests check_4aac768808f1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第三条（节选）　医疗纠纷预防和处理，应当坚持预防为主、公平公正、及时便民、实事求是、依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f52d7f10f5c5_3 : Rule :=
  ⟨"医疗纠纷预防和处理，", "本分句依上下文确定的适用主体", "", "坚持预防为主、公平公正、及时便民、实事求是、依法处理", .duty⟩
theorem rule_f52d7f10f5c5_3 (e : Evidence) :
    review check_f52d7f10f5c5_3 e = outcome check_f52d7f10f5c5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52d7f10f5c5_3.context = .yes ∧ e.party check_f52d7f10f5c5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52d7f10f5c5_3.action = .yes ∧ qualification check_f52d7f10f5c5_3 e = .yes :=
  review_iff check_f52d7f10f5c5_3 e
example : tests check_f52d7f10f5c5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十五条（节选）　市及区（市）县人民政府公安机关应当按照国家有关规定在相应级别的医院设立警务室，配备必要警力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f52d7f10f5c5_15 : Rule :=
  ⟨"市及区（市）县人民政府公安机关", "市及区（市）县人民政府公安机关", "", "按照国家有关规定在相应级别的医院设立警务室，配备必要警力", .duty⟩
theorem rule_f52d7f10f5c5_15 (e : Evidence) :
    review check_f52d7f10f5c5_15 e = outcome check_f52d7f10f5c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52d7f10f5c5_15.context = .yes ∧ e.party check_f52d7f10f5c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52d7f10f5c5_15.action = .yes ∧ qualification check_f52d7f10f5c5_15 e = .yes :=
  review_iff check_f52d7f10f5c5_15 e
example : tests check_f52d7f10f5c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十一条（节选）　医患双方选择协商解决医疗纠纷的，应当尊重客观事实，文明、理性表达意见和要求，围绕争议事实、责任比例、赔付金额等进行协商。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f52d7f10f5c5_21 : Rule :=
  ⟨"医患双方选择协商解决医疗纠纷的，", "本分句依上下文确定的适用主体", "", "尊重客观事实，文明、理性表达意见和要求，围绕争议事实、责任比例、赔付金额等进行协商", .duty⟩
theorem rule_f52d7f10f5c5_21 (e : Evidence) :
    review check_f52d7f10f5c5_21 e = outcome check_f52d7f10f5c5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52d7f10f5c5_21.context = .yes ∧ e.party check_f52d7f10f5c5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52d7f10f5c5_21.action = .yes ∧ qualification check_f52d7f10f5c5_21 e = .yes :=
  review_iff check_f52d7f10f5c5_21 e
example : tests check_f52d7f10f5c5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十二条（节选）　医疗纠纷的人民调解工作应当由依法设立的医疗纠纷人民调解委员会负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f52d7f10f5c5_22 : Rule :=
  ⟨"医疗纠纷的人民调解工作", "医疗纠纷的人民调解工作", "", "由依法设立的医疗纠纷人民调解委员会负责", .duty⟩
theorem rule_f52d7f10f5c5_22 (e : Evidence) :
    review check_f52d7f10f5c5_22 e = outcome check_f52d7f10f5c5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52d7f10f5c5_22.context = .yes ∧ e.party check_f52d7f10f5c5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52d7f10f5c5_22.action = .yes ∧ qualification check_f52d7f10f5c5_22 e = .yes :=
  review_iff check_f52d7f10f5c5_22 e
example : tests check_f52d7f10f5c5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十四条（节选）　市场开办者应当按照合同约定为场内经营者提供物业服务，保证水、电、消防、安全、卫生、排污、污染处理等设施的完好，及时消除各类安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba7d9dd75abb_14 : Rule :=
  ⟨"市场开办者", "本分句依上下文确定的适用主体", "", "按照合同约定为场内经营者提供物业服务，保证水、电、消防、安全、卫生、排污、污染处理等设施的完好，及时消除各类安全隐患", .duty⟩
theorem rule_ba7d9dd75abb_14 (e : Evidence) :
    review check_ba7d9dd75abb_14 e = outcome check_ba7d9dd75abb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7d9dd75abb_14.context = .yes ∧ e.party check_ba7d9dd75abb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7d9dd75abb_14.action = .yes ∧ qualification check_ba7d9dd75abb_14 e = .yes :=
  review_iff check_ba7d9dd75abb_14 e
example : tests check_ba7d9dd75abb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十五条（节选）　城市道路绿化美化应当具有地方特色。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9298c057eda6_15 : Rule :=
  ⟨"城市道路绿化美化", "本分句依上下文确定的适用主体", "", "具有地方特色", .duty⟩
theorem rule_9298c057eda6_15 (e : Evidence) :
    review check_9298c057eda6_15 e = outcome check_9298c057eda6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9298c057eda6_15.context = .yes ∧ e.party check_9298c057eda6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9298c057eda6_15.action = .yes ∧ qualification check_9298c057eda6_15 e = .yes :=
  review_iff check_9298c057eda6_15 e
example : tests check_9298c057eda6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十七条（节选）　城市市政设施养护、维修作业现场应当设置明显、规范的警示标志，采取安全措施，保障行人、车辆安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab2ca66d99b5_17 : Rule :=
  ⟨"城市市政设施养护、维修作业现场", "本分句依上下文确定的适用主体", "", "设置明显、规范的警示标志，采取安全措施，保障行人、车辆安全", .duty⟩
theorem rule_ab2ca66d99b5_17 (e : Evidence) :
    review check_ab2ca66d99b5_17 e = outcome check_ab2ca66d99b5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2ca66d99b5_17.context = .yes ∧ e.party check_ab2ca66d99b5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2ca66d99b5_17.action = .yes ∧ qualification check_ab2ca66d99b5_17 e = .yes :=
  review_iff check_ab2ca66d99b5_17 e
example : tests check_ab2ca66d99b5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第十八条（节选）　生产经营单位应当支持生产技术机构及技术人员开展安全生产科学技术研究和工程技术项目安全论证，提高单位安全生产技术保障能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a35407d43299_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "支持生产技术机构及技术人员开展安全生产科学技术研究和工程技术项目安全论证，提高单位安全生产技术保障能力", .duty⟩
theorem rule_a35407d43299_18 (e : Evidence) :
    review check_a35407d43299_18 e = outcome check_a35407d43299_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35407d43299_18.context = .yes ∧ e.party check_a35407d43299_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35407d43299_18.action = .yes ∧ qualification check_a35407d43299_18 e = .yes :=
  review_iff check_a35407d43299_18 e
example : tests check_a35407d43299_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十二条（节选）　劳务派遣单位应当对被派遣劳动者进行必要的安全生产教育和培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a35407d43299_22 : Rule :=
  ⟨"劳务派遣单位", "劳务派遣单位", "", "对被派遣劳动者进行必要的安全生产教育和培训", .duty⟩
theorem rule_a35407d43299_22 (e : Evidence) :
    review check_a35407d43299_22 e = outcome check_a35407d43299_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35407d43299_22.context = .yes ∧ e.party check_a35407d43299_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35407d43299_22.action = .yes ∧ qualification check_a35407d43299_22 e = .yes :=
  review_iff check_a35407d43299_22 e
example : tests check_a35407d43299_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第七条（节选）　向技术市场提供技术商品的单位和个人，必须对该技术的合法性、可靠性和真实性承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24e467591258_7 : Rule :=
  ⟨"向技术市场提供技术商品的单位和个人，", "本分句依上下文确定的适用主体", "", "对该技术的合法性、可靠性和真实性承担责任", .duty⟩
theorem rule_24e467591258_7 (e : Evidence) :
    review check_24e467591258_7 e = outcome check_24e467591258_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_24e467591258_7.context = .yes ∧ e.party check_24e467591258_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24e467591258_7.action = .yes ∧ qualification check_24e467591258_7 e = .yes :=
  review_iff check_24e467591258_7 e
example : tests check_24e467591258_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第十九条（节选）　督导结论应当作为对被督导单位主要负责人进行工作考核和责任追究的重要依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7e5847b1a5c_19 : Rule :=
  ⟨"督导结论", "本分句依上下文确定的适用主体", "", "作为对被督导单位主要负责人进行工作考核和责任追究的重要依据", .duty⟩
theorem rule_d7e5847b1a5c_19 (e : Evidence) :
    review check_d7e5847b1a5c_19 e = outcome check_d7e5847b1a5c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7e5847b1a5c_19.context = .yes ∧ e.party check_d7e5847b1a5c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7e5847b1a5c_19.action = .yes ∧ qualification check_d7e5847b1a5c_19 e = .yes :=
  review_iff check_d7e5847b1a5c_19 e
example : tests check_d7e5847b1a5c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十六条（节选）　电力、通信、城建、公安和交通等主管部门，应当按照职责组织开展电力、通信线路的巡查，做好积雪（冰）清理、交通疏导等工作，预防暴雪、冰冻灾害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d349e684a890_16 : Rule :=
  ⟨"电力、通信、城建、公安和交通等主管部门，", "本分句依上下文确定的适用主体", "", "按照职责组织开展电力、通信线路的巡查，做好积雪（冰）清理、交通疏导等工作，预防暴雪、冰冻灾害", .duty⟩
theorem rule_d349e684a890_16 (e : Evidence) :
    review check_d349e684a890_16 e = outcome check_d349e684a890_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d349e684a890_16.context = .yes ∧ e.party check_d349e684a890_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d349e684a890_16.action = .yes ∧ qualification check_d349e684a890_16 e = .yes :=
  review_iff check_d349e684a890_16 e
example : tests check_d349e684a890_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十七条（节选）　环保、城建、建设等主管部门，应当按照职责加强对大气污染物排放的控制、管理，减少霾的发生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d349e684a890_17 : Rule :=
  ⟨"环保、城建、建设等主管部门，", "本分句依上下文确定的适用主体", "", "按照职责加强对大气污染物排放的控制、管理，减少霾的发生", .duty⟩
theorem rule_d349e684a890_17 (e : Evidence) :
    review check_d349e684a890_17 e = outcome check_d349e684a890_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d349e684a890_17.context = .yes ∧ e.party check_d349e684a890_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d349e684a890_17.action = .yes ∧ qualification check_d349e684a890_17 e = .yes :=
  review_iff check_d349e684a890_17 e
example : tests check_d349e684a890_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十八条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d349e684a890_18 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_d349e684a890_18 (e : Evidence) :
    review check_d349e684a890_18 e = outcome check_d349e684a890_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d349e684a890_18.context = .yes ∧ e.party check_d349e684a890_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d349e684a890_18.action = .yes ∧ qualification check_d349e684a890_18 e = .yes :=
  review_iff check_d349e684a890_18 e
example : tests check_d349e684a890_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十一条（节选）　北部低山区和中部丘陵区应当以水源涵养、水质维护、土壤保护为主，以小流域为单元，采取封育保护、生态修复、沟头防护、坡面水系整治、蓄水保土耕作、退耕还林还草等措施，加强坡耕地、侵蚀沟道、荒山荒坡等综合治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe93f5db987d_31 : Rule :=
  ⟨"北部低山区和中部丘陵区", "本分句依上下文确定的适用主体", "", "以水源涵养、水质维护、土壤保护为主，以小流域为单元，采取封育保护、生态修复、沟头防护、坡面水系整治、蓄水保土耕作、退耕还林还草等措施，加强坡耕地、侵蚀沟道、荒山荒坡等综合治理", .duty⟩
theorem rule_fe93f5db987d_31 (e : Evidence) :
    review check_fe93f5db987d_31 e = outcome check_fe93f5db987d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe93f5db987d_31.context = .yes ∧ e.party check_fe93f5db987d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe93f5db987d_31.action = .yes ∧ qualification check_fe93f5db987d_31 e = .yes :=
  review_iff check_fe93f5db987d_31 e
example : tests check_fe93f5db987d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第十四条（节选）　区（市）县法律援助机构受理的疑难、复杂或者有重大影响的法律援助事项，可以移交市法律援助机构审查受理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba7f9f4980ba_14 : Rule :=
  ⟨"区（市）县法律援助机构受理的疑难、复杂或者有重大影响的法律援助事项，", "本分句依上下文确定的适用主体", "", "移交市法律援助机构审查受理", .choice⟩
theorem rule_ba7f9f4980ba_14 (e : Evidence) :
    review check_ba7f9f4980ba_14 e = outcome check_ba7f9f4980ba_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7f9f4980ba_14.context = .yes ∧ e.party check_ba7f9f4980ba_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7f9f4980ba_14.action = .yes ∧ qualification check_ba7f9f4980ba_14 e = .yes :=
  review_iff check_ba7f9f4980ba_14 e
example : tests check_ba7f9f4980ba_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第八条（节选）　申请使用海域的单位和个人（以下简称申请人）应当持本条例第九条、第十条规定的材料，向管理该海域的区（市）县海洋行政主管部门提出申请，跨区（市）县的项目用海，向市海洋行政主管部门提出申请。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0d9c219fc9c_8 : Rule :=
  ⟨"申请使用海域的单位和个人（以下简称申请人）", "本分句依上下文确定的适用主体", "", "持本条例第九条、第十条规定的材料，向管理该海域的区（市）县海洋行政主管部门提出申请，跨区（市）县的项目用海，向市海洋行政主管部门提出申请", .duty⟩
theorem rule_b0d9c219fc9c_8 (e : Evidence) :
    review check_b0d9c219fc9c_8 e = outcome check_b0d9c219fc9c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d9c219fc9c_8.context = .yes ∧ e.party check_b0d9c219fc9c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d9c219fc9c_8.action = .yes ∧ qualification check_b0d9c219fc9c_8 e = .yes :=
  review_iff check_b0d9c219fc9c_8 e
example : tests check_b0d9c219fc9c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十条（节选）　其他项目用海，可以提交海域使用论证报告表。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0d9c219fc9c_10 : Rule :=
  ⟨"其他项目用海，", "本分句依上下文确定的适用主体", "", "提交海域使用论证报告表", .choice⟩
theorem rule_b0d9c219fc9c_10 (e : Evidence) :
    review check_b0d9c219fc9c_10 e = outcome check_b0d9c219fc9c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d9c219fc9c_10.context = .yes ∧ e.party check_b0d9c219fc9c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d9c219fc9c_10.action = .yes ∧ qualification check_b0d9c219fc9c_10 e = .yes :=
  review_iff check_b0d9c219fc9c_10 e
example : tests check_b0d9c219fc9c_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十五条（节选）　沿岸石化、港口、仓库等可能发生海洋环境污染事件的单位，应当制定海洋环境污染事件应急预案专章，纳入本单位突发环境事件应急预案，报所在地生态环境主管部门派出机构备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dad91f0e2d5_15 : Rule :=
  ⟨"沿岸石化、港口、仓库等可能发生海洋环境污染事件的单位，", "本分句依上下文确定的适用主体", "", "制定海洋环境污染事件应急预案专章，纳入本单位突发环境事件应急预案，报所在地生态环境主管部门派出机构备案", .duty⟩
theorem rule_5dad91f0e2d5_15 (e : Evidence) :
    review check_5dad91f0e2d5_15 e = outcome check_5dad91f0e2d5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dad91f0e2d5_15.context = .yes ∧ e.party check_5dad91f0e2d5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dad91f0e2d5_15.action = .yes ∧ qualification check_5dad91f0e2d5_15 e = .yes :=
  review_iff check_5dad91f0e2d5_15 e
example : tests check_5dad91f0e2d5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第二十条（节选）　市、区（市）县及乡（镇）人民政府应当按照法律、法规及有关规定，根据本地区的特点采取有效措施保护海岛、滨海湿地、海湾、入海河口、重要渔业水域等典型性海洋生态系统，保护海洋生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dad91f0e2d5_20 : Rule :=
  ⟨"市、区（市）县及乡（镇）人民政府", "市、区（市）县及乡（镇）人民政府", "", "按照法律、法规及有关规定，根据本地区的特点采取有效措施保护海岛、滨海湿地、海湾、入海河口、重要渔业水域等典型性海洋生态系统，保护海洋生物多样性", .duty⟩
theorem rule_5dad91f0e2d5_20 (e : Evidence) :
    review check_5dad91f0e2d5_20 e = outcome check_5dad91f0e2d5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dad91f0e2d5_20.context = .yes ∧ e.party check_5dad91f0e2d5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dad91f0e2d5_20.action = .yes ∧ qualification check_5dad91f0e2d5_20 e = .yes :=
  review_iff check_5dad91f0e2d5_20 e
example : tests check_5dad91f0e2d5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十八条（节选）　进行散装液体污染危害性货物过驳作业的船舶，其承运人、货物所有人或者代理人应当向海事管理机构依法提出申请，告知其作业地点，并附送过驳作业方案、作业程序、防治污染措施等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dad91f0e2d5_48 : Rule :=
  ⟨"进行散装液体污染危害性货物过驳作业的船舶，其承运人、货物所有人或者代理人", "本分句依上下文确定的适用主体", "", "向海事管理机构依法提出申请，告知其作业地点，并附送过驳作业方案、作业程序、防治污染措施等材料", .duty⟩
theorem rule_5dad91f0e2d5_48 (e : Evidence) :
    review check_5dad91f0e2d5_48 e = outcome check_5dad91f0e2d5_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dad91f0e2d5_48.context = .yes ∧ e.party check_5dad91f0e2d5_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dad91f0e2d5_48.action = .yes ∧ qualification check_5dad91f0e2d5_48 e = .yes :=
  review_iff check_5dad91f0e2d5_48 e
example : tests check_5dad91f0e2d5_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第二十四条（节选）　被查封、扣押的设施、设备或者物品具有危险性需要立即处置的，生态环境主管部门应当委托具有处置能力的单位予以处置，处置费用由违法责任人承担；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_320925f3caed_24 : Rule :=
  ⟨"被查封、扣押的设施、设备或者物品具有危险性需要立即处置的", "生态环境主管部门", "", "委托具有处置能力的单位予以处置，处置费用由违法责任人承担", .duty⟩
theorem rule_320925f3caed_24 (e : Evidence) :
    review check_320925f3caed_24 e = outcome check_320925f3caed_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_320925f3caed_24.context = .yes ∧ e.party check_320925f3caed_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_320925f3caed_24.action = .yes ∧ qualification check_320925f3caed_24 e = .yes :=
  review_iff check_320925f3caed_24 e
example : tests check_320925f3caed_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十九条（节选）　从事过有色金属冶炼、石油加工、化工、焦化、电镀、制革等行业生产经营活动，以及从事过危险废物贮存、利用、处置活动的用地，在出让、转让、租赁、搬迁、收回前，土壤污染责任人或者土地使用权人应当依法开展土壤污染风险管控和修复活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_320925f3caed_49 : Rule :=
  ⟨"从事过有色金属冶炼、石油加工、化工、焦化、电镀、制革等行业生产经营活动，以及从事过危险废物贮存、利用、处置活动的用地，在出让、转让、租赁、搬迁、收回前", "土壤污染责任人或者土地使用权人", "依法", "开展土壤污染风险管控和修复活动", .duty⟩
theorem rule_320925f3caed_49 (e : Evidence) :
    review check_320925f3caed_49 e = outcome check_320925f3caed_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_320925f3caed_49.context = .yes ∧ e.party check_320925f3caed_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_320925f3caed_49.action = .yes ∧ qualification check_320925f3caed_49 e = .yes :=
  review_iff check_320925f3caed_49 e
example : tests check_320925f3caed_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第十条（节选）　市人民政府知识产权主管部门、知识产权管理部门、人民法院、人民检察院、公安机关、仲裁机构在处理专利、计算机软件、集成电路布图设计、技术秘密、植物新品种等专业性和技术性较强的知识产权案件时，可以按照国家、省有关规定选用技术调查官，为案件技术事实和专业问题的调查、分析、勘验等提供技术参考。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c7a67370032_10 : Rule :=
  ⟨"市人民政府知识产权主管部门、知识产权管理部门、人民法院、人民检察院、公安机关、仲裁机构在处理专利、计算机软件、集成电路布图设计、技术秘密、植物新品种等专业性和技术性较强的知识产权案件时，", "本分句依上下文确定的适用主体", "", "按照国家、省有关规定选用技术调查官，为案件技术事实和专业问题的调查、分析、勘验等提供技术参考", .choice⟩
theorem rule_7c7a67370032_10 (e : Evidence) :
    review check_7c7a67370032_10 e = outcome check_7c7a67370032_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c7a67370032_10.context = .yes ∧ e.party check_7c7a67370032_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c7a67370032_10.action = .yes ∧ qualification check_7c7a67370032_10 e = .yes :=
  review_iff check_7c7a67370032_10 e
example : tests check_7c7a67370032_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十八条（节选）　公共信用信息工作机构不得归集自然人个人信息的事项，依照法律、法规和国家有关规定执行。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d15e3820234d_18 : Rule :=
  ⟨"公共信用信息工作机构", "公共信用信息工作机构", "", "归集自然人个人信息的事项，依照法律、法规和国家有关规定执行", .ban⟩
theorem rule_d15e3820234d_18 (e : Evidence) :
    review check_d15e3820234d_18 e = outcome check_d15e3820234d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d15e3820234d_18.context = .yes ∧ e.party check_d15e3820234d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d15e3820234d_18.action = .yes ∧ qualification check_d15e3820234d_18 e = .yes :=
  review_iff check_d15e3820234d_18 e
example : tests check_d15e3820234d_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十八条（节选）　国家依法保护种子使用者的自主购种权，任何单位和个人不得干涉。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11720c215635_18 : Rule :=
  ⟨"国家依法保护种子使用者的自主购种权", "任何单位和个人", "", "干涉", .ban⟩
theorem rule_11720c215635_18 (e : Evidence) :
    review check_11720c215635_18 e = outcome check_11720c215635_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_11720c215635_18.context = .yes ∧ e.party check_11720c215635_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11720c215635_18.action = .yes ∧ qualification check_11720c215635_18 e = .yes :=
  review_iff check_11720c215635_18 e
example : tests check_11720c215635_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十七条（节选）　在港口新建或者改建、扩建危险货物作业场所、实施卫生除害处理的专用场所，应当依法办理有关手续，并取得港口主管部门的批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_073d63c669fb_27 : Rule :=
  ⟨"在港口新建或者改建、扩建危险货物作业场所、实施卫生除害处理的专用场所，", "本分句依上下文确定的适用主体", "依法", "办理有关手续，并取得港口主管部门的批准", .duty⟩
theorem rule_073d63c669fb_27 (e : Evidence) :
    review check_073d63c669fb_27 e = outcome check_073d63c669fb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_073d63c669fb_27.context = .yes ∧ e.party check_073d63c669fb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_073d63c669fb_27.action = .yes ∧ qualification check_073d63c669fb_27 e = .yes :=
  review_iff check_073d63c669fb_27 e
example : tests check_073d63c669fb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
