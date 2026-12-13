import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十三条（节选）　省人民代表大会选举省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表，以及通过专门委员会成员的办法，由主席团提出草案，经各代表团审议后，由大会全体会议通过。
指定事件之后的办理记录
-/
def check_294b2a91c307_43 : Rule :=
  ⟨"省人民代表大会选举省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表，以及通过专门委员会成员的办法，由主席团提出草案，经各代表团审议", "由大会全体会议通过", .after⟩
theorem rule_294b2a91c307_43 (e : Evidence) :
    recordedInPhase check_294b2a91c307_43 e = true ↔ e.sameCase = true ∧
    e.context check_294b2a91c307_43.anchor = .yes ∧ e.occurrence check_294b2a91c307_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_294b2a91c307_43.mode e = true :=
  timing_iff check_294b2a91c307_43 e
example : tests check_294b2a91c307_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会工作机构，对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题、法规对法律特殊保护群体权益的影响等进行评估。
指定事件之前的办理记录
-/
def check_b6c8d2f959a6_53 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告", "根据需要，法制工作委员会可以会同有关专门委员会或者常务委员会工作机构，对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题、法规对法律特殊保护群体权益的影响等进行评估", .before⟩
theorem rule_b6c8d2f959a6_53 (e : Evidence) :
    recordedInPhase check_b6c8d2f959a6_53 e = true ↔ e.sameCase = true ∧
    e.context check_b6c8d2f959a6_53.anchor = .yes ∧ e.occurrence check_b6c8d2f959a6_53.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b6c8d2f959a6_53.mode e = true :=
  timing_iff check_b6c8d2f959a6_53 e
example : tests check_b6c8d2f959a6_53 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十五条（节选）　在地方各级人民代表大会换届选举工作结束后，选举机构随之撤销。
指定事件之后的办理记录
-/
def check_85a0262c198f_15 : Rule :=
  ⟨"在地方各级人民代表大会换届选举工作结束", "选举机构随之撤销", .after⟩
theorem rule_85a0262c198f_15 (e : Evidence) :
    recordedInPhase check_85a0262c198f_15 e = true ↔ e.sameCase = true ∧
    e.context check_85a0262c198f_15.anchor = .yes ∧ e.occurrence check_85a0262c198f_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_85a0262c198f_15.mode e = true :=
  timing_iff check_85a0262c198f_15 e
example : tests check_85a0262c198f_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十七条（节选）　每次选举工作结束后，选民名册由乡级人民代表大会主席团或者市辖区、不设区的市的人民代表大会常务委员会在街道设立的工作机构保管。
指定事件之后的办理记录
-/
def check_85a0262c198f_37 : Rule :=
  ⟨"每次选举工作结束", "选民名册由乡级人民代表大会主席团或者市辖区、不设区的市的人民代表大会常务委员会在街道设立的工作机构保管", .after⟩
theorem rule_85a0262c198f_37 (e : Evidence) :
    recordedInPhase check_85a0262c198f_37 e = true ↔ e.sameCase = true ∧
    e.context check_85a0262c198f_37.anchor = .yes ∧ e.occurrence check_85a0262c198f_37.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_85a0262c198f_37.mode e = true :=
  timing_iff check_85a0262c198f_37 e
example : tests check_85a0262c198f_37 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十八条（节选）　文物保护工程竣工后，项目的审批机关视工程项目的实际情况成立验收小组或者委托有关单位，组织竣工验收。
指定事件之后的办理记录
-/
def check_42e7901bd425_18 : Rule :=
  ⟨"文物保护工程竣工", "项目的审批机关视工程项目的实际情况成立验收小组或者委托有关单位，组织竣工验收", .after⟩
theorem rule_42e7901bd425_18 (e : Evidence) :
    recordedInPhase check_42e7901bd425_18 e = true ↔ e.sameCase = true ∧
    e.context check_42e7901bd425_18.anchor = .yes ∧ e.occurrence check_42e7901bd425_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_42e7901bd425_18.mode e = true :=
  timing_iff check_42e7901bd425_18 e
example : tests check_42e7901bd425_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
