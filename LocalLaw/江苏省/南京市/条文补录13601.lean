import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十三条（节选）　市人民代表大会选举市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长和本市出席省人民代表大会代表，以及通过专门委员会成员的办法，由主席团提出草案，经各代表团审议后，由大会全体会议通过。
指定事件之后的办理记录
-/
def check_7790d977aa8b_43 : Rule :=
  ⟨"市人民代表大会选举市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长和本市出席省人民代表大会代表，以及通过专门委员会成员的办法，由主席团提出草案，经各代表团审议", "由大会全体会议通过", .after⟩
theorem rule_7790d977aa8b_43 (e : Evidence) :
    recordedInPhase check_7790d977aa8b_43 e = true ↔ e.sameCase = true ∧
    e.context check_7790d977aa8b_43.anchor = .yes ∧ e.occurrence check_7790d977aa8b_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7790d977aa8b_43.mode e = true :=
  timing_iff check_7790d977aa8b_43 e
example : tests check_7790d977aa8b_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会有关工作机构，对法规草案中主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题、法规对特殊群体权益的影响等进行评估。
指定事件之前的办理记录
-/
def check_6e31a4b6b7a9_52 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告", "根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会有关工作机构，对法规草案中主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题、法规对特殊群体权益的影响等进行评估", .before⟩
theorem rule_6e31a4b6b7a9_52 (e : Evidence) :
    recordedInPhase check_6e31a4b6b7a9_52 e = true ↔ e.sameCase = true ∧
    e.context check_6e31a4b6b7a9_52.anchor = .yes ∧ e.occurrence check_6e31a4b6b7a9_52.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6e31a4b6b7a9_52.mode e = true :=
  timing_iff check_6e31a4b6b7a9_52 e
example : tests check_6e31a4b6b7a9_52 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
