import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第三十三条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_0bb8b763f17f_33 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，", "其他法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0bb8b763f17f_33 (e : Evidence) :
    review check_0bb8b763f17f_33 e = branch check_0bb8b763f17f_33 ↔ matched check_0bb8b763f17f_33 e :=
  branch_iff check_0bb8b763f17f_33 e
example : tests check_0bb8b763f17f_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第二十二条（节选）　违反本条例规定的行为,法律、法规已有处罚规定的,从其规定。
另有规定援引核对
-/
def check_32a775fc5d39_22 : Rule :=
  ⟨"违反本条例规定的行为,", "法律、法规已有处罚规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_32a775fc5d39_22 (e : Evidence) :
    review check_32a775fc5d39_22 e = branch check_32a775fc5d39_22 ↔ matched check_32a775fc5d39_22 e :=
  branch_iff check_32a775fc5d39_22 e
example : tests check_32a775fc5d39_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第三十二条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_a12d7e6b2700_32 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，", "其他法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a12d7e6b2700_32 (e : Evidence) :
    review check_a12d7e6b2700_32 e = branch check_a12d7e6b2700_32 ↔ matched check_a12d7e6b2700_32 e :=
  branch_iff check_a12d7e6b2700_32 e
example : tests check_a12d7e6b2700_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
