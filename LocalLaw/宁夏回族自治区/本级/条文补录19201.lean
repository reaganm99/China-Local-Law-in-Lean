import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第六条（节选）　夫妻双方都有实行计划生育的义务，
明文义务的履行记录
-/
def check_d5e54530b5b8_6 : Rule :=
  ⟨"夫妻双方", "本分句依上下文确定的适用主体", "", "实行计划生育", .duty⟩
theorem rule_d5e54530b5b8_6 (e : Evidence) :
    review check_d5e54530b5b8_6 e = outcome check_d5e54530b5b8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_6.context = .yes ∧ e.party check_d5e54530b5b8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_6.action = .yes ∧ qualification check_d5e54530b5b8_6 e = .yes :=
  review_iff check_d5e54530b5b8_6 e
example : tests check_d5e54530b5b8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第三十二条（节选）　用户享有优质用电、持续用电、明白消费的权利，
明文权利的行使记录
-/
def check_83a6481c4672_32 : Rule :=
  ⟨"用户", "本分句依上下文确定的适用主体", "", "优质用电、持续用电、明白消费", .right⟩
theorem rule_83a6481c4672_32 (e : Evidence) :
    review check_83a6481c4672_32 e = outcome check_83a6481c4672_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_32.context = .yes ∧ e.party check_83a6481c4672_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_32.action = .yes ∧ qualification check_83a6481c4672_32 e = .yes :=
  review_iff check_83a6481c4672_32 e
example : tests check_83a6481c4672_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第六条（节选）　消费者享有依法成立维护自身合法权益的社会团体的权利。
明文权利的行使记录
-/
def check_3bcca7453f14_6 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "依法成立维护自身合法权益的社会团体", .right⟩
theorem rule_3bcca7453f14_6 (e : Evidence) :
    review check_3bcca7453f14_6 e = outcome check_3bcca7453f14_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_6.context = .yes ∧ e.party check_3bcca7453f14_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_6.action = .yes ∧ qualification check_3bcca7453f14_6 e = .yes :=
  review_iff check_3bcca7453f14_6 e
example : tests check_3bcca7453f14_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十三条（节选）　妇女享有平等参与经济发展、平等获得经济资源和经济收益的权利。
明文权利的行使记录
-/
def check_16696bd43dac_33 : Rule :=
  ⟨"妇女", "本分句依上下文确定的适用主体", "", "平等参与经济发展、平等获得经济资源和经济收益", .right⟩
theorem rule_16696bd43dac_33 (e : Evidence) :
    review check_16696bd43dac_33 e = outcome check_16696bd43dac_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696bd43dac_33.context = .yes ∧ e.party check_16696bd43dac_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696bd43dac_33.action = .yes ∧ qualification check_16696bd43dac_33 e = .yes :=
  review_iff check_16696bd43dac_33 e
example : tests check_16696bd43dac_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第七条（节选）　一切机关、组织和个人都有依法保护文物的义务。
明文义务的履行记录
-/
def check_c16c85cf3155_7 : Rule :=
  ⟨"本条适用范围与共同条件", "一切机关、组织和个人", "", "依法保护文物", .duty⟩
theorem rule_c16c85cf3155_7 (e : Evidence) :
    review check_c16c85cf3155_7 e = outcome check_c16c85cf3155_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_7.context = .yes ∧ e.party check_c16c85cf3155_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_7.action = .yes ∧ qualification check_c16c85cf3155_7 e = .yes :=
  review_iff check_c16c85cf3155_7 e
example : tests check_c16c85cf3155_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第五条（节选）　残疾人在政治、经济、文化、社会和家庭生活等方面，享有同其他公民平等的权利。
明文权利的行使记录
-/
def check_fba39083c630_5 : Rule :=
  ⟨"残疾人在政治、经济、文化、社会和家庭生活等方面，", "本分句依上下文确定的适用主体", "", "同其他公民平等", .right⟩
theorem rule_fba39083c630_5 (e : Evidence) :
    review check_fba39083c630_5 e = outcome check_fba39083c630_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_5.context = .yes ∧ e.party check_fba39083c630_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_5.action = .yes ∧ qualification check_fba39083c630_5 e = .yes :=
  review_iff check_fba39083c630_5 e
example : tests check_fba39083c630_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第五条（节选）　水工程受法律保护，任何单位或者个人有保护的义务，
明文义务的履行记录
-/
def check_1c7120a31bcb_5 : Rule :=
  ⟨"水工程受法律保护", "任何单位或者个人", "", "保护", .duty⟩
theorem rule_1c7120a31bcb_5 (e : Evidence) :
    review check_1c7120a31bcb_5 e = outcome check_1c7120a31bcb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_5.context = .yes ∧ e.party check_1c7120a31bcb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_5.action = .yes ∧ qualification check_1c7120a31bcb_5 e = .yes :=
  review_iff check_1c7120a31bcb_5 e
example : tests check_1c7120a31bcb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第八条（节选）　任何单位和个人都有保护电力设施的义务，
明文义务的履行记录
-/
def check_cde6c0e0527e_8 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "保护电力设施", .duty⟩
theorem rule_cde6c0e0527e_8 (e : Evidence) :
    review check_cde6c0e0527e_8 e = outcome check_cde6c0e0527e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_8.context = .yes ∧ e.party check_cde6c0e0527e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_8.action = .yes ∧ qualification check_cde6c0e0527e_8 e = .yes :=
  review_iff check_cde6c0e0527e_8 e
example : tests check_cde6c0e0527e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十五条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_3a8c87355fcf_15 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_3a8c87355fcf_15 (e : Evidence) :
    review check_3a8c87355fcf_15 e = outcome check_3a8c87355fcf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_15.context = .yes ∧ e.party check_3a8c87355fcf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_15.action = .yes ∧ qualification check_3a8c87355fcf_15 e = .yes :=
  review_iff check_3a8c87355fcf_15 e
example : tests check_3a8c87355fcf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
