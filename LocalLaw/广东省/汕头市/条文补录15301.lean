import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第七条（节选）　依附于市政设施的城市公交、供水、燃气、供电、通信、消防、广告等各种设施的建设计划，应当以近期建设规划为依据，与市政设施各专业规划和年度建设计划相协调，并与城市道路建设同步实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd6c3d1270a5_7 : Rule :=
  ⟨"依附于市政设施的城市公交、供水、燃气、供电、通信、消防、广告等各种设施的建设计划，", "本分句依上下文确定的适用主体", "", "以近期建设规划为依据，与市政设施各专业规划和年度建设计划相协调，并与城市道路建设同步实施", .duty⟩
theorem rule_cd6c3d1270a5_7 (e : Evidence) :
    review check_cd6c3d1270a5_7 e = outcome check_cd6c3d1270a5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd6c3d1270a5_7.context = .yes ∧ e.party check_cd6c3d1270a5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd6c3d1270a5_7.action = .yes ∧ qualification check_cd6c3d1270a5_7 e = .yes :=
  review_iff check_cd6c3d1270a5_7 e
example : tests check_cd6c3d1270a5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十九条（节选）　在桥涵扩建、改建、维修时，应当无条件及时拆除、迁移。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd6c3d1270a5_19 : Rule :=
  ⟨"在桥涵扩建、改建、维修时，", "本分句依上下文确定的适用主体", "", "无条件及时拆除、迁移", .duty⟩
theorem rule_cd6c3d1270a5_19 (e : Evidence) :
    review check_cd6c3d1270a5_19 e = outcome check_cd6c3d1270a5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd6c3d1270a5_19.context = .yes ∧ e.party check_cd6c3d1270a5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd6c3d1270a5_19.action = .yes ∧ qualification check_cd6c3d1270a5_19 e = .yes :=
  review_iff check_cd6c3d1270a5_19 e
example : tests check_cd6c3d1270a5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十四条（节选）　在规划开发或已开发利用的旅游区域，应当保护区域内的岸线资源、生物资源和水资源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80080adb45c9_14 : Rule :=
  ⟨"在规划开发或已开发利用的旅游区域，", "本分句依上下文确定的适用主体", "", "保护区域内的岸线资源、生物资源和水资源", .duty⟩
theorem rule_80080adb45c9_14 (e : Evidence) :
    review check_80080adb45c9_14 e = outcome check_80080adb45c9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_80080adb45c9_14.context = .yes ∧ e.party check_80080adb45c9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80080adb45c9_14.action = .yes ∧ qualification check_80080adb45c9_14 e = .yes :=
  review_iff check_80080adb45c9_14 e
example : tests check_80080adb45c9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第八条（节选）　特殊情况需要将遗体运往市外的，应当经区、县级以上民政部门出具证明，并用殡仪专用车接运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f739e30f605d_8 : Rule :=
  ⟨"特殊情况需要将遗体运往市外的，", "本分句依上下文确定的适用主体", "", "经区、县级以上民政部门出具证明，并用殡仪专用车接运", .duty⟩
theorem rule_f739e30f605d_8 (e : Evidence) :
    review check_f739e30f605d_8 e = outcome check_f739e30f605d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f739e30f605d_8.context = .yes ∧ e.party check_f739e30f605d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f739e30f605d_8.action = .yes ∧ qualification check_f739e30f605d_8 e = .yes :=
  review_iff check_f739e30f605d_8 e
example : tests check_f739e30f605d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第九条（节选）　殡仪馆应当自接到通知后十二小时内接运遗体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f739e30f605d_9 : Rule :=
  ⟨"殡仪馆", "本分句依上下文确定的适用主体", "", "自接到通知后十二小时内接运遗体", .duty⟩
theorem rule_f739e30f605d_9 (e : Evidence) :
    review check_f739e30f605d_9 e = outcome check_f739e30f605d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f739e30f605d_9.context = .yes ∧ e.party check_f739e30f605d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f739e30f605d_9.action = .yes ∧ qualification check_f739e30f605d_9 e = .yes :=
  review_iff check_f739e30f605d_9 e
example : tests check_f739e30f605d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第三十四条（节选）　电力设施所有人或者其委托的管理人应当加强对电力设施保护的宣传，建立健全安全管理制度、内部治安保卫制度和责任追究制度，落实防范措施，按照国家规范和技术标准对电力设施进行巡查、维护、检修和更新，及时消除隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efe8b96558f0_34 : Rule :=
  ⟨"电力设施所有人或者其委托的管理人", "电力设施所有人或者其委托的管理人", "", "加强对电力设施保护的宣传，建立健全安全管理制度、内部治安保卫制度和责任追究制度，落实防范措施，按照国家规范和技术标准对电力设施进行巡查、维护、检修和更新，及时消除隐患", .duty⟩
theorem rule_efe8b96558f0_34 (e : Evidence) :
    review check_efe8b96558f0_34 e = outcome check_efe8b96558f0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_efe8b96558f0_34.context = .yes ∧ e.party check_efe8b96558f0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efe8b96558f0_34.action = .yes ∧ qualification check_efe8b96558f0_34 e = .yes :=
  review_iff check_efe8b96558f0_34 e
example : tests check_efe8b96558f0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十七条（节选）　对利用、变相利用、冒用青年志愿者服务标识或者以青年志愿服务组织、青年志愿者、青年志愿服务活动的名义进行经营性或者非法活动的，民政、工商行政管理、公安等有关部门应当制止，责令其限期改正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c67d4ab7ea2_37 : Rule :=
  ⟨"对利用、变相利用、冒用青年志愿者服务标识或者以青年志愿服务组织、青年志愿者、青年志愿服务活动的名义进行经营性或者非法活动的", "民政、工商行政管理、公安等有关部门", "", "制止，责令其限期改正", .duty⟩
theorem rule_5c67d4ab7ea2_37 (e : Evidence) :
    review check_5c67d4ab7ea2_37 e = outcome check_5c67d4ab7ea2_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c67d4ab7ea2_37.context = .yes ∧ e.party check_5c67d4ab7ea2_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c67d4ab7ea2_37.action = .yes ∧ qualification check_5c67d4ab7ea2_37 e = .yes :=
  review_iff check_5c67d4ab7ea2_37 e
example : tests check_5c67d4ab7ea2_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
