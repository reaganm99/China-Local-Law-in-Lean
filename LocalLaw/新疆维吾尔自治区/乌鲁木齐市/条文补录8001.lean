import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_9526c430861e_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_9526c430861e_42 (e : Evidence) :
    review check_9526c430861e_42 e = branch check_9526c430861e_42 ↔ matched check_9526c430861e_42 e :=
  branch_iff check_9526c430861e_42 e
example : tests check_9526c430861e_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二条（节选）　法律法规对森林、湿地、风景名胜区、林地等另有规定的，适用其规定。
另有规定援引核对
-/
def check_ac4ce39fa7fc_2 : Rule :=
  ⟨"", "法律法规对森林、湿地、风景名胜区、林地等另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ac4ce39fa7fc_2 (e : Evidence) :
    review check_ac4ce39fa7fc_2 e = branch check_ac4ce39fa7fc_2 ↔ matched check_ac4ce39fa7fc_2 e :=
  branch_iff check_ac4ce39fa7fc_2 e
example : tests check_ac4ce39fa7fc_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十一条（节选）　当事人另有约定的除外。
另有约定例外核对
-/
def check_fcff33f0bec0_21 : Rule :=
  ⟨"", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_fcff33f0bec0_21 (e : Evidence) :
    review check_fcff33f0bec0_21 e = branch check_fcff33f0bec0_21 ↔ matched check_fcff33f0bec0_21 e :=
  branch_iff check_fcff33f0bec0_21 e
example : tests check_fcff33f0bec0_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
