import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十六条（节选）　建设工程选址，应当尽可能避开不可移动文物。
适用语境与履行义务
-/
def check_fa2ed1f8c149_16 : Rule :=
  ⟨"建设工程选址", "建设工程选址", "", "尽可能避开不可移动文物", .duty⟩
theorem rule_fa2ed1f8c149_16 (e : Evidence) :
    review check_fa2ed1f8c149_16 e = outcome check_fa2ed1f8c149_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa2ed1f8c149_16.context = .yes ∧ e.party check_fa2ed1f8c149_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa2ed1f8c149_16.action = .yes ∧ qualification check_fa2ed1f8c149_16 e = .yes :=
  review_iff check_fa2ed1f8c149_16 e
example : tests check_fa2ed1f8c149_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第三条（节选）　城市发展应当全面融入海绵城市建设理念。
限定方式与履行义务
-/
def check_572b128e372c_3 : Rule :=
  ⟨"城市发展", "城市发展", "全面", "融入海绵城市建设理念", .duty⟩
theorem rule_572b128e372c_3 (e : Evidence) :
    review check_572b128e372c_3 e = outcome check_572b128e372c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_572b128e372c_3.context = .yes ∧ e.party check_572b128e372c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_572b128e372c_3.action = .yes ∧ qualification check_572b128e372c_3 e = .yes :=
  review_iff check_572b128e372c_3 e
example : tests check_572b128e372c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十五条（节选）　建设单位编制项目建议书、可行性研究报告和设计招标文件应当明确海绵城市建设要求和内容，并组织勘察、设计、施工、监理等相关参建单位，全面落实海绵城市建设相关标准规范和技术导则。
适用语境与履行义务
-/
def check_572b128e372c_15 : Rule :=
  ⟨"建设单位编制项目建议书、可行性研究报告和设计招标文件", "建设单位编制项目建议书、可行性研究报告和设计招标文件", "", "明确海绵城市建设要求和内容，并组织勘察、设计、施工、监理等相关参建单位，全面落实海绵城市建设相关标准规范和技术导则", .duty⟩
theorem rule_572b128e372c_15 (e : Evidence) :
    review check_572b128e372c_15 e = outcome check_572b128e372c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_572b128e372c_15.context = .yes ∧ e.party check_572b128e372c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_572b128e372c_15.action = .yes ∧ qualification check_572b128e372c_15 e = .yes :=
  review_iff check_572b128e372c_15 e
example : tests check_572b128e372c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
