import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第三十条（节选）　单位和个人向市城市建设档案管理机构捐赠、寄存档案的，可以对其档案中不宜向社会开放的部分提出限制利用的意见，市城市建设档案管理机构应当为其保密并维护其合法权益。
并列分句核对可选行为与义务
-/
def check_55060b2510ec_30 : Rule :=
  ⟨⟨"单位和个人向市城市建设档案管理机构捐赠、寄存档案的，", .option, "对其档案中不宜向社会开放的部分提出限制利用的意见"⟩, ⟨"市城市建设档案管理机构", .duty, "为其保密并维护其合法权益"⟩⟩
theorem rule_55060b2510ec_30 (a b : Evidence) :
    review check_55060b2510ec_30 a b =
      (interpret check_55060b2510ec_30.first.mode .yes, interpret check_55060b2510ec_30.second.mode .yes) ↔
      (a.applies check_55060b2510ec_30.first = .yes ∧ a.occurrence check_55060b2510ec_30.first = .yes) ∧
      (b.applies check_55060b2510ec_30.second = .yes ∧ b.occurrence check_55060b2510ec_30.second = .yes) :=
  review_iff check_55060b2510ec_30 a b
example : tests check_55060b2510ec_30 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
