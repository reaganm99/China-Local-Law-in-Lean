import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十条（节选）　县（区）人民政府是农村公路养护工作责任主体，履行以下养护职责：（一）建立符合本地实际的农村公路管理体制；（二）组织编制农村公路养护发展规划；（三）落实县（区）、乡镇、建制村农村公路养护工作机构和人员；（四）指导监督相关部门、乡镇人民政府履行具体管理养护职责；（五）依法组织划定农村公路用地和建筑控制区。
职责清单中适用项目的记录
-/
def check_0bdce701464a_20 : Rule :=
  ⟨"县（区）人民政府是农村公路养护工作责任主体，履行以下养护职责：", .role, ["建立符合本地实际的农村公路管理体制", "组织编制农村公路养护发展规划", "落实县（区）、乡镇、建制村农村公路养护工作机构和人员", "指导监督相关部门、乡镇人民政府履行具体管理养护职责", "依法组织划定农村公路用地和建筑控制区"]⟩
theorem rule_0bdce701464a_20 (e : Evidence) :
    confirmed check_0bdce701464a_20 e = true ↔ e.sameCase = true ∧ e.common check_0bdce701464a_20.head = .yes ∧
      (∃ s ∈ check_0bdce701464a_20.items, matched check_0bdce701464a_20 e s = true) ∧
      (requiresAll check_0bdce701464a_20.mode = true → ∀ s ∈ check_0bdce701464a_20.items, accounted check_0bdce701464a_20 e s = true) :=
  confirmed_iff check_0bdce701464a_20 e
set_option maxRecDepth 4096 in
example : tests check_0bdce701464a_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
