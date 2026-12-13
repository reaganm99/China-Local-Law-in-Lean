import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第十七条（节选）　对违反本条例规定的行为，法律、法规已有规定的从其规定。
另有规定援引核对
-/
def check_8b0888674abe_17 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、法规已有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_8b0888674abe_17 (e : Evidence) :
    review check_8b0888674abe_17 e = branch check_8b0888674abe_17 ↔ matched check_8b0888674abe_17 e :=
  branch_iff check_8b0888674abe_17 e
example : tests check_8b0888674abe_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十四条（节选）　违反本条例规定的其他行为，法律法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_c876273e193c_14 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c876273e193c_14 (e : Evidence) :
    review check_c876273e193c_14 e = branch check_c876273e193c_14 ↔ matched check_c876273e193c_14 e :=
  branch_iff check_c876273e193c_14 e
example : tests check_c876273e193c_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
