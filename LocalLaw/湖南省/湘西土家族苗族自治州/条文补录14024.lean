import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第八条（节选）　合理控制游客数量，可以设立少量的、与景观环境协调的地质旅游服务设施，不得修建破坏地质遗迹或者影响景观的建筑。
同句分段核对可选行为与禁止
-/
def check_da424802ed23_8 : Rule :=
  ⟨⟨"合理控制游客数量，", .option, "设立少量的、与景观环境协调的地质旅游服务设施"⟩, ⟨"", .ban, "修建破坏地质遗迹或者影响景观的建筑"⟩⟩
theorem rule_da424802ed23_8 (a b : Evidence) :
    review check_da424802ed23_8 a b =
      (interpret check_da424802ed23_8.first.mode .yes, interpret check_da424802ed23_8.second.mode .yes) ↔
      (a.applies check_da424802ed23_8.first = .yes ∧ a.occurrence check_da424802ed23_8.first = .yes) ∧
      (b.applies check_da424802ed23_8.second = .yes ∧ b.occurrence check_da424802ed23_8.second = .yes) :=
  review_iff check_da424802ed23_8 a b
example : tests check_da424802ed23_8 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第八条（节选）　农村村民住房建设应当符合村庄规划，乡镇人民政府应当组织编制实用性村庄规划，并按程序报批。
同句分段核对义务与义务
-/
def check_26d9d4c6c0ea_8 : Rule :=
  ⟨⟨"农村村民住房建设", .duty, "符合村庄规划"⟩, ⟨"乡镇人民政府", .duty, "组织编制实用性村庄规划，并按程序报批"⟩⟩
theorem rule_26d9d4c6c0ea_8 (a b : Evidence) :
    review check_26d9d4c6c0ea_8 a b =
      (interpret check_26d9d4c6c0ea_8.first.mode .yes, interpret check_26d9d4c6c0ea_8.second.mode .yes) ↔
      (a.applies check_26d9d4c6c0ea_8.first = .yes ∧ a.occurrence check_26d9d4c6c0ea_8.first = .yes) ∧
      (b.applies check_26d9d4c6c0ea_8.second = .yes ∧ b.occurrence check_26d9d4c6c0ea_8.second = .yes) :=
  review_iff check_26d9d4c6c0ea_8 a b
example : tests check_26d9d4c6c0ea_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十二条（节选）　任何组织和个人不得危害气象探测环境，不得侵占、损毁或者擅自移动气象设施。
同句分段核对禁止与禁止
-/
def check_3245bf218c37_12 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "危害气象探测环境"⟩, ⟨"", .ban, "侵占、损毁或者擅自移动气象设施"⟩⟩
theorem rule_3245bf218c37_12 (a b : Evidence) :
    review check_3245bf218c37_12 a b =
      (interpret check_3245bf218c37_12.first.mode .yes, interpret check_3245bf218c37_12.second.mode .yes) ↔
      (a.applies check_3245bf218c37_12.first = .yes ∧ a.occurrence check_3245bf218c37_12.first = .yes) ∧
      (b.applies check_3245bf218c37_12.second = .yes ∧ b.occurrence check_3245bf218c37_12.second = .yes) :=
  review_iff check_3245bf218c37_12 a b
example : tests check_3245bf218c37_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十八条（节选）　居民应当在划定的区域或者殡仪馆办理丧事，不得沿途抛撒冥纸。
同句分段核对义务与禁止
-/
def check_e88c8f675ce4_28 : Rule :=
  ⟨⟨"居民", .duty, "在划定的区域或者殡仪馆办理丧事"⟩, ⟨"", .ban, "沿途抛撒冥纸"⟩⟩
theorem rule_e88c8f675ce4_28 (a b : Evidence) :
    review check_e88c8f675ce4_28 a b =
      (interpret check_e88c8f675ce4_28.first.mode .yes, interpret check_e88c8f675ce4_28.second.mode .yes) ↔
      (a.applies check_e88c8f675ce4_28.first = .yes ∧ a.occurrence check_e88c8f675ce4_28.first = .yes) ∧
      (b.applies check_e88c8f675ce4_28.second = .yes ∧ b.occurrence check_e88c8f675ce4_28.second = .yes) :=
  review_iff check_e88c8f675ce4_28 a b
example : tests check_e88c8f675ce4_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十九条（节选）　在浦市历史文化名镇保护范围内举办社会、文化、体育、商业等大型群众性活动的，应当依法申报，不得损坏历史建筑、公共设施和妨碍交通、污染环境。
同句分段核对义务与禁止
-/
def check_e88c8f675ce4_29 : Rule :=
  ⟨⟨"在浦市历史文化名镇保护范围内举办社会、文化、体育、商业等大型群众性活动的，", .duty, "依法申报"⟩, ⟨"", .ban, "损坏历史建筑、公共设施和妨碍交通、污染环境"⟩⟩
theorem rule_e88c8f675ce4_29 (a b : Evidence) :
    review check_e88c8f675ce4_29 a b =
      (interpret check_e88c8f675ce4_29.first.mode .yes, interpret check_e88c8f675ce4_29.second.mode .yes) ↔
      (a.applies check_e88c8f675ce4_29.first = .yes ∧ a.occurrence check_e88c8f675ce4_29.first = .yes) ∧
      (b.applies check_e88c8f675ce4_29.second = .yes ∧ b.occurrence check_e88c8f675ce4_29.second = .yes) :=
  review_iff check_e88c8f675ce4_29 a b
example : tests check_e88c8f675ce4_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十条（节选）　实行物业服务费用酬金制的，预收的物业服务支出属业主共同所有，物业服务企业不得挪用，应当向业主大会或者全体业主公布物业服务资金年度预决算并每年不少于一次公布物业服务资金的收支情况，及时回复业主质询。
同句分段核对禁止与义务
-/
def check_e38925bb941b_10 : Rule :=
  ⟨⟨"实行物业服务费用酬金制的，预收的物业服务支出属业主共同所有，物业服务企业", .ban, "挪用"⟩, ⟨"", .duty, "向业主大会或者全体业主公布物业服务资金年度预决算并每年不少于一次公布物业服务资金的收支情况，及时回复业主质询"⟩⟩
theorem rule_e38925bb941b_10 (a b : Evidence) :
    review check_e38925bb941b_10 a b =
      (interpret check_e38925bb941b_10.first.mode .yes, interpret check_e38925bb941b_10.second.mode .yes) ↔
      (a.applies check_e38925bb941b_10.first = .yes ∧ a.occurrence check_e38925bb941b_10.first = .yes) ∧
      (b.applies check_e38925bb941b_10.second = .yes ∧ b.occurrence check_e38925bb941b_10.second = .yes) :=
  review_iff check_e38925bb941b_10 a b
example : tests check_e38925bb941b_10 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十七条（节选）　任何单位和个人不得破坏、侵占、非法转让白云山保护区内的土地；不得非法扩大白云山保护区内现有土地使用面积。
同句分段核对禁止与禁止
-/
def check_2b25ea31b048_17 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "破坏、侵占、非法转让白云山保护区内的土地"⟩, ⟨"", .ban, "非法扩大白云山保护区内现有土地使用面积"⟩⟩
theorem rule_2b25ea31b048_17 (a b : Evidence) :
    review check_2b25ea31b048_17 a b =
      (interpret check_2b25ea31b048_17.first.mode .yes, interpret check_2b25ea31b048_17.second.mode .yes) ↔
      (a.applies check_2b25ea31b048_17.first = .yes ∧ a.occurrence check_2b25ea31b048_17.first = .yes) ∧
      (b.applies check_2b25ea31b048_17.second = .yes ∧ b.occurrence check_2b25ea31b048_17.second = .yes) :=
  review_iff check_2b25ea31b048_17 a b
example : tests check_2b25ea31b048_17 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十一条（节选）　在保护范围内举办文化、体育、商业等活动，应当按照法律、法规的规定办理相关手续；不得损坏历史建筑和公共设施、阻碍交通、污染环境、影响周边居民生产生活。
同句分段核对义务与禁止
-/
def check_175780ba3bc3_21 : Rule :=
  ⟨⟨"在保护范围内举办文化、体育、商业等活动，", .duty, "按照法律、法规的规定办理相关手续"⟩, ⟨"", .ban, "损坏历史建筑和公共设施、阻碍交通、污染环境、影响周边居民生产生活"⟩⟩
theorem rule_175780ba3bc3_21 (a b : Evidence) :
    review check_175780ba3bc3_21 a b =
      (interpret check_175780ba3bc3_21.first.mode .yes, interpret check_175780ba3bc3_21.second.mode .yes) ↔
      (a.applies check_175780ba3bc3_21.first = .yes ∧ a.occurrence check_175780ba3bc3_21.first = .yes) ∧
      (b.applies check_175780ba3bc3_21.second = .yes ∧ b.occurrence check_175780ba3bc3_21.second = .yes) :=
  review_iff check_175780ba3bc3_21 a b
example : tests check_175780ba3bc3_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
