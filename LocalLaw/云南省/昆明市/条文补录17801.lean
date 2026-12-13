import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十九条（节选）　鼓励发展垂直绿化、屋顶绿化、桥梁绿化和林荫停车场等多种绿化形式，并可以折算绿地率。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9068056a7dfd_19 : Rule :=
  ⟨"鼓励发展垂直绿化、屋顶绿化、桥梁绿化和林荫停车场等多种绿化形式，并", "本分句依上下文确定的适用主体", "", "折算绿地率", .choice⟩
theorem rule_9068056a7dfd_19 (e : Evidence) :
    review check_9068056a7dfd_19 e = outcome check_9068056a7dfd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9068056a7dfd_19.context = .yes ∧ e.party check_9068056a7dfd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9068056a7dfd_19.action = .yes ∧ qualification check_9068056a7dfd_19 e = .yes :=
  review_iff check_9068056a7dfd_19 e
example : tests check_9068056a7dfd_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十七条（节选）　地下公共建筑内严禁使用液化石油气和闪点低于六十摄氏度的液体作燃料，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30b2145e9465_27 : Rule :=
  ⟨"地下公共建筑内", "本分句依上下文确定的适用主体", "", "使用液化石油气和闪点低于六十摄氏度的液体作燃料", .ban⟩
theorem rule_30b2145e9465_27 (e : Evidence) :
    review check_30b2145e9465_27 e = outcome check_30b2145e9465_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_30b2145e9465_27.context = .yes ∧ e.party check_30b2145e9465_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30b2145e9465_27.action = .yes ∧ qualification check_30b2145e9465_27 e = .yes :=
  review_iff check_30b2145e9465_27 e
example : tests check_30b2145e9465_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三条（节选）　在边远和交通不便的农村地区，可以设置仅限于向本地市场供应生猪产品的小型生猪屠宰场点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2b58e7ec9d4_3 : Rule :=
  ⟨"在边远和交通不便的农村地区，", "本分句依上下文确定的适用主体", "", "设置仅限于向本地市场供应生猪产品的小型生猪屠宰场点", .choice⟩
theorem rule_a2b58e7ec9d4_3 (e : Evidence) :
    review check_a2b58e7ec9d4_3 e = outcome check_a2b58e7ec9d4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2b58e7ec9d4_3.context = .yes ∧ e.party check_a2b58e7ec9d4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2b58e7ec9d4_3.action = .yes ∧ qualification check_a2b58e7ec9d4_3 e = .yes :=
  review_iff check_a2b58e7ec9d4_3 e
example : tests check_a2b58e7ec9d4_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十二条（节选）　社会医疗保险基金不得挤占和调剂，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b32455d340b4_22 : Rule :=
  ⟨"社会医疗保险基金", "本分句依上下文确定的适用主体", "", "挤占和调剂", .ban⟩
theorem rule_b32455d340b4_22 (e : Evidence) :
    review check_b32455d340b4_22 e = outcome check_b32455d340b4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_22.context = .yes ∧ e.party check_b32455d340b4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_22.action = .yes ∧ qualification check_b32455d340b4_22 e = .yes :=
  review_iff check_b32455d340b4_22 e
example : tests check_b32455d340b4_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
