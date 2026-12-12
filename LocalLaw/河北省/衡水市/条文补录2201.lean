import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十条（节选）　居住区实行物业管理的，由物业服务企业负责。
办理管理主体
-/
def check_9967c2792ecc_10 : Rule := ⟨"居住区实行物业管理的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_9967c2792ecc_10 (e : Evidence) :
    review check_9967c2792ecc_10 e = .missing ↔ gap check_9967c2792ecc_10 e :=
  gap_iff check_9967c2792ecc_10 e
example : tests check_9967c2792ecc_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四十八条（节选）　未达到引入市场化物业管理条件的住宅小区，由街道办事处（乡镇人民政府）组织实施环境卫生、秩序维护等基本物业服务，
组织实施主体
-/
def check_56d1cfab6dd6_48 : Rule := ⟨"未达到引入市场化物业管理条件的住宅小区，", "街道办事处（乡镇人民政府）组织", .organize, "实施环境卫生、秩序维护等基本物业服务", false, false⟩
theorem rule_56d1cfab6dd6_48 (e : Evidence) :
    review check_56d1cfab6dd6_48 e = .missing ↔ gap check_56d1cfab6dd6_48 e :=
  gap_iff check_56d1cfab6dd6_48 e
example : tests check_56d1cfab6dd6_48 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十条（节选）　对在节约用水工作中作出突出贡献和取得显著成绩的单位和个人，由市、县级人民政府给予奖励。
办理管理主体
-/
def check_3c866d3e024b_10 : Rule := ⟨"对在节约用水工作中作出突出贡献和取得显著成绩的单位和个人，", "市、县级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_3c866d3e024b_10 (e : Evidence) :
    review check_3c866d3e024b_10 e = .missing ↔ gap check_3c866d3e024b_10 e :=
  gap_iff check_3c866d3e024b_10 e
example : tests check_3c866d3e024b_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
