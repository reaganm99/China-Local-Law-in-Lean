import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第二十一条（节选）　违法建（构）筑物有下列情形之一的，属于尚可采取改正措施的情形：（一）取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合许可要求的;（二）未取得建设工程规划许可证进行开工建设，但已取得城乡规划部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的；3.其他尚可采取改正措施的情形。
择一事由的触发
-/
def check_3d4d48a10e05_21 : Rule :=
  ⟨"违法建（构）筑物有下列情形之一的，属于尚可采取改正措施的情形：", .reason, ["取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合许可要求的", "未取得建设工程规划许可证进行开工建设，但已取得城乡规划部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的；3.其他尚可采取改正措施的情形"]⟩
theorem rule_3d4d48a10e05_21 (e : Evidence) :
    confirmed check_3d4d48a10e05_21 e = true ↔ e.sameCase = true ∧ e.common check_3d4d48a10e05_21.head = .yes ∧
      (∃ s ∈ check_3d4d48a10e05_21.items, matched check_3d4d48a10e05_21 e s = true) ∧
      (requiresAll check_3d4d48a10e05_21.mode = true → ∀ s ∈ check_3d4d48a10e05_21.items, accounted check_3d4d48a10e05_21 e s = true) :=
  confirmed_iff check_3d4d48a10e05_21 e
set_option maxRecDepth 4096 in
example : tests check_3d4d48a10e05_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
