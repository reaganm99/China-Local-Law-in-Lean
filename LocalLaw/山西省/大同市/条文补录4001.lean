import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第九条（节选）　任何单位和个人都有保护大同土林资源和环境的义务，并有权对损害大同土林地质遗迹和自然环境的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_441f4910760c_9 : Rule := ⟨.unit, "任何单位和个人都有保护大同土林资源和环境的义务，并", "对损害大同土林地质遗迹和自然环境的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_441f4910760c_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_441f4910760c_9 e h a = .listed ↔ covered check_441f4910760c_9 e h a :=
  covered_iff check_441f4910760c_9 e h a
example : tests check_441f4910760c_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第六条（节选）　任何单位和个人都有义务积攒、交售再生资源，有权举报破坏或者滥用再生资源的违法行为。
单位及个人监督权核对
-/
def check_b32ac3500a45_6 : Rule := ⟨.unit, "任何单位和个人都有义务积攒、交售再生资源，", "举报破坏或者滥用再生资源的违法行为",
    .report, [], none⟩
theorem rule_b32ac3500a45_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_b32ac3500a45_6 e h a = .listed ↔ covered check_b32ac3500a45_6 e h a :=
  covered_iff check_b32ac3500a45_6 e h a
example : tests check_b32ac3500a45_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第六条（节选）　任何组织和个人都有义务保护气象设施和探测环境，并有权对破坏气象设施和探测环境的行为进行举报。
组织及个人监督权核对
-/
def check_1559e72d6e75_6 : Rule := ⟨.organization, "任何组织和个人都有义务保护气象设施和探测环境，并", "对破坏气象设施和探测环境的行为进行举报",
    .report, [], none⟩
theorem rule_1559e72d6e75_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_1559e72d6e75_6 e h a = .listed ↔ covered check_1559e72d6e75_6 e h a :=
  covered_iff check_1559e72d6e75_6 e h a
example : tests check_1559e72d6e75_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第五条（节选）　任何单位和个人都有保护饮用水水源的义务，并有权对污染和损害饮用水水源的行为进行制止、检举和控告。
单位及个人监督权核对
-/
def check_c27d2bfe9133_5 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源的义务，并", "对污染和损害饮用水水源的行为进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_c27d2bfe9133_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_c27d2bfe9133_5 e h a = .listed ↔ covered check_c27d2bfe9133_5 e h a :=
  covered_iff check_c27d2bfe9133_5 e h a
example : tests check_c27d2bfe9133_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
