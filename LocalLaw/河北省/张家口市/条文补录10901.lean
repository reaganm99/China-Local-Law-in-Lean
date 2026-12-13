import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第四十七条（节选）　察北管理区、塞北管理区和张家口经济开发区按照本条例执行。
明示办理依据和办理记录
-/
def check_7241e41a0088_47 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济开发区", .standard, "按照本条例", "执行"⟩
theorem rule_7241e41a0088_47 (e : Evidence) :
    review check_7241e41a0088_47 e = .recorded ↔ e.scope check_7241e41a0088_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7241e41a0088_47 e = .yes ∧ e.record check_7241e41a0088_47.action = .yes ∧
      e.follows check_7241e41a0088_47.basis check_7241e41a0088_47.action = .yes :=
  recorded_iff check_7241e41a0088_47 e
example : tests check_7241e41a0088_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第四十五条（节选）　察北管理区、塞北管理区和张家口经济技术开发区按照本条例执行。
明示办理依据和办理记录
-/
def check_6bddf5aebdfd_45 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济技术开发区", .standard, "按照本条例", "执行"⟩
theorem rule_6bddf5aebdfd_45 (e : Evidence) :
    review check_6bddf5aebdfd_45 e = .recorded ↔ e.scope check_6bddf5aebdfd_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6bddf5aebdfd_45 e = .yes ∧ e.record check_6bddf5aebdfd_45.action = .yes ∧
      e.follows check_6bddf5aebdfd_45.basis check_6bddf5aebdfd_45.action = .yes :=
  recorded_iff check_6bddf5aebdfd_45 e
example : tests check_6bddf5aebdfd_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第四十条（节选）　察北管理区、塞北管理区和张家口经济技术开发区按照本条例执行。
明示办理依据和办理记录
-/
def check_8b7e3df0e11c_40 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济技术开发区", .standard, "按照本条例", "执行"⟩
theorem rule_8b7e3df0e11c_40 (e : Evidence) :
    review check_8b7e3df0e11c_40 e = .recorded ↔ e.scope check_8b7e3df0e11c_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b7e3df0e11c_40 e = .yes ∧ e.record check_8b7e3df0e11c_40.action = .yes ∧
      e.follows check_8b7e3df0e11c_40.basis check_8b7e3df0e11c_40.action = .yes :=
  recorded_iff check_8b7e3df0e11c_40 e
example : tests check_8b7e3df0e11c_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第二十四条（节选）　张家口市经济技术开发区、察北管理区、塞北管理区依照本条例执行。
明示办理依据和办理记录
-/
def check_6d97ed1f1c34_24 : Rule :=
  ⟨"张家口市经济技术开发区、察北管理区、塞北管理区", .standard, "依照本条例", "执行"⟩
theorem rule_6d97ed1f1c34_24 (e : Evidence) :
    review check_6d97ed1f1c34_24 e = .recorded ↔ e.scope check_6d97ed1f1c34_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6d97ed1f1c34_24 e = .yes ∧ e.record check_6d97ed1f1c34_24.action = .yes ∧
      e.follows check_6d97ed1f1c34_24.basis check_6d97ed1f1c34_24.action = .yes :=
  recorded_iff check_6d97ed1f1c34_24 e
example : tests check_6d97ed1f1c34_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第四十二条（节选）　察北管理区、塞北管理区和张家口经济技术开发区停车场管理按照本条例执行。
明示办理依据和办理记录
-/
def check_7ffe1730425c_42 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济技术开发区停车场管理", .standard, "按照本条例", "执行"⟩
theorem rule_7ffe1730425c_42 (e : Evidence) :
    review check_7ffe1730425c_42 e = .recorded ↔ e.scope check_7ffe1730425c_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ffe1730425c_42 e = .yes ∧ e.record check_7ffe1730425c_42.action = .yes ∧
      e.follows check_7ffe1730425c_42.basis check_7ffe1730425c_42.action = .yes :=
  recorded_iff check_7ffe1730425c_42 e
example : tests check_7ffe1730425c_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第二十五条（节选）　察北管理区、塞北管理区和张家口经济技术开发区的气候资源保护和开发利用按照本条例执行。
明示办理依据和办理记录
-/
def check_cdee6ecf3ff7_25 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济技术开发区的气候资源保护和开发利用", .standard, "按照本条例", "执行"⟩
theorem rule_cdee6ecf3ff7_25 (e : Evidence) :
    review check_cdee6ecf3ff7_25 e = .recorded ↔ e.scope check_cdee6ecf3ff7_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cdee6ecf3ff7_25 e = .yes ∧ e.record check_cdee6ecf3ff7_25.action = .yes ∧
      e.follows check_cdee6ecf3ff7_25.basis check_cdee6ecf3ff7_25.action = .yes :=
  recorded_iff check_cdee6ecf3ff7_25 e
example : tests check_cdee6ecf3ff7_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第七十四条（节选）　察北管理区、塞北管理区和张家口经济开发区按照本条例执行。
明示办理依据和办理记录
-/
def check_499e39475d2a_74 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济开发区", .standard, "按照本条例", "执行"⟩
theorem rule_499e39475d2a_74 (e : Evidence) :
    review check_499e39475d2a_74 e = .recorded ↔ e.scope check_499e39475d2a_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_499e39475d2a_74 e = .yes ∧ e.record check_499e39475d2a_74.action = .yes ∧
      e.follows check_499e39475d2a_74.basis check_499e39475d2a_74.action = .yes :=
  recorded_iff check_499e39475d2a_74 e
example : tests check_499e39475d2a_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第三十六条（节选）　察北管理区、塞北管理区和张家口经济技术开发区的生活垃圾分类管理按照本条例执行。
明示办理依据和办理记录
-/
def check_1f51a4a674b7_36 : Rule :=
  ⟨"察北管理区、塞北管理区和张家口经济技术开发区的生活垃圾分类管理", .standard, "按照本条例", "执行"⟩
theorem rule_1f51a4a674b7_36 (e : Evidence) :
    review check_1f51a4a674b7_36 e = .recorded ↔ e.scope check_1f51a4a674b7_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1f51a4a674b7_36 e = .yes ∧ e.record check_1f51a4a674b7_36.action = .yes ∧
      e.follows check_1f51a4a674b7_36.basis check_1f51a4a674b7_36.action = .yes :=
  recorded_iff check_1f51a4a674b7_36 e
example : tests check_1f51a4a674b7_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
