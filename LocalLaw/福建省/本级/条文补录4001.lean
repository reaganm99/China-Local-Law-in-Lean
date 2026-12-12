import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十九条（节选）　任何单位和个人发现违法从事体育经营活动、体育行政管理部门和其他有关行政管理部门工作人员在体育经营活动监督检查中有违法行为的，有权举报。
单位及个人监督权核对
-/
def check_a3a2749317dd_19 : Rule := ⟨.unit, "任何单位和个人发现违法从事体育经营活动、体育行政管理部门和其他有关行政管理部门工作人员在体育经营活动监督检查中有违法行为的，", "举报",
    .report, [], none⟩
theorem rule_a3a2749317dd_19 (e : Evidence) (h : Holder) (a : Act) :
    review check_a3a2749317dd_19 e h a = .listed ↔ covered check_a3a2749317dd_19 e h a :=
  covered_iff check_a3a2749317dd_19 e h a
example : tests check_a3a2749317dd_19 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第七条（节选）　任何组织和个人都有保护武夷山世界遗产的权利和义务，有权制止或者举报破坏武夷山世界遗产的行为。
组织及个人监督权核对
-/
def check_0bc4ca759e9e_7 : Rule := ⟨.organization, "任何组织和个人都有保护武夷山世界遗产的权利和义务，", "制止或者举报破坏武夷山世界遗产的行为",
    .stop, [.report], none⟩
theorem rule_0bc4ca759e9e_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_0bc4ca759e9e_7 e h a = .listed ↔ covered check_0bc4ca759e9e_7 e h a :=
  covered_iff check_0bc4ca759e9e_7 e h a
example : tests check_0bc4ca759e9e_7 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十四条（节选）　任何单位和个人都有权制止、检举破坏武夷山国家公园的行为。
单位及个人监督权核对
-/
def check_3111ea86d4ef_34 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举破坏武夷山国家公园的行为",
    .stop, [.denounce], none⟩
theorem rule_3111ea86d4ef_34 (e : Evidence) (h : Holder) (a : Act) :
    review check_3111ea86d4ef_34 e h a = .listed ↔ covered check_3111ea86d4ef_34 e h a :=
  covered_iff check_3111ea86d4ef_34 e h a
example : tests check_3111ea86d4ef_34 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第六条（节选）　任何组织和个人都有权制止和举报侵占、损害水利工程的行为。
组织及个人监督权核对
-/
def check_9d12f80c5e90_6 : Rule := ⟨.organization, "任何组织和个人都", "制止和举报侵占、损害水利工程的行为",
    .stop, [.report], none⟩
theorem rule_9d12f80c5e90_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_9d12f80c5e90_6 e h a = .listed ↔ covered check_9d12f80c5e90_6 e h a :=
  covered_iff check_9d12f80c5e90_6 e h a
example : tests check_9d12f80c5e90_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第八条（节选）　任何单位和个人都有权举报破坏河道的行为。
单位及个人监督权核对
-/
def check_798fa7fb70fa_8 : Rule := ⟨.unit, "任何单位和个人都", "举报破坏河道的行为",
    .report, [], none⟩
theorem rule_798fa7fb70fa_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_798fa7fb70fa_8 e h a = .listed ↔ covered check_798fa7fb70fa_8 e h a :=
  covered_iff check_798fa7fb70fa_8 e h a
example : tests check_798fa7fb70fa_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第六条（节选）　任何组织和个人都有保护防护林的义务，对破坏防护林的违法行为有权制止、检举和控告。
组织及个人监督权核对
-/
def check_dadd7591e1dd_6 : Rule := ⟨.organization, "任何组织和个人都有保护防护林的义务，对破坏防护林的违法行为", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_dadd7591e1dd_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_dadd7591e1dd_6 e h a = .listed ↔ covered check_dadd7591e1dd_6 e h a :=
  covered_iff check_dadd7591e1dd_6 e h a
example : tests check_dadd7591e1dd_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第七条（节选）　任何单位和个人都有保护海岸带资源的义务，有权对海岸带保护与利用管理活动中的违法行为进行举报。
单位及个人监督权核对
-/
def check_f2574a4b8563_7 : Rule := ⟨.unit, "任何单位和个人都有保护海岸带资源的义务，", "对海岸带保护与利用管理活动中的违法行为进行举报",
    .report, [], none⟩
theorem rule_f2574a4b8563_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f2574a4b8563_7 e h a = .listed ↔ covered check_f2574a4b8563_7 e h a :=
  covered_iff check_f2574a4b8563_7 e h a
example : tests check_f2574a4b8563_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第七条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_73e408255b19_7 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_73e408255b19_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_73e408255b19_7 e h a = .listed ↔ covered check_73e408255b19_7 e h a :=
  covered_iff check_73e408255b19_7 e h a
example : tests check_73e408255b19_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
