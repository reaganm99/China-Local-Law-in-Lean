import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十二条（节选）　其中，未获得省人民代表大会通过的法规案，应当提请省人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_52bf21deac90_72 : Rule :=
  ⟨"其中，未获得省人民代表大会通过的法规案，", "本分句依上下文确定的适用主体", "", "提请省人民代表大会审议决定", .duty⟩
theorem rule_52bf21deac90_72 (e : Evidence) :
    review check_52bf21deac90_72 e = outcome check_52bf21deac90_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_52bf21deac90_72.context = .yes ∧ e.party check_52bf21deac90_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52bf21deac90_72.action = .yes ∧ qualification check_52bf21deac90_72 e = .yes :=
  review_iff check_52bf21deac90_72 e
example : tests check_52bf21deac90_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十一条（节选）　宗教团体、宗教院校、宗教活动场所可以开展以自养为目的的生产经营活动，所得收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
分句前提与独立选择许可核查
-/
def check_eb60720ae008_51 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教团体、宗教院校、宗教活动场所", "", "开展以自养为目的的生产经营活动", .choice⟩
theorem rule_eb60720ae008_51 (e : Evidence) :
    review check_eb60720ae008_51 e = outcome check_eb60720ae008_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb60720ae008_51.context = .yes ∧ e.party check_eb60720ae008_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb60720ae008_51.action = .yes ∧ qualification check_eb60720ae008_51 e = .yes :=
  review_iff check_eb60720ae008_51 e
example : tests check_eb60720ae008_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十五条（节选）　对于人民检察院不起诉，人民法院免予刑事处罚、判处管制、宣告缓刑，解除羁押、服刑期满以及解除劳动教养的未成年人，学校、企业事业单位、人力资源和社会保障行政部门应当保障其享有复学、升学、就业的权利，任何单位和个人不得歧视。
分句前提与独立义务核查
-/
def check_e363feb4d1f9_35 : Rule :=
  ⟨"对于人民检察院不起诉，人民法院免予刑事处罚、判处管制、宣告缓刑，解除羁押、服刑期满以及解除劳动教养的未成年人", "学校、企业事业单位、人力资源和社会保障行政部门", "", "保障其享有复学、升学、就业的权利", .duty⟩
theorem rule_e363feb4d1f9_35 (e : Evidence) :
    review check_e363feb4d1f9_35 e = outcome check_e363feb4d1f9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_35.context = .yes ∧ e.party check_e363feb4d1f9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_35.action = .yes ∧ qualification check_e363feb4d1f9_35 e = .yes :=
  review_iff check_e363feb4d1f9_35 e
example : tests check_e363feb4d1f9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十四条（节选）　集中建设的保障性住房应当按照不低于总建筑面积千分之三的比例增加配置物业服务经营性用房，由物业服务企业经营管理，收益用于补充物业服务费。
分句前提与独立义务核查
-/
def check_298c3d502484_14 : Rule :=
  ⟨"集中建设的保障性住房", "本分句依上下文确定的适用主体", "", "按照不低于总建筑面积千分之三的比例增加配置物业服务经营性用房", .duty⟩
theorem rule_298c3d502484_14 (e : Evidence) :
    review check_298c3d502484_14 e = outcome check_298c3d502484_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_298c3d502484_14.context = .yes ∧ e.party check_298c3d502484_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298c3d502484_14.action = .yes ∧ qualification check_298c3d502484_14 e = .yes :=
  review_iff check_298c3d502484_14 e
example : tests check_298c3d502484_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十七条（节选）　用户交寄邮件，应当清楚、准确地填写收件人姓名、地址和邮政编码，使用符合国家标准的信封，交寄包裹应当符合规定的封装规格和封装要求。
分句前提与独立义务核查
-/
def check_2c9507505cfe_17 : Rule :=
  ⟨"用户交寄邮件，", "本分句依上下文确定的适用主体", "", "清楚、准确地填写收件人姓名、地址和邮政编码", .duty⟩
theorem rule_2c9507505cfe_17 (e : Evidence) :
    review check_2c9507505cfe_17 e = outcome check_2c9507505cfe_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9507505cfe_17.context = .yes ∧ e.party check_2c9507505cfe_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9507505cfe_17.action = .yes ∧ qualification check_2c9507505cfe_17 e = .yes :=
  review_iff check_2c9507505cfe_17 e
example : tests check_2c9507505cfe_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
