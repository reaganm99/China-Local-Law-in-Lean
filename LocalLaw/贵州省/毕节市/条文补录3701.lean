import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三十二条（节选）　确需修改的，在报经原审批机关批准前，应当提请本级人民代表大会或者人民代表大会常务委员会决定。
事前履责分支核对
-/
def check_2022ca70e534_32 : Rule := ⟨"确需修改的，在报经原审批机关批准前", .before, "", .duty, "提请本级人民代表大会或者人民代表大会常务委员会决定"⟩
theorem rule_2022ca70e534_32 (e : Evidence) :
    favorable (review check_2022ca70e534_32 e) ↔ supported check_2022ca70e534_32 e :=
  review_iff check_2022ca70e534_32 e
example : tests check_2022ca70e534_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十三条（节选）　织金古城内建筑物、构筑物、道路、管线、照明和其他设施，需要维护、修缮、改建、新建的，建设单位或者个人应当根据织金古城保护规划制定实施方案，并向织金古城管理机构备案，报有关部门审批。
条件履责分支核对
-/
def check_3ce9f09745cc_33 : Rule := ⟨"织金古城内建筑物、构筑物、道路、管线、照明和其他设施，需要维护、修缮、改建、新建的", .caseFact, "建设单位或者个人", .duty, "根据织金古城保护规划制定实施方案，并向织金古城管理机构备案，报有关部门审批"⟩
theorem rule_3ce9f09745cc_33 (e : Evidence) :
    favorable (review check_3ce9f09745cc_33 e) ↔ supported check_3ce9f09745cc_33 e :=
  review_iff check_3ce9f09745cc_33 e
example : tests check_3ce9f09745cc_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十七条（节选）　因划定或者调整饮用水水源保护区，损害保护区内权利人合法权益的，应当予以补偿。
条件履责分支核对
-/
def check_c65d18a93cf7_17 : Rule := ⟨"因划定或者调整饮用水水源保护区，损害保护区内权利人合法权益的", .caseFact, "", .duty, "予以补偿"⟩
theorem rule_c65d18a93cf7_17 (e : Evidence) :
    favorable (review check_c65d18a93cf7_17 e) ↔ supported check_c65d18a93cf7_17 e :=
  review_iff check_c65d18a93cf7_17 e
example : tests check_c65d18a93cf7_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
