import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规另有处理规定的，从其规定。
另有规定援引核对
-/
def check_517714ca337b_30 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规另有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_517714ca337b_30 (e : Evidence) :
    review check_517714ca337b_30 e = branch check_517714ca337b_30 ↔ matched check_517714ca337b_30 e :=
  branch_iff check_517714ca337b_30 e
example : tests check_517714ca337b_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十条（节选）　禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_594d0714b7a3_20 : Rule :=
  ⟨"禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_594d0714b7a3_20 (e : Evidence) :
    review check_594d0714b7a3_20 e = branch check_594d0714b7a3_20 ↔ matched check_594d0714b7a3_20 e :=
  branch_iff check_594d0714b7a3_20 e
example : tests check_594d0714b7a3_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第六条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_cb2c1575f409_6 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cb2c1575f409_6 (e : Evidence) :
    review check_cb2c1575f409_6 e = branch check_cb2c1575f409_6 ↔ matched check_cb2c1575f409_6 e :=
  branch_iff check_cb2c1575f409_6 e
example : tests check_cb2c1575f409_6 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
