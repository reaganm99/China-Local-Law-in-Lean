import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十四条（节选）　具有保护价值但尚未认定为历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市、县（市）人民政府住房和城乡建设主管部门发现或者接到报告后，应当立即会同同级文物主管部门和城乡规划主管部门到现场进行查勘，
履行时间限定核对
-/
def check_08d775fd3901_14 : Rule :=
  ⟨"具有保护价值但尚未认定为历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市、县（市）人民政府住房和城乡建设主管部门发现或者接到报告后，应当", "会同同级文物主管部门和城乡规划主管部门到现场进行查勘", .immediate, none⟩
theorem rule_08d775fd3901_14 (e : Evidence) :
    review check_08d775fd3901_14 e = .met ↔ fulfilled check_08d775fd3901_14 e :=
  met_iff check_08d775fd3901_14 e
example : tests check_08d775fd3901_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当定期就《四川省物业管理条例》和本条例的实施情况向同级人民代表大会常务委员会报告。
履行时间限定核对
-/
def check_f64256987074_44 : Rule :=
  ⟨"市、县（市、区）人民政府应当", "就《四川省物业管理条例》和本条例的实施情况向同级人民代表大会常务委员会报告", .periodic, none⟩
theorem rule_f64256987074_44 (e : Evidence) :
    review check_f64256987074_44 e = .met ↔ fulfilled check_f64256987074_44 e :=
  met_iff check_f64256987074_44 e
example : tests check_f64256987074_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
