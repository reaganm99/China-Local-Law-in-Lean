import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十三条（节选）　老年人依法享有的养老金和其他待遇应当得到保障，社会保险经办机构或者有关单位应当按时足额发放。
同句分段核对义务与义务
-/
def check_1d737ae02982_13 : Rule :=
  ⟨⟨"老年人依法享有的养老金和其他待遇", .duty, "得到保障"⟩, ⟨"社会保险经办机构或者有关单位", .duty, "按时足额发放"⟩⟩
theorem rule_1d737ae02982_13 (a b : Evidence) :
    review check_1d737ae02982_13 a b =
      (interpret check_1d737ae02982_13.first.mode .yes, interpret check_1d737ae02982_13.second.mode .yes) ↔
      (a.applies check_1d737ae02982_13.first = .yes ∧ a.occurrence check_1d737ae02982_13.first = .yes) ∧
      (b.applies check_1d737ae02982_13.second = .yes ∧ b.occurrence check_1d737ae02982_13.second = .yes) :=
  review_iff check_1d737ae02982_13 a b
example : tests check_1d737ae02982_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
