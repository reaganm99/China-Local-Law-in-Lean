import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_6debdb6cee23_66 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_6debdb6cee23_66 (e : Evidence) :
    review check_6debdb6cee23_66 e = .missing ↔ gap check_6debdb6cee23_66 e :=
  gap_iff check_6debdb6cee23_66 e
example : tests check_6debdb6cee23_66 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十六条（节选）　南广河流域水电站、水库、水闸和其他拦河工程坝（闸）前的漂浮物、影响水环境的水生植物、有害藻类，由水利水电工程经营管理单位负责打捞、清运和无害化处置。
办理管理主体
-/
def check_3e0cae0666fa_26 : Rule := ⟨"南广河流域水电站、水库、水闸和其他拦河工程坝（闸）前的漂浮物、影响水环境的水生植物、有害藻类，", "水利水电工程经营管理单位", .administer, "负责打捞、清运和无害化处置", false, false⟩
theorem rule_3e0cae0666fa_26 (e : Evidence) :
    review check_3e0cae0666fa_26 e = .missing ↔ gap check_3e0cae0666fa_26 e :=
  gap_iff check_3e0cae0666fa_26 e
example : tests check_3e0cae0666fa_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
