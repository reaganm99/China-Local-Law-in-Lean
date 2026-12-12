import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第三十一条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_75f8636c416e_31 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_75f8636c416e_31 (e : Evidence) :
    favorable (review check_75f8636c416e_31 e) ↔ supported check_75f8636c416e_31 e :=
  review_iff check_75f8636c416e_31 e
example : tests check_75f8636c416e_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第七十一条（节选）　市地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，可以由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作委员会或者区县人民代表大会常务委员会提请市人民代表大会常务委员会裁决。
当时授权分支核对
-/
def check_75f8636c416e_71 : Rule := ⟨"市地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时", .atEvent, "", .permission, "由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作委员会或者区县人民代表大会常务委员会提请市人民代表大会常务委员会裁决"⟩
theorem rule_75f8636c416e_71 (e : Evidence) :
    favorable (review check_75f8636c416e_71 e) ↔ supported check_75f8636c416e_71 e :=
  review_iff check_75f8636c416e_71 e
example : tests check_75f8636c416e_71 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十二条（节选）　本市严格控制污染大气的产业发展，新建、改建、扩建用煤项目的，应当实行煤炭的等量或者减量替代。
条件履责分支核对
-/
def check_4b13ea9cd0e2_12 : Rule := ⟨"本市严格控制污染大气的产业发展，新建、改建、扩建用煤项目的", .caseFact, "", .duty, "实行煤炭的等量或者减量替代"⟩
theorem rule_4b13ea9cd0e2_12 (e : Evidence) :
    favorable (review check_4b13ea9cd0e2_12 e) ↔ supported check_4b13ea9cd0e2_12 e :=
  review_iff check_4b13ea9cd0e2_12 e
example : tests check_4b13ea9cd0e2_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十二条（节选）　将魏长城段落辟为参观游览区的，应当完善基础设施，设置安全警示标志，明确管理单位和保护责任。
条件履责分支核对
-/
def check_81a53972a5c9_22 : Rule := ⟨"将魏长城段落辟为参观游览区的", .caseFact, "", .duty, "完善基础设施，设置安全警示标志，明确管理单位和保护责任"⟩
theorem rule_81a53972a5c9_22 (e : Evidence) :
    favorable (review check_81a53972a5c9_22 e) ↔ supported check_81a53972a5c9_22 e :=
  review_iff check_81a53972a5c9_22 e
example : tests check_81a53972a5c9_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十四条（节选）　因违反本条例规定造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_81a53972a5c9_24 : Rule := ⟨"因违反本条例规定造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_81a53972a5c9_24 (e : Evidence) :
    favorable (review check_81a53972a5c9_24 e) ↔ supported check_81a53972a5c9_24 e :=
  review_iff check_81a53972a5c9_24 e
example : tests check_81a53972a5c9_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
