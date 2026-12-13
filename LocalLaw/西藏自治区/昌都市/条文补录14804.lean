import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十八条（节选）　任何单位和个人不得擅自拆除、迁移城市照明设施，不得私拉乱接路灯电源。
同句分段核对禁止与禁止
-/
def check_aca150766727_28 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自拆除、迁移城市照明设施"⟩, ⟨"", .ban, "私拉乱接路灯电源"⟩⟩
theorem rule_aca150766727_28 (a b : Evidence) :
    review check_aca150766727_28 a b =
      (interpret check_aca150766727_28.first.mode .yes, interpret check_aca150766727_28.second.mode .yes) ↔
      (a.applies check_aca150766727_28.first = .yes ∧ a.occurrence check_aca150766727_28.first = .yes) ∧
      (b.applies check_aca150766727_28.second = .yes ∧ b.occurrence check_aca150766727_28.second = .yes) :=
  review_iff check_aca150766727_28 a b
example : tests check_aca150766727_28 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
