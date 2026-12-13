import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十三条（节选）　地下空间建设用地使用权的界址范围，按照土地审批文件中载明的范围确定。
明示办理依据和办理记录
-/
def check_adf5ac18c003_23 : Rule :=
  ⟨"地下空间建设用地使用权的界址范围，", .standard, "按照土地审批文件中载明的范围", "确定"⟩
theorem rule_adf5ac18c003_23 (e : Evidence) :
    review check_adf5ac18c003_23 e = .recorded ↔ e.scope check_adf5ac18c003_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_adf5ac18c003_23 e = .yes ∧ e.record check_adf5ac18c003_23.action = .yes ∧
      e.follows check_adf5ac18c003_23.basis check_adf5ac18c003_23.action = .yes :=
  recorded_iff check_adf5ac18c003_23 e
example : tests check_adf5ac18c003_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十九条（节选）　见义勇为先进群体的奖励和保护，依照本条例执行。
明示办理依据和办理记录
-/
def check_58f8394d5e5b_59 : Rule :=
  ⟨"见义勇为先进群体的奖励和保护，", .standard, "依照本条例", "执行"⟩
theorem rule_58f8394d5e5b_59 (e : Evidence) :
    review check_58f8394d5e5b_59 e = .recorded ↔ e.scope check_58f8394d5e5b_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_58f8394d5e5b_59 e = .yes ∧ e.record check_58f8394d5e5b_59.action = .yes ∧
      e.follows check_58f8394d5e5b_59.basis check_58f8394d5e5b_59.action = .yes :=
  recorded_iff check_58f8394d5e5b_59 e
example : tests check_58f8394d5e5b_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十八条（节选）　监理单位对建设工程质量承担监理责任，按照法律、法规规定和工程建设标准、施工图设计文件、建设工程承包合同对施工质量实施监理。
明示办理依据和办理记录
-/
def check_baea46f1855e_18 : Rule :=
  ⟨"监理单位对建设工程质量承担监理责任，", .standard, "按照法律、法规规定和工程建设标准、施工图设计文件、建设工程承包合同", "对施工质量实施监理"⟩
theorem rule_baea46f1855e_18 (e : Evidence) :
    review check_baea46f1855e_18 e = .recorded ↔ e.scope check_baea46f1855e_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_baea46f1855e_18 e = .yes ∧ e.record check_baea46f1855e_18.action = .yes ∧
      e.follows check_baea46f1855e_18.basis check_baea46f1855e_18.action = .yes :=
  recorded_iff check_baea46f1855e_18 e
example : tests check_baea46f1855e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第四条（节选）　住房城乡建设、水利、市政园林等部门按照本级人民政府规定的职责分工，负责本部门有关的测绘工作。
授权范围和办理记录
-/
def check_e4502911af3b_4 : Rule :=
  ⟨"住房城乡建设、水利、市政园林等部门", .authorization, "按照本级人民政府规定的职责分工", "负责本部门有关的测绘工作"⟩
theorem rule_e4502911af3b_4 (e : Evidence) :
    review check_e4502911af3b_4 e = .recorded ↔ e.scope check_e4502911af3b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4502911af3b_4 e = .yes ∧ e.record check_e4502911af3b_4.action = .yes ∧
      e.follows check_e4502911af3b_4.basis check_e4502911af3b_4.action = .yes :=
  recorded_iff check_e4502911af3b_4 e
example : tests check_e4502911af3b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
