import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第二十条（节选）　出入厂数据、出入库数据和视频数据等应当实时传输至市固体废物信息管理平台。
适用语境与履行义务
-/
def check_1d254aee1dd1_20 : Rule :=
  ⟨"出入厂数据、出入库数据和视频数据等", "出入厂数据、出入库数据和视频数据等", "", "实时传输至市固体废物信息管理平台", .duty⟩
theorem rule_1d254aee1dd1_20 (e : Evidence) :
    review check_1d254aee1dd1_20 e = outcome check_1d254aee1dd1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d254aee1dd1_20.context = .yes ∧ e.party check_1d254aee1dd1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d254aee1dd1_20.action = .yes ∧ qualification check_1d254aee1dd1_20 e = .yes :=
  review_iff check_1d254aee1dd1_20 e
example : tests check_1d254aee1dd1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十条（节选）　加油站、采油厂等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
适用语境与履行义务
-/
def check_a0789d8a85d8_20 : Rule :=
  ⟨"加油站、采油厂等的地下油罐", "加油站、采油厂等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_a0789d8a85d8_20 (e : Evidence) :
    review check_a0789d8a85d8_20 e = outcome check_a0789d8a85d8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0789d8a85d8_20.context = .yes ∧ e.party check_a0789d8a85d8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0789d8a85d8_20.action = .yes ∧ qualification check_a0789d8a85d8_20 e = .yes :=
  review_iff check_a0789d8a85d8_20 e
example : tests check_a0789d8a85d8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
