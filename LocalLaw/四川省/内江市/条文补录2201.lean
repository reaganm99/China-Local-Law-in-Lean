import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十五条（节选）　报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_0ce8f41ab7e1_65 : Rule := ⟨"报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_0ce8f41ab7e1_65 (e : Evidence) :
    review check_0ce8f41ab7e1_65 e = .missing ↔ gap check_0ce8f41ab7e1_65 e :=
  gap_iff check_0ce8f41ab7e1_65 e
example : tests check_0ce8f41ab7e1_65 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十五条（节选）　具体监督管理办法由市人民政府制定。
制定编制主体
-/
def check_01d02694f337_15 : Rule := ⟨"具体监督管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_01d02694f337_15 (e : Evidence) :
    review check_01d02694f337_15 e = .missing ↔ gap check_01d02694f337_15 e :=
  gap_iff check_01d02694f337_15 e
example : tests check_01d02694f337_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第七条（节选）　责任区制度实施办法由市人民政府制定。
制定编制主体
-/
def check_3a2a65458642_7 : Rule := ⟨"责任区制度实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3a2a65458642_7 (e : Evidence) :
    review check_3a2a65458642_7 e = .missing ↔ gap check_3a2a65458642_7 e :=
  gap_iff check_3a2a65458642_7 e
example : tests check_3a2a65458642_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十条（节选）　没有使用人的，由石窟石刻保护管理机构负责依法对其进行修缮、保养。
办理管理主体
-/
def check_6023f0a55c06_10 : Rule := ⟨"没有使用人的，", "石窟石刻保护管理机构", .administer, "负责依法对其进行修缮、保养", false, false⟩
theorem rule_6023f0a55c06_10 (e : Evidence) :
    review check_6023f0a55c06_10 e = .missing ↔ gap check_6023f0a55c06_10 e :=
  gap_iff check_6023f0a55c06_10 e
example : tests check_6023f0a55c06_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十五条（节选）　对石窟石刻的修缮、迁移、重建，由取得文物保护工程资质证书的单位承担。
办理管理主体
-/
def check_6023f0a55c06_15 : Rule := ⟨"对石窟石刻的修缮、迁移、重建，", "取得文物保护工程资质证书的单位", .administer, "承担", false, false⟩
theorem rule_6023f0a55c06_15 (e : Evidence) :
    review check_6023f0a55c06_15 e = .missing ↔ gap check_6023f0a55c06_15 e :=
  gap_iff check_6023f0a55c06_15 e
example : tests check_6023f0a55c06_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
