import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_a86a5b2b49ea_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a86a5b2b49ea_42 (e : Evidence) :
    favorable (review check_a86a5b2b49ea_42 e) ↔ supported check_a86a5b2b49ea_42 e :=
  review_iff check_a86a5b2b49ea_42 e
example : tests check_a86a5b2b49ea_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a86a5b2b49ea_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a86a5b2b49ea_51 (e : Evidence) :
    favorable (review check_a86a5b2b49ea_51 e) ↔ supported check_a86a5b2b49ea_51 e :=
  review_iff check_a86a5b2b49ea_51 e
example : tests check_a86a5b2b49ea_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十四条（节选）　市、县级人民政府自然资源和规划管理部门在规划城市道路时，应当预留轨道交通通道，促进城市道路交通与轨道交通融合发展，提高公共交通的整体效率。
当时履责分支核对
-/
def check_489506208185_14 : Rule := ⟨"市、县级人民政府自然资源和规划管理部门在规划城市道路时", .atEvent, "", .duty, "预留轨道交通通道，促进城市道路交通与轨道交通融合发展，提高公共交通的整体效率"⟩
theorem rule_489506208185_14 (e : Evidence) :
    favorable (review check_489506208185_14 e) ↔ supported check_489506208185_14 e :=
  review_iff check_489506208185_14 e
example : tests check_489506208185_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十一条（节选）　因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织造成财产损失的，市、县级人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_c5f5dd99b720_21 : Rule := ⟨"因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织造成财产损失的", .caseFact, "市、县级人民政府", .duty, "依法予以补偿"⟩
theorem rule_c5f5dd99b720_21 (e : Evidence) :
    favorable (review check_c5f5dd99b720_21 e) ↔ supported check_c5f5dd99b720_21 e :=
  review_iff check_c5f5dd99b720_21 e
example : tests check_c5f5dd99b720_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十八条（节选）　经依法批准迁移或者拆除不可移动红军文物的，所在地文物行政主管部门应当组织做好测绘、登记、摄像和文字记录等资料收集工作，制作档案。
条件履责分支核对
-/
def check_05d6aa0fa83f_28 : Rule := ⟨"经依法批准迁移或者拆除不可移动红军文物的", .caseFact, "所在地文物行政主管部门", .duty, "组织做好测绘、登记、摄像和文字记录等资料收集工作，制作档案"⟩
theorem rule_05d6aa0fa83f_28 (e : Evidence) :
    favorable (review check_05d6aa0fa83f_28 e) ↔ supported check_05d6aa0fa83f_28 e :=
  review_iff check_05d6aa0fa83f_28 e
example : tests check_05d6aa0fa83f_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十四条（节选）　尚不具备开放条件的，应当在重点区域开辟宣传展示空间，或者在合适位置设立纪念标志或者铭牌说明。
条件履责分支核对
-/
def check_05d6aa0fa83f_44 : Rule := ⟨"尚不具备开放条件的", .caseFact, "", .duty, "在重点区域开辟宣传展示空间，或者在合适位置设立纪念标志或者铭牌说明"⟩
theorem rule_05d6aa0fa83f_44 (e : Evidence) :
    favorable (review check_05d6aa0fa83f_44 e) ↔ supported check_05d6aa0fa83f_44 e :=
  review_iff check_05d6aa0fa83f_44 e
example : tests check_05d6aa0fa83f_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
