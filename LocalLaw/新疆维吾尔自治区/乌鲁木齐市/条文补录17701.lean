import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_4fb05441b184_10 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_4fb05441b184_10 (a b : Evidence) :
    review check_4fb05441b184_10 a b =
      (interpret check_4fb05441b184_10.first.mode .yes, interpret check_4fb05441b184_10.second.mode .yes) ↔
      (a.applies check_4fb05441b184_10.first = .yes ∧ a.occurrence check_4fb05441b184_10.first = .yes) ∧
      (b.applies check_4fb05441b184_10.second = .yes ∧ b.occurrence check_4fb05441b184_10.second = .yes) :=
  review_iff check_4fb05441b184_10 a b
example : tests check_4fb05441b184_10 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十二条（节选）　物业服务企业可以将物业管理区域内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业管理一并委托给他人。
相邻行为分别核对可选行为与禁止
-/
def check_5a700e25ed78_32 : Rule :=
  ⟨⟨"物业服务企业", .option, "将物业管理区域内的专项服务业务委托给专业性服务企业"⟩, ⟨"但", .ban, "将该区域内的全部物业管理一并委托给他人"⟩⟩
theorem rule_5a700e25ed78_32 (a b : Evidence) :
    review check_5a700e25ed78_32 a b =
      (interpret check_5a700e25ed78_32.first.mode .yes, interpret check_5a700e25ed78_32.second.mode .yes) ↔
      (a.applies check_5a700e25ed78_32.first = .yes ∧ a.occurrence check_5a700e25ed78_32.first = .yes) ∧
      (b.applies check_5a700e25ed78_32.second = .yes ∧ b.occurrence check_5a700e25ed78_32.second = .yes) :=
  review_iff check_5a700e25ed78_32 a b
example : tests check_5a700e25ed78_32 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
