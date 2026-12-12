import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十六条（节选）　现有中小学校、幼儿园用地面积低于本条例规定标准的，市、县（区）人民政府在城市更新时，应当依据专项规划扩大用地规模。
当时履责分支核对
-/
def check_2e9d104412a2_16 : Rule := ⟨"现有中小学校、幼儿园用地面积低于本条例规定标准的，市、县（区）人民政府在城市更新时", .atEvent, "", .duty, "依据专项规划扩大用地规模"⟩
theorem rule_2e9d104412a2_16 (e : Evidence) :
    favorable (review check_2e9d104412a2_16 e) ↔ supported check_2e9d104412a2_16 e :=
  review_iff check_2e9d104412a2_16 e
example : tests check_2e9d104412a2_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十七条（节选）　室外公共停车场具备绿化条件的，应当配植庇荫乔木、绿化隔离带、铺设植草地坪，建成林荫停车场。
条件履责分支核对
-/
def check_7b62e7946981_17 : Rule := ⟨"室外公共停车场具备绿化条件的", .caseFact, "", .duty, "配植庇荫乔木、绿化隔离带、铺设植草地坪，建成林荫停车场"⟩
theorem rule_7b62e7946981_17 (e : Evidence) :
    favorable (review check_7b62e7946981_17 e) ↔ supported check_7b62e7946981_17 e :=
  review_iff check_7b62e7946981_17 e
example : tests check_7b62e7946981_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十四条（节选）　在山体保护范围内，申请开采或者建设等活动的，应当向有批准权的机关提供修复治理方案。
条件履责分支核对
-/
def check_5feb71f4ca71_24 : Rule := ⟨"在山体保护范围内，申请开采或者建设等活动的", .caseFact, "", .duty, "向有批准权的机关提供修复治理方案"⟩
theorem rule_5feb71f4ca71_24 (e : Evidence) :
    favorable (review check_5feb71f4ca71_24 e) ↔ supported check_5feb71f4ca71_24 e :=
  review_iff check_5feb71f4ca71_24 e
example : tests check_5feb71f4ca71_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
