import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十一条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_463c8cd5aa99_11 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_463c8cd5aa99_11 (e : Evidence) :
    review check_463c8cd5aa99_11 e = branch check_463c8cd5aa99_11 ↔ matched check_463c8cd5aa99_11 e :=
  branch_iff check_463c8cd5aa99_11 e
example : tests check_463c8cd5aa99_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第九条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费。
另有规定例外核对
-/
def check_e2b28ad575cd_9 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费", .law, [.regulation], false⟩
theorem rule_e2b28ad575cd_9 (e : Evidence) :
    review check_e2b28ad575cd_9 e = branch check_e2b28ad575cd_9 ↔ matched check_e2b28ad575cd_9 e :=
  branch_iff check_e2b28ad575cd_9 e
example : tests check_e2b28ad575cd_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十五条（节选）　除法律、法规另有规定外，不得强制或者变相强制市场主体接受中介服务。
另有规定例外核对
-/
def check_e2b28ad575cd_25 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得强制或者变相强制市场主体接受中介服务", .law, [.regulation], false⟩
theorem rule_e2b28ad575cd_25 (e : Evidence) :
    review check_e2b28ad575cd_25 e = branch check_e2b28ad575cd_25 ↔ matched check_e2b28ad575cd_25 e :=
  branch_iff check_e2b28ad575cd_25 e
example : tests check_e2b28ad575cd_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十六条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_e2b28ad575cd_26 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_e2b28ad575cd_26 (e : Evidence) :
    review check_e2b28ad575cd_26 e = branch check_e2b28ad575cd_26 ↔ matched check_e2b28ad575cd_26 e :=
  branch_iff check_e2b28ad575cd_26 e
example : tests check_e2b28ad575cd_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十六条（节选）　对已聘请建筑师、工程师等专业技术人员进行内部技术检查和内部质量管理的低风险建设项目，可以不再开展工程监理，但是法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e2b28ad575cd_36 : Rule :=
  ⟨"对已聘请建筑师、工程师等专业技术人员进行内部技术检查和内部质量管理的低风险建设项目，可以不再开展工程监理，但是", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e2b28ad575cd_36 (e : Evidence) :
    review check_e2b28ad575cd_36 e = branch check_e2b28ad575cd_36 ↔ matched check_e2b28ad575cd_36 e :=
  branch_iff check_e2b28ad575cd_36 e
example : tests check_e2b28ad575cd_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
