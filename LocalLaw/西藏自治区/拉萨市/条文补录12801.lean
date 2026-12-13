import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第十七条（节选）　代表小组的主要任务：（一）组织代表学习、宣传宪法、法律和法规；（二）传达学习市人民代表大会及其常务委员会的决议、决定；（三）根据人民群众普遍关心的问题，每年组织代表开展1—2项视察、调研活动，有条件的应当撰写调研报告；（四）办理市人民代表大会常务委员会交办的其他事项。
职责清单中适用项目的记录
-/
def check_fc288d91b5cd_17 : Rule :=
  ⟨"代表小组的主要任务：", .role, ["组织代表学习、宣传宪法、法律和法规", "传达学习市人民代表大会及其常务委员会的决议、决定", "根据人民群众普遍关心的问题，每年组织代表开展1—2项视察、调研活动，有条件的应当撰写调研报告", "办理市人民代表大会常务委员会交办的其他事项"]⟩
theorem rule_fc288d91b5cd_17 (e : Evidence) :
    confirmed check_fc288d91b5cd_17 e = true ↔ e.sameCase = true ∧ e.common check_fc288d91b5cd_17.head = .yes ∧
      (∃ s ∈ check_fc288d91b5cd_17.items, matched check_fc288d91b5cd_17 e s = true) ∧
      (requiresAll check_fc288d91b5cd_17.mode = true → ∀ s ∈ check_fc288d91b5cd_17.items, accounted check_fc288d91b5cd_17 e s = true) :=
  confirmed_iff check_fc288d91b5cd_17 e
set_option maxRecDepth 4096 in
example : tests check_fc288d91b5cd_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十六条（节选）　下列事项可以作为代表议案提出：（一）制定本市地方性法规，修改和废止现行法规，解释法规的议案；（二）应当由市人民代表大会及其常务委员会决定或者批准的重大事项的议案。
列举事项的分项归属
-/
def check_fc288d91b5cd_26 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定本市地方性法规，修改和废止现行法规，解释法规的议案", "应当由市人民代表大会及其常务委员会决定或者批准的重大事项的议案"]⟩
theorem rule_fc288d91b5cd_26 (e : Evidence) :
    confirmed check_fc288d91b5cd_26 e = true ↔ e.sameCase = true ∧ e.common check_fc288d91b5cd_26.head = .yes ∧
      (∃ s ∈ check_fc288d91b5cd_26.items, matched check_fc288d91b5cd_26 e s = true) ∧
      (requiresAll check_fc288d91b5cd_26.mode = true → ∀ s ∈ check_fc288d91b5cd_26.items, accounted check_fc288d91b5cd_26 e s = true) :=
  confirmed_iff check_fc288d91b5cd_26 e
set_option maxRecDepth 4096 in
example : tests check_fc288d91b5cd_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十七条（节选）　主席团职责：（一）主持市人民代表大会会议；（二）向大会提出议案和各项决议草案；（三）组织审议列入会议议程的议案和有关报告；（四）依法提出本级国家机关领导人员的人选；（五）主持大会选举，提出选举的具体办法草案；（六）决定议案、罢免案、质询案的审议程序和提出处理意见；（七）发布公告；（八）其他需要由主席团决定的事项。
职责清单中适用项目的记录
-/
def check_ebd26707a46a_17 : Rule :=
  ⟨"主席团职责：", .role, ["主持市人民代表大会会议", "向大会提出议案和各项决议草案", "组织审议列入会议议程的议案和有关报告", "依法提出本级国家机关领导人员的人选", "主持大会选举，提出选举的具体办法草案", "决定议案、罢免案、质询案的审议程序和提出处理意见", "发布公告", "其他需要由主席团决定的事项"]⟩
theorem rule_ebd26707a46a_17 (e : Evidence) :
    confirmed check_ebd26707a46a_17 e = true ↔ e.sameCase = true ∧ e.common check_ebd26707a46a_17.head = .yes ∧
      (∃ s ∈ check_ebd26707a46a_17.items, matched check_ebd26707a46a_17 e s = true) ∧
      (requiresAll check_ebd26707a46a_17.mode = true → ∀ s ∈ check_ebd26707a46a_17.items, accounted check_ebd26707a46a_17 e s = true) :=
  confirmed_iff check_ebd26707a46a_17 e
set_option maxRecDepth 4096 in
example : tests check_ebd26707a46a_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十九条（节选）　主席团常务主席职责：（一）对属于主席团职权范围内的事项向主席团提出建议；（二）必要时对会议日程安排作出调整；（三）可以召开代表团团长会议，听取各代表团审议意见并向主席团报告。
职责清单中适用项目的记录
-/
def check_ebd26707a46a_19 : Rule :=
  ⟨"主席团常务主席职责：", .role, ["对属于主席团职权范围内的事项向主席团提出建议", "必要时对会议日程安排作出调整", "可以召开代表团团长会议，听取各代表团审议意见并向主席团报告"]⟩
theorem rule_ebd26707a46a_19 (e : Evidence) :
    confirmed check_ebd26707a46a_19 e = true ↔ e.sameCase = true ∧ e.common check_ebd26707a46a_19.head = .yes ∧
      (∃ s ∈ check_ebd26707a46a_19.items, matched check_ebd26707a46a_19 e s = true) ∧
      (requiresAll check_ebd26707a46a_19.mode = true → ∀ s ∈ check_ebd26707a46a_19.items, accounted check_ebd26707a46a_19 e s = true) :=
  confirmed_iff check_ebd26707a46a_19 e
set_option maxRecDepth 4096 in
example : tests check_ebd26707a46a_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四条（节选）　制定地方性法规应当遵循下列原则：（一）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，不得同上位法相抵触，维护社会主义法制的统一、尊严、权威。（二）坚持和发展全过程人民民主，以人民为中心，体现人民意愿，代表人民的根本利益，坚持立法公开，广泛听取意见，保障人民通过多种途径参与立法活动。（三）科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；贯彻新发展理念，适应经济社会发展要求；从本市具体情况和实际需要出发，体现地方特色。（四）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。（五）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推进中华民族共同体建设。
逐项要求的履行记录
-/
def check_44fe35306cd6_4 : Rule :=
  ⟨"制定地方性法规应当遵循下列原则：", .duty, ["符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，不得同上位法相抵触，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，以人民为中心，体现人民意愿，代表人民的根本利益，坚持立法公开，广泛听取意见，保障人民通过多种途径参与立法活动", "科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；贯彻新发展理念，适应经济社会发展要求；从本市具体情况和实际需要出发，体现地方特色", "适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推进中华民族共同体建设"]⟩
theorem rule_44fe35306cd6_4 (e : Evidence) :
    confirmed check_44fe35306cd6_4 e = true ↔ e.sameCase = true ∧ e.common check_44fe35306cd6_4.head = .yes ∧
      (∃ s ∈ check_44fe35306cd6_4.items, matched check_44fe35306cd6_4 e s = true) ∧
      (requiresAll check_44fe35306cd6_4.mode = true → ∀ s ∈ check_44fe35306cd6_4.items, accounted check_44fe35306cd6_4 e s = true) :=
  confirmed_iff check_44fe35306cd6_4 e
set_option maxRecDepth 4096 in
example : tests check_44fe35306cd6_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十六条（节选）　市容环境卫生责任区的责任标准是：（一）保持市容整洁，无乱设摊点、乱搭建、乱堆放、乱吊挂、乱张贴、乱涂写、乱刻画等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土；（三）保持环境卫生设施的整洁、完好。
列举事项的分项归属
-/
def check_bd5b83cfad63_16 : Rule :=
  ⟨"市容环境卫生责任区的责任标准是：", .candidate, ["保持市容整洁，无乱设摊点、乱搭建、乱堆放、乱吊挂、乱张贴、乱涂写、乱刻画等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土", "保持环境卫生设施的整洁、完好"]⟩
theorem rule_bd5b83cfad63_16 (e : Evidence) :
    confirmed check_bd5b83cfad63_16 e = true ↔ e.sameCase = true ∧ e.common check_bd5b83cfad63_16.head = .yes ∧
      (∃ s ∈ check_bd5b83cfad63_16.items, matched check_bd5b83cfad63_16 e s = true) ∧
      (requiresAll check_bd5b83cfad63_16.mode = true → ∀ s ∈ check_bd5b83cfad63_16.items, accounted check_bd5b83cfad63_16 e s = true) :=
  confirmed_iff check_bd5b83cfad63_16 e
set_option maxRecDepth 4096 in
example : tests check_bd5b83cfad63_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
