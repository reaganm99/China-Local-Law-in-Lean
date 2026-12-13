import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_55eb2ab81a46_13 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_55eb2ab81a46_13 (e : Evidence) :
    review check_55eb2ab81a46_13 e = branch check_55eb2ab81a46_13 ↔ matched check_55eb2ab81a46_13 e :=
  branch_iff check_55eb2ab81a46_13 e
example : tests check_55eb2ab81a46_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_380079c54302_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_380079c54302_34 (e : Evidence) :
    review check_380079c54302_34 e = branch check_380079c54302_34 ↔ matched check_380079c54302_34 e :=
  branch_iff check_380079c54302_34 e
example : tests check_380079c54302_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_1657d9fc1d42_29 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_1657d9fc1d42_29 (e : Evidence) :
    review check_1657d9fc1d42_29 e = branch check_1657d9fc1d42_29 ↔ matched check_1657d9fc1d42_29 e :=
  branch_iff check_1657d9fc1d42_29 e
example : tests check_1657d9fc1d42_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_18a097ee3813_41 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_18a097ee3813_41 (e : Evidence) :
    review check_18a097ee3813_41 e = branch check_18a097ee3813_41 ↔ matched check_18a097ee3813_41 e :=
  branch_iff check_18a097ee3813_41 e
example : tests check_18a097ee3813_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
