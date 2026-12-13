import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第七条（节选）　人力资源和社会保障行政部门对用人单位订立和解除劳动合同的情况实施监察，依法纠正和查处下列行为：（一）未依法订立和解除劳动合同的；（二）扣押劳动者居民身份证和其他证件，或者以担保和其他名义向劳动者收取财物的；（三）未建立职工名册和工资支付表的；（四）未出具解除或者终止劳动合同的证明、未办理劳动者档案转移手续的；（五）其他违反法律、法规、规章关于订立和解除劳动合同规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_7 : Rule :=
  ⟨"人力资源和社会保障行政部门对用人单位订立和解除劳动合同的情况实施监察，依法纠正和查处下列行为：", .candidate, ["未依法订立和解除劳动合同的", "扣押劳动者居民身份证和其他证件，或者以担保和其他名义向劳动者收取财物的", "未建立职工名册和工资支付表的", "未出具解除或者终止劳动合同的证明、未办理劳动者档案转移手续的", "其他违反法律、法规、规章关于订立和解除劳动合同规定的行为"]⟩
theorem rule_fd76a97fb452_7 (e : Evidence) :
    confirmed check_fd76a97fb452_7 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_7.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_7.items, matched check_fd76a97fb452_7 e s = true) ∧
      (requiresAll check_fd76a97fb452_7.mode = true → ∀ s ∈ check_fd76a97fb452_7.items, accounted check_fd76a97fb452_7 e s = true) :=
  confirmed_iff check_fd76a97fb452_7 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第八条（节选）　人力资源和社会保障行政部门对用人单位遵守劳动保护及工作时间规定的情况实施监察，依法纠正和查处下列行为：（一）未依法制定直接涉及劳动者切身利益的规章制度的；（二）违反禁止使用童工规定的；（三）不执行女职工、未成年工、残疾人特殊劳动保护规定的；（四）不执行工作时间和休息休假规定的；（五）强迫劳动者在高温天气期间工作的；（六）其他违反法律、法规、规章关于劳动保护及工作时间规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_8 : Rule :=
  ⟨"人力资源和社会保障行政部门对用人单位遵守劳动保护及工作时间规定的情况实施监察，依法纠正和查处下列行为：", .candidate, ["未依法制定直接涉及劳动者切身利益的规章制度的", "违反禁止使用童工规定的", "不执行女职工、未成年工、残疾人特殊劳动保护规定的", "不执行工作时间和休息休假规定的", "强迫劳动者在高温天气期间工作的", "其他违反法律、法规、规章关于劳动保护及工作时间规定的行为"]⟩
theorem rule_fd76a97fb452_8 (e : Evidence) :
    confirmed check_fd76a97fb452_8 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_8.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_8.items, matched check_fd76a97fb452_8 e s = true) ∧
      (requiresAll check_fd76a97fb452_8.mode = true → ∀ s ∈ check_fd76a97fb452_8.items, accounted check_fd76a97fb452_8 e s = true) :=
  confirmed_iff check_fd76a97fb452_8 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第九条（节选）　人力资源和社会保障行政部门对用人单位支付劳动者工资的情况实施监察,依法纠正和查处下列行为：（一）未按照劳动合同的约定或者国家规定及时足额支付劳动者劳动报酬的；（二）低于当地最低工资标准支付劳动者工资的；（三）安排加班不支付加班费的；（四）解除或者终止劳动合同，未依法向劳动者支付经济补偿的；（五）其他违反法律、法规、规章关于支付劳动者工资规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_9 : Rule :=
  ⟨"人力资源和社会保障行政部门对用人单位支付劳动者工资的情况实施监察,依法纠正和查处下列行为：", .candidate, ["未按照劳动合同的约定或者国家规定及时足额支付劳动者劳动报酬的", "低于当地最低工资标准支付劳动者工资的", "安排加班不支付加班费的", "解除或者终止劳动合同，未依法向劳动者支付经济补偿的", "其他违反法律、法规、规章关于支付劳动者工资规定的行为"]⟩
theorem rule_fd76a97fb452_9 (e : Evidence) :
    confirmed check_fd76a97fb452_9 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_9.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_9.items, matched check_fd76a97fb452_9 e s = true) ∧
      (requiresAll check_fd76a97fb452_9.mode = true → ∀ s ∈ check_fd76a97fb452_9.items, accounted check_fd76a97fb452_9 e s = true) :=
  confirmed_iff check_fd76a97fb452_9 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十条（节选）　人力资源和社会保障行政部门对单位和个人遵守社会保险管理规定的情况实施监察，依法纠正和查处下列行为：（一）用人单位未依法办理社会保险登记的；（二）用人单位未依法缴纳社会保险费的；（三）骗取社会保险待遇的；（四）其他违反法律、法规、规章关于社会保险管理规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_10 : Rule :=
  ⟨"人力资源和社会保障行政部门对单位和个人遵守社会保险管理规定的情况实施监察，依法纠正和查处下列行为：", .candidate, ["用人单位未依法办理社会保险登记的", "用人单位未依法缴纳社会保险费的", "骗取社会保险待遇的", "其他违反法律、法规、规章关于社会保险管理规定的行为"]⟩
theorem rule_fd76a97fb452_10 (e : Evidence) :
    confirmed check_fd76a97fb452_10 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_10.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_10.items, matched check_fd76a97fb452_10 e s = true) ∧
      (requiresAll check_fd76a97fb452_10.mode = true → ∀ s ∈ check_fd76a97fb452_10.items, accounted check_fd76a97fb452_10 e s = true) :=
  confirmed_iff check_fd76a97fb452_10 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十二条（节选）　人力资源和社会保障行政部门对职业技能培训机构遵守职业技能培训规定的情况实施监察，依法纠正和查处下列行为：（一）擅自改变名称、培训层次、培训类别和举办者的；（二）发布未经审批机关备案或者与备案内容不一致的招生简章或者广告的；（三）其他违反法律、法规、规章关于职业技能培训规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_12 : Rule :=
  ⟨"人力资源和社会保障行政部门对职业技能培训机构遵守职业技能培训规定的情况实施监察，依法纠正和查处下列行为：", .candidate, ["擅自改变名称、培训层次、培训类别和举办者的", "发布未经审批机关备案或者与备案内容不一致的招生简章或者广告的", "其他违反法律、法规、规章关于职业技能培训规定的行为"]⟩
theorem rule_fd76a97fb452_12 (e : Evidence) :
    confirmed check_fd76a97fb452_12 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_12.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_12.items, matched check_fd76a97fb452_12 e s = true) ∧
      (requiresAll check_fd76a97fb452_12.mode = true → ∀ s ∈ check_fd76a97fb452_12.items, accounted check_fd76a97fb452_12 e s = true) :=
  confirmed_iff check_fd76a97fb452_12 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十三条（节选）　人力资源和社会保障行政部门对职业技能考核鉴定机构遵守职业技能考核鉴定规定的情况实施监察，依法纠正和查处下列行为：（一）违反职业技能考核鉴定程序或者不执行职业技能考核鉴定标准的；（二）不按照规定颁发职业资格证书的；（三）其他违反法律、法规、规章关于职业技能考核鉴定规定的行为。
列举事项的分项归属
-/
def check_fd76a97fb452_13 : Rule :=
  ⟨"人力资源和社会保障行政部门对职业技能考核鉴定机构遵守职业技能考核鉴定规定的情况实施监察，依法纠正和查处下列行为：", .candidate, ["违反职业技能考核鉴定程序或者不执行职业技能考核鉴定标准的", "不按照规定颁发职业资格证书的", "其他违反法律、法规、规章关于职业技能考核鉴定规定的行为"]⟩
theorem rule_fd76a97fb452_13 (e : Evidence) :
    confirmed check_fd76a97fb452_13 e = true ↔ e.sameCase = true ∧ e.common check_fd76a97fb452_13.head = .yes ∧
      (∃ s ∈ check_fd76a97fb452_13.items, matched check_fd76a97fb452_13 e s = true) ∧
      (requiresAll check_fd76a97fb452_13.mode = true → ∀ s ∈ check_fd76a97fb452_13.items, accounted check_fd76a97fb452_13 e s = true) :=
  confirmed_iff check_fd76a97fb452_13 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十八条（节选）　特色风貌的主要保护内容：（一）由山体、水体、丘陵地形、沙滩、礁石、岬角等自然要素构成的环境风貌；（二）反映本市历史文化传承的建筑物、构筑物、名胜古迹、古树名木等历史文化风貌；（三）现有城市空间尺度、街巷格局等整体风貌；（四）市人民政府确定的其他保护内容。
列举事项的分项归属
-/
def check_01de1bcc0d36_48 : Rule :=
  ⟨"特色风貌的主要保护内容：", .candidate, ["由山体、水体、丘陵地形、沙滩、礁石、岬角等自然要素构成的环境风貌", "反映本市历史文化传承的建筑物、构筑物、名胜古迹、古树名木等历史文化风貌", "现有城市空间尺度、街巷格局等整体风貌", "市人民政府确定的其他保护内容"]⟩
theorem rule_01de1bcc0d36_48 (e : Evidence) :
    confirmed check_01de1bcc0d36_48 e = true ↔ e.sameCase = true ∧ e.common check_01de1bcc0d36_48.head = .yes ∧
      (∃ s ∈ check_01de1bcc0d36_48.items, matched check_01de1bcc0d36_48 e s = true) ∧
      (requiresAll check_01de1bcc0d36_48.mode = true → ∀ s ∈ check_01de1bcc0d36_48.items, accounted check_01de1bcc0d36_48 e s = true) :=
  confirmed_iff check_01de1bcc0d36_48 e
set_option maxRecDepth 4096 in
example : tests check_01de1bcc0d36_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
