import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点、立法研究基地，聘请立法咨询专家，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_5754e60f6ea6_42 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点、立法研究基地，聘请立法咨询专家，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_5754e60f6ea6_42 (e : Evidence) :
    review check_5754e60f6ea6_42 e = .recorded ↔ e.scope check_5754e60f6ea6_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5754e60f6ea6_42 e = .yes ∧ e.record check_5754e60f6ea6_42.action = .yes ∧
      e.follows check_5754e60f6ea6_42.basis check_5754e60f6ea6_42.action = .yes :=
  recorded_iff check_5754e60f6ea6_42 e
example : tests check_5754e60f6ea6_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第二十条（节选）　常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局，依照本条例做好辖区内养犬管理工作。
明示办理依据和办理记录
-/
def check_eb20ec0ccf3c_20 : Rule :=
  ⟨"常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局，", .standard, "依照本条例", "做好辖区内养犬管理工作"⟩
theorem rule_eb20ec0ccf3c_20 (e : Evidence) :
    review check_eb20ec0ccf3c_20 e = .recorded ↔ e.scope check_eb20ec0ccf3c_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb20ec0ccf3c_20 e = .yes ∧ e.record check_eb20ec0ccf3c_20.action = .yes ∧
      e.follows check_eb20ec0ccf3c_20.basis check_eb20ec0ccf3c_20.action = .yes :=
  recorded_iff check_eb20ec0ccf3c_20 e
example : tests check_eb20ec0ccf3c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十三条（节选）　农村村民建设住房每户使用土地的面积按照省规定的标准执行。
明示办理依据和办理记录
-/
def check_b4cd5f3e43f3_13 : Rule :=
  ⟨"农村村民建设住房每户使用土地的面积", .standard, "按照省规定的标准", "执行"⟩
theorem rule_b4cd5f3e43f3_13 (e : Evidence) :
    review check_b4cd5f3e43f3_13 e = .recorded ↔ e.scope check_b4cd5f3e43f3_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b4cd5f3e43f3_13 e = .yes ∧ e.record check_b4cd5f3e43f3_13.action = .yes ∧
      e.follows check_b4cd5f3e43f3_13.basis check_b4cd5f3e43f3_13.action = .yes :=
  recorded_iff check_b4cd5f3e43f3_13 e
example : tests check_b4cd5f3e43f3_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第二十一条（节选）　常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局依照有关法律法规和市人民政府规定的职责，做好本辖区范围内大气污染防治工作。
授权范围和办理记录
-/
def check_cb3c27fdc79d_21 : Rule :=
  ⟨"常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局", .authorization, "依照有关法律法规和市人民政府规定的职责", "做好本辖区范围内大气污染防治工作"⟩
theorem rule_cb3c27fdc79d_21 (e : Evidence) :
    review check_cb3c27fdc79d_21 e = .recorded ↔ e.scope check_cb3c27fdc79d_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cb3c27fdc79d_21 e = .yes ∧ e.record check_cb3c27fdc79d_21.action = .yes ∧
      e.follows check_cb3c27fdc79d_21.basis check_cb3c27fdc79d_21.action = .yes :=
  recorded_iff check_cb3c27fdc79d_21 e
example : tests check_cb3c27fdc79d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
