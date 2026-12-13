import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十一条（节选）　举行重大活动或者遇有突发公共事件时，城市管理行政主管部门可以会同公安机关交通管理部门在相关区域设置临时停车场所，任何单位和个人应当予以配合。
并列分句核对可选行为与义务
-/
def check_7715a93d7ca0_21 : Rule :=
  ⟨⟨"举行重大活动或者遇有突发公共事件时，城市管理行政主管部门", .option, "会同公安机关交通管理部门在相关区域设置临时停车场所"⟩, ⟨"任何单位和个人", .duty, "予以配合"⟩⟩
theorem rule_7715a93d7ca0_21 (a b : Evidence) :
    review check_7715a93d7ca0_21 a b =
      (interpret check_7715a93d7ca0_21.first.mode .yes, interpret check_7715a93d7ca0_21.second.mode .yes) ↔
      (a.applies check_7715a93d7ca0_21.first = .yes ∧ a.occurrence check_7715a93d7ca0_21.first = .yes) ∧
      (b.applies check_7715a93d7ca0_21.second = .yes ∧ b.occurrence check_7715a93d7ca0_21.second = .yes) :=
  review_iff check_7715a93d7ca0_21 a b
example : tests check_7715a93d7ca0_21 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
