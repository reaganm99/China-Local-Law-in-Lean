import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十条（节选）　赔偿请求人对赔偿义务机关作出的赔偿决定、不予受理决定、驳回申请决定不服的，可以自收到决定书之日起三个月内向人民法院提起行政赔偿诉讼。
条件授权分支核对
-/
def check_c9128369c006_20 : Rule := ⟨"赔偿请求人对赔偿义务机关作出的赔偿决定、不予受理决定、驳回申请决定不服的", .caseFact, "", .permission, "自收到决定书之日起三个月内向人民法院提起行政赔偿诉讼"⟩
theorem rule_c9128369c006_20 (e : Evidence) :
    favorable (review check_c9128369c006_20 e) ↔ supported check_c9128369c006_20 e :=
  review_iff check_c9128369c006_20 e
example : tests check_c9128369c006_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十四条（节选）　人民法院判决或者决定由赔偿义务机关赔礼道歉、消除影响、恢复名誉，赔偿义务机关拒不执行的，人民法院可以根据赔偿请求人的执行申请，在适当的范围内通过对赔偿案件进行登报说明或者对赔偿决定进行公告等方式为赔偿请求人消除影响，恢复名誉。
条件授权分支核对
-/
def check_c9128369c006_54 : Rule := ⟨"人民法院判决或者决定由赔偿义务机关赔礼道歉、消除影响、恢复名誉，赔偿义务机关拒不执行的", .caseFact, "人民法院", .permission, "根据赔偿请求人的执行申请，在适当的范围内通过对赔偿案件进行登报说明或者对赔偿决定进行公告等方式为赔偿请求人消除影响，恢复名誉"⟩
theorem rule_c9128369c006_54 (e : Evidence) :
    favorable (review check_c9128369c006_54 e) ↔ supported check_c9128369c006_54 e :=
  review_iff check_c9128369c006_54 e
example : tests check_c9128369c006_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
