import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十条（节选）　对正在使用的杆、管、箱、井、线等设施，所有权人或者管理人应当定期巡查维护，
履行时间限定核对
-/
def check_9c84fe52b9f0_20 : Rule :=
  ⟨"对正在使用的杆、管、箱、井、线等设施，所有权人或者管理人应当", "巡查维护", .periodic, none⟩
theorem rule_9c84fe52b9f0_20 (e : Evidence) :
    review check_9c84fe52b9f0_20 e = .met ↔ fulfilled check_9c84fe52b9f0_20 e :=
  met_iff check_9c84fe52b9f0_20 e
example : tests check_9c84fe52b9f0_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第三十二条（节选）　监察委员会、人民法院、人民检察院依法行使职权时，对存在社会风险隐患的单位，提出监察建议、司法建议、检察建议，有关单位应当及时进行整改和反馈。
履行时间限定核对
-/
def check_04113739a785_32 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院依法行使职权时，对存在社会风险隐患的单位，提出监察建议、司法建议、检察建议，有关单位应当", "进行整改和反馈", .timely, none⟩
theorem rule_04113739a785_32 (e : Evidence) :
    review check_04113739a785_32 e = .met ↔ fulfilled check_04113739a785_32 e :=
  met_iff check_04113739a785_32 e
example : tests check_04113739a785_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
