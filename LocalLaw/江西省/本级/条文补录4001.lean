import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第七条（节选）　任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_9635c3aa9001_7 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_9635c3aa9001_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9635c3aa9001_7 e h a = .listed ↔ covered check_9635c3aa9001_7 e h a :=
  covered_iff check_9635c3aa9001_7 e h a
example : tests check_9635c3aa9001_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第六条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，有权制止和检举妨碍防洪的违法行为。
单位及个人监督权核对
-/
def check_b5d1a5ca8b9e_6 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，", "制止和检举妨碍防洪的违法行为",
    .stop, [.denounce], none⟩
theorem rule_b5d1a5ca8b9e_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_b5d1a5ca8b9e_6 e h a = .listed ↔ covered check_b5d1a5ca8b9e_6 e h a :=
  covered_iff check_b5d1a5ca8b9e_6 e h a
example : tests check_b5d1a5ca8b9e_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第八条（节选）　任何单位和个人都有保护抗旱设施和依法参加抗旱的义务，有权对破坏、侵占、毁损抗旱设施的行为进行制止和检举、控告。
单位及个人监督权核对
-/
def check_71cb889bf1d7_8 : Rule := ⟨.unit, "任何单位和个人都有保护抗旱设施和依法参加抗旱的义务，", "对破坏、侵占、毁损抗旱设施的行为进行制止和检举、控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_71cb889bf1d7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_71cb889bf1d7_8 e h a = .listed ↔ covered check_71cb889bf1d7_8 e h a :=
  covered_iff check_71cb889bf1d7_8 e h a
example : tests check_71cb889bf1d7_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第六条（节选）　任何单位和个人都有权制止、检举破坏森林公园内资源与环境的行为。
单位及个人监督权核对
-/
def check_afc61c98027f_6 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举破坏森林公园内资源与环境的行为",
    .stop, [.denounce], none⟩
theorem rule_afc61c98027f_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_afc61c98027f_6 e h a = .listed ↔ covered check_afc61c98027f_6 e h a :=
  covered_iff check_afc61c98027f_6 e h a
example : tests check_afc61c98027f_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第八条（节选）　任何单位和个人都有权制止、检举破坏武夷山国家公园的行为。
单位及个人监督权核对
-/
def check_48e7f3ed55fa_8 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举破坏武夷山国家公园的行为",
    .stop, [.denounce], none⟩
theorem rule_48e7f3ed55fa_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_48e7f3ed55fa_8 e h a = .listed ↔ covered check_48e7f3ed55fa_8 e h a :=
  covered_iff check_48e7f3ed55fa_8 e h a
example : tests check_48e7f3ed55fa_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第六条（节选）　任何单位和个人都有依法保护水利工程的义务，有权对侵占、损坏水利工程的行为进行制止、检举和控告。
单位及个人监督权核对
-/
def check_1719c6a94816_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护水利工程的义务，", "对侵占、损坏水利工程的行为进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_1719c6a94816_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_1719c6a94816_6 e h a = .listed ↔ covered check_1719c6a94816_6 e h a :=
  covered_iff check_1719c6a94816_6 e h a
example : tests check_1719c6a94816_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第四十条（节选）　任何单位和个人对违反本条例规定的行为都有权投诉、举报。
单位及个人监督权核对
-/
def check_980be898e706_40 : Rule := ⟨.unit, "任何单位和个人对违反本条例规定的行为都", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_980be898e706_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_980be898e706_40 e h a = .listed ↔ covered check_980be898e706_40 e h a :=
  covered_iff check_980be898e706_40 e h a
example : tests check_980be898e706_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第七条（节选）　任何单位和个人都有保护环境的义务，并有权对污染和破坏环境的单位和个人进行检举、控告。
单位及个人监督权核对
-/
def check_d9d8aef24565_7 : Rule := ⟨.unit, "任何单位和个人都有保护环境的义务，并", "对污染和破坏环境的单位和个人进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_d9d8aef24565_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_d9d8aef24565_7 e h a = .listed ↔ covered check_d9d8aef24565_7 e h a :=
  covered_iff check_d9d8aef24565_7 e h a
example : tests check_d9d8aef24565_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第五十二条（节选）　任何单位和个人有权对违反本条例的行为进行检举、控告。
单位及个人监督权核对
-/
def check_0c592052d1b8_52 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_0c592052d1b8_52 (e : Evidence) (h : Holder) (a : Act) :
    review check_0c592052d1b8_52 e h a = .listed ↔ covered check_0c592052d1b8_52 e h a :=
  covered_iff check_0c592052d1b8_52 e h a
example : tests check_0c592052d1b8_52 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
