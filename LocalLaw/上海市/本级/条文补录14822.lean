import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十条（节选）　任何单位和个人不得发行、征订、附送、散发或者展示含有法律、行政法规和国家有关规定禁止内容的出版物、出版物宣传资料。
并列主体禁令核对
-/
def check_d51453dc2516_20 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "发行、征订、附送、散发或者展示含有法律、行政法规和国家有关规定禁止内容的出版物、出版物宣传资料"⟩
theorem rule_d51453dc2516_20 (e : Evidence) (p : Party) :
    review check_d51453dc2516_20 e p = .excepted ↔ named check_d51453dc2516_20 p ∧
      (e check_d51453dc2516_20).scope = .yes ∧ (e check_d51453dc2516_20).exception p = .yes :=
  exception_iff check_d51453dc2516_20 e p
example : tests check_d51453dc2516_20 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
