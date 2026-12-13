import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十三条（节选）　学校、家庭应当加强未成年人的道路交通安全教育，公安机关交通管理部门应当与学校建立协同共管机制，引导其遵守文明交通规则。
并列分句核对义务与义务
-/
def check_d722b24661b9_23 : Rule :=
  ⟨⟨"学校、家庭", .duty, "加强未成年人的道路交通安全教育"⟩, ⟨"公安机关交通管理部门", .duty, "与学校建立协同共管机制，引导其遵守文明交通规则"⟩⟩
theorem rule_d722b24661b9_23 (a b : Evidence) :
    review check_d722b24661b9_23 a b =
      (interpret check_d722b24661b9_23.first.mode .yes, interpret check_d722b24661b9_23.second.mode .yes) ↔
      (a.applies check_d722b24661b9_23.first = .yes ∧ a.occurrence check_d722b24661b9_23.first = .yes) ∧
      (b.applies check_d722b24661b9_23.second = .yes ∧ b.occurrence check_d722b24661b9_23.second = .yes) :=
  review_iff check_d722b24661b9_23 a b
example : tests check_d722b24661b9_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
