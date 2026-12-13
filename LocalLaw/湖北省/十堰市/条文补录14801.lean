import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第十一条（节选）　任何单位和个人不得泄露或者违法查询、使用持卡人个人信息，不得非法扣押持卡人的社会保障卡。
同句分段核对禁止与禁止
-/
def check_60a17cdb9197_11 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "泄露或者违法查询、使用持卡人个人信息"⟩, ⟨"", .ban, "非法扣押持卡人的社会保障卡"⟩⟩
theorem rule_60a17cdb9197_11 (a b : Evidence) :
    review check_60a17cdb9197_11 a b =
      (interpret check_60a17cdb9197_11.first.mode .yes, interpret check_60a17cdb9197_11.second.mode .yes) ↔
      (a.applies check_60a17cdb9197_11.first = .yes ∧ a.occurrence check_60a17cdb9197_11.first = .yes) ∧
      (b.applies check_60a17cdb9197_11.second = .yes ∧ b.occurrence check_60a17cdb9197_11.second = .yes) :=
  review_iff check_60a17cdb9197_11 a b
example : tests check_60a17cdb9197_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
