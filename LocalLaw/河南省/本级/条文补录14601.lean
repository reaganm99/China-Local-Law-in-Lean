import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第四条（节选）　常委会组成人员应当坚定维护党中央权威和集中统一领导，牢固树立政治意识、大局意识、核心意识、看齐意识，全面贯彻党的基本理论、基本路线、基本方略，紧紧围绕统筹推进经济建设、政治建设、文化建设、社会建设、生态文明建设的总体布局和协调推进全面建成小康社会、全面深化改革、全面依法治国、全面从严治党的战略布局，紧紧围绕河南经济社会发展大局，以对党和人民高度负责的精神，依法履职尽责，推动国家和本省重大决策部署的贯彻落实。
适用语境与履行义务
-/
def check_f5dfc67c0671_4 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "坚定维护党中央权威和集中统一领导，牢固树立政治意识、大局意识、核心意识、看齐意识，全面贯彻党的基本理论、基本路线、基本方略，紧紧围绕统筹推进经济建设、政治建设、文化建设、社会建设、生态文明建设的总体布局和协调推进全面建成小康社会、全面深化改革、全面依法治国、全面从严治党的战略布局，紧紧围绕河南经济社会发展大局，以对党和人民高度负责的精神，依法履职尽责，推动国家和本省重大决策部署的贯彻落实", .duty⟩
theorem rule_f5dfc67c0671_4 (e : Evidence) :
    review check_f5dfc67c0671_4 e = outcome check_f5dfc67c0671_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5dfc67c0671_4.context = .yes ∧ e.party check_f5dfc67c0671_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5dfc67c0671_4.action = .yes ∧ qualification check_f5dfc67c0671_4 e = .yes :=
  review_iff check_f5dfc67c0671_4 e
example : tests check_f5dfc67c0671_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二十七条（节选）　法律援助机构可以在人民法院、人民检察院和看守所等场所派驻值班律师，依法为没有辩护人的犯罪嫌疑人、被告人提供法律咨询、程序选择建议、申请变更强制措施、对案件处理提出意见等法律帮助。
适用语境与选择办理
-/
def check_72ee10df47e5_27 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "在人民法院、人民检察院和看守所等场所派驻值班律师，依法为没有辩护人的犯罪嫌疑人、被告人提供法律咨询、程序选择建议、申请变更强制措施、对案件处理提出意见等法律帮助", .choice⟩
theorem rule_72ee10df47e5_27 (e : Evidence) :
    review check_72ee10df47e5_27 e = outcome check_72ee10df47e5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_72ee10df47e5_27.context = .yes ∧ e.party check_72ee10df47e5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72ee10df47e5_27.action = .yes ∧ qualification check_72ee10df47e5_27 e = .yes :=
  review_iff check_72ee10df47e5_27 e
example : tests check_72ee10df47e5_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十九条（节选）　业主不得以放弃权利为由不履行业主义务。
适用语境与禁止行为
-/
def check_f97e84ca3def_19 : Rule :=
  ⟨"业主", "业主", "", "以放弃权利为由不履行业主义务", .ban⟩
theorem rule_f97e84ca3def_19 (e : Evidence) :
    review check_f97e84ca3def_19 e = outcome check_f97e84ca3def_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97e84ca3def_19.context = .yes ∧ e.party check_f97e84ca3def_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97e84ca3def_19.action = .yes ∧ qualification check_f97e84ca3def_19 e = .yes :=
  review_iff check_f97e84ca3def_19 e
example : tests check_f97e84ca3def_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
