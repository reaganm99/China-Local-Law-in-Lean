import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十二条（节选）　常务委员会会议第三次审议法规案，由法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见进行审议，向常务委员会会议提出法规草案修改稿和审议结果的报告。
所据情况和办理记录
-/
def check_eed50226ea34_42 : Rule :=
  ⟨"常务委员会会议第三次审议法规案，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见和各方面提出的意见", "进行审议，向常务委员会会议提出法规草案修改稿和审议结果的报告"⟩
theorem rule_eed50226ea34_42 (e : Evidence) :
    review check_eed50226ea34_42 e = .recorded ↔ e.scope check_eed50226ea34_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eed50226ea34_42 e = .yes ∧ e.record check_eed50226ea34_42.action = .yes ∧
      e.follows check_eed50226ea34_42.basis check_eed50226ea34_42.action = .yes :=
  recorded_iff check_eed50226ea34_42 e
example : tests check_eed50226ea34_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十四条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_eed50226ea34_64 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_eed50226ea34_64 (e : Evidence) :
    review check_eed50226ea34_64 e = .recorded ↔ e.scope check_eed50226ea34_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eed50226ea34_64 e = .yes ∧ e.record check_eed50226ea34_64.action = .yes ∧
      e.follows check_eed50226ea34_64.basis check_eed50226ea34_64.action = .yes :=
  recorded_iff check_eed50226ea34_64 e
example : tests check_eed50226ea34_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十六条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_eed50226ea34_86 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_eed50226ea34_86 (e : Evidence) :
    review check_eed50226ea34_86 e = .recorded ↔ e.scope check_eed50226ea34_86.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eed50226ea34_86 e = .yes ∧ e.record check_eed50226ea34_86.action = .yes ∧
      e.follows check_eed50226ea34_86.basis check_eed50226ea34_86.action = .yes :=
  recorded_iff check_eed50226ea34_86 e
example : tests check_eed50226ea34_86 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二条（节选）　国家机关、事业单位、社会团体和与之建立劳动关系的员工，依照本条例执行。
明示办理依据和办理记录
-/
def check_6ddc9235b69d_2 : Rule :=
  ⟨"国家机关、事业单位、社会团体和与之建立劳动关系的员工，", .standard, "依照本条例", "执行"⟩
theorem rule_6ddc9235b69d_2 (e : Evidence) :
    review check_6ddc9235b69d_2 e = .recorded ↔ e.scope check_6ddc9235b69d_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ddc9235b69d_2 e = .yes ∧ e.record check_6ddc9235b69d_2.action = .yes ∧
      e.follows check_6ddc9235b69d_2.basis check_6ddc9235b69d_2.action = .yes :=
  recorded_iff check_6ddc9235b69d_2 e
example : tests check_6ddc9235b69d_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第八条（节选）　市发展改革部门会同市水务主管部门，根据国民经济和社会发展年度计划、节约用水规划、水资源和供水状况以及用水需求，组织制定全市年度用水计划，对全市年度用水实行总量控制。
所据情况和办理记录
-/
def check_cbe905faf8ac_8 : Rule :=
  ⟨"市发展改革部门会同市水务主管部门，", .circumstance, "根据国民经济和社会发展年度计划、节约用水规划、水资源和供水状况以及用水需求", "组织制定全市年度用水计划，对全市年度用水实行总量控制"⟩
theorem rule_cbe905faf8ac_8 (e : Evidence) :
    review check_cbe905faf8ac_8 e = .recorded ↔ e.scope check_cbe905faf8ac_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cbe905faf8ac_8 e = .yes ∧ e.record check_cbe905faf8ac_8.action = .yes ∧
      e.follows check_cbe905faf8ac_8.basis check_cbe905faf8ac_8.action = .yes :=
  recorded_iff check_cbe905faf8ac_8 e
example : tests check_cbe905faf8ac_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
