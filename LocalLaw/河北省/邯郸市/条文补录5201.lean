import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第三十六条（节选）　城市更新项目涉及土地出让的，依据法律规定采取公开招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）或者协议出让方式办理供地手续。
单类引用要求核对
-/
def check_6e7ba13f4f1d_36 : Rule :=
  ⟨"城市更新项目涉及土地出让的，", "依据法律规定", .laws, none, "采取公开招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）或者协议出让方式办理供地手续"⟩
theorem rule_6e7ba13f4f1d_36 (e : Evidence) :
    review check_6e7ba13f4f1d_36 e = .conforms ↔ aligned check_6e7ba13f4f1d_36 e :=
  aligned_iff check_6e7ba13f4f1d_36 e
example : tests check_6e7ba13f4f1d_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第一条（节选）　为加强对基本农田的特殊保护，保障农业生产和国民经济持续稳定发展，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_057d1334abd3_1 : Rule :=
  ⟨"为加强对基本农田的特殊保护，保障农业生产和国民经济持续稳定发展，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_057d1334abd3_1 (e : Evidence) :
    review check_057d1334abd3_1 e = .conforms ↔ aligned check_057d1334abd3_1 e :=
  aligned_iff check_057d1334abd3_1 e
example : tests check_057d1334abd3_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十五条（节选）　各级人民政府应当对蓄滞洪区安全建设予以扶持，蓄滞洪后，应当依照国家规定予以补偿或者救助。
单类引用要求核对
-/
def check_2870ed6439a8_25 : Rule :=
  ⟨"各级人民政府应当对蓄滞洪区安全建设予以扶持，蓄滞洪后，应当", "依照国家规定", .national, none, "予以补偿或者救助"⟩
theorem rule_2870ed6439a8_25 (e : Evidence) :
    review check_2870ed6439a8_25 e = .conforms ↔ aligned check_2870ed6439a8_25 e :=
  aligned_iff check_2870ed6439a8_25 e
example : tests check_2870ed6439a8_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
