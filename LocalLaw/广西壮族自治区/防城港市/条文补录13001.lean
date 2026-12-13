import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十四条（节选）　任何单位和个人不得非法圈占海域和沙滩、礁石等近海区域，不得非法限制他人正常通行和开展亲近海洋的相关活动。
同句分段核对禁止与禁止
-/
def check_dde4cba85065_24 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法圈占海域和沙滩、礁石等近海区域"⟩, ⟨"", .ban, "非法限制他人正常通行和开展亲近海洋的相关活动"⟩⟩
theorem rule_dde4cba85065_24 (a b : Evidence) :
    review check_dde4cba85065_24 a b =
      (interpret check_dde4cba85065_24.first.mode .yes, interpret check_dde4cba85065_24.second.mode .yes) ↔
      (a.applies check_dde4cba85065_24.first = .yes ∧ a.occurrence check_dde4cba85065_24.first = .yes) ∧
      (b.applies check_dde4cba85065_24.second = .yes ∧ b.occurrence check_dde4cba85065_24.second = .yes) :=
  review_iff check_dde4cba85065_24 a b
example : tests check_dde4cba85065_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
