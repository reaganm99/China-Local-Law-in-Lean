import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十一条（节选）　河道整治需要占用的土地，由当地人民政府协调并依法办理用地手续；
组织实施主体
-/
def check_48c4a5102875_31 : Rule := ⟨"河道整治需要占用的土地，", "当地人民政府", .organize, "协调并依法办理用地手续", false, false⟩
theorem rule_48c4a5102875_31 (e : Evidence) :
    review check_48c4a5102875_31 e = .missing ↔ gap check_48c4a5102875_31 e :=
  gap_iff check_48c4a5102875_31 e
example : tests check_48c4a5102875_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十六条（节选）　南汀河干流采砂规划由市水行政部门编制，
制定编制主体
-/
def check_48c4a5102875_36 : Rule := ⟨"南汀河干流采砂规划", "市水行政部门", .prepare, "编制", false, false⟩
theorem rule_48c4a5102875_36 (e : Evidence) :
    review check_48c4a5102875_36 e = .missing ↔ gap check_48c4a5102875_36 e :=
  gap_iff check_48c4a5102875_36 e
example : tests check_48c4a5102875_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二条（节选）　栽培型古茶树由县（区）人民政府组织专家认定，
组织实施主体
-/
def check_b9e8f28ef4ae_2 : Rule := ⟨"栽培型古茶树", "县（区）人民政府", .organize, "组织专家认定", false, false⟩
theorem rule_b9e8f28ef4ae_2 (e : Evidence) :
    review check_b9e8f28ef4ae_2 e = .missing ↔ gap check_b9e8f28ef4ae_2 e :=
  gap_iff check_b9e8f28ef4ae_2 e
example : tests check_b9e8f28ef4ae_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十条（节选）　2.城市住宅小区有物业服务机构的，由物业服务机构负责，
办理管理主体
-/
def check_8ddda9670c42_20 : Rule := ⟨"2.城市住宅小区有物业服务机构的，", "物业服务机构", .administer, "负责", false, false⟩
theorem rule_8ddda9670c42_20 (e : Evidence) :
    review check_8ddda9670c42_20 e = .missing ↔ gap check_8ddda9670c42_20 e :=
  gap_iff check_8ddda9670c42_20 e
example : tests check_8ddda9670c42_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十一条（节选）　保护区的划定，由市、县（区）人民政府提出划定方案，
制定编制主体
-/
def check_4911e91e39dc_11 : Rule := ⟨"保护区的划定，", "市、县（区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_4911e91e39dc_11 (e : Evidence) :
    review check_4911e91e39dc_11 e = .missing ↔ gap check_4911e91e39dc_11 e :=
  gap_iff check_4911e91e39dc_11 e
example : tests check_4911e91e39dc_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
