import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第三条（节选）　在张家口堡范围内从事保护、管理、展示、利用及其他活动的，应当遵守本条例。
条件履责分支核对
-/
def check_31bb5a12b321_3 : Rule := ⟨"在张家口堡范围内从事保护、管理、展示、利用及其他活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_31bb5a12b321_3 (e : Evidence) :
    favorable (review check_31bb5a12b321_3 e) ↔ supported check_31bb5a12b321_3 e :=
  review_iff check_31bb5a12b321_3 e
example : tests check_31bb5a12b321_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十条（节选）　张家口堡日常监督管理机构接到举报后，应当会同相关职能部门，依法进行查处。
事后履责分支核对
-/
def check_31bb5a12b321_10 : Rule := ⟨"张家口堡日常监督管理机构接到举报后", .after, "", .duty, "会同相关职能部门，依法进行查处"⟩
theorem rule_31bb5a12b321_10 (e : Evidence) :
    favorable (review check_31bb5a12b321_10 e) ↔ supported check_31bb5a12b321_10 e :=
  review_iff check_31bb5a12b321_10 e
example : tests check_31bb5a12b321_10 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十三条（节选）　保护名录对象因不可抗力损毁、灭失或者保护等级、类型发生变化的，桥西区人民政府应当提出保护名录调整方案，按照原审批程序论证、公示并报请核准公布。
条件履责分支核对
-/
def check_31bb5a12b321_13 : Rule := ⟨"保护名录对象因不可抗力损毁、灭失或者保护等级、类型发生变化的", .caseFact, "桥西区人民政府", .duty, "提出保护名录调整方案，按照原审批程序论证、公示并报请核准公布"⟩
theorem rule_31bb5a12b321_13 (e : Evidence) :
    favorable (review check_31bb5a12b321_13 e) ↔ supported check_31bb5a12b321_13 e :=
  review_iff check_31bb5a12b321_13 e
example : tests check_31bb5a12b321_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十六条（节选）　经现场查验，物业符合交付条件的，前期物业服务人应当与建设单位签订物业承接查验协议，作为前期物业服务合同的补充协议，与前期物业服务合同具有同等的法律效力。
条件履责分支核对
-/
def check_499e39475d2a_16 : Rule := ⟨"经现场查验，物业符合交付条件的", .caseFact, "前期物业服务人", .duty, "与建设单位签订物业承接查验协议，作为前期物业服务合同的补充协议，与前期物业服务合同具有同等的法律效力"⟩
theorem rule_499e39475d2a_16 (e : Evidence) :
    favorable (review check_499e39475d2a_16 e) ↔ supported check_499e39475d2a_16 e :=
  review_iff check_499e39475d2a_16 e
example : tests check_499e39475d2a_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
