import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第六条（节选）　任何单位和个人都有权对价格违法行为进行检举或者投诉。
单位及个人监督权核对
-/
def check_74eb9f6ab263_6 : Rule := ⟨.unit, "任何单位和个人都", "对价格违法行为进行检举或者投诉",
    .denounce, [.complain], none⟩
theorem rule_74eb9f6ab263_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_74eb9f6ab263_6 e h a = .listed ↔ covered check_74eb9f6ab263_6 e h a :=
  covered_iff check_74eb9f6ab263_6 e h a
example : tests check_74eb9f6ab263_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第七条（节选）　任何单位和个人都有保护地质环境的义务，并有权对破坏地质环境的行为进行检举和控告。
单位及个人监督权核对
-/
def check_cf5fb2bd5728_7 : Rule := ⟨.unit, "任何单位和个人都有保护地质环境的义务，并", "对破坏地质环境的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_cf5fb2bd5728_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_cf5fb2bd5728_7 e h a = .listed ↔ covered check_cf5fb2bd5728_7 e h a :=
  covered_iff check_cf5fb2bd5728_7 e h a
example : tests check_cf5fb2bd5728_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第五条（节选）　任何单位和个人对违反本条例的行为均有权制止、检举。
单位及个人监督权核对
-/
def check_f03923fd2e64_5 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为均", "制止、检举",
    .stop, [.denounce], none⟩
theorem rule_f03923fd2e64_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_f03923fd2e64_5 e h a = .listed ↔ covered check_f03923fd2e64_5 e h a :=
  covered_iff check_f03923fd2e64_5 e h a
example : tests check_f03923fd2e64_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第五条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并有权制止和检举破坏防洪工程设施的行为。
单位及个人监督权核对
-/
def check_74cae7631d21_5 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并", "制止和检举破坏防洪工程设施的行为",
    .stop, [.denounce], none⟩
theorem rule_74cae7631d21_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_74cae7631d21_5 e h a = .listed ↔ covered check_74cae7631d21_5 e h a :=
  covered_iff check_74cae7631d21_5 e h a
example : tests check_74cae7631d21_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二十条（节选）　任何单位和个人都有保护河湖的义务，并有权就发现的河湖保护问题向河长制办公室及有关部门投诉举报。
单位及个人监督权核对
-/
def check_a4039624d036_20 : Rule := ⟨.unit, "任何单位和个人都有保护河湖的义务，并", "就发现的河湖保护问题向河长制办公室及有关部门投诉举报",
    .complain, [.report], some "河长制办公室及有关部门"⟩
theorem rule_a4039624d036_20 (e : Evidence) (h : Holder) (a : Act) :
    review check_a4039624d036_20 e h a = .listed ↔ covered check_a4039624d036_20 e h a :=
  covered_iff check_a4039624d036_20 e h a
example : tests check_a4039624d036_20 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第六条（节选）　任何单位和个人有义务保护石油勘探开发区域生态环境，有权对污染环境和破坏生态的石油勘探开发行为进行检举和控告。
单位及个人监督权核对
-/
def check_3003a132e844_6 : Rule := ⟨.unit, "任何单位和个人有义务保护石油勘探开发区域生态环境，", "对污染环境和破坏生态的石油勘探开发行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_3003a132e844_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_3003a132e844_6 e h a = .listed ↔ covered check_3003a132e844_6 e h a :=
  covered_iff check_3003a132e844_6 e h a
example : tests check_3003a132e844_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
