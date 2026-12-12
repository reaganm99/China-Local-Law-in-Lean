import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第三十二条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_3ecba978946f_32 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_3ecba978946f_32 (e : Evidence) :
    favorable (review check_3ecba978946f_32 e) ↔ supported check_3ecba978946f_32 e :=
  review_iff check_3ecba978946f_32 e
example : tests check_3ecba978946f_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第七十二条（节选）　市地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，可以由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作委员会或者县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决。
当时授权分支核对
-/
def check_3ecba978946f_72 : Rule := ⟨"市地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时", .atEvent, "", .permission, "由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作委员会或者县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决"⟩
theorem rule_3ecba978946f_72 (e : Evidence) :
    favorable (review check_3ecba978946f_72 e) ↔ supported check_3ecba978946f_72 e :=
  review_iff check_3ecba978946f_72 e
example : tests check_3ecba978946f_72 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
