import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第九条（节选）　除法律法规另有规定外，市场主体设立登记不受限制，跨区域经营、迁移不受限制。
另有规定例外核对
-/
def check_d8e580e6f49d_9 : Rule :=
  ⟨"除", "法律法规另有规定", "外，市场主体设立登记不受限制，跨区域经营、迁移不受限制", .law, [.regulation], false⟩
theorem rule_d8e580e6f49d_9 (e : Evidence) :
    review check_d8e580e6f49d_9 e = branch check_d8e580e6f49d_9 ↔ matched check_d8e580e6f49d_9 e :=
  branch_iff check_d8e580e6f49d_9 e
example : tests check_d8e580e6f49d_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二条（节选）　法律、法规对剑门蜀道保护中涉及的英雄烈士保护、文物保护、历史文化街区、历史建筑、传统村落以及档案管理等有规定的，从其规定。
另有规定援引核对
-/
def check_d683bfa29475_2 : Rule :=
  ⟨"", "法律、法规对剑门蜀道保护中涉及的英雄烈士保护、文物保护、历史文化街区、历史建筑、传统村落以及档案管理等有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_d683bfa29475_2 (e : Evidence) :
    review check_d683bfa29475_2 e = branch check_d683bfa29475_2 ↔ matched check_d683bfa29475_2 e :=
  branch_iff check_d683bfa29475_2 e
example : tests check_d683bfa29475_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十六条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_861956b7227f_16 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_861956b7227f_16 (e : Evidence) :
    review check_861956b7227f_16 e = branch check_861956b7227f_16 ↔ matched check_861956b7227f_16 e :=
  branch_iff check_861956b7227f_16 e
example : tests check_861956b7227f_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第九条（节选）　皇泽寺和千佛崖摩崖造像保护范围内的国有不可移动文物不得转让、抵押，国家另有规定的，依照其规定。
另有规定援引核对
-/
def check_c754e6bd564d_9 : Rule :=
  ⟨"皇泽寺和千佛崖摩崖造像保护范围内的国有不可移动文物不得转让、抵押，", "国家另有规定", "的，依照其规定", .state, [], true⟩
theorem rule_c754e6bd564d_9 (e : Evidence) :
    review check_c754e6bd564d_9 e = branch check_c754e6bd564d_9 ↔ matched check_c754e6bd564d_9 e :=
  branch_iff check_c754e6bd564d_9 e
example : tests check_c754e6bd564d_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
