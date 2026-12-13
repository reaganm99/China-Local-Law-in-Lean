import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十条（节选）　（三）加油站等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并按照有关标准和技术规范进行防渗漏监测；
同一事项的主体范围与履行义务
-/
def check_f8648c4fb3c6_30 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（三）加油站等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并按照有关标准和技术规范进行防渗漏监测", .duty⟩
theorem rule_f8648c4fb3c6_30 (e : Evidence) :
    review check_f8648c4fb3c6_30 e = outcome check_f8648c4fb3c6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8648c4fb3c6_30.context = .yes ∧ e.party check_f8648c4fb3c6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8648c4fb3c6_30.action = .yes ∧ qualification check_f8648c4fb3c6_30 e = .yes :=
  review_iff check_f8648c4fb3c6_30 e
example : tests check_f8648c4fb3c6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十九条（节选）　禁止通过侵占、损毁或者擅自移动、改变等方式干扰、破坏大气质量监测设施、大气污染物排放自动监测设备或者指使干扰、破坏大气质量监测设施、大气污染物排放自动监测设备。
同一事项的主体范围与禁止行为
-/
def check_2de1d706e95b_19 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "通过侵占、损毁或者擅自移动、改变等方式干扰、破坏大气质量监测设施、大气污染物排放自动监测设备或者指使干扰、破坏大气质量监测设施、大气污染物排放自动监测设备", .ban⟩
theorem rule_2de1d706e95b_19 (e : Evidence) :
    review check_2de1d706e95b_19 e = outcome check_2de1d706e95b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2de1d706e95b_19.context = .yes ∧ e.party check_2de1d706e95b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2de1d706e95b_19.action = .yes ∧ qualification check_2de1d706e95b_19 e = .yes :=
  review_iff check_2de1d706e95b_19 e
example : tests check_2de1d706e95b_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十二条（节选）　从事消防设施检测、安全监测、技术咨询、安全培训、安全评估、火灾损失核定等消防技术服务的机构及其执业人员应当取得相应资质、资格，对所提供的消防技术服务质量负责，并接受消防救援机构及有关部门的监督。
同一事项的主体范围与履行义务
-/
def check_30b2145e9465_32 : Rule :=
  ⟨"从事消防设施检测、安全监测、技术咨询、安全培训、安全评估、火灾损失核定等消防技术服务的机构及其执业人员", "依原条核实的行为主体或事项", "", "取得相应资质、资格，对所提供的消防技术服务质量负责，并接受消防救援机构及有关部门的监督", .duty⟩
theorem rule_30b2145e9465_32 (e : Evidence) :
    review check_30b2145e9465_32 e = outcome check_30b2145e9465_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_30b2145e9465_32.context = .yes ∧ e.party check_30b2145e9465_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30b2145e9465_32.action = .yes ∧ qualification check_30b2145e9465_32 e = .yes :=
  review_iff check_30b2145e9465_32 e
example : tests check_30b2145e9465_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
