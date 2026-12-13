import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第三十七条（节选）　运营企业应当保障安全生产经费投入，
首项明确行为的履行义务
-/
def check_843d252c2bb0_37 : Rule :=
  ⟨"本条适用范围与共同条件", "运营企业", "", "保障安全生产经费投入", .duty⟩
theorem rule_843d252c2bb0_37 (e : Evidence) :
    review check_843d252c2bb0_37 e = outcome check_843d252c2bb0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_843d252c2bb0_37.context = .yes ∧ e.party check_843d252c2bb0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_843d252c2bb0_37.action = .yes ∧ qualification check_843d252c2bb0_37 e = .yes :=
  review_iff check_843d252c2bb0_37 e
example : tests check_843d252c2bb0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十二条（节选）　实施老旧街区更新改造的，应当完善老旧楼宇等建筑安全和使用功能，
首项明确行为的履行义务
-/
def check_ece0151f5db6_22 : Rule :=
  ⟨"实施老旧街区更新改造的，", "本分句依上下文确定的适用主体", "", "完善老旧楼宇等建筑安全和使用功能", .duty⟩
theorem rule_ece0151f5db6_22 (e : Evidence) :
    review check_ece0151f5db6_22 e = outcome check_ece0151f5db6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ece0151f5db6_22.context = .yes ∧ e.party check_ece0151f5db6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ece0151f5db6_22.action = .yes ∧ qualification check_ece0151f5db6_22 e = .yes :=
  review_iff check_ece0151f5db6_22 e
example : tests check_ece0151f5db6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十四条（节选）　市、旗县区人民政府生态环境和其他有关部门对管辖范围内的排污单位进行现场检查，被检查的单位应当给予配合，
首项明确行为的履行义务
-/
def check_bf934df222ff_24 : Rule :=
  ⟨"市、旗县区人民政府生态环境和其他有关部门对管辖范围内的排污单位进行现场检查", "被检查的单位", "", "给予配合", .duty⟩
theorem rule_bf934df222ff_24 (e : Evidence) :
    review check_bf934df222ff_24 e = outcome check_bf934df222ff_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf934df222ff_24.context = .yes ∧ e.party check_bf934df222ff_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf934df222ff_24.action = .yes ∧ qualification check_bf934df222ff_24 e = .yes :=
  review_iff check_bf934df222ff_24 e
example : tests check_bf934df222ff_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
