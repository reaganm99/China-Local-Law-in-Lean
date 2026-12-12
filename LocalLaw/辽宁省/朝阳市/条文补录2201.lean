import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第十一条（节选）　暂不具备转运条件的偏远乡村，由县人民政府统筹协调处理。
组织实施主体
-/
def check_2d3b9e49639d_11 : Rule := ⟨"暂不具备转运条件的偏远乡村，", "县人民政府", .organize, "统筹协调处理", false, false⟩
theorem rule_2d3b9e49639d_11 (e : Evidence) :
    review check_2d3b9e49639d_11 e = .missing ↔ gap check_2d3b9e49639d_11 e :=
  gap_iff check_2d3b9e49639d_11 e
example : tests check_2d3b9e49639d_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六十一条（节选）　对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由常务委员会裁决。
决定审批主体
-/
def check_a4c7a87c16d3_61 : Rule := ⟨"对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "常务委员会", .decide, "裁决", false, false⟩
theorem rule_a4c7a87c16d3_61 (e : Evidence) :
    review check_a4c7a87c16d3_61 e = .missing ↔ gap check_a4c7a87c16d3_61 e :=
  gap_iff check_a4c7a87c16d3_61 e
example : tests check_a4c7a87c16d3_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十六条（节选）　热费救助补贴具体办法由市、县（市）区人民政府制定。
制定编制主体
-/
def check_61d3247671f5_26 : Rule := ⟨"热费救助补贴具体办法", "市、县（市）区人民政府", .prepare, "制定", false, false⟩
theorem rule_61d3247671f5_26 (e : Evidence) :
    review check_61d3247671f5_26 e = .missing ↔ gap check_61d3247671f5_26 e :=
  gap_iff check_61d3247671f5_26 e
example : tests check_61d3247671f5_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十条（节选）　资本金存储、监督管理的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_40da93d32d88_10 : Rule := ⟨"资本金存储、监督管理的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_40da93d32d88_10 (e : Evidence) :
    review check_40da93d32d88_10 e = .missing ↔ gap check_40da93d32d88_10 e :=
  gap_iff check_40da93d32d88_10 e
example : tests check_40da93d32d88_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第六条（节选）　历史遗留矿山由矿山所在地县人民政府承担修复责任。
办理管理主体
-/
def check_727bdd820ceb_6 : Rule := ⟨"历史遗留矿山", "矿山所在地县人民政府", .administer, "承担修复责任", false, false⟩
theorem rule_727bdd820ceb_6 (e : Evidence) :
    review check_727bdd820ceb_6 e = .missing ↔ gap check_727bdd820ceb_6 e :=
  gap_iff check_727bdd820ceb_6 e
example : tests check_727bdd820ceb_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
