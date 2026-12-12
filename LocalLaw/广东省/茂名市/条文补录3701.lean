import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十九条（节选）　市人民代表大会有关的专门委员会审议或者常务委员会有关的工作机构初步审查地方性法规案时，认为需要修改或者废止其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_ef6133525b40_39 : Rule := ⟨"市人民代表大会有关的专门委员会审议或者常务委员会有关的工作机构初步审查地方性法规案时，认为需要修改或者废止其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_ef6133525b40_39 (e : Evidence) :
    favorable (review check_ef6133525b40_39 e) ↔ supported check_ef6133525b40_39 e :=
  review_iff check_ef6133525b40_39 e
example : tests check_ef6133525b40_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_ef6133525b40_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_ef6133525b40_41 (e : Evidence) :
    favorable (review check_ef6133525b40_41 e) ↔ supported check_ef6133525b40_41 e :=
  review_iff check_ef6133525b40_41 e
example : tests check_ef6133525b40_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ef6133525b40_54 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估"⟩
theorem rule_ef6133525b40_54 (e : Evidence) :
    favorable (review check_ef6133525b40_54 e) ↔ supported check_ef6133525b40_54 e :=
  review_iff check_ef6133525b40_54 e
example : tests check_ef6133525b40_54 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第四十条（节选）　市、区（县级市）人民政府在新区开发、旧区改造和建设单位在新建大型住宅小区时，应当结合城市绿地建设的要求，按城市空间布局合理配套环卫设施专门建设用地，建设临街公共厕所、垃圾压缩站、垃圾转运站和封闭式垃圾容器等环境卫生设施。
当时履责分支核对
-/
def check_7b314c82ae9d_40 : Rule := ⟨"市、区（县级市）人民政府在新区开发、旧区改造和建设单位在新建大型住宅小区时", .atEvent, "", .duty, "结合城市绿地建设的要求，按城市空间布局合理配套环卫设施专门建设用地，建设临街公共厕所、垃圾压缩站、垃圾转运站和封闭式垃圾容器等环境卫生设施"⟩
theorem rule_7b314c82ae9d_40 (e : Evidence) :
    favorable (review check_7b314c82ae9d_40 e) ↔ supported check_7b314c82ae9d_40 e :=
  review_iff check_7b314c82ae9d_40 e
example : tests check_7b314c82ae9d_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
