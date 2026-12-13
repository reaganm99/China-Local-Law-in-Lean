import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第四十一条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_c638dae2c9b7_41 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c638dae2c9b7_41 (e : Evidence) :
    review check_c638dae2c9b7_41 e = branch check_c638dae2c9b7_41 ↔ matched check_c638dae2c9b7_41 e :=
  branch_iff check_c638dae2c9b7_41 e
example : tests check_c638dae2c9b7_41 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第二十八条（节选）　违反本条例的行为，法律、法规另有法律责任规定的，从其规定。
另有规定援引核对
-/
def check_15da487a9699_28 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规另有法律责任规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_15da487a9699_28 (e : Evidence) :
    review check_15da487a9699_28 e = branch check_15da487a9699_28 ↔ matched check_15da487a9699_28 e :=
  branch_iff check_15da487a9699_28 e
example : tests check_15da487a9699_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_d8893af754f2_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d8893af754f2_2 (e : Evidence) :
    review check_d8893af754f2_2 e = branch check_d8893af754f2_2 ↔ matched check_d8893af754f2_2 e :=
  branch_iff check_d8893af754f2_2 e
example : tests check_d8893af754f2_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第三十四条（节选）　违反本条例的行为，法律、法规另有法律责任规定的，从其规定。
另有规定援引核对
-/
def check_088736a29cc9_34 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规另有法律责任规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_088736a29cc9_34 (e : Evidence) :
    review check_088736a29cc9_34 e = branch check_088736a29cc9_34 ↔ matched check_088736a29cc9_34 e :=
  branch_iff check_088736a29cc9_34 e
example : tests check_088736a29cc9_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
