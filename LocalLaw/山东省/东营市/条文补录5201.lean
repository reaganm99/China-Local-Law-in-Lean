import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三十七条（节选）　鼓励社会力量对全民健身事业进行捐赠和赞助，符合减免税条件的，按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_0bd4a23a317b_37 : Rule :=
  ⟨"鼓励社会力量对全民健身事业进行捐赠和赞助，符合减免税条件的，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_0bd4a23a317b_37 (e : Evidence) :
    review check_0bd4a23a317b_37 e = .conforms ↔ aligned check_0bd4a23a317b_37 e :=
  aligned_iff check_0bd4a23a317b_37 e
example : tests check_0bd4a23a317b_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十九条（节选）　湿地经依法确定为国家公园、自然保护区或者自然公园的，依照有关法律、法规的规定进行保护和管理。
两类引用要求核对
-/
def check_68bcc2768834_19 : Rule :=
  ⟨"湿地经依法确定为国家公园、自然保护区或者自然公园的，", "依照有关法律、法规的规定", .laws, (some .regulations), "进行保护和管理"⟩
theorem rule_68bcc2768834_19 (e : Evidence) :
    review check_68bcc2768834_19 e = .conforms ↔ aligned check_68bcc2768834_19 e :=
  aligned_iff check_68bcc2768834_19 e
example : tests check_68bcc2768834_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
