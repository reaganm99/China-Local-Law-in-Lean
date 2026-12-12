import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第三十二条（节选）　同一个工程项目需要砍伐大树（胸径二十厘米以上落叶乔木或者胸径十五厘米以上常绿乔木）超过两株，或者移植大树、实施重度修剪超过十株的，应当在工程规划设计阶段进行专项论证，采取听证会、公示等形式征求公众意见，接受社会监督。
条件履责分支核对
-/
def check_2f3a3e84ee96_32 : Rule := ⟨"同一个工程项目需要砍伐大树（胸径二十厘米以上落叶乔木或者胸径十五厘米以上常绿乔木）超过两株，或者移植大树、实施重度修剪超过十株的", .caseFact, "", .duty, "在工程规划设计阶段进行专项论证，采取听证会、公示等形式征求公众意见，接受社会监督"⟩
theorem rule_2f3a3e84ee96_32 (e : Evidence) :
    favorable (review check_2f3a3e84ee96_32 e) ↔ supported check_2f3a3e84ee96_32 e :=
  review_iff check_2f3a3e84ee96_32 e
example : tests check_2f3a3e84ee96_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十条（节选）　立法规划和立法计划需要调整的，应当由常务委员会法制工作机构提出意见，报常务委员会主任会议决定。
条件履责分支核对
-/
def check_611093d40eb6_10 : Rule := ⟨"立法规划和立法计划需要调整的", .caseFact, "", .duty, "由常务委员会法制工作机构提出意见，报常务委员会主任会议决定"⟩
theorem rule_611093d40eb6_10 (e : Evidence) :
    favorable (review check_611093d40eb6_10 e) ↔ supported check_611093d40eb6_10 e :=
  review_iff check_611093d40eb6_10 e
example : tests check_611093d40eb6_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
