import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十条（节选）　其中，核定公布为文物保护单位的革命遗址和纪念设施，应当经核定公布该文物保护单位的人民政府批准，批准前应当征得上一级人民政府文物主管部门同意；
相邻行为分别核对义务与义务
-/
def check_5af94f86c7f5_20 : Rule :=
  ⟨⟨"其中，核定公布为文物保护单位的革命遗址和纪念设施，", .duty, "经核定公布该文物保护单位的人民政府批准"⟩, ⟨"批准前", .duty, "征得上一级人民政府文物主管部门同意"⟩⟩
theorem rule_5af94f86c7f5_20 (a b : Evidence) :
    review check_5af94f86c7f5_20 a b =
      (interpret check_5af94f86c7f5_20.first.mode .yes, interpret check_5af94f86c7f5_20.second.mode .yes) ↔
      (a.applies check_5af94f86c7f5_20.first = .yes ∧ a.occurrence check_5af94f86c7f5_20.first = .yes) ∧
      (b.applies check_5af94f86c7f5_20.second = .yes ∧ b.occurrence check_5af94f86c7f5_20.second = .yes) :=
  review_iff check_5af94f86c7f5_20 a b
example : tests check_5af94f86c7f5_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
