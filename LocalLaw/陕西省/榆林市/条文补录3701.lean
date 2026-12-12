import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七十一条（节选）　市地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，可以由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会有关的工作委员会或者县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决。
当时授权分支核对
-/
def check_ddab9aed31ca_71 : Rule := ⟨"市地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时", .atEvent, "", .permission, "由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会有关的工作委员会或者县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决"⟩
theorem rule_ddab9aed31ca_71 (e : Evidence) :
    favorable (review check_ddab9aed31ca_71 e) ↔ supported check_ddab9aed31ca_71 e :=
  review_iff check_ddab9aed31ca_71 e
example : tests check_ddab9aed31ca_71 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第二十二条（节选）　在遵守国家级自然保护区有关规定和不破坏自然资源、生态环境的前提下，红碱淖保护区原住居民，在固定生产生活活动范围内修筑必要的种植、养殖和生活用房设施的，应当在修筑设施前向红碱淖保护区管理机构报告，并接受指导和监督。
条件履责分支核对
-/
def check_78dccac06942_22 : Rule := ⟨"在遵守国家级自然保护区有关规定和不破坏自然资源、生态环境的前提下，红碱淖保护区原住居民，在固定生产生活活动范围内修筑必要的种植、养殖和生活用房设施的", .caseFact, "", .duty, "在修筑设施前向红碱淖保护区管理机构报告，并接受指导和监督"⟩
theorem rule_78dccac06942_22 (e : Evidence) :
    favorable (review check_78dccac06942_22 e) ↔ supported check_78dccac06942_22 e :=
  review_iff check_78dccac06942_22 e
example : tests check_78dccac06942_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
