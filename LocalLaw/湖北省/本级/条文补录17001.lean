import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十七条（节选）　如果代理人选不是副主任，应当先决定任命其为副主任，再决定其为代理主任。
同一主体整组行为的履行义务
-/
def check_6d0701d9bc1f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "如果代理人选不是副主任", "", "先决定任命其为副主任，再决定其为代理主任", .duty⟩
theorem rule_6d0701d9bc1f_17 (e : Evidence) :
    review check_6d0701d9bc1f_17 e = outcome check_6d0701d9bc1f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d0701d9bc1f_17.context = .yes ∧ e.party check_6d0701d9bc1f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d0701d9bc1f_17.action = .yes ∧ qualification check_6d0701d9bc1f_17 e = .yes :=
  review_iff check_6d0701d9bc1f_17 e
example : tests check_6d0701d9bc1f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十七条（节选）　危险物品的生产、经营、储存、运输单位，矿山、金属冶炼、城市轨道交通运营、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当建立应急救援队伍；
同一主体整组行为的履行义务
-/
def check_aada10e7d458_57 : Rule :=
  ⟨"危险物品的生产、经营、储存、运输单位，矿山、金属冶炼、城市轨道交通运营、建筑施工单位", "以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位", "", "建立应急救援队伍", .duty⟩
theorem rule_aada10e7d458_57 (e : Evidence) :
    review check_aada10e7d458_57 e = outcome check_aada10e7d458_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_57.context = .yes ∧ e.party check_aada10e7d458_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_57.action = .yes ∧ qualification check_aada10e7d458_57 e = .yes :=
  review_iff check_aada10e7d458_57 e
example : tests check_aada10e7d458_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二十条（节选）　居民委员会依法兴办的生产、生活服务企业，有关部门应当予以扶持，对其生产经营中的实际困难给予帮助。
同一主体整组行为的履行义务
-/
def check_8fce6ce59e44_20 : Rule :=
  ⟨"居民委员会依法兴办的生产、生活服务企业", "有关部门", "", "予以扶持，对其生产经营中的实际困难给予帮助", .duty⟩
theorem rule_8fce6ce59e44_20 (e : Evidence) :
    review check_8fce6ce59e44_20 e = outcome check_8fce6ce59e44_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fce6ce59e44_20.context = .yes ∧ e.party check_8fce6ce59e44_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fce6ce59e44_20.action = .yes ∧ qualification check_8fce6ce59e44_20 e = .yes :=
  review_iff check_8fce6ce59e44_20 e
example : tests check_8fce6ce59e44_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十七条（节选）　县级以上人民政府林业主管部门应当鼓励和支持林业生产经营者建立联户、联组、联村的防治联合体和应急处置联合队，开展群防群治。
同一主体整组行为的履行义务
-/
def check_1b3e925060c1_27 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府林业主管部门", "", "鼓励和支持林业生产经营者建立联户、联组、联村的防治联合体和应急处置联合队，开展群防群治", .duty⟩
theorem rule_1b3e925060c1_27 (e : Evidence) :
    review check_1b3e925060c1_27 e = outcome check_1b3e925060c1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b3e925060c1_27.context = .yes ∧ e.party check_1b3e925060c1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b3e925060c1_27.action = .yes ∧ qualification check_1b3e925060c1_27 e = .yes :=
  review_iff check_1b3e925060c1_27 e
example : tests check_1b3e925060c1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十三条（节选）　省人民政府农业农村、林业主管部门应当会同科技等有关部门建立健全产学研用相结合的种业技术创新体系，制定并组织实施种业创新攻关计划，创新项目立项和组织管理机制，推动基础研究联合、育种技术集成、产业链贯通，选育具有自主知识产权的优良品种。
同一主体整组行为的履行义务
-/
def check_359a14a5b043_13 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府农业农村、林业主管部门", "", "会同科技等有关部门建立健全产学研用相结合的种业技术创新体系，制定并组织实施种业创新攻关计划，创新项目立项和组织管理机制，推动基础研究联合、育种技术集成、产业链贯通，选育具有自主知识产权的优良品种", .duty⟩
theorem rule_359a14a5b043_13 (e : Evidence) :
    review check_359a14a5b043_13 e = outcome check_359a14a5b043_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_359a14a5b043_13.context = .yes ∧ e.party check_359a14a5b043_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_359a14a5b043_13.action = .yes ∧ qualification check_359a14a5b043_13 e = .yes :=
  review_iff check_359a14a5b043_13 e
example : tests check_359a14a5b043_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十七条（节选）　地震重点监视防御区的县级以上人民政府及其地震工作主管部门，应当增加地震监测台网密度，加强震情跟踪和流动监测工作，完善测震、地震前兆等综合监测系统。
同一主体整组行为的履行义务
-/
def check_2a344d7569b3_17 : Rule :=
  ⟨"本条适用范围与共同条件", "地震重点监视防御区的县级以上人民政府及其地震工作主管部门", "", "增加地震监测台网密度，加强震情跟踪和流动监测工作，完善测震、地震前兆等综合监测系统", .duty⟩
theorem rule_2a344d7569b3_17 (e : Evidence) :
    review check_2a344d7569b3_17 e = outcome check_2a344d7569b3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a344d7569b3_17.context = .yes ∧ e.party check_2a344d7569b3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a344d7569b3_17.action = .yes ∧ qualification check_2a344d7569b3_17 e = .yes :=
  review_iff check_2a344d7569b3_17 e
example : tests check_2a344d7569b3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
