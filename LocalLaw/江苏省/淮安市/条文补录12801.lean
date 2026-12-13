import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十条（节选）　住宅物业管理区域内的下列配套设施设备和相关场所属于业主共有：（一）物业服务用房、门卫房、值班室、共用设施设备使用的房屋；（二）共用的架空层、走廊、楼梯间、电梯间；（三）除城镇公共道路以外的其他道路，以及除城镇公共绿地或者明示属于个人以外的其他绿地；（四）建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备；（五）其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施；（六）法律、法规规定的其他共有部分。
列举事项的分项归属
-/
def check_103ab5ba880e_10 : Rule :=
  ⟨"住宅物业管理区域内的下列配套设施设备和相关场所属于业主共有：", .candidate, ["物业服务用房、门卫房、值班室、共用设施设备使用的房屋", "共用的架空层、走廊、楼梯间、电梯间", "除城镇公共道路以外的其他道路，以及除城镇公共绿地或者明示属于个人以外的其他绿地", "建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备", "其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施", "法律、法规规定的其他共有部分"]⟩
theorem rule_103ab5ba880e_10 (e : Evidence) :
    confirmed check_103ab5ba880e_10 e = true ↔ e.sameCase = true ∧ e.common check_103ab5ba880e_10.head = .yes ∧
      (∃ s ∈ check_103ab5ba880e_10.items, matched check_103ab5ba880e_10 e s = true) ∧
      (requiresAll check_103ab5ba880e_10.mode = true → ∀ s ∈ check_103ab5ba880e_10.items, accounted check_103ab5ba880e_10 e s = true) :=
  confirmed_iff check_103ab5ba880e_10 e
set_option maxRecDepth 4096 in
example : tests check_103ab5ba880e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第八条（节选）　市人民代表大会制定地方性法规的权限是：（一）本市特别重大的事项；（二）市人民代表大会及其常务委员会的立法制度；（三）法律和省地方性法规规定由市人民代表大会制定地方性法规的事项；（四）市人民代表大会认为应当由其制定地方性法规的事项。
列举事项的分项归属
-/
def check_979ba8366144_8 : Rule :=
  ⟨"市人民代表大会制定地方性法规的权限是：", .candidate, ["本市特别重大的事项", "市人民代表大会及其常务委员会的立法制度", "法律和省地方性法规规定由市人民代表大会制定地方性法规的事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_979ba8366144_8 (e : Evidence) :
    confirmed check_979ba8366144_8 e = true ↔ e.sameCase = true ∧ e.common check_979ba8366144_8.head = .yes ∧
      (∃ s ∈ check_979ba8366144_8.items, matched check_979ba8366144_8 e s = true) ∧
      (requiresAll check_979ba8366144_8.mode = true → ∀ s ∈ check_979ba8366144_8.items, accounted check_979ba8366144_8 e s = true) :=
  confirmed_iff check_979ba8366144_8 e
set_option maxRecDepth 4096 in
example : tests check_979ba8366144_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
