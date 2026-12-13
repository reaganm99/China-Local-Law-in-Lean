import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第二十五条（节选）　在前款规定范围以外进行施工作业，不得危及公路路产安全和从事养护施工作业人员、过往行人和车辆的安全。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_62b28c224f87_25 : Rule :=
  ⟨"在前款规定范围以外进行施工作业，", "本分句依上下文确定的适用主体", "", "危及公路路产安全和从事养护施工作业人员、过往行人和车辆的安全", .ban⟩
theorem rule_62b28c224f87_25 (e : Evidence) :
    review check_62b28c224f87_25 e = outcome check_62b28c224f87_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_62b28c224f87_25.context = .yes ∧ e.party check_62b28c224f87_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62b28c224f87_25.action = .yes ∧ qualification check_62b28c224f87_25 e = .yes :=
  review_iff check_62b28c224f87_25 e
example : tests check_62b28c224f87_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三十七条（节选）　建设单位、施工单位、其他相关单位和个人违反本条例规定受到行政处罚的信息，应当依法记入本市信用信息系统。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5fb432bb24b_37 : Rule :=
  ⟨"建设单位、施工单位、其他相关单位和个人违反本条例规定受到行政处罚的信息，", "本分句依上下文确定的适用主体", "依法", "记入本市信用信息系统", .duty⟩
theorem rule_e5fb432bb24b_37 (e : Evidence) :
    review check_e5fb432bb24b_37 e = outcome check_e5fb432bb24b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fb432bb24b_37.context = .yes ∧ e.party check_e5fb432bb24b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fb432bb24b_37.action = .yes ∧ qualification check_e5fb432bb24b_37 e = .yes :=
  review_iff check_e5fb432bb24b_37 e
example : tests check_e5fb432bb24b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十一条（节选）　相关市级负有安全生产监督管理职责的部门应当对前款规定的数据报送的范围、要素和路径等制定指南或者规范。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6ccc1caf355f_21 : Rule :=
  ⟨"本条适用范围与共同条件", "相关市级负有安全生产监督管理职责的部门", "", "对前款规定的数据报送的范围、要素和路径等制定指南或者规范", .duty⟩
theorem rule_6ccc1caf355f_21 (e : Evidence) :
    review check_6ccc1caf355f_21 e = outcome check_6ccc1caf355f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_21.context = .yes ∧ e.party check_6ccc1caf355f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_21.action = .yes ∧ qualification check_6ccc1caf355f_21 e = .yes :=
  review_iff check_6ccc1caf355f_21 e
example : tests check_6ccc1caf355f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十七条（节选）　在直径六百毫米以上的排水管道、污水输送干线管道或者泵站、污水处理设施保护范围内从事前款可能影响设施安全施工作业活动的，应当事先向排水行政主管部门报送设施保护方案。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6c0d80ebec7c_37 : Rule :=
  ⟨"在直径六百毫米以上的排水管道、污水输送干线管道或者泵站、污水处理设施保护范围内从事前款可能影响设施安全施工作业活动的，", "本分句依上下文确定的适用主体", "事先", "向排水行政主管部门报送设施保护方案", .duty⟩
theorem rule_6c0d80ebec7c_37 (e : Evidence) :
    review check_6c0d80ebec7c_37 e = outcome check_6c0d80ebec7c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c0d80ebec7c_37.context = .yes ∧ e.party check_6c0d80ebec7c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c0d80ebec7c_37.action = .yes ∧ qualification check_6c0d80ebec7c_37 e = .yes :=
  review_iff check_6c0d80ebec7c_37 e
example : tests check_6c0d80ebec7c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第二十六条（节选）　禁止在保护范围内采矿、采石、采砂或者取土；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e05b612cca1_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在保护范围内采矿、采石、采砂或者取土", .ban⟩
theorem rule_4e05b612cca1_26 (e : Evidence) :
    review check_4e05b612cca1_26 e = outcome check_4e05b612cca1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e05b612cca1_26.context = .yes ∧ e.party check_4e05b612cca1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e05b612cca1_26.action = .yes ∧ qualification check_4e05b612cca1_26 e = .yes :=
  review_iff check_4e05b612cca1_26 e
example : tests check_4e05b612cca1_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十三条（节选）　任何组织和个人不得利用宗教进行危害国家安全、破坏民族团结、扰乱社会秩序、损害公民身体健康、妨碍国家教育制度等违法犯罪活动，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5567adcc145b_13 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "利用宗教进行危害国家安全、破坏民族团结、扰乱社会秩序、损害公民身体健康、妨碍国家教育制度等违法犯罪活动", .ban⟩
theorem rule_5567adcc145b_13 (e : Evidence) :
    review check_5567adcc145b_13 e = outcome check_5567adcc145b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_13.context = .yes ∧ e.party check_5567adcc145b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_13.action = .yes ∧ qualification check_5567adcc145b_13 e = .yes :=
  review_iff check_5567adcc145b_13 e
example : tests check_5567adcc145b_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二十一条（节选）　任何单位和个人不得设置其他院前医疗急救号码、冒用“120”号码，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fffddb5d76b9_21 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "设置其他院前医疗急救号码、冒用“120”号码", .ban⟩
theorem rule_fffddb5d76b9_21 (e : Evidence) :
    review check_fffddb5d76b9_21 e = outcome check_fffddb5d76b9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fffddb5d76b9_21.context = .yes ∧ e.party check_fffddb5d76b9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fffddb5d76b9_21.action = .yes ∧ qualification check_fffddb5d76b9_21 e = .yes :=
  review_iff check_fffddb5d76b9_21 e
example : tests check_fffddb5d76b9_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十七条（节选）　台湾同胞投资者的投资、购置的资产、工业产权、投资所得的利润和其他合法权益，受国家法律保护，并可以依法转让和继承。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2c817345546_27 : Rule :=
  ⟨"台湾同胞投资者的投资、购置的资产、工业产权、投资所得的利润和其他合法权益，受国家法律保护，并", "本分句依上下文确定的适用主体", "依法", "转让和继承", .choice⟩
theorem rule_d2c817345546_27 (e : Evidence) :
    review check_d2c817345546_27 e = outcome check_d2c817345546_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c817345546_27.context = .yes ∧ e.party check_d2c817345546_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c817345546_27.action = .yes ∧ qualification check_d2c817345546_27 e = .yes :=
  review_iff check_d2c817345546_27 e
example : tests check_d2c817345546_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
