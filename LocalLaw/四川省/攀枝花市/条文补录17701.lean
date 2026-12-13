import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十条（节选）　依法设立的临时性森林草原防火检查站执行检查任务的人员应当佩戴专用标识，对进入森林防火区和草原的车辆和人员进行检查和登记，不得携带火种、易燃易爆物品以及其他可能引起森林草原火灾的物品。
相邻行为分别核对义务与禁止
-/
def check_c23d817f35af_30 : Rule :=
  ⟨⟨"依法设立的临时性森林草原防火检查站执行检查任务的人员", .duty, "佩戴专用标识，对进入森林防火区和草原的车辆和人员进行检查和登记"⟩, ⟨"", .ban, "携带火种、易燃易爆物品以及其他可能引起森林草原火灾的物品"⟩⟩
theorem rule_c23d817f35af_30 (a b : Evidence) :
    review check_c23d817f35af_30 a b =
      (interpret check_c23d817f35af_30.first.mode .yes, interpret check_c23d817f35af_30.second.mode .yes) ↔
      (a.applies check_c23d817f35af_30.first = .yes ∧ a.occurrence check_c23d817f35af_30.first = .yes) ∧
      (b.applies check_c23d817f35af_30.second = .yes ∧ b.occurrence check_c23d817f35af_30.second = .yes) :=
  review_iff check_c23d817f35af_30 a b
example : tests check_c23d817f35af_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
