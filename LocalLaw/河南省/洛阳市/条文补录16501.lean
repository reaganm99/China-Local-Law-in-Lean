import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十九条（节选）　采取上跨等方式利用公共开敞空间的建设项目以及地下建设项目，应当在空间规划确定的层次空间进行建设，不得占用其他层次空间进行建设。
并列分句核对义务与禁止
-/
def check_a3a759068a4b_39 : Rule :=
  ⟨⟨"采取上跨等方式利用公共开敞空间的建设项目以及地下建设项目，", .duty, "在空间规划确定的层次空间进行建设"⟩, ⟨"", .ban, "占用其他层次空间进行建设"⟩⟩
theorem rule_a3a759068a4b_39 (a b : Evidence) :
    review check_a3a759068a4b_39 a b =
      (interpret check_a3a759068a4b_39.first.mode .yes, interpret check_a3a759068a4b_39.second.mode .yes) ↔
      (a.applies check_a3a759068a4b_39.first = .yes ∧ a.occurrence check_a3a759068a4b_39.first = .yes) ∧
      (b.applies check_a3a759068a4b_39.second = .yes ∧ b.occurrence check_a3a759068a4b_39.second = .yes) :=
  review_iff check_a3a759068a4b_39 a b
example : tests check_a3a759068a4b_39 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十五条（节选）　核发机动车检验合格标志时，公安机关交通管理部门应当与全国被盗抢机动车信息系统比对，机动车所有人应当将涉及该车的道路交通违法行为和交通事故处理完毕。
并列分句核对义务与义务
-/
def check_1a070ede4f66_15 : Rule :=
  ⟨⟨"核发机动车检验合格标志时，公安机关交通管理部门", .duty, "与全国被盗抢机动车信息系统比对"⟩, ⟨"机动车所有人", .duty, "将涉及该车的道路交通违法行为和交通事故处理完毕"⟩⟩
theorem rule_1a070ede4f66_15 (a b : Evidence) :
    review check_1a070ede4f66_15 a b =
      (interpret check_1a070ede4f66_15.first.mode .yes, interpret check_1a070ede4f66_15.second.mode .yes) ↔
      (a.applies check_1a070ede4f66_15.first = .yes ∧ a.occurrence check_1a070ede4f66_15.first = .yes) ∧
      (b.applies check_1a070ede4f66_15.second = .yes ∧ b.occurrence check_1a070ede4f66_15.second = .yes) :=
  review_iff check_1a070ede4f66_15 a b
example : tests check_1a070ede4f66_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
