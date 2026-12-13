import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第四十条（节选）　违反本条例规定，未按照要求将管线入廊或者未交纳入廊费和日常维护费的，相关部门应当将管线单位失信行为纳入信用记录管理。
条件与规范方向核对
-/
def check_a61a62e2ed06_40 : Rule :=
  ⟨"违反本条例规定，未按照要求将管线入廊或者未交纳入廊费和日常维护费", .condition, "相关部门", .duty, "将管线单位失信行为纳入信用记录管理"⟩
theorem rule_a61a62e2ed06_40 (e : Evidence) :
    (review check_a61a62e2ed06_40 e = .missing ∨ review check_a61a62e2ed06_40 e = .prohibited) ↔
    conflict check_a61a62e2ed06_40 e := conflict_iff check_a61a62e2ed06_40 e
example : tests check_a61a62e2ed06_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第二十六条（节选）　本条例实施前已经占压城镇排水设施的，占压者应当采取安全防护措施，确保排水设施安全运行。
条件与规范方向核对
-/
def check_67da9d6cf326_26 : Rule :=
  ⟨"本条例实施前已经占压城镇排水设施", .condition, "占压者", .duty, "采取安全防护措施，确保排水设施安全运行"⟩
theorem rule_67da9d6cf326_26 (e : Evidence) :
    (review check_67da9d6cf326_26 e = .missing ∨ review check_67da9d6cf326_26 e = .prohibited) ↔
    conflict check_67da9d6cf326_26 e := conflict_iff check_67da9d6cf326_26 e
example : tests check_67da9d6cf326_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第五条（节选）　新建、改建、扩建的居民住宅对水压、水量的要求超过城市公共供水管网水压标准的，建设单位应当配套建设二次供水设施，所需投资纳入工程项目成本。
条件与规范方向核对
-/
def check_add27807f3fc_5 : Rule :=
  ⟨"新建、改建、扩建的居民住宅对水压、水量的要求超过城市公共供水管网水压标准", .condition, "建设单位", .duty, "配套建设二次供水设施，所需投资纳入工程项目成本"⟩
theorem rule_add27807f3fc_5 (e : Evidence) :
    (review check_add27807f3fc_5 e = .missing ∨ review check_add27807f3fc_5 e = .prohibited) ↔
    conflict check_add27807f3fc_5 e := conflict_iff check_add27807f3fc_5 e
example : tests check_add27807f3fc_5 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第十三条（节选）　生产建设项目达到本规定第七条第一款第一项要求的，生产建设单位或者园区管理机构应当对本项目进行水土流失监测。
条件与规范方向核对
-/
def check_760497c8118b_13 : Rule :=
  ⟨"生产建设项目达到本规定第七条第一款第一项要求", .condition, "生产建设单位或者园区管理机构", .duty, "对本项目进行水土流失监测"⟩
theorem rule_760497c8118b_13 (e : Evidence) :
    (review check_760497c8118b_13 e = .missing ∨ review check_760497c8118b_13 e = .prohibited) ↔
    conflict check_760497c8118b_13 e := conflict_iff check_760497c8118b_13 e
example : tests check_760497c8118b_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
