import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十一条（节选）　因国土空间规划调整和发展需要，将农村公路调整为城镇道路的，有关县（市、区）交通运输部门、乡镇人民政府应当向相关部门办理该路段的移交手续。
条件履责分支核对
-/
def check_755d4a1cd18f_21 : Rule := ⟨"因国土空间规划调整和发展需要，将农村公路调整为城镇道路的", .caseFact, "有关县（市、区）交通运输部门、乡镇人民政府", .duty, "向相关部门办理该路段的移交手续"⟩
theorem rule_755d4a1cd18f_21 (e : Evidence) :
    favorable (review check_755d4a1cd18f_21 e) ↔ supported check_755d4a1cd18f_21 e :=
  review_iff check_755d4a1cd18f_21 e
example : tests check_755d4a1cd18f_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第二十四条（节选）　按照国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位或者个人在报送批准或者核准前，应当按照建设项目的审批权限向城乡规划主管部门申请办理选址意见书。
事前履责分支核对
-/
def check_1e8de67a4b4a_24 : Rule := ⟨"按照国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位或者个人在报送批准或者核准前", .before, "", .duty, "按照建设项目的审批权限向城乡规划主管部门申请办理选址意见书"⟩
theorem rule_1e8de67a4b4a_24 (e : Evidence) :
    favorable (review check_1e8de67a4b4a_24 e) ↔ supported check_1e8de67a4b4a_24 e :=
  review_iff check_1e8de67a4b4a_24 e
example : tests check_1e8de67a4b4a_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第二十八条（节选）　规划条件的有效期为一年，超过有效期出让国有土地使用权的，应当在出让前重新核定规划条件。
条件履责分支核对
-/
def check_1e8de67a4b4a_28 : Rule := ⟨"规划条件的有效期为一年，超过有效期出让国有土地使用权的", .caseFact, "", .duty, "在出让前重新核定规划条件"⟩
theorem rule_1e8de67a4b4a_28 (e : Evidence) :
    favorable (review check_1e8de67a4b4a_28 e) ↔ supported check_1e8de67a4b4a_28 e :=
  review_iff check_1e8de67a4b4a_28 e
example : tests check_1e8de67a4b4a_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十五条（节选）　在镇（乡）、村庄规划区内集体建设用地上，进行农村村民住宅、企业、公共设施和公益事业建设的，建设单位或者个人应当申请办理乡村建设规划许可证。
条件履责分支核对
-/
def check_1e8de67a4b4a_45 : Rule := ⟨"在镇（乡）、村庄规划区内集体建设用地上，进行农村村民住宅、企业、公共设施和公益事业建设的", .caseFact, "建设单位或者个人", .duty, "申请办理乡村建设规划许可证"⟩
theorem rule_1e8de67a4b4a_45 (e : Evidence) :
    favorable (review check_1e8de67a4b4a_45 e) ↔ supported check_1e8de67a4b4a_45 e :=
  review_iff check_1e8de67a4b4a_45 e
example : tests check_1e8de67a4b4a_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十三条（节选）　因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的，应当依法予以补偿。
条件履责分支核对
-/
def check_0e4efea901d2_13 : Rule := ⟨"因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_0e4efea901d2_13 (e : Evidence) :
    favorable (review check_0e4efea901d2_13 e) ↔ supported check_0e4efea901d2_13 e :=
  review_iff check_0e4efea901d2_13 e
example : tests check_0e4efea901d2_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
