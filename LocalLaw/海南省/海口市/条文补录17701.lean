import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十三条（节选）　代表可以向承办单位了解代表建议、批评和意见的办理情况，可以依法约见承办单位主管领导，听取情况汇报并提出意见。
相邻行为分别核对可选行为与可选行为
-/
def check_d452c2f4128a_23 : Rule :=
  ⟨⟨"代表", .option, "向承办单位了解代表建议、批评和意见的办理情况"⟩, ⟨"", .option, "依法约见承办单位主管领导，听取情况汇报并提出意见"⟩⟩
theorem rule_d452c2f4128a_23 (a b : Evidence) :
    review check_d452c2f4128a_23 a b =
      (interpret check_d452c2f4128a_23.first.mode .yes, interpret check_d452c2f4128a_23.second.mode .yes) ↔
      (a.applies check_d452c2f4128a_23.first = .yes ∧ a.occurrence check_d452c2f4128a_23.first = .yes) ∧
      (b.applies check_d452c2f4128a_23.second = .yes ∧ b.occurrence check_d452c2f4128a_23.second = .yes) :=
  review_iff check_d452c2f4128a_23 a b
example : tests check_d452c2f4128a_23 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十七条（节选）　出租汽车载客在0时至5时驶离城市建成区的，出租汽车驾驶员可以要求乘客随同到就近的公安机关办理验证登记手续，乘客应当予以配合；
相邻行为分别核对可选行为与义务
-/
def check_eb2336caf7cb_37 : Rule :=
  ⟨⟨"出租汽车载客在0时至5时驶离城市建成区的，出租汽车驾驶员", .option, "要求乘客随同到就近的公安机关办理验证登记手续"⟩, ⟨"乘客", .duty, "予以配合"⟩⟩
theorem rule_eb2336caf7cb_37 (a b : Evidence) :
    review check_eb2336caf7cb_37 a b =
      (interpret check_eb2336caf7cb_37.first.mode .yes, interpret check_eb2336caf7cb_37.second.mode .yes) ↔
      (a.applies check_eb2336caf7cb_37.first = .yes ∧ a.occurrence check_eb2336caf7cb_37.first = .yes) ∧
      (b.applies check_eb2336caf7cb_37.second = .yes ∧ b.occurrence check_eb2336caf7cb_37.second = .yes) :=
  review_iff check_eb2336caf7cb_37 a b
example : tests check_eb2336caf7cb_37 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第八条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称市人大常委会）可以对市人民代表大会制定的地方性法规进行部分补充、修改和依法报批，但是不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_8857ef91bd5b_8 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称市人大常委会）", .option, "对市人民代表大会制定的地方性法规进行部分补充、修改和依法报批"⟩, ⟨"但是", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_8857ef91bd5b_8 (a b : Evidence) :
    review check_8857ef91bd5b_8 a b =
      (interpret check_8857ef91bd5b_8.first.mode .yes, interpret check_8857ef91bd5b_8.second.mode .yes) ↔
      (a.applies check_8857ef91bd5b_8.first = .yes ∧ a.occurrence check_8857ef91bd5b_8.first = .yes) ∧
      (b.applies check_8857ef91bd5b_8.second = .yes ∧ b.occurrence check_8857ef91bd5b_8.second = .yes) :=
  review_iff check_8857ef91bd5b_8 a b
example : tests check_8857ef91bd5b_8 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十四条（节选）　作业人员应当遵守消防安全规定，作业后应当清理现场，消除火灾隐患。
相邻行为分别核对义务与义务
-/
def check_bb1b3e249e94_14 : Rule :=
  ⟨⟨"作业人员", .duty, "遵守消防安全规定"⟩, ⟨"作业后", .duty, "清理现场，消除火灾隐患"⟩⟩
theorem rule_bb1b3e249e94_14 (a b : Evidence) :
    review check_bb1b3e249e94_14 a b =
      (interpret check_bb1b3e249e94_14.first.mode .yes, interpret check_bb1b3e249e94_14.second.mode .yes) ↔
      (a.applies check_bb1b3e249e94_14.first = .yes ∧ a.occurrence check_bb1b3e249e94_14.first = .yes) ∧
      (b.applies check_bb1b3e249e94_14.second = .yes ∧ b.occurrence check_bb1b3e249e94_14.second = .yes) :=
  review_iff check_bb1b3e249e94_14 a b
example : tests check_bb1b3e249e94_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
