import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十二条（节选）　市人民政府应当对犬只交易市场进行规划，其选址应当远离人员密集地区。
相邻行为分别核对义务与义务
-/
def check_9646b249413f_42 : Rule :=
  ⟨⟨"市人民政府", .duty, "对犬只交易市场进行规划"⟩, ⟨"其选址", .duty, "远离人员密集地区"⟩⟩
theorem rule_9646b249413f_42 (a b : Evidence) :
    review check_9646b249413f_42 a b =
      (interpret check_9646b249413f_42.first.mode .yes, interpret check_9646b249413f_42.second.mode .yes) ↔
      (a.applies check_9646b249413f_42.first = .yes ∧ a.occurrence check_9646b249413f_42.first = .yes) ∧
      (b.applies check_9646b249413f_42.second = .yes ∧ b.occurrence check_9646b249413f_42.second = .yes) :=
  review_iff check_9646b249413f_42 a b
example : tests check_9646b249413f_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五条（节选）　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得与该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_3147a4f1ca12_5 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "与该地方性法规的基本原则相抵触"⟩⟩
theorem rule_3147a4f1ca12_5 (a b : Evidence) :
    review check_3147a4f1ca12_5 a b =
      (interpret check_3147a4f1ca12_5.first.mode .yes, interpret check_3147a4f1ca12_5.second.mode .yes) ↔
      (a.applies check_3147a4f1ca12_5.first = .yes ∧ a.occurrence check_3147a4f1ca12_5.first = .yes) ∧
      (b.applies check_3147a4f1ca12_5.second = .yes ∧ b.occurrence check_3147a4f1ca12_5.second = .yes) :=
  review_iff check_3147a4f1ca12_5 a b
example : tests check_3147a4f1ca12_5 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十三条（节选）　乘客需要夜间出城时，出租汽车驾驶员应当要求乘客同到公安机关设立的出城岗亭办理验证登记手续，乘客应当予以配合。
相邻行为分别核对义务与义务
-/
def check_0f9b0e745a36_23 : Rule :=
  ⟨⟨"乘客需要夜间出城时，出租汽车驾驶员", .duty, "要求乘客同到公安机关设立的出城岗亭办理验证登记手续"⟩, ⟨"乘客", .duty, "予以配合"⟩⟩
theorem rule_0f9b0e745a36_23 (a b : Evidence) :
    review check_0f9b0e745a36_23 a b =
      (interpret check_0f9b0e745a36_23.first.mode .yes, interpret check_0f9b0e745a36_23.second.mode .yes) ↔
      (a.applies check_0f9b0e745a36_23.first = .yes ∧ a.occurrence check_0f9b0e745a36_23.first = .yes) ∧
      (b.applies check_0f9b0e745a36_23.second = .yes ∧ b.occurrence check_0f9b0e745a36_23.second = .yes) :=
  review_iff check_0f9b0e745a36_23 a b
example : tests check_0f9b0e745a36_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十六条（节选）　沿街单位需要开、改城市道路道口或者改装人行道板的，应当向市政行政管理部门提出申请，市政行政管理部门应当会同城市规划行政管理部门和公安交通管理部门，在收到申请之日起7个工作日内作出同意或者不同意的书面答复。
相邻行为分别核对义务与义务
-/
def check_626236e74fa5_26 : Rule :=
  ⟨⟨"沿街单位需要开、改城市道路道口或者改装人行道板的，", .duty, "向市政行政管理部门提出申请"⟩, ⟨"市政行政管理部门", .duty, "会同城市规划行政管理部门和公安交通管理部门，在收到申请之日起7个工作日内作出同意或者不同意的书面答复"⟩⟩
theorem rule_626236e74fa5_26 (a b : Evidence) :
    review check_626236e74fa5_26 a b =
      (interpret check_626236e74fa5_26.first.mode .yes, interpret check_626236e74fa5_26.second.mode .yes) ↔
      (a.applies check_626236e74fa5_26.first = .yes ∧ a.occurrence check_626236e74fa5_26.first = .yes) ∧
      (b.applies check_626236e74fa5_26.second = .yes ∧ b.occurrence check_626236e74fa5_26.second = .yes) :=
  review_iff check_626236e74fa5_26 a b
example : tests check_626236e74fa5_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十四条（节选）　公安消防队、专职消防队、综合性应急救援队和志愿消防队应当加强业务技能训练，熟悉交通、道路、水源、重点部位等情况，定期开展消防安全演练和灭火演练，有关单位应当予以协助。
相邻行为分别核对义务与义务
-/
def check_41fd782ea5b0_44 : Rule :=
  ⟨⟨"公安消防队、专职消防队、综合性应急救援队和志愿消防队", .duty, "加强业务技能训练，熟悉交通、道路、水源、重点部位等情况，定期开展消防安全演练和灭火演练"⟩, ⟨"有关单位", .duty, "予以协助"⟩⟩
theorem rule_41fd782ea5b0_44 (a b : Evidence) :
    review check_41fd782ea5b0_44 a b =
      (interpret check_41fd782ea5b0_44.first.mode .yes, interpret check_41fd782ea5b0_44.second.mode .yes) ↔
      (a.applies check_41fd782ea5b0_44.first = .yes ∧ a.occurrence check_41fd782ea5b0_44.first = .yes) ∧
      (b.applies check_41fd782ea5b0_44.second = .yes ∧ b.occurrence check_41fd782ea5b0_44.second = .yes) :=
  review_iff check_41fd782ea5b0_44 a b
example : tests check_41fd782ea5b0_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
