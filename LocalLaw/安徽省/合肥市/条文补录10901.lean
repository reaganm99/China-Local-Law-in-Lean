import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第四十条（节选）　市人民政府依据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_8d9ba4f5e1fb_40 : Rule :=
  ⟨"市人民政府", .standard, "依据本条例", "制定实施细则"⟩
theorem rule_8d9ba4f5e1fb_40 (e : Evidence) :
    review check_8d9ba4f5e1fb_40 e = .recorded ↔ e.scope check_8d9ba4f5e1fb_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d9ba4f5e1fb_40 e = .yes ∧ e.record check_8d9ba4f5e1fb_40.action = .yes ∧
      e.follows check_8d9ba4f5e1fb_40.basis check_8d9ba4f5e1fb_40.action = .yes :=
  recorded_iff check_8d9ba4f5e1fb_40 e
example : tests check_8d9ba4f5e1fb_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第九条（节选）　城市轨道交通用地控制规划、建设规划和沿线土地综合利用规划由城市轨道交通建设运营单位按照线网规划的要求组织编制，相关内容由市自然资源和规划部门纳入国土空间规划。
明示办理依据和办理记录
-/
def check_e1d4b77b5a38_9 : Rule :=
  ⟨"城市轨道交通用地控制规划、建设规划和沿线土地综合利用规划由城市轨道交通建设运营单位", .standard, "按照线网规划的要求", "组织编制，相关内容由市自然资源和规划部门纳入国土空间规划"⟩
theorem rule_e1d4b77b5a38_9 (e : Evidence) :
    review check_e1d4b77b5a38_9 e = .recorded ↔ e.scope check_e1d4b77b5a38_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e1d4b77b5a38_9 e = .yes ∧ e.record check_e1d4b77b5a38_9.action = .yes ∧
      e.follows check_e1d4b77b5a38_9.basis check_e1d4b77b5a38_9.action = .yes :=
  recorded_iff check_e1d4b77b5a38_9 e
example : tests check_e1d4b77b5a38_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第五十二条（节选）　本条例中的市政设施占用费和城市道路挖掘修复费的收取，按照省建设、财政、物价部门制定的标准执行，专款专用。
明示办理依据和办理记录
-/
def check_bf2c6b460b4e_52 : Rule :=
  ⟨"本条例中的市政设施占用费和城市道路挖掘修复费的收取，", .standard, "按照省建设、财政、物价部门制定的标准", "执行，专款专用"⟩
theorem rule_bf2c6b460b4e_52 (e : Evidence) :
    review check_bf2c6b460b4e_52 e = .recorded ↔ e.scope check_bf2c6b460b4e_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf2c6b460b4e_52 e = .yes ∧ e.record check_bf2c6b460b4e_52.action = .yes ∧
      e.follows check_bf2c6b460b4e_52.basis check_bf2c6b460b4e_52.action = .yes :=
  recorded_iff check_bf2c6b460b4e_52 e
example : tests check_bf2c6b460b4e_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
