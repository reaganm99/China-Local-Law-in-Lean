import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十五条（节选）　市地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出市地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_c2820e8b8453_45 : Rule :=
  ⟨"市地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出市地方性法规解释草案表决稿"⟩
theorem rule_c2820e8b8453_45 (e : Evidence) :
    review check_c2820e8b8453_45 e = .recorded ↔ e.scope check_c2820e8b8453_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2820e8b8453_45 e = .yes ∧ e.record check_c2820e8b8453_45.action = .yes ∧
      e.follows check_c2820e8b8453_45.basis check_c2820e8b8453_45.action = .yes :=
  recorded_iff check_c2820e8b8453_45 e
example : tests check_c2820e8b8453_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第五条（节选）　开发区管理委员会依据法律法规授权或者相关行政管理部门委托负责辖区内建筑工地扬尘污染防治管理工作。
授权范围和办理记录
-/
def check_f964e7431002_5 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依据法律法规授权或者相关行政管理部门委托", "负责辖区内建筑工地扬尘污染防治管理工作"⟩
theorem rule_f964e7431002_5 (e : Evidence) :
    review check_f964e7431002_5 e = .recorded ↔ e.scope check_f964e7431002_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f964e7431002_5 e = .yes ∧ e.record check_f964e7431002_5.action = .yes ∧
      e.follows check_f964e7431002_5.basis check_f964e7431002_5.action = .yes :=
  recorded_iff check_f964e7431002_5 e
example : tests check_f964e7431002_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第二十条（节选）　各开发区管理委员会依据法律法规授权或者相关行政管理部门委托负责辖区内饮用水水源地保护工作。
授权范围和办理记录
-/
def check_a51a1a7c7a97_20 : Rule :=
  ⟨"各开发区管理委员会", .authorization, "依据法律法规授权或者相关行政管理部门委托", "负责辖区内饮用水水源地保护工作"⟩
theorem rule_a51a1a7c7a97_20 (e : Evidence) :
    review check_a51a1a7c7a97_20 e = .recorded ↔ e.scope check_a51a1a7c7a97_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a51a1a7c7a97_20 e = .yes ∧ e.record check_a51a1a7c7a97_20.action = .yes ∧
      e.follows check_a51a1a7c7a97_20.basis check_a51a1a7c7a97_20.action = .yes :=
  recorded_iff check_a51a1a7c7a97_20 e
example : tests check_a51a1a7c7a97_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
