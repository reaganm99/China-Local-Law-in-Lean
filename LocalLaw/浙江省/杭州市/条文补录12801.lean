import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十六条（节选）　建设行政主管部门对配套设施建设合同的履行情况进行检查时，有权要求开发建设单位提交下列资料：（一）建设项目基本情况表；（二）工程竣工验收备案表；（三）配套公共建筑和综合管线总平面竣工图；（四）配套基础设施已纳入城市基础设施网络的相关资料；（五）配套公共建筑测绘成果报告；（六）与配套设施建设相关的其他资料。
列举事项的分项归属
-/
def check_19a52761a995_16 : Rule :=
  ⟨"建设行政主管部门对配套设施建设合同的履行情况进行检查时，有权要求开发建设单位提交下列资料：", .candidate, ["建设项目基本情况表", "工程竣工验收备案表", "配套公共建筑和综合管线总平面竣工图", "配套基础设施已纳入城市基础设施网络的相关资料", "配套公共建筑测绘成果报告", "与配套设施建设相关的其他资料"]⟩
theorem rule_19a52761a995_16 (e : Evidence) :
    confirmed check_19a52761a995_16 e = true ↔ e.sameCase = true ∧ e.common check_19a52761a995_16.head = .yes ∧
      (∃ s ∈ check_19a52761a995_16.items, matched check_19a52761a995_16 e s = true) ∧
      (requiresAll check_19a52761a995_16.mode = true → ∀ s ∈ check_19a52761a995_16.items, accounted check_19a52761a995_16 e s = true) :=
  confirmed_iff check_19a52761a995_16 e
set_option maxRecDepth 4096 in
example : tests check_19a52761a995_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十三条（节选）　工会劳动法律监督员的职责：（一）宣传劳动法律、法规、规章和政策；（二）接受工会劳动法律监督委员会的委派，对用人单位执行劳动法律、法规、规章的情况进行调查，并提出处理意见和建议；（三）对用人单位违反劳动法律、法规、规章拒不改正的，向工会劳动法律监督委员会或者监督小组报告。
职责清单中适用项目的记录
-/
def check_b19ab68d1b0c_13 : Rule :=
  ⟨"工会劳动法律监督员的职责：", .role, ["宣传劳动法律、法规、规章和政策", "接受工会劳动法律监督委员会的委派，对用人单位执行劳动法律、法规、规章的情况进行调查，并提出处理意见和建议", "对用人单位违反劳动法律、法规、规章拒不改正的，向工会劳动法律监督委员会或者监督小组报告"]⟩
theorem rule_b19ab68d1b0c_13 (e : Evidence) :
    confirmed check_b19ab68d1b0c_13 e = true ↔ e.sameCase = true ∧ e.common check_b19ab68d1b0c_13.head = .yes ∧
      (∃ s ∈ check_b19ab68d1b0c_13.items, matched check_b19ab68d1b0c_13 e s = true) ∧
      (requiresAll check_b19ab68d1b0c_13.mode = true → ∀ s ∈ check_b19ab68d1b0c_13.items, accounted check_b19ab68d1b0c_13 e s = true) :=
  confirmed_iff check_b19ab68d1b0c_13 e
set_option maxRecDepth 4096 in
example : tests check_b19ab68d1b0c_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第六条（节选）　志愿服务组织的职责如下：（一）建立健全开展志愿服务活动的各项措施和制度；（二）负责志愿者的招募、培训、管理与考核；（三）制定志愿服务计划并组织实施；（四）负责志愿服务活动资金、物资的筹集、使用和管理；（五）为志愿者提供必要的帮助，维护志愿者合法权益；（六）组织开展志愿服务的宣传、合作活动；（七）按照国家有关规定开展国内外交流活动。
职责清单中适用项目的记录
-/
def check_1798c800d825_6 : Rule :=
  ⟨"志愿服务组织的职责如下：", .role, ["建立健全开展志愿服务活动的各项措施和制度", "负责志愿者的招募、培训、管理与考核", "制定志愿服务计划并组织实施", "负责志愿服务活动资金、物资的筹集、使用和管理", "为志愿者提供必要的帮助，维护志愿者合法权益", "组织开展志愿服务的宣传、合作活动", "按照国家有关规定开展国内外交流活动"]⟩
theorem rule_1798c800d825_6 (e : Evidence) :
    confirmed check_1798c800d825_6 e = true ↔ e.sameCase = true ∧ e.common check_1798c800d825_6.head = .yes ∧
      (∃ s ∈ check_1798c800d825_6.items, matched check_1798c800d825_6 e s = true) ∧
      (requiresAll check_1798c800d825_6.mode = true → ∀ s ∈ check_1798c800d825_6.items, accounted check_1798c800d825_6 e s = true) :=
  confirmed_iff check_1798c800d825_6 e
set_option maxRecDepth 4096 in
example : tests check_1798c800d825_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十二条（节选）　志愿者应当履行如下义务：（一）遵守志愿服务组织的管理规定；（二）履行志愿服务承诺，完成志愿服务组织安排的服务工作；（三）参加志愿服务组织安排的教育与培训；（四）尊重志愿服务对象的权利，保守志愿服务对象的个人隐私和商业秘密；（五）不得向志愿服务对象收取或者变相收取报酬；（六）妥善使用和保管志愿服务证和志愿者标志；（七）相关法律、法规及志愿服务组织规定的其他义务。
逐项要求的履行记录
-/
def check_1798c800d825_12 : Rule :=
  ⟨"志愿者应当履行如下义务：", .duty, ["遵守志愿服务组织的管理规定", "履行志愿服务承诺，完成志愿服务组织安排的服务工作", "参加志愿服务组织安排的教育与培训", "尊重志愿服务对象的权利，保守志愿服务对象的个人隐私和商业秘密", "不得向志愿服务对象收取或者变相收取报酬", "妥善使用和保管志愿服务证和志愿者标志", "相关法律、法规及志愿服务组织规定的其他义务"]⟩
theorem rule_1798c800d825_12 (e : Evidence) :
    confirmed check_1798c800d825_12 e = true ↔ e.sameCase = true ∧ e.common check_1798c800d825_12.head = .yes ∧
      (∃ s ∈ check_1798c800d825_12.items, matched check_1798c800d825_12 e s = true) ∧
      (requiresAll check_1798c800d825_12.mode = true → ∀ s ∈ check_1798c800d825_12.items, accounted check_1798c800d825_12 e s = true) :=
  confirmed_iff check_1798c800d825_12 e
set_option maxRecDepth 4096 in
example : tests check_1798c800d825_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第十八条（节选）　文物拓印的管理范围如下：（一）属全国重点文物保护单位和内容涉及我国疆域、外交、民族关系和天文、水文、地理等科学资料的石刻的拓印，须经省文物行政管理部门批准；（二）属省、市、县级文物保护单位的拓印，须经市文物行政管理部门批准。
列举事项的分项归属
-/
def check_a32a112b6f94_18 : Rule :=
  ⟨"文物拓印的管理范围如下：", .candidate, ["属全国重点文物保护单位和内容涉及我国疆域、外交、民族关系和天文、水文、地理等科学资料的石刻的拓印，须经省文物行政管理部门批准", "属省、市、县级文物保护单位的拓印，须经市文物行政管理部门批准"]⟩
theorem rule_a32a112b6f94_18 (e : Evidence) :
    confirmed check_a32a112b6f94_18 e = true ↔ e.sameCase = true ∧ e.common check_a32a112b6f94_18.head = .yes ∧
      (∃ s ∈ check_a32a112b6f94_18.items, matched check_a32a112b6f94_18 e s = true) ∧
      (requiresAll check_a32a112b6f94_18.mode = true → ∀ s ∈ check_a32a112b6f94_18.items, accounted check_a32a112b6f94_18 e s = true) :=
  confirmed_iff check_a32a112b6f94_18 e
set_option maxRecDepth 4096 in
example : tests check_a32a112b6f94_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第七十二条（节选）　下列费用不得从物业专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的共有部分维修、更新和改造等费用；（二）依法应当由相关专业单位承担的供水、供电、供气、供热、通信、有线电视等管线和设施设备的维修、养护费用；（三）因人为损坏及其他原因应当由当事人承担的修复费用；（四）根据物业服务合同应当由物业服务人承担的维修养护费用；（五）国家和省有关规定中明确应当由有关单位和个人承担的费用。
列举禁令的行为命中
-/
def check_2b7f3803d975_72 : Rule :=
  ⟨"下列费用不得从物业专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的共有部分维修、更新和改造等费用", "依法应当由相关专业单位承担的供水、供电、供气、供热、通信、有线电视等管线和设施设备的维修、养护费用", "因人为损坏及其他原因应当由当事人承担的修复费用", "根据物业服务合同应当由物业服务人承担的维修养护费用", "国家和省有关规定中明确应当由有关单位和个人承担的费用"]⟩
theorem rule_2b7f3803d975_72 (e : Evidence) :
    confirmed check_2b7f3803d975_72 e = true ↔ e.sameCase = true ∧ e.common check_2b7f3803d975_72.head = .yes ∧
      (∃ s ∈ check_2b7f3803d975_72.items, matched check_2b7f3803d975_72 e s = true) ∧
      (requiresAll check_2b7f3803d975_72.mode = true → ∀ s ∈ check_2b7f3803d975_72.items, accounted check_2b7f3803d975_72 e s = true) :=
  confirmed_iff check_2b7f3803d975_72 e
set_option maxRecDepth 4096 in
example : tests check_2b7f3803d975_72 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第六条（节选）　街道居民议事会成员需要具备下列条件：（一）拥护中国共产党领导，遵守宪法、法律、法规，具有良好的政治素质和道德品行；（二）经常居住地在本街道辖区内或者在本街道的村、社区、辖区单位工作，熟悉街道情况，热心参与街道公共事务；（三）具有履行职责所需要的身体条件和议事能力；（四）法律、法规规定的其他条件。
列举事项的分项归属
-/
def check_5cd558f4c739_6 : Rule :=
  ⟨"街道居民议事会成员需要具备下列条件：", .candidate, ["拥护中国共产党领导，遵守宪法、法律、法规，具有良好的政治素质和道德品行", "经常居住地在本街道辖区内或者在本街道的村、社区、辖区单位工作，熟悉街道情况，热心参与街道公共事务", "具有履行职责所需要的身体条件和议事能力", "法律、法规规定的其他条件"]⟩
theorem rule_5cd558f4c739_6 (e : Evidence) :
    confirmed check_5cd558f4c739_6 e = true ↔ e.sameCase = true ∧ e.common check_5cd558f4c739_6.head = .yes ∧
      (∃ s ∈ check_5cd558f4c739_6.items, matched check_5cd558f4c739_6 e s = true) ∧
      (requiresAll check_5cd558f4c739_6.mode = true → ∀ s ∈ check_5cd558f4c739_6.items, accounted check_5cd558f4c739_6 e s = true) :=
  confirmed_iff check_5cd558f4c739_6 e
set_option maxRecDepth 4096 in
example : tests check_5cd558f4c739_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
