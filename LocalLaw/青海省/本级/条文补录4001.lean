import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第七条（节选）　任何单位和个人都有保护青海湖景区资源和环境的义务，并有权制止、举报破坏青海湖景区资源和环境的行为。
单位及个人监督权核对
-/
def check_ca7e241896f9_7 : Rule := ⟨.unit, "任何单位和个人都有保护青海湖景区资源和环境的义务，并", "制止、举报破坏青海湖景区资源和环境的行为",
    .stop, [.report], none⟩
theorem rule_ca7e241896f9_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ca7e241896f9_7 e h a = .listed ↔ covered check_ca7e241896f9_7 e h a :=
  covered_iff check_ca7e241896f9_7 e h a
example : tests check_ca7e241896f9_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第八条（节选）　对破坏、损坏或者非法占用、利用公路路产和影响公路安全的行为，任何单位和个人有权检举和控告。
单位及个人监督权核对
-/
def check_15f3f914075c_8 : Rule := ⟨.unit, "对破坏、损坏或者非法占用、利用公路路产和影响公路安全的行为，任何单位和个人", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_15f3f914075c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_15f3f914075c_8 e h a = .listed ↔ covered check_15f3f914075c_8 e h a :=
  covered_iff check_15f3f914075c_8 e h a
example : tests check_15f3f914075c_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第六条（节选）　任何单位和个人都有保护可可西里自然遗产地资源的义务，有权制止、举报破坏可可西里自然遗产地的行为。
单位及个人监督权核对
-/
def check_a5cdea476cfb_6 : Rule := ⟨.unit, "任何单位和个人都有保护可可西里自然遗产地资源的义务，", "制止、举报破坏可可西里自然遗产地的行为",
    .stop, [.report], none⟩
theorem rule_a5cdea476cfb_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_a5cdea476cfb_6 e h a = .listed ↔ covered check_a5cdea476cfb_6 e h a :=
  covered_iff check_a5cdea476cfb_6 e h a
example : tests check_a5cdea476cfb_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第六条（节选）　任何单位和个人都有保护大气环境的义务，并有权对污染大气环境的行为进行检举和控告。
单位及个人监督权核对
-/
def check_3bce4ed058a1_6 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，并", "对污染大气环境的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_3bce4ed058a1_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_3bce4ed058a1_6 e h a = .listed ↔ covered check_3bce4ed058a1_6 e h a :=
  covered_iff check_3bce4ed058a1_6 e h a
example : tests check_3bce4ed058a1_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第七条（节选）　任何单位和个人都有保护水资源、水工程和节约用水的义务，并有权制止、控告和检举违反水法和本办法的行为。
单位及个人监督权核对
-/
def check_df3cae04d503_7 : Rule := ⟨.unit, "任何单位和个人都有保护水资源、水工程和节约用水的义务，并", "制止、控告和检举违反水法和本办法的行为",
    .stop, [.accuse, .denounce], none⟩
theorem rule_df3cae04d503_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_df3cae04d503_7 e h a = .listed ↔ covered check_df3cae04d503_7 e h a :=
  covered_iff check_df3cae04d503_7 e h a
example : tests check_df3cae04d503_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十二条（节选）　任何单位和个人都有依法保护水利工程的义务，有权对侵占、损害水利工程的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_a5ccae2ed23d_12 : Rule := ⟨.unit, "任何单位和个人都有依法保护水利工程的义务，", "对侵占、损害水利工程的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_a5ccae2ed23d_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_a5ccae2ed23d_12 e h a = .listed ↔ covered check_a5ccae2ed23d_12 e h a :=
  covered_iff check_a5ccae2ed23d_12 e h a
example : tests check_a5ccae2ed23d_12 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第七条（节选）　任何单位和个人都有保护邮政设施，维护邮政通信安全和畅通的义务，并有权制止、举报破坏邮政设施和危害邮政通信安全的行为。
单位及个人监督权核对
-/
def check_66dc5d6ff3a0_7 : Rule := ⟨.unit, "任何单位和个人都有保护邮政设施，维护邮政通信安全和畅通的义务，并", "制止、举报破坏邮政设施和危害邮政通信安全的行为",
    .stop, [.report], none⟩
theorem rule_66dc5d6ff3a0_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_66dc5d6ff3a0_7 e h a = .listed ↔ covered check_66dc5d6ff3a0_7 e h a :=
  covered_iff check_66dc5d6ff3a0_7 e h a
example : tests check_66dc5d6ff3a0_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十条（节选）　任何单位和个人都有义务保护饮用水水源，有权对污染和破坏饮用水水源的行为进行检举。
单位及个人监督权核对
-/
def check_138ffd036f79_10 : Rule := ⟨.unit, "任何单位和个人都有义务保护饮用水水源，", "对污染和破坏饮用水水源的行为进行检举",
    .denounce, [], none⟩
theorem rule_138ffd036f79_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_138ffd036f79_10 e h a = .listed ↔ covered check_138ffd036f79_10 e h a :=
  covered_iff check_138ffd036f79_10 e h a
example : tests check_138ffd036f79_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
