import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第四十一条（节选）　受援人以欺诈方式获得法律援助的，法律援助机构应当撤销其受援资格，受援人应当向法律援助机构偿付已经获得服务的全部费用。
并列分句核对义务与义务
-/
def check_d8f27f9cc890_41 : Rule :=
  ⟨⟨"受援人以欺诈方式获得法律援助的，法律援助机构", .duty, "撤销其受援资格"⟩, ⟨"受援人", .duty, "向法律援助机构偿付已经获得服务的全部费用"⟩⟩
theorem rule_d8f27f9cc890_41 (a b : Evidence) :
    review check_d8f27f9cc890_41 a b =
      (interpret check_d8f27f9cc890_41.first.mode .yes, interpret check_d8f27f9cc890_41.second.mode .yes) ↔
      (a.applies check_d8f27f9cc890_41.first = .yes ∧ a.occurrence check_d8f27f9cc890_41.first = .yes) ∧
      (b.applies check_d8f27f9cc890_41.second = .yes ∧ b.occurrence check_d8f27f9cc890_41.second = .yes) :=
  review_iff check_d8f27f9cc890_41 a b
example : tests check_d8f27f9cc890_41 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
