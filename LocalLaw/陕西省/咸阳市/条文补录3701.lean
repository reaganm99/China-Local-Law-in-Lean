import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十八条（节选）　对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的，应当向省人大常委会报告。
条件履责分支核对
-/
def check_3d27038124b3_18 : Rule := ⟨"对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的", .caseFact, "", .duty, "向省人大常委会报告"⟩
theorem rule_3d27038124b3_18 (e : Evidence) :
    favorable (review check_3d27038124b3_18 e) ↔ supported check_3d27038124b3_18 e :=
  review_iff check_3d27038124b3_18 e
example : tests check_3d27038124b3_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十九条（节选）　对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的，应当提出意见。
条件履责分支核对
-/
def check_3d27038124b3_19 : Rule := ⟨"对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_3d27038124b3_19 (e : Evidence) :
    favorable (review check_3d27038124b3_19 e) ↔ supported check_3d27038124b3_19 e :=
  review_iff check_3d27038124b3_19 e
example : tests check_3d27038124b3_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第七十四条（节选）　市地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，可以由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会有关的工作委员会和县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决。
当时授权分支核对
-/
def check_6cb0dcf265d9_74 : Rule := ⟨"市地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时", .atEvent, "", .permission, "由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会有关的工作委员会和县（市、区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决"⟩
theorem rule_6cb0dcf265d9_74 (e : Evidence) :
    favorable (review check_6cb0dcf265d9_74 e) ↔ supported check_6cb0dcf265d9_74 e :=
  review_iff check_6cb0dcf265d9_74 e
example : tests check_6cb0dcf265d9_74 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
