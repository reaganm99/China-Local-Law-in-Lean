import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，按照其规定执行；
另有规定援引核对
-/
def check_ab4a4b09ee0a_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_ab4a4b09ee0a_34 (e : Evidence) :
    review check_ab4a4b09ee0a_34 e = branch check_ab4a4b09ee0a_34 ↔ matched check_ab4a4b09ee0a_34 e :=
  branch_iff check_ab4a4b09ee0a_34 e
example : tests check_ab4a4b09ee0a_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二条（节选）　法律法规对城市景观风貌保护另有规定的，适用其规定。
另有规定援引核对
-/
def check_6b1adc7dcc75_2 : Rule :=
  ⟨"", "法律法规对城市景观风貌保护另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_6b1adc7dcc75_2 (e : Evidence) :
    review check_6b1adc7dcc75_2 e = branch check_6b1adc7dcc75_2 ↔ matched check_6b1adc7dcc75_2 e :=
  branch_iff check_6b1adc7dcc75_2 e
example : tests check_6b1adc7dcc75_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第四十二条（节选）　违反本条例规定，法律法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_381d90849260_42 : Rule :=
  ⟨"违反本条例规定，", "法律法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_381d90849260_42 (e : Evidence) :
    review check_381d90849260_42 e = branch check_381d90849260_42 ↔ matched check_381d90849260_42 e :=
  branch_iff check_381d90849260_42 e
example : tests check_381d90849260_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
