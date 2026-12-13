import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十五条（节选）　任何单位和个人不得擅自移植、砍伐住宅小区的树木，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27b322dc3cb1_35 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "擅自移植、砍伐住宅小区的树木", .ban⟩
theorem rule_27b322dc3cb1_35 (e : Evidence) :
    review check_27b322dc3cb1_35 e = outcome check_27b322dc3cb1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_27b322dc3cb1_35.context = .yes ∧ e.party check_27b322dc3cb1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27b322dc3cb1_35.action = .yes ∧ qualification check_27b322dc3cb1_35 e = .yes :=
  review_iff check_27b322dc3cb1_35 e
example : tests check_27b322dc3cb1_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十一条（节选）　在遗址建设控制地带内进行工程建设，所建工程的体量、风格、高度、色彩等应当与遗址景观相协调，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc40a8f26159_11 : Rule :=
  ⟨"在遗址建设控制地带内进行工程建设，所建工程的体量、风格、高度、色彩等", "本分句依上下文确定的适用主体", "", "与遗址景观相协调", .duty⟩
theorem rule_dc40a8f26159_11 (e : Evidence) :
    review check_dc40a8f26159_11 e = outcome check_dc40a8f26159_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc40a8f26159_11.context = .yes ∧ e.party check_dc40a8f26159_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc40a8f26159_11.action = .yes ∧ qualification check_dc40a8f26159_11 e = .yes :=
  review_iff check_dc40a8f26159_11 e
example : tests check_dc40a8f26159_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十六条（节选）　市、县（市、区）林长应当推动建立部门协作机制，加强林长制成员单位以及其他相关部门之间的信息沟通、联系会商、协调服务、督查问效，加强林业部门与公安机关、综合执法机构的协作配合、线索移送、信息共享、技术支持，推动林业行政执法与刑事司法有效衔接，共同打击破坏森林资源等违法犯罪行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_76674ea6bbe2_16 : Rule :=
  ⟨"市、县（市、区）林长", "本分句依上下文确定的适用主体", "", "推动建立部门协作机制，加强林长制成员单位以及其他相关部门之间的信息沟通、联系会商、协调服务、督查问效，加强林业部门与公安机关、综合执法机构的协作配合、线索移送、信息共享、技术支持，推动林业行政执法与刑事司法有效衔接，共同打击破坏森林资源等违法犯罪行为", .duty⟩
theorem rule_76674ea6bbe2_16 (e : Evidence) :
    review check_76674ea6bbe2_16 e = outcome check_76674ea6bbe2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_76674ea6bbe2_16.context = .yes ∧ e.party check_76674ea6bbe2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76674ea6bbe2_16.action = .yes ∧ qualification check_76674ea6bbe2_16 e = .yes :=
  review_iff check_76674ea6bbe2_16 e
example : tests check_76674ea6bbe2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三十五条（节选）　拒不改正的，车辆不得上道路行驶，违反的由公安机关交通管理部门依法处理。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87d2ab12bcb9_35 : Rule :=
  ⟨"拒不改正的，车辆", "本分句依上下文确定的适用主体", "", "上道路行驶，违反的由公安机关交通管理部门依法处理", .ban⟩
theorem rule_87d2ab12bcb9_35 (e : Evidence) :
    review check_87d2ab12bcb9_35 e = outcome check_87d2ab12bcb9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_87d2ab12bcb9_35.context = .yes ∧ e.party check_87d2ab12bcb9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87d2ab12bcb9_35.action = .yes ∧ qualification check_87d2ab12bcb9_35 e = .yes :=
  review_iff check_87d2ab12bcb9_35 e
example : tests check_87d2ab12bcb9_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
