import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文节选
第七条（节选）　住宅小区电动自行车集中充电设施运营主体，应当检查确认投入运营的集中充电设施以及场所设置符合国家、省、市有关标准和规范，
同一记录办理事项核对
-/
def check_2ab5bfabcb36_7 : Rule :=
  ⟨"住宅小区电动自行车集中充电设施运营主体，应当", false, .actInspect, "确认投入运营的集中充电设施以及场所设置符合国家、省、市有关标准和规范"⟩
theorem rule_2ab5bfabcb36_7 (e : Evidence) :
    review check_2ab5bfabcb36_7 e = .matched ↔ backed check_2ab5bfabcb36_7 e :=
  matched_iff check_2ab5bfabcb36_7 e
example : tests check_2ab5bfabcb36_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十一条（节选）　古淮河的跨河桥梁和道路等交通设施，应当设置独立的污染物收集、排放和处理系统及隔离设施。
同一记录办理事项核对
-/
def check_886a0c835495_31 : Rule :=
  ⟨"古淮河的跨河桥梁和道路等交通设施，应当", false, .actSetUp, "独立的污染物收集、排放和处理系统及隔离设施"⟩
theorem rule_886a0c835495_31 (e : Evidence) :
    review check_886a0c835495_31 e = .matched ↔ backed check_886a0c835495_31 e :=
  matched_iff check_886a0c835495_31 e
example : tests check_886a0c835495_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二十四条（节选）　纪念设施的所有人或者管理人应当建立保护管理制度，
同一记录办理事项核对
-/
def check_82a6b1e7246f_24 : Rule :=
  ⟨"纪念设施的所有人或者管理人应当", false, .actBuild, "保护管理制度"⟩
theorem rule_82a6b1e7246f_24 (e : Evidence) :
    review check_82a6b1e7246f_24 e = .matched ↔ backed check_82a6b1e7246f_24 e :=
  matched_iff check_82a6b1e7246f_24 e
example : tests check_82a6b1e7246f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十六条（节选）　大运河文化遗产破损或者存在安全隐患的，应当遵守不改变原状的原则，
同一记录办理事项核对
-/
def check_6d9eb4f7537e_16 : Rule :=
  ⟨"大运河文化遗产破损或者存在安全隐患的，应当", false, .actObserve, "不改变原状的原则"⟩
theorem rule_6d9eb4f7537e_16 (e : Evidence) :
    review check_6d9eb4f7537e_16 e = .matched ↔ backed check_6d9eb4f7537e_16 e :=
  matched_iff check_6d9eb4f7537e_16 e
example : tests check_6d9eb4f7537e_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
