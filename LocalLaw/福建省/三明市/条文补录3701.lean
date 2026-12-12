import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第五十八条（节选）　市人民政府收到书面的规章审查意见后，应当在两个月内提出是否修改或者废止的意见，并向法制委员会反馈。
事后履责分支核对
-/
def check_098a6b3f1848_58 : Rule := ⟨"市人民政府收到书面的规章审查意见后", .after, "", .duty, "在两个月内提出是否修改或者废止的意见，并向法制委员会反馈"⟩
theorem rule_098a6b3f1848_58 (e : Evidence) :
    favorable (review check_098a6b3f1848_58 e) ↔ supported check_098a6b3f1848_58 e :=
  review_iff check_098a6b3f1848_58 e
example : tests check_098a6b3f1848_58 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十一条（节选）　从事车辆维修清洗、废品收购和冷作加工等经营作业的，应当采取措施防止污水、油污外流或者废弃物向外散落，保持经营场所及其周围环境卫生整洁。
条件履责分支核对
-/
def check_54cd20e80166_31 : Rule := ⟨"从事车辆维修清洗、废品收购和冷作加工等经营作业的", .caseFact, "", .duty, "采取措施防止污水、油污外流或者废弃物向外散落，保持经营场所及其周围环境卫生整洁"⟩
theorem rule_54cd20e80166_31 (e : Evidence) :
    favorable (review check_54cd20e80166_31 e) ↔ supported check_54cd20e80166_31 e :=
  review_iff check_54cd20e80166_31 e
example : tests check_54cd20e80166_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十六条（节选）　单位和个人无法按照规定运送、投放的，可以通过所在的物业管理公司或者社区居民委员会，委托环境卫生作业单位清理运送，环境卫生作业单位依照公布的作业服务收费标准收费。
条件授权分支核对
-/
def check_54cd20e80166_36 : Rule := ⟨"单位和个人无法按照规定运送、投放的", .caseFact, "", .permission, "通过所在的物业管理公司或者社区居民委员会，委托环境卫生作业单位清理运送，环境卫生作业单位依照公布的作业服务收费标准收费"⟩
theorem rule_54cd20e80166_36 (e : Evidence) :
    favorable (review check_54cd20e80166_36 e) ↔ supported check_54cd20e80166_36 e :=
  review_iff check_54cd20e80166_36 e
example : tests check_54cd20e80166_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第四条（节选）　村（居）民委员会协助开展扬尘污染防治工作，发现本区域内扬尘污染行为的，应当予以劝阻，对不听劝阻的向有关部门报告。
条件履责分支核对
-/
def check_51ba0741494a_4 : Rule := ⟨"村（居）民委员会协助开展扬尘污染防治工作，发现本区域内扬尘污染行为的", .caseFact, "", .duty, "予以劝阻，对不听劝阻的向有关部门报告"⟩
theorem rule_51ba0741494a_4 (e : Evidence) :
    favorable (review check_51ba0741494a_4 e) ↔ supported check_51ba0741494a_4 e :=
  review_iff check_51ba0741494a_4 e
example : tests check_51ba0741494a_4 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
