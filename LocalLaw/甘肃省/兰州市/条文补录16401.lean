import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十二条（节选）　外地来本市承包南北两山绿化面积超过五十亩并按承包合同完成绿化任务，要求在本市落户的，经县（区）南北两山绿化主管部门审核，报经同级人民政府或者其指定的机关批准，可以办理本人及其配偶、子女的兰州市居民户口。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7b9dc5af577_22 : Rule :=
  ⟨"外地来本市承包南北两山绿化面积超过五十亩并按承包合同完成绿化任务，要求在本市落户的，经县（区）南北两山绿化主管部门审核，报经同级人民政府或者其指定的机关批准，", "本分句依上下文确定的适用主体", "", "办理本人及其配偶、子女的兰州市居民户口", .choice⟩
theorem rule_c7b9dc5af577_22 (e : Evidence) :
    review check_c7b9dc5af577_22 e = outcome check_c7b9dc5af577_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_22.context = .yes ∧ e.party check_c7b9dc5af577_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_22.action = .yes ∧ qualification check_c7b9dc5af577_22 e = .yes :=
  review_iff check_c7b9dc5af577_22 e
example : tests check_c7b9dc5af577_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十九条（节选）　在南北两山地质灾害高发易发区域内进行绿化建设，应当做好地质灾害危险性评估，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7b9dc5af577_29 : Rule :=
  ⟨"在南北两山地质灾害高发易发区域内进行绿化建设，", "本分句依上下文确定的适用主体", "", "做好地质灾害危险性评估", .duty⟩
theorem rule_c7b9dc5af577_29 (e : Evidence) :
    review check_c7b9dc5af577_29 e = outcome check_c7b9dc5af577_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_29.context = .yes ∧ e.party check_c7b9dc5af577_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_29.action = .yes ∧ qualification check_c7b9dc5af577_29 e = .yes :=
  review_iff check_c7b9dc5af577_29 e
example : tests check_c7b9dc5af577_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十条（节选）　交付市人民代表大会或者常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，可以按照本条例的有关程序重新提出，分别由主席团或者主任会议决定是否列入会议议程；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e40e3e9871ba_30 : Rule :=
  ⟨"交付市人民代表大会或者常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，", "本分句依上下文确定的适用主体", "", "按照本条例的有关程序重新提出，分别由主席团或者主任会议决定是否列入会议议程", .choice⟩
theorem rule_e40e3e9871ba_30 (e : Evidence) :
    review check_e40e3e9871ba_30 e = outcome check_e40e3e9871ba_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e40e3e9871ba_30.context = .yes ∧ e.party check_e40e3e9871ba_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e40e3e9871ba_30.action = .yes ∧ qualification check_e40e3e9871ba_30 e = .yes :=
  review_iff check_e40e3e9871ba_30 e
example : tests check_e40e3e9871ba_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十一条（节选）　终止服务前的车费，乘客应当按照规定支付。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b5f79c8eeb78_31 : Rule :=
  ⟨"终止服务前的车费，乘客", "本分句依上下文确定的适用主体", "", "按照规定支付", .duty⟩
theorem rule_b5f79c8eeb78_31 (e : Evidence) :
    review check_b5f79c8eeb78_31 e = outcome check_b5f79c8eeb78_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5f79c8eeb78_31.context = .yes ∧ e.party check_b5f79c8eeb78_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5f79c8eeb78_31.action = .yes ∧ qualification check_b5f79c8eeb78_31 e = .yes :=
  review_iff check_b5f79c8eeb78_31 e
example : tests check_b5f79c8eeb78_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十二条（节选）　机动车和非道路移动机械及其发动机向大气排放污染物不得超过本市执行的排放标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb1297de6897_12 : Rule :=
  ⟨"机动车和非道路移动机械及其发动机向大气排放污染物", "本分句依上下文确定的适用主体", "", "超过本市执行的排放标准", .ban⟩
theorem rule_cb1297de6897_12 (e : Evidence) :
    review check_cb1297de6897_12 e = outcome check_cb1297de6897_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb1297de6897_12.context = .yes ∧ e.party check_cb1297de6897_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb1297de6897_12.action = .yes ∧ qualification check_cb1297de6897_12 e = .yes :=
  review_iff check_cb1297de6897_12 e
example : tests check_cb1297de6897_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第七条（节选）　公安机关交通管理部门应当科学施划道路交通标志标线，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e6dd975685d_7 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "", "科学施划道路交通标志标线", .duty⟩
theorem rule_8e6dd975685d_7 (e : Evidence) :
    review check_8e6dd975685d_7 e = outcome check_8e6dd975685d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e6dd975685d_7.context = .yes ∧ e.party check_8e6dd975685d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e6dd975685d_7.action = .yes ∧ qualification check_8e6dd975685d_7 e = .yes :=
  review_iff check_8e6dd975685d_7 e
example : tests check_8e6dd975685d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十三条（节选）　禁止未经国家机动车产品主管部门许可生产的摩托车、动力装置驱动（含电力驱动）的三轮车、四轮车上道路行驶。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e6dd975685d_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "未经国家机动车产品主管部门许可生产的摩托车、动力装置驱动（含电力驱动）的三轮车、四轮车上道路行驶", .ban⟩
theorem rule_8e6dd975685d_13 (e : Evidence) :
    review check_8e6dd975685d_13 e = outcome check_8e6dd975685d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e6dd975685d_13.context = .yes ∧ e.party check_8e6dd975685d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e6dd975685d_13.action = .yes ∧ qualification check_8e6dd975685d_13 e = .yes :=
  review_iff check_8e6dd975685d_13 e
example : tests check_8e6dd975685d_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
