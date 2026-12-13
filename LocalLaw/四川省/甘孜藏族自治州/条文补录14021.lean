import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十条（节选）　县（市）人民政府应当按照国家和省、州相关要求在传统村落主要入口统一设置传统村落的保护标志，确定的各类保护对象应当实行挂牌保护。
同句分段核对义务与义务
-/
def check_1a9fd1a0ccfc_20 : Rule :=
  ⟨⟨"县（市）人民政府", .duty, "按照国家和省、州相关要求在传统村落主要入口统一设置传统村落的保护标志"⟩, ⟨"确定的各类保护对象", .duty, "实行挂牌保护"⟩⟩
theorem rule_1a9fd1a0ccfc_20 (a b : Evidence) :
    review check_1a9fd1a0ccfc_20 a b =
      (interpret check_1a9fd1a0ccfc_20.first.mode .yes, interpret check_1a9fd1a0ccfc_20.second.mode .yes) ↔
      (a.applies check_1a9fd1a0ccfc_20.first = .yes ∧ a.occurrence check_1a9fd1a0ccfc_20.first = .yes) ∧
      (b.applies check_1a9fd1a0ccfc_20.second = .yes ∧ b.occurrence check_1a9fd1a0ccfc_20.second = .yes) :=
  review_iff check_1a9fd1a0ccfc_20 a b
example : tests check_1a9fd1a0ccfc_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
