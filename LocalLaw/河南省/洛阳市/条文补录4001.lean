import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十条（节选）　任何单位和个人都有权对破坏二里头遗址的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_025ef944d995_10 : Rule := ⟨.unit, "任何单位和个人都", "对破坏二里头遗址的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_025ef944d995_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_025ef944d995_10 e h a = .listed ↔ covered check_025ef944d995_10 e h a :=
  covered_iff check_025ef944d995_10 e h a
example : tests check_025ef944d995_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第六条（节选）　任何单位和个人都有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_9ed1898c7425_6 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_9ed1898c7425_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_9ed1898c7425_6 e h a = .listed ↔ covered check_9ed1898c7425_6 e h a :=
  covered_iff check_9ed1898c7425_6 e h a
example : tests check_9ed1898c7425_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第八条（节选）　任何单位和个人都有权对违反本条例的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_2c8faa8e105d_8 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_2c8faa8e105d_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_2c8faa8e105d_8 e h a = .listed ↔ covered check_2c8faa8e105d_8 e h a :=
  covered_iff check_2c8faa8e105d_8 e h a
example : tests check_2c8faa8e105d_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第六条（节选）　任何单位和个人都有节约用水的义务，并有权对浪费水资源的行为进行监督、制止、举报。
单位及个人监督权核对
-/
def check_e0e9044255aa_6 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，并", "对浪费水资源的行为进行监督、制止、举报",
    .oversee, [.stop, .report], none⟩
theorem rule_e0e9044255aa_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_e0e9044255aa_6 e h a = .listed ↔ covered check_e0e9044255aa_6 e h a :=
  covered_iff check_e0e9044255aa_6 e h a
example : tests check_e0e9044255aa_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第九条（节选）　任何单位和个人对破坏邙山陵墓群及其历史风貌和自然环境的行为都有权依法制止、举报。
单位及个人监督权核对
-/
def check_662c775b5d3c_9 : Rule := ⟨.unit, "任何单位和个人对破坏邙山陵墓群及其历史风貌和自然环境的行为都", "依法制止、举报",
    .stop, [.report], none⟩
theorem rule_662c775b5d3c_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_662c775b5d3c_9 e h a = .listed ↔ covered check_662c775b5d3c_9 e h a :=
  covered_iff check_662c775b5d3c_9 e h a
example : tests check_662c775b5d3c_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
