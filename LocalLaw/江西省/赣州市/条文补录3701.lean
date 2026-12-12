import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十三条（节选）　已经实施开发的，应当加强保护，严格控制开发力度。
条件履责分支核对
-/
def check_c6344acd3aa4_33 : Rule := ⟨"已经实施开发的", .caseFact, "", .duty, "加强保护，严格控制开发力度"⟩
theorem rule_c6344acd3aa4_33 (e : Evidence) :
    favorable (review check_c6344acd3aa4_33 e) ↔ supported check_c6344acd3aa4_33 e :=
  review_iff check_c6344acd3aa4_33 e
example : tests check_c6344acd3aa4_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十五条（节选）　代表联名提出的，应当署名，第一署名人为领衔提案人。
条件履责分支核对
-/
def check_f0f6c9e5c15a_25 : Rule := ⟨"代表联名提出的", .caseFact, "", .duty, "署名，第一署名人为领衔提案人"⟩
theorem rule_f0f6c9e5c15a_25 (e : Evidence) :
    favorable (review check_f0f6c9e5c15a_25 e) ↔ supported check_f0f6c9e5c15a_25 e :=
  review_iff check_f0f6c9e5c15a_25 e
example : tests check_f0f6c9e5c15a_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第二十九条（节选）　在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，应当与燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件履责分支核对
-/
def check_0193af348d4b_29 : Rule := ⟨"在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的", .caseFact, "", .duty, "与燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施"⟩
theorem rule_0193af348d4b_29 (e : Evidence) :
    favorable (review check_0193af348d4b_29 e) ↔ supported check_0193af348d4b_29 e :=
  review_iff check_0193af348d4b_29 e
example : tests check_0193af348d4b_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_b2672f70f034_35 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b2672f70f034_35 (e : Evidence) :
    favorable (review check_b2672f70f034_35 e) ↔ supported check_b2672f70f034_35 e :=
  review_iff check_b2672f70f034_35 e
example : tests check_b2672f70f034_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
