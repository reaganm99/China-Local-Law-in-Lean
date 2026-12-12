import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六十四条（节选）　常务委员会通过的地方性法规解释，应当报省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_e95efa563557_64 : Rule :=
  ⟨"常务委员会通过的地方性法规解释，应当报省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_e95efa563557_64 (e : Evidence) :
    review check_e95efa563557_64 e = .matched ↔ confirmed check_e95efa563557_64 e :=
  matched_iff check_e95efa563557_64 e
example : tests check_e95efa563557_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十五条（节选）　城市二次供水设施未移交城市供水单位管理的，由原城市二次供水运行管理单位负责运行维护管理。
明示承办与办理环节
-/
def check_8bd34c755d81_15 : Rule :=
  ⟨"城市二次供水设施未移交城市供水单位管理的，", false, .unit, "原城市二次供水运行管理单位", .operation, "负责运行维护管理"⟩
theorem rule_8bd34c755d81_15 (e : Evidence) :
    review check_8bd34c755d81_15 e = .matched ↔ confirmed check_8bd34c755d81_15 e :=
  matched_iff check_8bd34c755d81_15 e
example : tests check_8bd34c755d81_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
