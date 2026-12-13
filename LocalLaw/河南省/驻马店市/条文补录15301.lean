import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十二条（节选）　二次供水设施管理单位应当对二次供水水质定期进行检测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_065526bfbc6a_42 : Rule :=
  ⟨"二次供水设施管理单位", "二次供水设施管理单位", "", "对二次供水水质定期进行检测", .duty⟩
theorem rule_065526bfbc6a_42 (e : Evidence) :
    review check_065526bfbc6a_42 e = outcome check_065526bfbc6a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_065526bfbc6a_42.context = .yes ∧ e.party check_065526bfbc6a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065526bfbc6a_42.action = .yes ∧ qualification check_065526bfbc6a_42 e = .yes :=
  review_iff check_065526bfbc6a_42 e
example : tests check_065526bfbc6a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二十二条（节选）　绿地保护和管理责任单位或者专业养护单位应当按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂、设施完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b62e7946981_22 : Rule :=
  ⟨"绿地保护和管理责任单位或者专业养护单位", "绿地保护和管理责任单位或者专业养护单位", "", "按照绿化养护技术规范对城市绿地进行养护管理，保持树木花草繁茂、设施完好", .duty⟩
theorem rule_7b62e7946981_22 (e : Evidence) :
    review check_7b62e7946981_22 e = outcome check_7b62e7946981_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b62e7946981_22.context = .yes ∧ e.party check_7b62e7946981_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b62e7946981_22.action = .yes ∧ qualification check_7b62e7946981_22 e = .yes :=
  review_iff check_7b62e7946981_22 e
example : tests check_7b62e7946981_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十六条（节选）　市政设施养护、维修单位应当编制养护、维修计划，开展日常巡查，依据有关技术标准和规范进行养护、维修；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfc63f50cca_16 : Rule :=
  ⟨"市政设施养护、维修单位", "市政设施养护、维修单位", "", "编制养护、维修计划，开展日常巡查，依据有关技术标准和规范进行养护、维修", .duty⟩
theorem rule_6bfc63f50cca_16 (e : Evidence) :
    review check_6bfc63f50cca_16 e = outcome check_6bfc63f50cca_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_16.context = .yes ∧ e.party check_6bfc63f50cca_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_16.action = .yes ∧ qualification check_6bfc63f50cca_16 e = .yes :=
  review_iff check_6bfc63f50cca_16 e
example : tests check_6bfc63f50cca_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十一条（节选）　埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，同时通知市政设施主管部门和公安交通管理部门，在一个工作日内按照规定补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfc63f50cca_21 : Rule :=
  ⟨"埋设在城市道路下的管线发生故障需要紧急抢修的，", "本分句依上下文确定的适用主体", "", "先行破路抢修，同时通知市政设施主管部门和公安交通管理部门，在一个工作日内按照规定补办批准手续", .choice⟩
theorem rule_6bfc63f50cca_21 (e : Evidence) :
    review check_6bfc63f50cca_21 e = outcome check_6bfc63f50cca_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_21.context = .yes ∧ e.party check_6bfc63f50cca_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_21.action = .yes ∧ qualification check_6bfc63f50cca_21 e = .yes :=
  review_iff check_6bfc63f50cca_21 e
example : tests check_6bfc63f50cca_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十六条（节选）　城市桥涵产权人或者管理人应当依照有关城市桥涵检测评估的规定，委托具有相应资质的机构，定期对城市桥涵设施进行检测评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfc63f50cca_26 : Rule :=
  ⟨"城市桥涵产权人或者管理人", "城市桥涵产权人或者管理人", "", "依照有关城市桥涵检测评估的规定，委托具有相应资质的机构，定期对城市桥涵设施进行检测评估", .duty⟩
theorem rule_6bfc63f50cca_26 (e : Evidence) :
    review check_6bfc63f50cca_26 e = outcome check_6bfc63f50cca_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_26.context = .yes ∧ e.party check_6bfc63f50cca_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_26.action = .yes ∧ qualification check_6bfc63f50cca_26 e = .yes :=
  review_iff check_6bfc63f50cca_26 e
example : tests check_6bfc63f50cca_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
