import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十二条（节选）　应当由市人民代表大会制定法规以外的下列事项，市人民代表大会常务委员会可以制定法规：（一）为执行法律、行政法规和广东省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要制定法规的；（三）除立法法第十一条所列只能制定法律的事项外，国家尚未制定法律、行政法规的；（四）全国人民代表大会及其常务委员会授权地方规定的；（五）法律、行政法规规定由地方作出规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_4bf95396d49a_32 : Rule :=
  ⟨"应当由市人民代表大会制定法规以外的下列事项，市人民代表大会常务委员会可以制定法规：", .candidate, ["为执行法律、行政法规和广东省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要制定法规的", "除立法法第十一条所列只能制定法律的事项外，国家尚未制定法律、行政法规的", "全国人民代表大会及其常务委员会授权地方规定的", "法律、行政法规规定由地方作出规定的"]⟩
theorem rule_4bf95396d49a_32 (e : Evidence) :
    confirmed check_4bf95396d49a_32 e = true ↔ e.sameCase = true ∧ e.common check_4bf95396d49a_32.head = .yes ∧
      (∃ s ∈ check_4bf95396d49a_32.items, matched check_4bf95396d49a_32 e s = true) ∧
      (requiresAll check_4bf95396d49a_32.mode = true → ∀ s ∈ check_4bf95396d49a_32.items, accounted check_4bf95396d49a_32 e s = true) :=
  confirmed_iff check_4bf95396d49a_32 e
set_option maxRecDepth 4096 in
example : tests check_4bf95396d49a_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第五条（节选）　市、区人民政府、横琴新区和经济功能区管理委员会设立妇女儿童工作委员会，负责组织、协调、指导、督促妇女权益保障工作，履行以下职责：（一）组织和协调政府有关部门制定和实施妇女发展规划；（二）组织宣传妇女权益保障法律、法规及有关政策；（三）协调、指导有关部门和单位做好妇女权益保障工作，督促有关部门和单位依法查处侵害妇女权益的行为；（四）表彰、奖励在妇女权益保障工作中成绩显著的组织和个人；（五）其他应当由妇女儿童工作委员会履行的职责。
连续编号分项核对·列举事项的分项归属
-/
def check_ccfc7a60feb6_5 : Rule :=
  ⟨"市、区人民政府、横琴新区和经济功能区管理委员会设立妇女儿童工作委员会，负责组织、协调、指导、督促妇女权益保障工作，履行以下职责：", .candidate, ["组织和协调政府有关部门制定和实施妇女发展规划", "组织宣传妇女权益保障法律、法规及有关政策", "协调、指导有关部门和单位做好妇女权益保障工作，督促有关部门和单位依法查处侵害妇女权益的行为", "表彰、奖励在妇女权益保障工作中成绩显著的组织和个人", "其他应当由妇女儿童工作委员会履行的职责"]⟩
theorem rule_ccfc7a60feb6_5 (e : Evidence) :
    confirmed check_ccfc7a60feb6_5 e = true ↔ e.sameCase = true ∧ e.common check_ccfc7a60feb6_5.head = .yes ∧
      (∃ s ∈ check_ccfc7a60feb6_5.items, matched check_ccfc7a60feb6_5 e s = true) ∧
      (requiresAll check_ccfc7a60feb6_5.mode = true → ∀ s ∈ check_ccfc7a60feb6_5.items, accounted check_ccfc7a60feb6_5 e s = true) :=
  confirmed_iff check_ccfc7a60feb6_5 e
set_option maxRecDepth 4096 in
example : tests check_ccfc7a60feb6_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第七条（节选）　不得在住宅小区和有住宅使用功能的楼宇设立以下服务项目：（一）歌舞厅、迪士高舞厅；（二）机动车维修；（三）产生恶臭、有害气体的服务项目。
连续编号分项核对·列举禁令的行为命中
-/
def check_6fe909cd165b_7 : Rule :=
  ⟨"不得在住宅小区和有住宅使用功能的楼宇设立以下服务项目：", .prohibited, ["歌舞厅、迪士高舞厅", "机动车维修", "产生恶臭、有害气体的服务项目"]⟩
theorem rule_6fe909cd165b_7 (e : Evidence) :
    confirmed check_6fe909cd165b_7 e = true ↔ e.sameCase = true ∧ e.common check_6fe909cd165b_7.head = .yes ∧
      (∃ s ∈ check_6fe909cd165b_7.items, matched check_6fe909cd165b_7 e s = true) ∧
      (requiresAll check_6fe909cd165b_7.mode = true → ∀ s ∈ check_6fe909cd165b_7.items, accounted check_6fe909cd165b_7 e s = true) :=
  confirmed_iff check_6fe909cd165b_7 e
set_option maxRecDepth 4096 in
example : tests check_6fe909cd165b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二十六条（节选）　市人民政府设立珠海市海上搜救中心，负责统一部署、组织指挥、协调珠海水域的搜救工作，主要职责为：（一）执行海上搜救的法律、法规、规章；（二）编制海上搜救预算；（三）拟定海上搜救应急预案；（四）确定本市海上搜救成员单位；（五）组织、协调、指挥海上搜救行动；（六）组织海上搜救演习及相关培训；（七）开展与其他省市、港澳之间的海上搜救合作；（八）法律、法规、规章确定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3c4dcfe661fa_26 : Rule :=
  ⟨"市人民政府设立珠海市海上搜救中心，负责统一部署、组织指挥、协调珠海水域的搜救工作，主要职责为：", .role, ["执行海上搜救的法律、法规、规章", "编制海上搜救预算", "拟定海上搜救应急预案", "确定本市海上搜救成员单位", "组织、协调、指挥海上搜救行动", "组织海上搜救演习及相关培训", "开展与其他省市、港澳之间的海上搜救合作", "法律、法规、规章确定的其他职责"]⟩
theorem rule_3c4dcfe661fa_26 (e : Evidence) :
    confirmed check_3c4dcfe661fa_26 e = true ↔ e.sameCase = true ∧ e.common check_3c4dcfe661fa_26.head = .yes ∧
      (∃ s ∈ check_3c4dcfe661fa_26.items, matched check_3c4dcfe661fa_26 e s = true) ∧
      (requiresAll check_3c4dcfe661fa_26.mode = true → ∀ s ∈ check_3c4dcfe661fa_26.items, accounted check_3c4dcfe661fa_26 e s = true) :=
  confirmed_iff check_3c4dcfe661fa_26 e
set_option maxRecDepth 4096 in
example : tests check_3c4dcfe661fa_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第五十一条（节选）　本条例下列用语含义：（一）船舶，是指水上各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他可移动装置；（二）设施，是指水上水下各种固定或者浮动建筑、装置和固定平台。
连续编号分项核对·列举事项的分项归属
-/
def check_3c4dcfe661fa_51 : Rule :=
  ⟨"本条例下列用语含义：", .candidate, ["船舶，是指水上各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他可移动装置", "设施，是指水上水下各种固定或者浮动建筑、装置和固定平台"]⟩
theorem rule_3c4dcfe661fa_51 (e : Evidence) :
    confirmed check_3c4dcfe661fa_51 e = true ↔ e.sameCase = true ∧ e.common check_3c4dcfe661fa_51.head = .yes ∧
      (∃ s ∈ check_3c4dcfe661fa_51.items, matched check_3c4dcfe661fa_51 e s = true) ∧
      (requiresAll check_3c4dcfe661fa_51.mode = true → ∀ s ∈ check_3c4dcfe661fa_51.items, accounted check_3c4dcfe661fa_51 e s = true) :=
  confirmed_iff check_3c4dcfe661fa_51 e
set_option maxRecDepth 4096 in
example : tests check_3c4dcfe661fa_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
