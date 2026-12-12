import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_832ca0ef4d41_56 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_832ca0ef4d41_56 (e : Evidence) :
    favorable (review check_832ca0ef4d41_56 e) ↔ supported check_832ca0ef4d41_56 e :=
  review_iff check_832ca0ef4d41_56 e
example : tests check_832ca0ef4d41_56 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十七条（节选）　常务委员会认为市人民政府具体应用问题的解释不适当的，应当责成市人民政府纠正，或者依法予以撤销。
条件履责分支核对
-/
def check_832ca0ef4d41_77 : Rule := ⟨"常务委员会认为市人民政府具体应用问题的解释不适当的", .caseFact, "", .duty, "责成市人民政府纠正，或者依法予以撤销"⟩
theorem rule_832ca0ef4d41_77 (e : Evidence) :
    favorable (review check_832ca0ef4d41_77 e) ↔ supported check_832ca0ef4d41_77 e :=
  review_iff check_832ca0ef4d41_77 e
example : tests check_832ca0ef4d41_77 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十一条（节选）　市、县（市、区）人民政府作出重大行政决策可能对大气环境质量造成严重影响的，应当通过论证会、听证会等方式，在决策前听取专家、社会公众的意见。
条件履责分支核对
-/
def check_d442be7e0010_11 : Rule := ⟨"市、县（市、区）人民政府作出重大行政决策可能对大气环境质量造成严重影响的", .caseFact, "", .duty, "通过论证会、听证会等方式，在决策前听取专家、社会公众的意见"⟩
theorem rule_d442be7e0010_11 (e : Evidence) :
    favorable (review check_d442be7e0010_11 e) ↔ supported check_d442be7e0010_11 e :=
  review_iff check_d442be7e0010_11 e
example : tests check_d442be7e0010_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十九条（节选）　钢铁、建材、有色金属、石油、化工等企业生产过程中排放粉尘、硫化物和氮氧化物等大气污染物的，应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。
条件履责分支核对
-/
def check_d442be7e0010_29 : Rule := ⟨"钢铁、建材、有色金属、石油、化工等企业生产过程中排放粉尘、硫化物和氮氧化物等大气污染物的", .caseFact, "", .duty, "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施"⟩
theorem rule_d442be7e0010_29 (e : Evidence) :
    favorable (review check_d442be7e0010_29 e) ↔ supported check_d442be7e0010_29 e :=
  review_iff check_d442be7e0010_29 e
example : tests check_d442be7e0010_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十九条（节选）　重点旅游资源开发项目涉及新增建设用地，符合土地利用总体规划的，应当在全市土地利用年度计划指标内优先解决。
条件履责分支核对
-/
def check_02a3183be6c9_19 : Rule := ⟨"重点旅游资源开发项目涉及新增建设用地，符合土地利用总体规划的", .caseFact, "", .duty, "在全市土地利用年度计划指标内优先解决"⟩
theorem rule_02a3183be6c9_19 (e : Evidence) :
    favorable (review check_02a3183be6c9_19 e) ↔ supported check_02a3183be6c9_19 e :=
  review_iff check_02a3183be6c9_19 e
example : tests check_02a3183be6c9_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十七条（节选）　公民、法人及其他组织因饮用水水源污染受到损害提起诉讼，或者检察机关、法律规定的机关和社会组织依法提起公益诉讼的，生态环境、水行政等有关监督管理部门和水质检测等机构应当在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持。
条件履责分支核对
-/
def check_95c4083e6d74_37 : Rule := ⟨"公民、法人及其他组织因饮用水水源污染受到损害提起诉讼，或者检察机关、法律规定的机关和社会组织依法提起公益诉讼的", .caseFact, "生态环境、水行政等有关监督管理部门和水质检测等机构", .duty, "在确定污染源、污染范围以及污染造成的损失等事故调查方面依法提供支持"⟩
theorem rule_95c4083e6d74_37 (e : Evidence) :
    favorable (review check_95c4083e6d74_37 e) ↔ supported check_95c4083e6d74_37 e :=
  review_iff check_95c4083e6d74_37 e
example : tests check_95c4083e6d74_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
