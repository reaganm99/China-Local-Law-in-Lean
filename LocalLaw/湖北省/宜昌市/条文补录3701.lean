import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第十三条（节选）　市人民政府自然资源和城乡建设部门核发选址意见书或者提出规划条件时，应当依据控制性详细规划明确风貌管控要求，并纳入土地划拨决定书或者土地出让合同。
当时履责分支核对
-/
def check_6fdaed2cfb66_13 : Rule := ⟨"市人民政府自然资源和城乡建设部门核发选址意见书或者提出规划条件时", .atEvent, "", .duty, "依据控制性详细规划明确风貌管控要求，并纳入土地划拨决定书或者土地出让合同"⟩
theorem rule_6fdaed2cfb66_13 (e : Evidence) :
    favorable (review check_6fdaed2cfb66_13 e) ↔ supported check_6fdaed2cfb66_13 e :=
  review_iff check_6fdaed2cfb66_13 e
example : tests check_6fdaed2cfb66_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第十八条（节选）　因建设项目地形、用地规模等因素限制，或者因城市重大战略调整、重点项目建设等原因，确需调整规划的，应当按照规定的权限和程序依法审定。
条件履责分支核对
-/
def check_6fdaed2cfb66_18 : Rule := ⟨"因建设项目地形、用地规模等因素限制，或者因城市重大战略调整、重点项目建设等原因，确需调整规划的", .caseFact, "", .duty, "按照规定的权限和程序依法审定"⟩
theorem rule_6fdaed2cfb66_18 (e : Evidence) :
    favorable (review check_6fdaed2cfb66_18 e) ↔ supported check_6fdaed2cfb66_18 e :=
  review_iff check_6fdaed2cfb66_18 e
example : tests check_6fdaed2cfb66_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第四十一条（节选）　流域内县级以上人民政府依照本条例其他规定制定规划、办法的，应当在本条例施行之日起一年内向社会公布。
条件履责分支核对
-/
def check_97c124674c42_41 : Rule := ⟨"流域内县级以上人民政府依照本条例其他规定制定规划、办法的", .caseFact, "", .duty, "在本条例施行之日起一年内向社会公布"⟩
theorem rule_97c124674c42_41 (e : Evidence) :
    favorable (review check_97c124674c42_41 e) ↔ supported check_97c124674c42_41 e :=
  review_iff check_97c124674c42_41 e
example : tests check_97c124674c42_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
