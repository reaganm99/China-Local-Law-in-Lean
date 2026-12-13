import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_81c89f070323_43 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_81c89f070323_43 (e : Evidence) :
    review check_81c89f070323_43 e = branch check_81c89f070323_43 ↔ matched check_81c89f070323_43 e :=
  branch_iff check_81c89f070323_43 e
example : tests check_81c89f070323_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第三条（节选）　国家对特定群体或者限定情形使用的特种电动车辆有规定的适用其规定。
另有规定援引核对
-/
def check_9a52990f049d_3 : Rule :=
  ⟨"", "国家对特定群体或者限定情形使用的特种电动车辆有规定", "的适用其规定", .state, [], true⟩
theorem rule_9a52990f049d_3 (e : Evidence) :
    review check_9a52990f049d_3 e = branch check_9a52990f049d_3 ↔ matched check_9a52990f049d_3 e :=
  branch_iff check_9a52990f049d_3 e
example : tests check_9a52990f049d_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
