import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，应当由市人民代表大会常务委员会发布公告予以公布。
事后履责分支核对
-/
def check_644c50a64345_50 : Rule := ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后", .after, "", .duty, "由市人民代表大会常务委员会发布公告予以公布"⟩
theorem rule_644c50a64345_50 (e : Evidence) :
    favorable (review check_644c50a64345_50 e) ↔ supported check_644c50a64345_50 e :=
  review_iff check_644c50a64345_50 e
example : tests check_644c50a64345_50 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十三条（节选）　市、县（市、区）人民政府自然资源和规划主管部门供应城市建设用地时，应当与住房城乡建设主管部门按照各自职责和程序，将海绵城市建设雨水年径流总量控制率等控制指标要求纳入房地产开发项目的建设条件和非房地产开发项目的规划条件。
当时履责分支核对
-/
def check_4d56495935c9_13 : Rule := ⟨"市、县（市、区）人民政府自然资源和规划主管部门供应城市建设用地时", .atEvent, "", .duty, "与住房城乡建设主管部门按照各自职责和程序，将海绵城市建设雨水年径流总量控制率等控制指标要求纳入房地产开发项目的建设条件和非房地产开发项目的规划条件"⟩
theorem rule_4d56495935c9_13 (e : Evidence) :
    favorable (review check_4d56495935c9_13 e) ↔ supported check_4d56495935c9_13 e :=
  review_iff check_4d56495935c9_13 e
example : tests check_4d56495935c9_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十条（节选）　乘客被困电梯轿厢内时，应当使用轿厢内报警装置、电话等通讯设备，及时报警求助。
当时履责分支核对
-/
def check_fc4a37c559f5_30 : Rule := ⟨"乘客被困电梯轿厢内时", .atEvent, "", .duty, "使用轿厢内报警装置、电话等通讯设备，及时报警求助"⟩
theorem rule_fc4a37c559f5_30 (e : Evidence) :
    favorable (review check_fc4a37c559f5_30 e) ↔ supported check_fc4a37c559f5_30 e :=
  review_iff check_fc4a37c559f5_30 e
example : tests check_fc4a37c559f5_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十六条（节选）　青州古城内具有历史文化价值的民居，经批准按照青州古城传统格局和历史风貌要求修缮的，青州市人民政府应当给予技术支持和适当资金补助。
条件履责分支核对
-/
def check_b4d17d614b45_16 : Rule := ⟨"青州古城内具有历史文化价值的民居，经批准按照青州古城传统格局和历史风貌要求修缮的", .caseFact, "青州市人民政府", .duty, "给予技术支持和适当资金补助"⟩
theorem rule_b4d17d614b45_16 (e : Evidence) :
    favorable (review check_b4d17d614b45_16 e) ↔ supported check_b4d17d614b45_16 e :=
  review_iff check_b4d17d614b45_16 e
example : tests check_b4d17d614b45_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
