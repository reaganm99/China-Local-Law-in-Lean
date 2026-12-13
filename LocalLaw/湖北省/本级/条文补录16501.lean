import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十九条（节选）　运管机构应当将从事道路运输的经营者及其从业人员、车辆等有关情况定期向同级公安机关交通管理部门通报，公安机关交通管理部门应当定期向同级运管机构通报重大以上道路交通责任事故记录等有关情况。
并列分句核对义务与义务
-/
def check_6c94a8a8a5c2_19 : Rule :=
  ⟨⟨"运管机构", .duty, "将从事道路运输的经营者及其从业人员、车辆等有关情况定期向同级公安机关交通管理部门通报"⟩, ⟨"公安机关交通管理部门", .duty, "定期向同级运管机构通报重大以上道路交通责任事故记录等有关情况"⟩⟩
theorem rule_6c94a8a8a5c2_19 (a b : Evidence) :
    review check_6c94a8a8a5c2_19 a b =
      (interpret check_6c94a8a8a5c2_19.first.mode .yes, interpret check_6c94a8a8a5c2_19.second.mode .yes) ↔
      (a.applies check_6c94a8a8a5c2_19.first = .yes ∧ a.occurrence check_6c94a8a8a5c2_19.first = .yes) ∧
      (b.applies check_6c94a8a8a5c2_19.second = .yes ∧ b.occurrence check_6c94a8a8a5c2_19.second = .yes) :=
  review_iff check_6c94a8a8a5c2_19 a b
example : tests check_6c94a8a8a5c2_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
