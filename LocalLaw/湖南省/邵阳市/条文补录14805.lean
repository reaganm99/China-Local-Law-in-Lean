import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第九条（节选）　跨越、穿越村道及作为村道管理的乡村公路修建桥梁、渡槽或者架设、埋设管线等设施的，以及在其公路保护用地范围内架设、埋设管线、电缆等设施的，应当与村（居）委会协商并取得其同意；所修建、架设或者埋设的设施应当符合公路工程技术标准的要求。
同句分段核对义务与义务
-/
def check_193bcf9ccfb6_9 : Rule :=
  ⟨⟨"跨越、穿越村道及作为村道管理的乡村公路修建桥梁、渡槽或者架设、埋设管线等设施的，以及在其公路保护用地范围内架设、埋设管线、电缆等设施的，", .duty, "与村（居）委会协商并取得其同意"⟩, ⟨"所修建、架设或者埋设的设施", .duty, "符合公路工程技术标准的要求"⟩⟩
theorem rule_193bcf9ccfb6_9 (a b : Evidence) :
    review check_193bcf9ccfb6_9 a b =
      (interpret check_193bcf9ccfb6_9.first.mode .yes, interpret check_193bcf9ccfb6_9.second.mode .yes) ↔
      (a.applies check_193bcf9ccfb6_9.first = .yes ∧ a.occurrence check_193bcf9ccfb6_9.first = .yes) ∧
      (b.applies check_193bcf9ccfb6_9.second = .yes ∧ b.occurrence check_193bcf9ccfb6_9.second = .yes) :=
  review_iff check_193bcf9ccfb6_9 a b
example : tests check_193bcf9ccfb6_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
