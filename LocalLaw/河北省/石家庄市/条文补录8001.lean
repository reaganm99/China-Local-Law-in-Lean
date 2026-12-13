import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十九条（节选）　供热单位应当自接到测温要求之时起十二小时内完成，双方另有约定的除外。
另有约定例外核对
-/
def check_9320edbd03ef_29 : Rule :=
  ⟨"供热单位应当自接到测温要求之时起十二小时内完成，", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_9320edbd03ef_29 (e : Evidence) :
    review check_9320edbd03ef_29 e = branch check_9320edbd03ef_29 ↔ matched check_9320edbd03ef_29 e :=
  branch_iff check_9320edbd03ef_29 e
example : tests check_9320edbd03ef_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十六条（节选）　但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_43637c5b48e4_36 : Rule :=
  ⟨"但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_43637c5b48e4_36 (e : Evidence) :
    review check_43637c5b48e4_36 e = branch check_43637c5b48e4_36 ↔ matched check_43637c5b48e4_36 e :=
  branch_iff check_43637c5b48e4_36 e
example : tests check_43637c5b48e4_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十九条（节选）　违反本条例规定的其他行为,法律、法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_b79d3df4ead1_39 : Rule :=
  ⟨"违反本条例规定的其他行为,", "法律、法规已有法律责任规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_b79d3df4ead1_39 (e : Evidence) :
    review check_b79d3df4ead1_39 e = branch check_b79d3df4ead1_39 ↔ matched check_b79d3df4ead1_39 e :=
  branch_iff check_b79d3df4ead1_39 e
example : tests check_b79d3df4ead1_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_05399d7e0318_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_05399d7e0318_2 (e : Evidence) :
    review check_05399d7e0318_2 e = branch check_05399d7e0318_2 ↔ matched check_05399d7e0318_2 e :=
  branch_iff check_05399d7e0318_2 e
example : tests check_05399d7e0318_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
