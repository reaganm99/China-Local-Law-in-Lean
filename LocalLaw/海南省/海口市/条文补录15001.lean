import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第十六条（节选）　集中租房作为集体宿舍的不得影响他人正常生活，承租单位管理人员应当对影响他人正常生活的行为予以及时制止。
同句分段核对禁止与义务
-/
def check_817aa7a2d896_16 : Rule :=
  ⟨⟨"集中租房作为集体宿舍的", .ban, "影响他人正常生活"⟩, ⟨"承租单位管理人员", .duty, "对影响他人正常生活的行为予以及时制止"⟩⟩
theorem rule_817aa7a2d896_16 (a b : Evidence) :
    review check_817aa7a2d896_16 a b =
      (interpret check_817aa7a2d896_16.first.mode .yes, interpret check_817aa7a2d896_16.second.mode .yes) ↔
      (a.applies check_817aa7a2d896_16.first = .yes ∧ a.occurrence check_817aa7a2d896_16.first = .yes) ∧
      (b.applies check_817aa7a2d896_16.second = .yes ∧ b.occurrence check_817aa7a2d896_16.second = .yes) :=
  review_iff check_817aa7a2d896_16 a b
example : tests check_817aa7a2d896_16 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
