import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
另有规定援引核对
-/
def check_f98936faa82b_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_f98936faa82b_40 (e : Evidence) :
    review check_f98936faa82b_40 e = branch check_f98936faa82b_40 ↔ matched check_f98936faa82b_40 e :=
  branch_iff check_f98936faa82b_40 e
example : tests check_f98936faa82b_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_501c16c9925d_37 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_501c16c9925d_37 (e : Evidence) :
    review check_501c16c9925d_37 e = branch check_501c16c9925d_37 ↔ matched check_501c16c9925d_37 e :=
  branch_iff check_501c16c9925d_37 e
example : tests check_501c16c9925d_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
