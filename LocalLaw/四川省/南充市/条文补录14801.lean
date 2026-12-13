import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十四条（节选）　市、县（市、区）人民政府应当支持自然人、法人和其他组织对其合法拥有的传统地方戏剧的实物、资料、建（构）筑物和场所进行保护性修缮和维护，并保持其原有风格。
机构身份与应办事项记录
-/
def check_4b4f180cab7f_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "支持自然人、法人和其他组织对其合法拥有的传统地方戏剧的实物、资料、建（构）筑物和场所进行保护性修缮和维护，并保持其原有风格", .duty⟩
theorem rule_4b4f180cab7f_14 (e : Evidence) :
    review check_4b4f180cab7f_14 e = finding check_4b4f180cab7f_14.role true ↔ e.sameCase = true ∧
    e.identity check_4b4f180cab7f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b4f180cab7f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b4f180cab7f_14.office check_4b4f180cab7f_14.remit = .yes :=
  seen_iff check_4b4f180cab7f_14 e
example : tests check_4b4f180cab7f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十一条（节选）　市、市辖区人民政府应当根据城市绿地的等级和性质，在调整范围和用途的城市绿地周边，结合生活圈使用或者城市服务半径要求，按照所占用的城市绿地面积新建绿地予以补偿。
机构身份与应办事项记录
-/
def check_cff42ec3936d_41 : Rule :=
  ⟨"市、市辖区人民政府", "根据城市绿地的等级和性质，在调整范围和用途的城市绿地周边，结合生活圈使用或者城市服务半径要求，按照所占用的城市绿地面积新建绿地予以补偿", .duty⟩
theorem rule_cff42ec3936d_41 (e : Evidence) :
    review check_cff42ec3936d_41 e = finding check_cff42ec3936d_41.role true ↔ e.sameCase = true ∧
    e.identity check_cff42ec3936d_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cff42ec3936d_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cff42ec3936d_41.office check_cff42ec3936d_41.remit = .yes :=
  seen_iff check_cff42ec3936d_41 e
example : tests check_cff42ec3936d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
