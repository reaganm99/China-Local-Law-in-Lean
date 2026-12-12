import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十六条（节选）　市政园林、环卫等部门的作业用水，应当优先采用河水、湖水、雨水及再生水等。
履行方式限定核对
-/
def check_0d59ff57251f_46 : Rule :=
  ⟨"市政园林、环卫等部门的作业用水，应当", "采用河水、湖水、雨水及再生水等", .priority, none⟩
theorem rule_0d59ff57251f_46 (e : Evidence) :
    review check_0d59ff57251f_46 e = .met ↔ fulfilled check_0d59ff57251f_46 e :=
  met_iff check_0d59ff57251f_46 e
example : tests check_0d59ff57251f_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十四条（节选）　河湖治理工作应当优先保持河湖自然形态和满足水生态保护需求，
履行方式限定核对
-/
def check_71edcb100373_24 : Rule :=
  ⟨"河湖治理工作应当", "保持河湖自然形态和满足水生态保护需求", .priority, none⟩
theorem rule_71edcb100373_24 (e : Evidence) :
    review check_71edcb100373_24 e = .met ↔ fulfilled check_71edcb100373_24 e :=
  met_iff check_71edcb100373_24 e
example : tests check_71edcb100373_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十八条（节选）　从业人员应当主动向游客进行保护西湖的宣传，
履行方式限定核对
-/
def check_e397102dc86f_18 : Rule :=
  ⟨"从业人员应当", "向游客进行保护西湖的宣传", .proactive, none⟩
theorem rule_e397102dc86f_18 (e : Evidence) :
    review check_e397102dc86f_18 e = .met ↔ fulfilled check_e397102dc86f_18 e :=
  met_iff check_e397102dc86f_18 e
example : tests check_e397102dc86f_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
