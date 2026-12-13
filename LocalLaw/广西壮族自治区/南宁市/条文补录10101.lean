import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十条（节选）　政府管理的公园，除公园管理机构外，任何单位和个人未经市、县人民政府批准不得入驻。
单项禁止记录核对
-/
def check_53f630ee850d_20 : Rule :=
  ⟨"政府管理的公园，除公园管理机构外，任何单位和个人未经市、县人民政府批准", ["不得入驻"]⟩
theorem rule_53f630ee850d_20 (e : Evidence) :
    (review check_53f630ee850d_20 e = .noneOccurred ↔
      check_53f630ee850d_20.prohibitions ≠ [] ∧ e.scope check_53f630ee850d_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_53f630ee850d_20.prohibitions, e.occurred s = .no) ∧
    (review check_53f630ee850d_20 e = .prohibitedSeen ↔
      check_53f630ee850d_20.prohibitions ≠ [] ∧ e.scope check_53f630ee850d_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_53f630ee850d_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_53f630ee850d_20 e
example : tests check_53f630ee850d_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十三条（节选）　历史文化街区保护范围内经依法批准的街路巷的传统名称一般不得更名。
单项禁止记录核对
-/
def check_341b2698eb44_23 : Rule :=
  ⟨"历史文化街区保护范围内经依法批准的街路巷的传统名称一般", ["不得更名"]⟩
theorem rule_341b2698eb44_23 (e : Evidence) :
    (review check_341b2698eb44_23 e = .noneOccurred ↔
      check_341b2698eb44_23.prohibitions ≠ [] ∧ e.scope check_341b2698eb44_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_341b2698eb44_23.prohibitions, e.occurred s = .no) ∧
    (review check_341b2698eb44_23 e = .prohibitedSeen ↔
      check_341b2698eb44_23.prohibitions ≠ [] ∧ e.scope check_341b2698eb44_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_341b2698eb44_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_341b2698eb44_23 e
example : tests check_341b2698eb44_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十一条（节选）　自然保护小区以生态保护为主，除生态保护修复工程和不损害生态系统的生产生活设施改造外，禁止其他开发建设，禁止引进外来物种。
并列禁止记录核对
-/
def check_594d0714b7a3_21 : Rule :=
  ⟨"自然保护小区以生态保护为主，除生态保护修复工程和不损害生态系统的生产生活设施改造外，", ["禁止其他开发建设", "禁止引进外来物种"]⟩
theorem rule_594d0714b7a3_21 (e : Evidence) :
    (review check_594d0714b7a3_21 e = .noneOccurred ↔
      check_594d0714b7a3_21.prohibitions ≠ [] ∧ e.scope check_594d0714b7a3_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_594d0714b7a3_21.prohibitions, e.occurred s = .no) ∧
    (review check_594d0714b7a3_21 e = .prohibitedSeen ↔
      check_594d0714b7a3_21.prohibitions ≠ [] ∧ e.scope check_594d0714b7a3_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_594d0714b7a3_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_594d0714b7a3_21 e
example : tests check_594d0714b7a3_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十三条（节选）　清真食品生产经营场所的字号、招牌以及清真食品名称、包装和宣传广告用语等，不得含有具有清真饮食习惯的少数民族禁忌的语言、文字或者图像。
单项禁止记录核对
-/
def check_5663b490f8fb_13 : Rule :=
  ⟨"清真食品生产经营场所的字号、招牌以及清真食品名称、包装和宣传广告用语等，", ["不得含有具有清真饮食习惯的少数民族禁忌的语言、文字或者图像"]⟩
theorem rule_5663b490f8fb_13 (e : Evidence) :
    (review check_5663b490f8fb_13 e = .noneOccurred ↔
      check_5663b490f8fb_13.prohibitions ≠ [] ∧ e.scope check_5663b490f8fb_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5663b490f8fb_13.prohibitions, e.occurred s = .no) ∧
    (review check_5663b490f8fb_13 e = .prohibitedSeen ↔
      check_5663b490f8fb_13.prohibitions ≠ [] ∧ e.scope check_5663b490f8fb_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5663b490f8fb_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_5663b490f8fb_13 e
example : tests check_5663b490f8fb_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十五条（节选）　火车在城市市区范围内行驶，禁止使用汽笛。
单项禁止记录核对
-/
def check_19822b9404c3_25 : Rule :=
  ⟨"火车在城市市区范围内行驶，", ["禁止使用汽笛"]⟩
theorem rule_19822b9404c3_25 (e : Evidence) :
    (review check_19822b9404c3_25 e = .noneOccurred ↔
      check_19822b9404c3_25.prohibitions ≠ [] ∧ e.scope check_19822b9404c3_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_19822b9404c3_25.prohibitions, e.occurred s = .no) ∧
    (review check_19822b9404c3_25 e = .prohibitedSeen ↔
      check_19822b9404c3_25.prohibitions ≠ [] ∧ e.scope check_19822b9404c3_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_19822b9404c3_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_19822b9404c3_25 e
example : tests check_19822b9404c3_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
