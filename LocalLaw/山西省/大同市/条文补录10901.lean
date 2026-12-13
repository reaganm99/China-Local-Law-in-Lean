import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十八条（节选）　乡、镇人民代表大会闭会期间，乡、镇的人民代表大会主席、副主席在本级人民代表大会闭会期间负责联系本级人民代表大会代表，根据主席团的安排组织代表开展活动，反映代表和群众对本级人民政府工作的建议、批评和意见，并负责处理主席团的日常工作。
明示办理依据和办理记录
-/
def check_5b8472ceeae1_28 : Rule :=
  ⟨"乡、镇人民代表大会闭会期间，乡、镇的人民代表大会主席、副主席在本级人民代表大会闭会期间负责联系本级人民代表大会代表，", .standard, "根据主席团的安排", "组织代表开展活动，反映代表和群众对本级人民政府工作的建议、批评和意见，并负责处理主席团的日常工作"⟩
theorem rule_5b8472ceeae1_28 (e : Evidence) :
    review check_5b8472ceeae1_28 e = .recorded ↔ e.scope check_5b8472ceeae1_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b8472ceeae1_28 e = .yes ∧ e.record check_5b8472ceeae1_28.action = .yes ∧
      e.follows check_5b8472ceeae1_28.basis check_5b8472ceeae1_28.action = .yes :=
  recorded_iff check_5b8472ceeae1_28 e
example : tests check_5b8472ceeae1_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，按照法定权限和程序，行使立法、监督、决定、任免等职权。
明示办理依据和办理记录
-/
def check_37b178b023ed_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .standard, "按照法定权限和程序", "行使立法、监督、决定、任免等职权"⟩
theorem rule_37b178b023ed_2 (e : Evidence) :
    review check_37b178b023ed_2 e = .recorded ↔ e.scope check_37b178b023ed_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37b178b023ed_2 e = .yes ∧ e.record check_37b178b023ed_2.action = .yes ∧
      e.follows check_37b178b023ed_2.basis check_37b178b023ed_2.action = .yes :=
  recorded_iff check_37b178b023ed_2 e
example : tests check_37b178b023ed_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十三条（节选）　常务委员会讨论决定重大事项时，依照《大同市人民代表大会常务委员会讨论决定重大事项的规定》的有关规定办理。
明示办理依据和办理记录
-/
def check_37b178b023ed_23 : Rule :=
  ⟨"常务委员会讨论决定重大事项时，", .standard, "依照《大同市人民代表大会常务委员会讨论决定重大事项的规定》的有关规定", "办理"⟩
theorem rule_37b178b023ed_23 (e : Evidence) :
    review check_37b178b023ed_23 e = .recorded ↔ e.scope check_37b178b023ed_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37b178b023ed_23 e = .yes ∧ e.record check_37b178b023ed_23.action = .yes ∧
      e.follows check_37b178b023ed_23.basis check_37b178b023ed_23.action = .yes :=
  recorded_iff check_37b178b023ed_23 e
example : tests check_37b178b023ed_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第四十一条（节选）　市政设施、户外广告和餐厨废弃物的管理，依照《大同市市政设施管理办法》《大同市户外广告管理规定》和《大同市餐厨废弃物管理条例》的有关规定执行。
明示办理依据和办理记录
-/
def check_c4f271ab3711_41 : Rule :=
  ⟨"市政设施、户外广告和餐厨废弃物的管理，", .standard, "依照《大同市市政设施管理办法》《大同市户外广告管理规定》和《大同市餐厨废弃物管理条例》的有关规定", "执行"⟩
theorem rule_c4f271ab3711_41 (e : Evidence) :
    review check_c4f271ab3711_41 e = .recorded ↔ e.scope check_c4f271ab3711_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c4f271ab3711_41 e = .yes ∧ e.record check_c4f271ab3711_41.action = .yes ∧
      e.follows check_c4f271ab3711_41.basis check_c4f271ab3711_41.action = .yes :=
  recorded_iff check_c4f271ab3711_41 e
example : tests check_c4f271ab3711_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十九条（节选）　河道堤防的防汛岁修费，按照分级管理的原则，分别列入市、县（区）年度财政预算。
明示办理依据和办理记录
-/
def check_3d83fec97de0_19 : Rule :=
  ⟨"河道堤防的防汛岁修费，", .standard, "按照分级管理的原则", "分别列入市、县（区）年度财政预算"⟩
theorem rule_3d83fec97de0_19 (e : Evidence) :
    review check_3d83fec97de0_19 e = .recorded ↔ e.scope check_3d83fec97de0_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d83fec97de0_19 e = .yes ∧ e.record check_3d83fec97de0_19.action = .yes ∧
      e.follows check_3d83fec97de0_19.basis check_3d83fec97de0_19.action = .yes :=
  recorded_iff check_3d83fec97de0_19 e
example : tests check_3d83fec97de0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十三条（节选）　恒山风景名胜区保护范围根据国务院批准的《恒山风景名胜区总体规划》确定，划分为特级、一级、二级和三级保护区。
明示办理依据和办理记录
-/
def check_3c85cd6c83a1_13 : Rule :=
  ⟨"恒山风景名胜区保护范围", .standard, "根据国务院批准的《恒山风景名胜区总体规划》", "确定，划分为特级、一级、二级和三级保护区"⟩
theorem rule_3c85cd6c83a1_13 (e : Evidence) :
    review check_3c85cd6c83a1_13 e = .recorded ↔ e.scope check_3c85cd6c83a1_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3c85cd6c83a1_13 e = .yes ∧ e.record check_3c85cd6c83a1_13.action = .yes ∧
      e.follows check_3c85cd6c83a1_13.basis check_3c85cd6c83a1_13.action = .yes :=
  recorded_iff check_3c85cd6c83a1_13 e
example : tests check_3c85cd6c83a1_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
