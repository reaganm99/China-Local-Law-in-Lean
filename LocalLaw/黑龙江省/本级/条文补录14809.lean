import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十五条（节选）　受赠人对捐赠物品未妥善保管，造成损失的;对财务管理混乱、捐赠款物管理有严重问题的，由主管部门依照有关规定予以处理。
明示办理依据和办理记录
-/
def check_7cfc5bd2fa3b_25 : Rule :=
  ⟨"受赠人对捐赠物品未妥善保管，造成损失的;对财务管理混乱、捐赠款物管理有严重问题的，由主管部门", .standard, "依照有关规定", "予以处理"⟩
theorem rule_7cfc5bd2fa3b_25 (e : Evidence) :
    review check_7cfc5bd2fa3b_25 e = .recorded ↔ e.scope check_7cfc5bd2fa3b_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7cfc5bd2fa3b_25 e = .yes ∧ e.record check_7cfc5bd2fa3b_25.action = .yes ∧
      e.follows check_7cfc5bd2fa3b_25.basis check_7cfc5bd2fa3b_25.action = .yes :=
  recorded_iff check_7cfc5bd2fa3b_25 e
example : tests check_7cfc5bd2fa3b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二条（节选）　县级以上地方人民政府审计机关，依照《中华人民共和国审计法》、《中华人民共和国审计法实施条例》以及其他有关法律、法规和本条例规定的职责、权限和程序进行审计监督。
明示办理依据和办理记录
-/
def check_b8b5bce993c6_2 : Rule :=
  ⟨"县级以上地方人民政府审计机关，", .standard, "依照《中华人民共和国审计法》、《中华人民共和国审计法实施条例》以及其他有关法律、法规和本条例规定的职责、权限和程序", "进行审计监督"⟩
theorem rule_b8b5bce993c6_2 (e : Evidence) :
    review check_b8b5bce993c6_2 e = .recorded ↔ e.scope check_b8b5bce993c6_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8b5bce993c6_2 e = .yes ∧ e.record check_b8b5bce993c6_2.action = .yes ∧
      e.follows check_b8b5bce993c6_2.basis check_b8b5bce993c6_2.action = .yes :=
  recorded_iff check_b8b5bce993c6_2 e
example : tests check_b8b5bce993c6_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十八条（节选）　少数民族学生升学考试按照规定给予照顾。
明示办理依据和办理记录
-/
def check_8d80eb2d91e9_28 : Rule :=
  ⟨"少数民族学生升学考试", .standard, "按照规定", "给予照顾"⟩
theorem rule_8d80eb2d91e9_28 (e : Evidence) :
    review check_8d80eb2d91e9_28 e = .recorded ↔ e.scope check_8d80eb2d91e9_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d80eb2d91e9_28 e = .yes ∧ e.record check_8d80eb2d91e9_28.action = .yes ∧
      e.follows check_8d80eb2d91e9_28.basis check_8d80eb2d91e9_28.action = .yes :=
  recorded_iff check_8d80eb2d91e9_28 e
example : tests check_8d80eb2d91e9_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十七条（节选）　省普通话培训测试机构在省政府语言文字工作主管部门领导下，依照国家有关规定，指导有关部门完成对本部门人员的普通话培训测试工作。
明示办理依据和办理记录
-/
def check_eb04d6a5d824_27 : Rule :=
  ⟨"省普通话培训测试机构在省政府语言文字工作主管部门领导下，", .standard, "依照国家有关规定", "指导有关部门完成对本部门人员的普通话培训测试工作"⟩
theorem rule_eb04d6a5d824_27 (e : Evidence) :
    review check_eb04d6a5d824_27 e = .recorded ↔ e.scope check_eb04d6a5d824_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb04d6a5d824_27 e = .yes ∧ e.record check_eb04d6a5d824_27.action = .yes ∧
      e.follows check_eb04d6a5d824_27.basis check_eb04d6a5d824_27.action = .yes :=
  recorded_iff check_eb04d6a5d824_27 e
example : tests check_eb04d6a5d824_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
