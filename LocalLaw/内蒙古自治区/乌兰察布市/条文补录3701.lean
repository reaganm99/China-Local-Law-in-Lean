import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0250b44c6cf1_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0250b44c6cf1_41 (e : Evidence) :
    favorable (review check_0250b44c6cf1_41 e) ↔ supported check_0250b44c6cf1_41 e :=
  review_iff check_0250b44c6cf1_41 e
example : tests check_0250b44c6cf1_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十二条（节选）　对于回收的废旧地膜，具备再利用价值的，应当进行资源化利用；
条件履责分支核对
-/
def check_011a6b502191_12 : Rule := ⟨"对于回收的废旧地膜，具备再利用价值的", .caseFact, "", .duty, "进行资源化利用"⟩
theorem rule_011a6b502191_12 (e : Evidence) :
    favorable (review check_011a6b502191_12 e) ↔ supported check_011a6b502191_12 e :=
  review_iff check_011a6b502191_12 e
example : tests check_011a6b502191_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十八条（节选）　在两湖流域从事工程建设，占用水域、农业灌溉水源、灌排工程设施，或者对原有灌溉用水、供水水源有不利影响的，建设单位应当采取相应的补救措施；
条件履责分支核对
-/
def check_2eef9ef52d6b_18 : Rule := ⟨"在两湖流域从事工程建设，占用水域、农业灌溉水源、灌排工程设施，或者对原有灌溉用水、供水水源有不利影响的", .caseFact, "建设单位", .duty, "采取相应的补救措施"⟩
theorem rule_2eef9ef52d6b_18 (e : Evidence) :
    favorable (review check_2eef9ef52d6b_18 e) ↔ supported check_2eef9ef52d6b_18 e :=
  review_iff check_2eef9ef52d6b_18 e
example : tests check_2eef9ef52d6b_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第十三条（节选）　对已成立业主大会但因客观原因无法召开会议的，可以以幢、单元为单位推选业主代表召开业主代表大会，业主代表推选办法在业主大会议事规则中规定。
条件授权分支核对
-/
def check_2220f4bfd8f0_13 : Rule := ⟨"对已成立业主大会但因客观原因无法召开会议的", .caseFact, "", .permission, "以幢、单元为单位推选业主代表召开业主代表大会，业主代表推选办法在业主大会议事规则中规定"⟩
theorem rule_2220f4bfd8f0_13 (e : Evidence) :
    favorable (review check_2220f4bfd8f0_13 e) ↔ supported check_2220f4bfd8f0_13 e :=
  review_iff check_2220f4bfd8f0_13 e
example : tests check_2220f4bfd8f0_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
