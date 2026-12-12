import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第六条（节选）　任何单位和个人对违反劳动保障法律、法规的行为，有权进行投诉和举报。
单位及个人监督权核对
-/
def check_fdd56c4e47df_6 : Rule := ⟨.unit, "任何单位和个人对违反劳动保障法律、法规的行为，", "进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_fdd56c4e47df_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_fdd56c4e47df_6 e h a = .listed ↔ covered check_fdd56c4e47df_6 e h a :=
  covered_iff check_fdd56c4e47df_6 e h a
example : tests check_fdd56c4e47df_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五条（节选）　任何单位和个人都有遵守土地管理法律、法规、规章的义务，并有权对违反土地管理法律、法规、规章的行为提出检举和控告。
单位及个人监督权核对
-/
def check_a4b35057b5bb_5 : Rule := ⟨.unit, "任何单位和个人都有遵守土地管理法律、法规、规章的义务，并", "对违反土地管理法律、法规、规章的行为提出检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_a4b35057b5bb_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_a4b35057b5bb_5 e h a = .listed ↔ covered check_a4b35057b5bb_5 e h a :=
  covered_iff check_a4b35057b5bb_5 e h a
example : tests check_a4b35057b5bb_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十条（节选）　任何单位和个人都有遵守城乡规划的义务，并有权对违反城乡规划的行为进行检举和控告。
单位及个人监督权核对
-/
def check_c2f1437f4504_10 : Rule := ⟨.unit, "任何单位和个人都有遵守城乡规划的义务，并", "对违反城乡规划的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_c2f1437f4504_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_c2f1437f4504_10 e h a = .listed ↔ covered check_c2f1437f4504_10 e h a :=
  covered_iff check_c2f1437f4504_10 e h a
example : tests check_c2f1437f4504_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第八条（节选）　任何单位和个人都有保护基本农田的义务，并有权对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告。
单位及个人监督权核对
-/
def check_b05ff8383ac8_8 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，并", "对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_b05ff8383ac8_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b05ff8383ac8_8 e h a = .listed ↔ covered check_b05ff8383ac8_8 e h a :=
  covered_iff check_b05ff8383ac8_8 e h a
example : tests check_b05ff8383ac8_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十三条（节选）　任何单位和个人都有依法保护大运河文化遗产的义务，对危害大运河文化遗产安全的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_3456a7933764_23 : Rule := ⟨.unit, "任何单位和个人都有依法保护大运河文化遗产的义务，对危害大运河文化遗产安全的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_3456a7933764_23 (e : Evidence) (h : Holder) (a : Act) :
    review check_3456a7933764_23 e h a = .listed ↔ covered check_3456a7933764_23 e h a :=
  covered_iff check_3456a7933764_23 e h a
example : tests check_3456a7933764_23 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第九条（节选）　任何单位和个人都有享受绿化生态环境的权利，有保护绿化成果和绿化设施的义务，对破坏绿化成果和绿化设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_99faa2112e8c_9 : Rule := ⟨.unit, "任何单位和个人都有享受绿化生态环境的权利，有保护绿化成果和绿化设施的义务，对破坏绿化成果和绿化设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_99faa2112e8c_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_99faa2112e8c_9 e h a = .listed ↔ covered check_99faa2112e8c_9 e h a :=
  covered_iff check_99faa2112e8c_9 e h a
example : tests check_99faa2112e8c_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第七条（节选）　任何单位和个人对计量违法行为有权检举和控告。
单位及个人监督权核对
-/
def check_7a93d9ae69e7_7 : Rule := ⟨.unit, "任何单位和个人对计量违法行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_7a93d9ae69e7_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_7a93d9ae69e7_7 e h a = .listed ↔ covered check_7a93d9ae69e7_7 e h a :=
  covered_iff check_7a93d9ae69e7_7 e h a
example : tests check_7a93d9ae69e7_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
