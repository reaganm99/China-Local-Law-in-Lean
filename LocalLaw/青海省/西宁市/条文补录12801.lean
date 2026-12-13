import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第三条（节选）　本条例所规范管理的服务行业是指在经营、加工或者其他服务活动中，直接或者间接向周围环境排放污染物对环境造成污染和危害的下列行业：（一）宾馆、旅馆服务业；（二）餐饮服务业；（三）娱乐服务业；（四）洗染、美容保健、体育健身、沐浴、摄影扩印等服务业；（五）机动车辆维修、保养、清洗和五金修配加工等服务业；（六）其他对居民生活环境造成不良影响的服务业。
列举事项的分项归属
-/
def check_61f8618d7f65_3 : Rule :=
  ⟨"本条例所规范管理的服务行业是指在经营、加工或者其他服务活动中，直接或者间接向周围环境排放污染物对环境造成污染和危害的下列行业：", .candidate, ["宾馆、旅馆服务业", "餐饮服务业", "娱乐服务业", "洗染、美容保健、体育健身、沐浴、摄影扩印等服务业", "机动车辆维修、保养、清洗和五金修配加工等服务业", "其他对居民生活环境造成不良影响的服务业"]⟩
theorem rule_61f8618d7f65_3 (e : Evidence) :
    confirmed check_61f8618d7f65_3 e = true ↔ e.sameCase = true ∧ e.common check_61f8618d7f65_3.head = .yes ∧
      (∃ s ∈ check_61f8618d7f65_3.items, matched check_61f8618d7f65_3 e s = true) ∧
      (requiresAll check_61f8618d7f65_3.mode = true → ∀ s ∈ check_61f8618d7f65_3.items, accounted check_61f8618d7f65_3 e s = true) :=
  confirmed_iff check_61f8618d7f65_3 e
set_option maxRecDepth 4096 in
example : tests check_61f8618d7f65_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十二条（节选）　物业管理区域内的下列配套设施设备和相关场所属于业主共有：（一）物业服务用房、门卫房、值班室、共用设施设备使用的房屋；（二）共用的架空层、走廊、楼梯间、电梯间；（三）物业管理区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地；（四）建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备；（五）其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施；（六）法律、法规规定的其他共有部分。
列举事项的分项归属
-/
def check_0e50ab69a8e7_12 : Rule :=
  ⟨"物业管理区域内的下列配套设施设备和相关场所属于业主共有：", .candidate, ["物业服务用房、门卫房、值班室、共用设施设备使用的房屋", "共用的架空层、走廊、楼梯间、电梯间", "物业管理区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地", "建设单位以商品房买卖合同或者其他书面形式承诺归业主共有的房屋和设施设备", "其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施", "法律、法规规定的其他共有部分"]⟩
theorem rule_0e50ab69a8e7_12 (e : Evidence) :
    confirmed check_0e50ab69a8e7_12 e = true ↔ e.sameCase = true ∧ e.common check_0e50ab69a8e7_12.head = .yes ∧
      (∃ s ∈ check_0e50ab69a8e7_12.items, matched check_0e50ab69a8e7_12 e s = true) ∧
      (requiresAll check_0e50ab69a8e7_12.mode = true → ∀ s ∈ check_0e50ab69a8e7_12.items, accounted check_0e50ab69a8e7_12 e s = true) :=
  confirmed_iff check_0e50ab69a8e7_12 e
set_option maxRecDepth 4096 in
example : tests check_0e50ab69a8e7_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
