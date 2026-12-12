import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，有关专门委员会或常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题以及可能影响法规实施的重大因素等进行评估。
事前授权分支核对
-/
def check_c9885e79679d_42 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "有关专门委员会或常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题以及可能影响法规实施的重大因素等进行评估"⟩
theorem rule_c9885e79679d_42 (e : Evidence) :
    favorable (review check_c9885e79679d_42 e) ↔ supported check_c9885e79679d_42 e :=
  review_iff check_c9885e79679d_42 e
example : tests check_c9885e79679d_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十五条（节选）　公民、法人和其他组织认为红色文化资源未列入保护名录但确有保护必要的，可以向当地文化（文物）主管部门提出建议，并提供相关依据。
条件授权分支核对
-/
def check_5b6f965d9a34_15 : Rule := ⟨"公民、法人和其他组织认为红色文化资源未列入保护名录但确有保护必要的", .caseFact, "", .permission, "向当地文化（文物）主管部门提出建议，并提供相关依据"⟩
theorem rule_5b6f965d9a34_15 (e : Evidence) :
    favorable (review check_5b6f965d9a34_15 e) ↔ supported check_5b6f965d9a34_15 e :=
  review_iff check_5b6f965d9a34_15 e
example : tests check_5b6f965d9a34_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
