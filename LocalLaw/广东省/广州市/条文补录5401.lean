import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十二条（节选）　任何单位和个人都可以向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议。
并列主体许可核对
-/
def check_c864b564e634_12 : Rule := ⟨"任何单位和个人都可以", .unit, .permission, "向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_c864b564e634_12 (e : Evidence) (p : Party) :
    review check_c864b564e634_12 e p = .excepted ↔ named check_c864b564e634_12 p ∧
      (e check_c864b564e634_12).scope = .yes ∧ (e check_c864b564e634_12).exception p = .yes :=
  exception_iff check_c864b564e634_12 e p
example : tests check_c864b564e634_12 =
    [.permission, .permission, .differentParty, .permission, .permission, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第四条（节选）　任何单位和个人不得在网络交易平台、商品交易市场或者其他场所以食用为目的交易、运输、寄递、储存禁止食用的野生动物及其制品。
并列主体禁令核对
-/
def check_3a5b581ffc8d_4 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在网络交易平台、商品交易市场或者其他场所以食用为目的交易、运输、寄递、储存禁止食用的野生动物及其制品"⟩
theorem rule_3a5b581ffc8d_4 (e : Evidence) (p : Party) :
    review check_3a5b581ffc8d_4 e p = .excepted ↔ named check_3a5b581ffc8d_4 p ∧
      (e check_3a5b581ffc8d_4).scope = .yes ∧ (e check_3a5b581ffc8d_4).exception p = .yes :=
  exception_iff check_3a5b581ffc8d_4 e p
example : tests check_3a5b581ffc8d_4 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第七条（节选）　任何单位和个人不得发布含有宣传、诱导食用禁止食用的野生动物及其制品内容的广告。
并列主体禁令核对
-/
def check_3a5b581ffc8d_7 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "发布含有宣传、诱导食用禁止食用的野生动物及其制品内容的广告"⟩
theorem rule_3a5b581ffc8d_7 (e : Evidence) (p : Party) :
    review check_3a5b581ffc8d_7 e p = .excepted ↔ named check_3a5b581ffc8d_7 p ∧
      (e check_3a5b581ffc8d_7).scope = .yes ∧ (e check_3a5b581ffc8d_7).exception p = .yes :=
  exception_iff check_3a5b581ffc8d_7 e p
example : tests check_3a5b581ffc8d_7 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
