import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十二条（节选）　市人民代表大会会议举行前，代表按照选举单位组成代表团。
指定事件之前的办理记录
-/
def check_ebd26707a46a_12 : Rule :=
  ⟨"市人民代表大会会议举行", "代表按照选举单位组成代表团", .before⟩
theorem rule_ebd26707a46a_12 (e : Evidence) :
    recordedInPhase check_ebd26707a46a_12 e = true ↔ e.sameCase = true ∧
    e.context check_ebd26707a46a_12.anchor = .yes ∧ e.occurrence check_ebd26707a46a_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ebd26707a46a_12.mode e = true :=
  timing_iff check_ebd26707a46a_12 e
example : tests check_ebd26707a46a_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十五条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，根据需要，市人民代表大会其他专门委员会和市人民代表大会常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题、法规对法律特殊保护群体权益的影响等进行评估。
指定事件之前的办理记录
-/
def check_44fe35306cd6_45 : Rule :=
  ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告", "根据需要，市人民代表大会其他专门委员会和市人民代表大会常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题、法规对法律特殊保护群体权益的影响等进行评估", .before⟩
theorem rule_44fe35306cd6_45 (e : Evidence) :
    recordedInPhase check_44fe35306cd6_45 e = true ↔ e.sameCase = true ∧
    e.context check_44fe35306cd6_45.anchor = .yes ∧ e.occurrence check_44fe35306cd6_45.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_44fe35306cd6_45.mode e = true :=
  timing_iff check_44fe35306cd6_45 e
example : tests check_44fe35306cd6_45 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
