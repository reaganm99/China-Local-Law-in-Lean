import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第三十六条（节选）　县（市）人民政府及其有关部门或者机构依照本条例做好本辖区公共停车场建设与管理工作。
明示办理依据和办理记录
-/
def check_076b07001083_36 : Rule :=
  ⟨"县（市）人民政府及其有关部门或者机构", .standard, "依照本条例", "做好本辖区公共停车场建设与管理工作"⟩
theorem rule_076b07001083_36 (e : Evidence) :
    review check_076b07001083_36 e = .recorded ↔ e.scope check_076b07001083_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_076b07001083_36 e = .yes ∧ e.record check_076b07001083_36.action = .yes ∧
      e.follows check_076b07001083_36.basis check_076b07001083_36.action = .yes :=
  recorded_iff check_076b07001083_36 e
example : tests check_076b07001083_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第三十二条（节选）　高新技术产业开发区管理委员会、城乡一体化示范区管理委员会、鸭河工区管理委员会和官庄工区管理委员会按照市人民政府的要求做好本辖区文物保护工作。
明示办理依据和办理记录
-/
def check_c1b4f83ac9bc_32 : Rule :=
  ⟨"高新技术产业开发区管理委员会、城乡一体化示范区管理委员会、鸭河工区管理委员会和官庄工区管理委员会", .standard, "按照市人民政府的要求", "做好本辖区文物保护工作"⟩
theorem rule_c1b4f83ac9bc_32 (e : Evidence) :
    review check_c1b4f83ac9bc_32 e = .recorded ↔ e.scope check_c1b4f83ac9bc_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c1b4f83ac9bc_32 e = .yes ∧ e.record check_c1b4f83ac9bc_32.action = .yes ∧
      e.follows check_c1b4f83ac9bc_32.basis check_c1b4f83ac9bc_32.action = .yes :=
  recorded_iff check_c1b4f83ac9bc_32 e
example : tests check_c1b4f83ac9bc_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第十一条（节选）　白河水系饮用水水源保护区按照法定权限和程序划定，分为一级保护区、二级保护区。
明示办理依据和办理记录
-/
def check_041fa2996583_11 : Rule :=
  ⟨"白河水系饮用水水源保护区", .standard, "按照法定权限和程序", "划定，分为一级保护区、二级保护区"⟩
theorem rule_041fa2996583_11 (e : Evidence) :
    review check_041fa2996583_11 e = .recorded ↔ e.scope check_041fa2996583_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_041fa2996583_11 e = .yes ∧ e.record check_041fa2996583_11.action = .yes ∧
      e.follows check_041fa2996583_11.basis check_041fa2996583_11.action = .yes :=
  recorded_iff check_041fa2996583_11 e
example : tests check_041fa2996583_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
