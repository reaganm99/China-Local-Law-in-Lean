import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十六条（节选）　因道路维修、窨井清理、公用设施维护和栽培、修剪树木花草等作业遗留的渣土、淤泥、枝叶等杂物、废弃物，管理单位、个人或者作业者应当及时清除，
履行时间限定核对
-/
def check_85481e54e05b_36 : Rule :=
  ⟨"因道路维修、窨井清理、公用设施维护和栽培、修剪树木花草等作业遗留的渣土、淤泥、枝叶等杂物、废弃物，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_85481e54e05b_36 (e : Evidence) :
    review check_85481e54e05b_36 e = .met ↔ fulfilled check_85481e54e05b_36 e :=
  met_iff check_85481e54e05b_36 e
example : tests check_85481e54e05b_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第十三条（节选）　工业遗产的普查应当定期开展。
履行时间限定核对
-/
def check_0f896e9abd33_13 : Rule :=
  ⟨"工业遗产的普查应当", "开展", .periodic, none⟩
theorem rule_0f896e9abd33_13 (e : Evidence) :
    review check_0f896e9abd33_13 e = .met ↔ fulfilled check_0f896e9abd33_13 e :=
  met_iff check_0f896e9abd33_13 e
example : tests check_0f896e9abd33_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
