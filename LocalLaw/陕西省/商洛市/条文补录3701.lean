import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第二十七条（节选）　业主委员会任期届满未按要求完成换届选举的，物业所在地的镇人民政府或者街道办事处应当组织或者监督业主委员会组织换届选举。
条件履责分支核对
-/
def check_fce4f4cb8ec2_27 : Rule := ⟨"业主委员会任期届满未按要求完成换届选举的", .caseFact, "物业所在地的镇人民政府或者街道办事处", .duty, "组织或者监督业主委员会组织换届选举"⟩
theorem rule_fce4f4cb8ec2_27 (e : Evidence) :
    favorable (review check_fce4f4cb8ec2_27 e) ↔ supported check_fce4f4cb8ec2_27 e :=
  review_iff check_fce4f4cb8ec2_27 e
example : tests check_fce4f4cb8ec2_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十八条（节选）　国家机关、社会团体、企业事业组织以及公民发现市地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改或者废止的意见和建议。
条件授权分支核对
-/
def check_00137d7bc0d4_48 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现市地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改或者废止的意见和建议"⟩
theorem rule_00137d7bc0d4_48 (e : Evidence) :
    favorable (review check_00137d7bc0d4_48 e) ↔ supported check_00137d7bc0d4_48 e :=
  review_iff check_00137d7bc0d4_48 e
example : tests check_00137d7bc0d4_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
