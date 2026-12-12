import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十二条（节选）　任何单位和个人都有权向有关单位检举揭发房地产交易中的违法行为。
并列主体权利核对
-/
def check_3134aba95732_12 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "向有关单位检举揭发房地产交易中的违法行为"⟩
theorem rule_3134aba95732_12 (e : Evidence) (p : Party) :
    review check_3134aba95732_12 e p = .excepted ↔ named check_3134aba95732_12 p ∧
      (e check_3134aba95732_12).scope = .yes ∧ (e check_3134aba95732_12).exception p = .yes :=
  exception_iff check_3134aba95732_12 e p
example : tests check_3134aba95732_12 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十一条（节选）　任何单位和个人不得擅自变更电力发展规划、电力设施空间布局专项规划；
并列主体禁令核对
-/
def check_b06286f3bb1d_11 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "擅自变更电力发展规划、电力设施空间布局专项规划"⟩
theorem rule_b06286f3bb1d_11 (e : Evidence) (p : Party) :
    review check_b06286f3bb1d_11 e p = .excepted ↔ named check_b06286f3bb1d_11 p ∧
      (e check_b06286f3bb1d_11).scope = .yes ∧ (e check_b06286f3bb1d_11).exception p = .yes :=
  exception_iff check_b06286f3bb1d_11 e p
example : tests check_b06286f3bb1d_11 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五条（节选）　任何单位和个人都有权对损害消费者合法权益的行为进行监督。
并列主体权利核对
-/
def check_eb3019d1c5c5_5 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对损害消费者合法权益的行为进行监督"⟩
theorem rule_eb3019d1c5c5_5 (e : Evidence) (p : Party) :
    review check_eb3019d1c5c5_5 e p = .excepted ↔ named check_eb3019d1c5c5_5 p ∧
      (e check_eb3019d1c5c5_5).scope = .yes ∧ (e check_eb3019d1c5c5_5).exception p = .yes :=
  exception_iff check_eb3019d1c5c5_5 e p
example : tests check_eb3019d1c5c5_5 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三十六条（节选）　任何单位和个人都有依法保护红色资源的义务，
并列主体义务核对
-/
def check_e62c607305a7_36 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护红色资源"⟩
theorem rule_e62c607305a7_36 (e : Evidence) (p : Party) :
    review check_e62c607305a7_36 e p = .excepted ↔ named check_e62c607305a7_36 p ∧
      (e check_e62c607305a7_36).scope = .yes ∧ (e check_e62c607305a7_36).exception p = .yes :=
  exception_iff check_e62c607305a7_36 e p
example : tests check_e62c607305a7_36 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
