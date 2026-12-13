import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十七条（节选）　临时警戒线未经人民警察许可，任何人不得逾越。
整句前提与禁止行为
-/
def check_a9b58b671801_17 : Rule :=
  ⟨"临时警戒线未经人民警察许可", "任何人", "", "逾越", .ban⟩
theorem rule_a9b58b671801_17 (e : Evidence) :
    review check_a9b58b671801_17 e = outcome check_a9b58b671801_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b58b671801_17.context = .yes ∧ e.party check_a9b58b671801_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b58b671801_17.action = .yes ∧ qualification check_a9b58b671801_17 e = .yes :=
  review_iff check_a9b58b671801_17 e
example : tests check_a9b58b671801_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十九条（节选）　物业服务企业应当制定物业管理区域内安全防范应急预案，对突发性事件采取应急措施，及时报告有关行政管理部门和相关单位，并协助做好救助工作。
整句前提与履行义务
-/
def check_165598f092ac_29 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "制定物业管理区域内安全防范应急预案，对突发性事件采取应急措施，及时报告有关行政管理部门和相关单位，并协助做好救助工作", .duty⟩
theorem rule_165598f092ac_29 (e : Evidence) :
    review check_165598f092ac_29 e = outcome check_165598f092ac_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_165598f092ac_29.context = .yes ∧ e.party check_165598f092ac_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_165598f092ac_29.action = .yes ∧ qualification check_165598f092ac_29 e = .yes :=
  review_iff check_165598f092ac_29 e
example : tests check_165598f092ac_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十一条（节选）　申请设立畜禽定点屠宰厂（场）的，申请人应当向设区的市人民政府畜牧兽医主管部门提出申请，提交相关材料；
整句前提与履行义务
-/
def check_1c587638c036_11 : Rule :=
  ⟨"申请设立畜禽定点屠宰厂（场）的", "申请人", "", "向设区的市人民政府畜牧兽医主管部门提出申请，提交相关材料", .duty⟩
theorem rule_1c587638c036_11 (e : Evidence) :
    review check_1c587638c036_11 e = outcome check_1c587638c036_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_11.context = .yes ∧ e.party check_1c587638c036_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_11.action = .yes ∧ qualification check_1c587638c036_11 e = .yes :=
  review_iff check_1c587638c036_11 e
example : tests check_1c587638c036_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十三条（节选）　发生危害国家安全和公共利益、扰乱社会秩序、侵害公民人身安全和公私财产安全的群体性事件和暴力恐怖行为等社会安全事件，事发地公安机关应当根据现场情况依法采取相应的措施，进行先期处置，同时按规定报告。
整句前提与履行义务
-/
def check_92ca26063da8_33 : Rule :=
  ⟨"发生危害国家安全和公共利益、扰乱社会秩序、侵害公民人身安全和公私财产安全的群体性事件和暴力恐怖行为等社会安全事件", "事发地公安机关", "", "根据现场情况依法采取相应的措施，进行先期处置，同时按规定报告", .duty⟩
theorem rule_92ca26063da8_33 (e : Evidence) :
    review check_92ca26063da8_33 e = outcome check_92ca26063da8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_33.context = .yes ∧ e.party check_92ca26063da8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_33.action = .yes ∧ qualification check_92ca26063da8_33 e = .yes :=
  review_iff check_92ca26063da8_33 e
example : tests check_92ca26063da8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
