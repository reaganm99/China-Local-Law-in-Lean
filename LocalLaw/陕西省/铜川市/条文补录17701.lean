import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第二十二条（节选）　任何单位和个人有权对海绵城市建设活动进行监督，发现违反本条例的行为，可以依法向市、县（区）相关主管部门举报。
相邻行为分别核对权利与可选行为
-/
def check_68bf4bd9a833_22 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对海绵城市建设活动进行监督，发现违反本条例的行为"⟩, ⟨"", .option, "依法向市、县（区）相关主管部门举报"⟩⟩
theorem rule_68bf4bd9a833_22 (a b : Evidence) :
    review check_68bf4bd9a833_22 a b =
      (interpret check_68bf4bd9a833_22.first.mode .yes, interpret check_68bf4bd9a833_22.second.mode .yes) ↔
      (a.applies check_68bf4bd9a833_22.first = .yes ∧ a.occurrence check_68bf4bd9a833_22.first = .yes) ∧
      (b.applies check_68bf4bd9a833_22.second = .yes ∧ b.occurrence check_68bf4bd9a833_22.second = .yes) :=
  review_iff check_68bf4bd9a833_22 a b
example : tests check_68bf4bd9a833_22 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
