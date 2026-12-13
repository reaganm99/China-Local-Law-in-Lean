import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以市场主体需求为导向，持续深化简政放权、放管结合、优化服务改革，打造“贵人服务·毕须办”毕节营商环境品牌。
适用语境与履行义务
-/
def check_ec73b1adfc24_3 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，以市场主体需求为导向，持续深化简政放权、放管结合、优化服务改革，打造“贵人服务·毕须办”毕节营商环境品牌", .duty⟩
theorem rule_ec73b1adfc24_3 (e : Evidence) :
    review check_ec73b1adfc24_3 e = outcome check_ec73b1adfc24_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec73b1adfc24_3.context = .yes ∧ e.party check_ec73b1adfc24_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec73b1adfc24_3.action = .yes ∧ qualification check_ec73b1adfc24_3 e = .yes :=
  review_iff check_ec73b1adfc24_3 e
example : tests check_ec73b1adfc24_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第二十五条（节选）　市场主体可以通过12345热线、部门专线、线下投诉等提出有关营商环境的咨询和举报投诉。
适用语境与选择办理
-/
def check_ec73b1adfc24_25 : Rule :=
  ⟨"市场主体", "市场主体", "", "通过12345热线、部门专线、线下投诉等提出有关营商环境的咨询和举报投诉", .choice⟩
theorem rule_ec73b1adfc24_25 (e : Evidence) :
    review check_ec73b1adfc24_25 e = outcome check_ec73b1adfc24_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec73b1adfc24_25.context = .yes ∧ e.party check_ec73b1adfc24_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec73b1adfc24_25.action = .yes ∧ qualification check_ec73b1adfc24_25 e = .yes :=
  review_iff check_ec73b1adfc24_25 e
example : tests check_ec73b1adfc24_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十五条（节选）　在采暖供热期内，住宅热用户的室内温度不得低于18℃。
适用语境与禁止行为
-/
def check_16409ff17925_15 : Rule :=
  ⟨"在采暖供热期内", "住宅热用户的室内温度", "", "低于18℃", .ban⟩
theorem rule_16409ff17925_15 (e : Evidence) :
    review check_16409ff17925_15 e = outcome check_16409ff17925_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_16409ff17925_15.context = .yes ∧ e.party check_16409ff17925_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16409ff17925_15.action = .yes ∧ qualification check_16409ff17925_15 e = .yes :=
  review_iff check_16409ff17925_15 e
example : tests check_16409ff17925_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十二条（节选）　建设项目应当统一规划。
限定方式与履行义务
-/
def check_2022ca70e534_22 : Rule :=
  ⟨"建设项目", "建设项目", "统一", "规划", .duty⟩
theorem rule_2022ca70e534_22 (e : Evidence) :
    review check_2022ca70e534_22 e = outcome check_2022ca70e534_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2022ca70e534_22.context = .yes ∧ e.party check_2022ca70e534_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2022ca70e534_22.action = .yes ∧ qualification check_2022ca70e534_22 e = .yes :=
  review_iff check_2022ca70e534_22 e
example : tests check_2022ca70e534_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第四条（节选）　多元化解纠纷应当践行以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，深化“一中心一张网十联户”基层社会治理机制建设，推进法治与自治、德治相融合，实现政府治理同社会调节、居民自治良性互动，提高社会治理现代化水平，促进预防和化解纠纷工作的有效开展。
适用语境与履行义务
-/
def check_8818c79ee13a_4 : Rule :=
  ⟨"多元化解纠纷", "多元化解纠纷", "", "践行以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，深化“一中心一张网十联户”基层社会治理机制建设，推进法治与自治、德治相融合，实现政府治理同社会调节、居民自治良性互动，提高社会治理现代化水平，促进预防和化解纠纷工作的有效开展", .duty⟩
theorem rule_8818c79ee13a_4 (e : Evidence) :
    review check_8818c79ee13a_4 e = outcome check_8818c79ee13a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8818c79ee13a_4.context = .yes ∧ e.party check_8818c79ee13a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8818c79ee13a_4.action = .yes ∧ qualification check_8818c79ee13a_4 e = .yes :=
  review_iff check_8818c79ee13a_4 e
example : tests check_8818c79ee13a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
