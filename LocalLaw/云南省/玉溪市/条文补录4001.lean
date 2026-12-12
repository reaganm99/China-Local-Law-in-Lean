import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十三条（节选）　任何单位和个人都有维护农村人居环境治理成果的义务，有权对妨害农村人居环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_2d4b794c1475_43 : Rule := ⟨.unit, "任何单位和个人都有维护农村人居环境治理成果的义务，", "对妨害农村人居环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_2d4b794c1475_43 (e : Evidence) (h : Holder) (a : Act) :
    review check_2d4b794c1475_43 e h a = .listed ↔ covered check_2d4b794c1475_43 e h a :=
  covered_iff check_2d4b794c1475_43 e h a
example : tests check_2d4b794c1475_43 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第八条（节选）　任何单位和个人对损坏绿化及其设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_841d63c6c2e1_8 : Rule := ⟨.unit, "任何单位和个人对损坏绿化及其设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_841d63c6c2e1_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_841d63c6c2e1_8 e h a = .listed ↔ covered check_841d63c6c2e1_8 e h a :=
  covered_iff check_841d63c6c2e1_8 e h a
example : tests check_841d63c6c2e1_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源地的义务，有权对污染饮用水水源地、破坏饮用水水源地保护设施的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_db6e3f0fe175_8 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源地的义务，", "对污染饮用水水源地、破坏饮用水水源地保护设施的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_db6e3f0fe175_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_db6e3f0fe175_8 e h a = .listed ↔ covered check_db6e3f0fe175_8 e h a :=
  covered_iff check_db6e3f0fe175_8 e h a
example : tests check_db6e3f0fe175_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第九条（节选）　任何单位和个人都有保护革命遗址的义务，有权劝阻、检举损坏革命遗址的行为。
单位及个人监督权核对
-/
def check_5db6512e4cd0_9 : Rule := ⟨.unit, "任何单位和个人都有保护革命遗址的义务，", "劝阻、检举损坏革命遗址的行为",
    .dissuade, [.denounce], none⟩
theorem rule_5db6512e4cd0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_5db6512e4cd0_9 e h a = .listed ↔ covered check_5db6512e4cd0_9 e h a :=
  covered_iff check_5db6512e4cd0_9 e h a
example : tests check_5db6512e4cd0_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
