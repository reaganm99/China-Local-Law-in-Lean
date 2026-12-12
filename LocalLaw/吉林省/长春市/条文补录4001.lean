import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第九条（节选）　任何单位和个人都有义务维护农村环境治理成果，并有权对损害、破坏农村环境治理的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_b66879de6dcf_9 : Rule := ⟨.unit, "任何单位和个人都有义务维护农村环境治理成果，并", "对损害、破坏农村环境治理的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_b66879de6dcf_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b66879de6dcf_9 e h a = .listed ↔ covered check_b66879de6dcf_9 e h a :=
  covered_iff check_b66879de6dcf_9 e h a
example : tests check_b66879de6dcf_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第五条（节选）　任何单位和个人对浪费用水的行为都有权监督和举报。
单位及个人监督权核对
-/
def check_fcab172d4a99_5 : Rule := ⟨.unit, "任何单位和个人对浪费用水的行为都", "监督和举报",
    .oversee, [.report], none⟩
theorem rule_fcab172d4a99_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_fcab172d4a99_5 e h a = .listed ↔ covered check_fcab172d4a99_5 e h a :=
  covered_iff check_fcab172d4a99_5 e h a
example : tests check_fcab172d4a99_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第八条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对盗窃、侵占、损坏或者影响市政设施正常使用的行为有权举报。
单位及个人监督权核对
-/
def check_232aed0c9b24_8 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对盗窃、侵占、损坏或者影响市政设施正常使用的行为", "举报",
    .report, [], none⟩
theorem rule_232aed0c9b24_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_232aed0c9b24_8 e h a = .listed ↔ covered check_232aed0c9b24_8 e h a :=
  covered_iff check_232aed0c9b24_8 e h a
example : tests check_232aed0c9b24_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十条（节选）　任何单位和个人都有权举报统计工作中弄虚作假等违法行为。
单位及个人监督权核对
-/
def check_b878de13e74a_10 : Rule := ⟨.unit, "任何单位和个人都", "举报统计工作中弄虚作假等违法行为",
    .report, [], none⟩
theorem rule_b878de13e74a_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_b878de13e74a_10 e h a = .listed ↔ covered check_b878de13e74a_10 e h a :=
  covered_iff check_b878de13e74a_10 e h a
example : tests check_b878de13e74a_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第七条（节选）　任何单位和个人都有节约用水的义务，有权对违反本条例的行为进行举报。
单位及个人监督权核对
-/
def check_3cc866b87cd9_7 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，", "对违反本条例的行为进行举报",
    .report, [], none⟩
theorem rule_3cc866b87cd9_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3cc866b87cd9_7 e h a = .listed ↔ covered check_3cc866b87cd9_7 e h a :=
  covered_iff check_3cc866b87cd9_7 e h a
example : tests check_3cc866b87cd9_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
