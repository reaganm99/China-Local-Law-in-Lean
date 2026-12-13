import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第二十四条（节选）　从事犬只诊疗活动，应当依法取得动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4442d830991b_24 : Rule :=
  ⟨"从事犬只诊疗活动，", "本分句依上下文确定的适用主体", "依法", "取得动物诊疗许可证", .duty⟩
theorem rule_4442d830991b_24 (e : Evidence) :
    review check_4442d830991b_24 e = outcome check_4442d830991b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4442d830991b_24.context = .yes ∧ e.party check_4442d830991b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4442d830991b_24.action = .yes ∧ qualification check_4442d830991b_24 e = .yes :=
  review_iff check_4442d830991b_24 e
example : tests check_4442d830991b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第五条（节选）　发展和改革、公安、财政、生态环境、住房和城乡建设、交通运输、农业农村、文化和旅游、应急管理、自然资源和规划、城市管理等部门，应当在各自职责范围内做好河道管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9994dfa1545_5 : Rule :=
  ⟨"发展和改革、公安、财政、生态环境、住房和城乡建设、交通运输、农业农村、文化和旅游、应急管理、自然资源和规划、城市管理等部门，", "本分句依上下文确定的适用主体", "", "在各自职责范围内做好河道管理的相关工作", .duty⟩
theorem rule_f9994dfa1545_5 (e : Evidence) :
    review check_f9994dfa1545_5 e = outcome check_f9994dfa1545_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9994dfa1545_5.context = .yes ∧ e.party check_f9994dfa1545_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9994dfa1545_5.action = .yes ∧ qualification check_f9994dfa1545_5 e = .yes :=
  review_iff check_f9994dfa1545_5 e
example : tests check_f9994dfa1545_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十一条（节选）　电梯发生事故后，电梯使用单位应当按照应急预案采取措施，组织抢救，防止事故扩大，减少人员伤亡和财产损失，保护事故现场和有关证据，并及时向事故发生地负责特种设备安全监督管理的部门和有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ff06faa899d_21 : Rule :=
  ⟨"电梯发生事故后", "电梯使用单位", "", "按照应急预案采取措施，组织抢救，防止事故扩大，减少人员伤亡和财产损失，保护事故现场和有关证据，并及时向事故发生地负责特种设备安全监督管理的部门和有关部门报告", .duty⟩
theorem rule_6ff06faa899d_21 (e : Evidence) :
    review check_6ff06faa899d_21 e = outcome check_6ff06faa899d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ff06faa899d_21.context = .yes ∧ e.party check_6ff06faa899d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ff06faa899d_21.action = .yes ∧ qualification check_6ff06faa899d_21 e = .yes :=
  review_iff check_6ff06faa899d_21 e
example : tests check_6ff06faa899d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
