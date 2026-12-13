import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_031b63057dbd_4 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_031b63057dbd_4 (a b : Evidence) :
    review check_031b63057dbd_4 a b =
      (interpret check_031b63057dbd_4.first.mode .yes, interpret check_031b63057dbd_4.second.mode .yes) ↔
      (a.applies check_031b63057dbd_4.first = .yes ∧ a.occurrence check_031b63057dbd_4.first = .yes) ∧
      (b.applies check_031b63057dbd_4.second = .yes ∧ b.occurrence check_031b63057dbd_4.second = .yes) :=
  review_iff check_031b63057dbd_4 a b
example : tests check_031b63057dbd_4 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十条（节选）　综合行政执法部门为查明案情需要进行鉴定、检验、检测的，应当依法委托具备相应条件的机构进行，必要时可以请求有关行政管理部门予以协助。
相邻行为分别核对义务与可选行为
-/
def check_606dcbaa7d03_30 : Rule :=
  ⟨⟨"综合行政执法部门为查明案情需要进行鉴定、检验、检测的，", .duty, "依法委托具备相应条件的机构进行"⟩, ⟨"必要时", .option, "请求有关行政管理部门予以协助"⟩⟩
theorem rule_606dcbaa7d03_30 (a b : Evidence) :
    review check_606dcbaa7d03_30 a b =
      (interpret check_606dcbaa7d03_30.first.mode .yes, interpret check_606dcbaa7d03_30.second.mode .yes) ↔
      (a.applies check_606dcbaa7d03_30.first = .yes ∧ a.occurrence check_606dcbaa7d03_30.first = .yes) ∧
      (b.applies check_606dcbaa7d03_30.second = .yes ∧ b.occurrence check_606dcbaa7d03_30.second = .yes) :=
  review_iff check_606dcbaa7d03_30 a b
example : tests check_606dcbaa7d03_30 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十三条（节选）　物业服务人可以聘请专业性服务组织或者其他第三人提供专项服务，但不得将该物业管理区域全部物业服务一并委托给其他单位或者个人，或者将全部物业服务支解后分别转委托给第三人。
相邻行为分别核对可选行为与禁止
-/
def check_8eaa158c8689_53 : Rule :=
  ⟨⟨"物业服务人", .option, "聘请专业性服务组织或者其他第三人提供专项服务"⟩, ⟨"但", .ban, "将该物业管理区域全部物业服务一并委托给其他单位或者个人，或者将全部物业服务支解后分别转委托给第三人"⟩⟩
theorem rule_8eaa158c8689_53 (a b : Evidence) :
    review check_8eaa158c8689_53 a b =
      (interpret check_8eaa158c8689_53.first.mode .yes, interpret check_8eaa158c8689_53.second.mode .yes) ↔
      (a.applies check_8eaa158c8689_53.first = .yes ∧ a.occurrence check_8eaa158c8689_53.first = .yes) ∧
      (b.applies check_8eaa158c8689_53.second = .yes ∧ b.occurrence check_8eaa158c8689_53.second = .yes) :=
  review_iff check_8eaa158c8689_53 a b
example : tests check_8eaa158c8689_53 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
