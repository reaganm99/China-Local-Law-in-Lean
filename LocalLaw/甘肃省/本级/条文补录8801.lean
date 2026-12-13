import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十三条（节选）　常务委员会的执法检查报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对其研究处理情况或者执行决议情况的报告以及跟踪检查的报告，应当向本级人民代表大会代表通报并向社会公开发布。
明示并列义务同案核对
-/
def check_e774851a4655_53 : Rule :=
  ⟨"常务委员会的执法检查报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对其研究处理情况或者执行决议情况的报告以及跟踪检查的报告，应当", "向本级人民代表大会代表通报", "向社会公开发布"⟩
theorem rule_e774851a4655_53 (e : Evidence) :
    review check_e774851a4655_53 e = .both ↔ e.scope = .yes ∧ e.record check_e774851a4655_53.first = .yes ∧
    e.record check_e774851a4655_53.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e774851a4655_53 e
example : tests check_e774851a4655_53 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
