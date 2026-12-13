import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十五条（节选）　志愿服务经费应当专项用于志愿服务活动，使用和管理应当公开，并接受审计、财政部门依法进行的监督和捐赠者、资助者以及志愿者的监督。
同句分段核对义务与义务
-/
def check_f9c9473f78d8_25 : Rule :=
  ⟨⟨"志愿服务经费", .duty, "专项用于志愿服务活动"⟩, ⟨"使用和管理", .duty, "公开，并接受审计、财政部门依法进行的监督和捐赠者、资助者以及志愿者的监督"⟩⟩
theorem rule_f9c9473f78d8_25 (a b : Evidence) :
    review check_f9c9473f78d8_25 a b =
      (interpret check_f9c9473f78d8_25.first.mode .yes, interpret check_f9c9473f78d8_25.second.mode .yes) ↔
      (a.applies check_f9c9473f78d8_25.first = .yes ∧ a.occurrence check_f9c9473f78d8_25.first = .yes) ∧
      (b.applies check_f9c9473f78d8_25.second = .yes ∧ b.occurrence check_f9c9473f78d8_25.second = .yes) :=
  review_iff check_f9c9473f78d8_25 a b
example : tests check_f9c9473f78d8_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
