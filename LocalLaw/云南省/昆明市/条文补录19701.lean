import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第七条（节选）　代表议案应当由市人民代表大会的有关专门委员会（以下简称有关专门委员会）、市人民代表大会常务委员会（以下简称常委会）工作机构先进行审议和研究提出初步意见，经议案审查委员会审议后，向主席团提出关于议案处理意见的报告，再由主席团审议决定是否列入大会议程。
分句前提与独立义务核查
-/
def check_d6e0292b4402_7 : Rule :=
  ⟨"本条适用范围与共同条件", "代表议案", "", "由市人民代表大会的有关专门委员会（以下简称有关专门委员会）、市人民代表大会常务委员会（以下简称常委会）工作机构先进行审议和研究提出初步意见", .duty⟩
theorem rule_d6e0292b4402_7 (e : Evidence) :
    review check_d6e0292b4402_7 e = outcome check_d6e0292b4402_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e0292b4402_7.context = .yes ∧ e.party check_d6e0292b4402_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e0292b4402_7.action = .yes ∧ qualification check_d6e0292b4402_7 e = .yes :=
  review_iff check_d6e0292b4402_7 e
example : tests check_d6e0292b4402_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十九条（节选）　乡、镇人民政府对本行政区域内的乡村建设活动进行监督检查，对违反乡规划、村庄规划的建设行为，应当责令停止建设，限期改正。
分句前提与独立义务核查
-/
def check_56aa018d56cd_49 : Rule :=
  ⟨"乡、镇人民政府对本行政区域内的乡村建设活动进行监督检查，对违反乡规划、村庄规划的建设行为，", "本分句依上下文确定的适用主体", "", "责令停止建设", .duty⟩
theorem rule_56aa018d56cd_49 (e : Evidence) :
    review check_56aa018d56cd_49 e = outcome check_56aa018d56cd_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_56aa018d56cd_49.context = .yes ∧ e.party check_56aa018d56cd_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56aa018d56cd_49.action = .yes ∧ qualification check_56aa018d56cd_49 e = .yes :=
  review_iff check_56aa018d56cd_49 e
example : tests check_56aa018d56cd_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
