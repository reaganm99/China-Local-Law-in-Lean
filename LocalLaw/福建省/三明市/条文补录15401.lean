import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十条（节选）　城市园林绿化按照下列规定确定养护管理责任人：（一）城市公园、广场、道路等公共区域内的，由市、县（市、区）城市园林绿化主管部门按照权限，分级负责；背街小巷由所在乡（镇）人民政府、街道办事处负责；（二）文化体育场所、绿道、公路、铁路、河道、水库等区域内的，由其经营或者管理单位负责；（三）机关、团体、企业事业单位用地范围内的，由所在单位负责；（四）住宅小区内的，由业主或者其聘请的物业服务企业负责；未实行业主自主管理又未聘请物业服务企业的，由所在乡（镇）人民政府、街道办事处组织实施；（五）乡村集体组织投资兴办的，由乡村集体组织负责。
连续编号分项核对·列举事项的分项归属
-/
def check_44748d93c05a_20 : Rule :=
  ⟨"城市园林绿化按照下列规定确定养护管理责任人：", .candidate, ["城市公园、广场、道路等公共区域内的，由市、县（市、区）城市园林绿化主管部门按照权限，分级负责；背街小巷由所在乡（镇）人民政府、街道办事处负责", "文化体育场所、绿道、公路、铁路、河道、水库等区域内的，由其经营或者管理单位负责", "机关、团体、企业事业单位用地范围内的，由所在单位负责", "住宅小区内的，由业主或者其聘请的物业服务企业负责；未实行业主自主管理又未聘请物业服务企业的，由所在乡（镇）人民政府、街道办事处组织实施", "乡村集体组织投资兴办的，由乡村集体组织负责"]⟩
theorem rule_44748d93c05a_20 (e : Evidence) :
    confirmed check_44748d93c05a_20 e = true ↔ e.sameCase = true ∧ e.common check_44748d93c05a_20.head = .yes ∧
      (∃ s ∈ check_44748d93c05a_20.items, matched check_44748d93c05a_20 e s = true) ∧
      (requiresAll check_44748d93c05a_20.mode = true → ∀ s ∈ check_44748d93c05a_20.items, accounted check_44748d93c05a_20 e s = true) :=
  confirmed_iff check_44748d93c05a_20 e
set_option maxRecDepth 4096 in
example : tests check_44748d93c05a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第二十条（节选）　城市建成区公共用地的裸露地面，按照下列规定确定责任人，并采取绿化、硬化、透水铺装或者覆盖等扬尘污染防治措施：（一）单位管理范围内的，由所在单位负责；（二）居住区实行物业管理的，由物业服务企业负责；未实行物业管理的，由所在地乡（镇）人民政府、街道办事处负责；（三）市政道路、公共绿地、河道沿线坡地，由管理维护单位负责；（四）储备土地，由土地储备管理机构负责；（五）闲置土地，由土地使用权人或者管理人负责；（六）其他区域内的，由所在地乡（镇）人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_51ba0741494a_20 : Rule :=
  ⟨"城市建成区公共用地的裸露地面，按照下列规定确定责任人，并采取绿化、硬化、透水铺装或者覆盖等扬尘污染防治措施：", .candidate, ["单位管理范围内的，由所在单位负责", "居住区实行物业管理的，由物业服务企业负责；未实行物业管理的，由所在地乡（镇）人民政府、街道办事处负责", "市政道路、公共绿地、河道沿线坡地，由管理维护单位负责", "储备土地，由土地储备管理机构负责", "闲置土地，由土地使用权人或者管理人负责", "其他区域内的，由所在地乡（镇）人民政府、街道办事处负责"]⟩
theorem rule_51ba0741494a_20 (e : Evidence) :
    confirmed check_51ba0741494a_20 e = true ↔ e.sameCase = true ∧ e.common check_51ba0741494a_20.head = .yes ∧
      (∃ s ∈ check_51ba0741494a_20.items, matched check_51ba0741494a_20 e s = true) ∧
      (requiresAll check_51ba0741494a_20.mode = true → ∀ s ∈ check_51ba0741494a_20.items, accounted check_51ba0741494a_20 e s = true) :=
  confirmed_iff check_51ba0741494a_20 e
set_option maxRecDepth 4096 in
example : tests check_51ba0741494a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第十条（节选）　历史城区是名城的保护重点，其保护内容为：（一）历史城区的城址环境、自然风貌和“一山控城、坐西朝东、通山连水”的传统格局以及具备多时代特征的整体风貌；（二）尚书巷、红军街历史文化街区的历史街巷、空间尺度、景观环境和历史风貌；（三）青廉巷、后坊街等历史地段的传统风貌和地方特色；（四）其他需要保护的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_f75aaeb10db0_10 : Rule :=
  ⟨"历史城区是名城的保护重点，其保护内容为：", .candidate, ["历史城区的城址环境、自然风貌和“一山控城、坐西朝东、通山连水”的传统格局以及具备多时代特征的整体风貌", "尚书巷、红军街历史文化街区的历史街巷、空间尺度、景观环境和历史风貌", "青廉巷、后坊街等历史地段的传统风貌和地方特色", "其他需要保护的内容"]⟩
theorem rule_f75aaeb10db0_10 (e : Evidence) :
    confirmed check_f75aaeb10db0_10 e = true ↔ e.sameCase = true ∧ e.common check_f75aaeb10db0_10.head = .yes ∧
      (∃ s ∈ check_f75aaeb10db0_10.items, matched check_f75aaeb10db0_10 e s = true) ∧
      (requiresAll check_f75aaeb10db0_10.mode = true → ∀ s ∈ check_f75aaeb10db0_10.items, accounted check_f75aaeb10db0_10 e s = true) :=
  confirmed_iff check_f75aaeb10db0_10 e
set_option maxRecDepth 4096 in
example : tests check_f75aaeb10db0_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
