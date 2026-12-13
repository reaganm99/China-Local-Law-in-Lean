import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十七条（节选）　城市建成区内河道及河流沿线、道路沿线、公共区域、临时闲置土地、建设工地中的裸露地面及其他裸露地面，应当由下列单位或者个人采取绿化、遮盖或者透水铺装等方法防治扬尘污染：（一）国有土地由使用人或者管理人负责，没有使用人或者管理人的由市、县（区）人民政府确定的部门负责；（二）集体土地由所有人或者使用人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_68710c08cc61_37 : Rule :=
  ⟨"城市建成区内河道及河流沿线、道路沿线、公共区域、临时闲置土地、建设工地中的裸露地面及其他裸露地面，应当由下列单位或者个人采取绿化、遮盖或者透水铺装等方法防治扬尘污染：", .candidate, ["国有土地由使用人或者管理人负责，没有使用人或者管理人的由市、县（区）人民政府确定的部门负责", "集体土地由所有人或者使用人负责"]⟩
theorem rule_68710c08cc61_37 (e : Evidence) :
    confirmed check_68710c08cc61_37 e = true ↔ e.sameCase = true ∧ e.common check_68710c08cc61_37.head = .yes ∧
      (∃ s ∈ check_68710c08cc61_37.items, matched check_68710c08cc61_37 e s = true) ∧
      (requiresAll check_68710c08cc61_37.mode = true → ∀ s ∈ check_68710c08cc61_37.items, accounted check_68710c08cc61_37 e s = true) :=
  confirmed_iff check_68710c08cc61_37 e
set_option maxRecDepth 4096 in
example : tests check_68710c08cc61_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
