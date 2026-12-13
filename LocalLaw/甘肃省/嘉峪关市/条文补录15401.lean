import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十二条（节选）　绿化建设责任按照下列规定确定：（一）公园绿地、广场用地、防护绿地、区域绿地，按照建设管理养护责任分工，由绿化行政主管部门或者相关建设单位组织建设；（二）建设工程项目附属绿地的绿化由建设工程项目的建设单位组织建设；（三）单位附属绿地由建设单位组织建设；（四）铁路、公路、湖泊、河道、水库等管理范围内绿地由有关建设单位组织建设。
连续编号分项核对·列举事项的分项归属
-/
def check_8abb29f24d27_12 : Rule :=
  ⟨"绿化建设责任按照下列规定确定：", .candidate, ["公园绿地、广场用地、防护绿地、区域绿地，按照建设管理养护责任分工，由绿化行政主管部门或者相关建设单位组织建设", "建设工程项目附属绿地的绿化由建设工程项目的建设单位组织建设", "单位附属绿地由建设单位组织建设", "铁路、公路、湖泊、河道、水库等管理范围内绿地由有关建设单位组织建设"]⟩
theorem rule_8abb29f24d27_12 (e : Evidence) :
    confirmed check_8abb29f24d27_12 e = true ↔ e.sameCase = true ∧ e.common check_8abb29f24d27_12.head = .yes ∧
      (∃ s ∈ check_8abb29f24d27_12.items, matched check_8abb29f24d27_12 e s = true) ∧
      (requiresAll check_8abb29f24d27_12.mode = true → ∀ s ∈ check_8abb29f24d27_12.items, accounted check_8abb29f24d27_12 e s = true) :=
  confirmed_iff check_8abb29f24d27_12 e
set_option maxRecDepth 4096 in
example : tests check_8abb29f24d27_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十九条（节选）　绿化管护责任按照下列规定确定：（一）公园绿地、广场用地、防护绿地、区域绿地，由绿化行政主管部门或有关部门负责；（二）居住小区绿地实行物业管理的，物业服务企业按照约定为绿化管理责任人；居住小区绿地业主自行管理的，业主为绿化管理责任人；居住小区绿地未实行物业管理且业主未自行管理的，政府有关主管部门应当明确绿化管理责任人，管护费用由相应业主承担；（三）单位附属绿地，由该单位负责；（四）铁路、公路、湖泊、河道、水库管理范围内的绿地由其主管部门或者相关责任单位负责；（五）镇辖区内的公共区域绿地由镇人民政府负责。
连续编号分项核对·列举事项的分项归属
-/
def check_8abb29f24d27_29 : Rule :=
  ⟨"绿化管护责任按照下列规定确定：", .candidate, ["公园绿地、广场用地、防护绿地、区域绿地，由绿化行政主管部门或有关部门负责", "居住小区绿地实行物业管理的，物业服务企业按照约定为绿化管理责任人；居住小区绿地业主自行管理的，业主为绿化管理责任人；居住小区绿地未实行物业管理且业主未自行管理的，政府有关主管部门应当明确绿化管理责任人，管护费用由相应业主承担", "单位附属绿地，由该单位负责", "铁路、公路、湖泊、河道、水库管理范围内的绿地由其主管部门或者相关责任单位负责", "镇辖区内的公共区域绿地由镇人民政府负责"]⟩
theorem rule_8abb29f24d27_29 (e : Evidence) :
    confirmed check_8abb29f24d27_29 e = true ↔ e.sameCase = true ∧ e.common check_8abb29f24d27_29.head = .yes ∧
      (∃ s ∈ check_8abb29f24d27_29.items, matched check_8abb29f24d27_29 e s = true) ∧
      (requiresAll check_8abb29f24d27_29.mode = true → ∀ s ∈ check_8abb29f24d27_29.items, accounted check_8abb29f24d27_29 e s = true) :=
  confirmed_iff check_8abb29f24d27_29 e
set_option maxRecDepth 4096 in
example : tests check_8abb29f24d27_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
