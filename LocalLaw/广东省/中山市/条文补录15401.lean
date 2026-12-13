import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十二条（节选）　本市的饮用水水源保护区经省人民政府批准确定后，除下列情形外不得调整：（一）取水口发生改变的；（二）供排水格局统筹调整的；（三）国家、省重点建设项目和线性工程建设项目确实无法避绕饮用水水源保护区的；（四）其他确需调整的情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_a0789d8a85d8_22 : Rule :=
  ⟨"本市的饮用水水源保护区经省人民政府批准确定后，除下列情形外不得调整：", .prohibited, ["取水口发生改变的", "供排水格局统筹调整的", "国家、省重点建设项目和线性工程建设项目确实无法避绕饮用水水源保护区的", "其他确需调整的情形"]⟩
theorem rule_a0789d8a85d8_22 (e : Evidence) :
    confirmed check_a0789d8a85d8_22 e = true ↔ e.sameCase = true ∧ e.common check_a0789d8a85d8_22.head = .yes ∧
      (∃ s ∈ check_a0789d8a85d8_22.items, matched check_a0789d8a85d8_22 e s = true) ∧
      (requiresAll check_a0789d8a85d8_22.mode = true → ∀ s ∈ check_a0789d8a85d8_22.items, accounted check_a0789d8a85d8_22 e s = true) :=
  confirmed_iff check_a0789d8a85d8_22 e
set_option maxRecDepth 4096 in
example : tests check_a0789d8a85d8_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第二十三条（节选）　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括且不限于城市水系以及建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：（一）透水铺装、生物滞留、下沉式绿地、绿色屋顶、渗透塘、渗井等渗滞类设施；（二）蓄水池、滞留塘（湿塘）、调节塘（干塘）等调蓄类设施；（三）雨水湿地、砂滤池等截污净化类设施；（四）植草沟、渗管、渗渠、管渠及附属构筑物等转输类设施。
连续编号分项核对·列举事项的分项归属
-/
def check_946b43d36635_23 : Rule :=
  ⟨"本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括且不限于城市水系以及建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：", .candidate, ["透水铺装、生物滞留、下沉式绿地、绿色屋顶、渗透塘、渗井等渗滞类设施", "蓄水池、滞留塘（湿塘）、调节塘（干塘）等调蓄类设施", "雨水湿地、砂滤池等截污净化类设施", "植草沟、渗管、渗渠、管渠及附属构筑物等转输类设施"]⟩
theorem rule_946b43d36635_23 (e : Evidence) :
    confirmed check_946b43d36635_23 e = true ↔ e.sameCase = true ∧ e.common check_946b43d36635_23.head = .yes ∧
      (∃ s ∈ check_946b43d36635_23.items, matched check_946b43d36635_23 e s = true) ∧
      (requiresAll check_946b43d36635_23.mode = true → ∀ s ∈ check_946b43d36635_23.items, accounted check_946b43d36635_23 e s = true) :=
  confirmed_iff check_946b43d36635_23 e
set_option maxRecDepth 4096 in
example : tests check_946b43d36635_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
