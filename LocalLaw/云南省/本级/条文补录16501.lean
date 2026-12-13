import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十条（节选）　燃气经营企业、燃气用户未及时消除隐患可能严重威胁公共安全的，有关部门应当依法采取措施，及时组织消除隐患，有关单位和个人应当予以配合。
并列分句核对义务与义务
-/
def check_945afbc0a546_50 : Rule :=
  ⟨⟨"燃气经营企业、燃气用户未及时消除隐患可能严重威胁公共安全的，有关部门", .duty, "依法采取措施，及时组织消除隐患"⟩, ⟨"有关单位和个人", .duty, "予以配合"⟩⟩
theorem rule_945afbc0a546_50 (a b : Evidence) :
    review check_945afbc0a546_50 a b =
      (interpret check_945afbc0a546_50.first.mode .yes, interpret check_945afbc0a546_50.second.mode .yes) ↔
      (a.applies check_945afbc0a546_50.first = .yes ∧ a.occurrence check_945afbc0a546_50.first = .yes) ∧
      (b.applies check_945afbc0a546_50.second = .yes ∧ b.occurrence check_945afbc0a546_50.second = .yes) :=
  review_iff check_945afbc0a546_50 a b
example : tests check_945afbc0a546_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十四条（节选）　绿色发展区已建成的矿山企业，应当严格管控，提升环保标准，实现污水零排放，不得扩大原有规模。
并列分句核对义务与禁止
-/
def check_aa0082819e1f_24 : Rule :=
  ⟨⟨"绿色发展区已建成的矿山企业，", .duty, "严格管控，提升环保标准，实现污水零排放"⟩, ⟨"", .ban, "扩大原有规模"⟩⟩
theorem rule_aa0082819e1f_24 (a b : Evidence) :
    review check_aa0082819e1f_24 a b =
      (interpret check_aa0082819e1f_24.first.mode .yes, interpret check_aa0082819e1f_24.second.mode .yes) ↔
      (a.applies check_aa0082819e1f_24.first = .yes ∧ a.occurrence check_aa0082819e1f_24.first = .yes) ∧
      (b.applies check_aa0082819e1f_24.second = .yes ∧ b.occurrence check_aa0082819e1f_24.second = .yes) :=
  review_iff check_aa0082819e1f_24 a b
example : tests check_aa0082819e1f_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
