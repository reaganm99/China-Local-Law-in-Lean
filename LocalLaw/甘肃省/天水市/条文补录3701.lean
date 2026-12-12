import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十一条（节选）　在大地湾遗址保护范围和建设控制地带内进行工程建设和生产活动时，发现文物或者疑似文物的，应当停止施工、生产，保护现场，立即报告秦安县人民政府文物行政部门处理。
条件履责分支核对
-/
def check_a1631e0166f2_21 : Rule := ⟨"在大地湾遗址保护范围和建设控制地带内进行工程建设和生产活动时，发现文物或者疑似文物的", .caseFact, "", .duty, "停止施工、生产，保护现场，立即报告秦安县人民政府文物行政部门处理"⟩
theorem rule_a1631e0166f2_21 (e : Evidence) :
    favorable (review check_a1631e0166f2_21 e) ↔ supported check_a1631e0166f2_21 e :=
  review_iff check_a1631e0166f2_21 e
example : tests check_a1631e0166f2_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十七条（节选）　未经生态环境影响评价、规划水资源论证，或者经评价、论证不符合生态环境保护、水资源强制性约束控制指标的，不得组织实施。
条件禁令分支核对
-/
def check_0deb042d1e21_17 : Rule := ⟨"未经生态环境影响评价、规划水资源论证，或者经评价、论证不符合生态环境保护、水资源强制性约束控制指标的", .caseFact, "", .ban, "组织实施"⟩
theorem rule_0deb042d1e21_17 (e : Evidence) :
    favorable (review check_0deb042d1e21_17 e) ↔ supported check_0deb042d1e21_17 e :=
  review_iff check_0deb042d1e21_17 e
example : tests check_0deb042d1e21_17 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十条（节选）　对渭河流域已建小水电工程，不符合生态保护要求的，市、县（区）人民政府应当组织分类整改或者采取措施限期退出。
条件履责分支核对
-/
def check_0deb042d1e21_20 : Rule := ⟨"对渭河流域已建小水电工程，不符合生态保护要求的", .caseFact, "市、县（区）人民政府", .duty, "组织分类整改或者采取措施限期退出"⟩
theorem rule_0deb042d1e21_20 (e : Evidence) :
    favorable (review check_0deb042d1e21_20 e) ↔ supported check_0deb042d1e21_20 e :=
  review_iff check_0deb042d1e21_20 e
example : tests check_0deb042d1e21_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
