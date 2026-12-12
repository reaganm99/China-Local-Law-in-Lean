import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第二十八条（节选）　企业使用或者生产列入国家建筑垃圾综合利用鼓励名录的技术、工艺、设备或者产品的，按照国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_409349986b61_28 : Rule :=
  ⟨"企业使用或者生产列入国家建筑垃圾综合利用鼓励名录的技术、工艺、设备或者产品的，", "按照国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_409349986b61_28 (e : Evidence) :
    review check_409349986b61_28 e = .conforms ↔ aligned check_409349986b61_28 e :=
  aligned_iff check_409349986b61_28 e
example : tests check_409349986b61_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产保护活动，对在非物质文化遗产保护工作中做出显著贡献的组织和个人，依照国家、自治区有关规定予以表彰奖励。
两类引用要求核对
-/
def check_7554250bfca3_8 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织参与非物质文化遗产保护活动，对在非物质文化遗产保护工作中做出显著贡献的组织和个人，", "依照国家、自治区有关规定", .national, (some .regional), "予以表彰奖励"⟩
theorem rule_7554250bfca3_8 (e : Evidence) :
    review check_7554250bfca3_8 e = .conforms ↔ aligned check_7554250bfca3_8 e :=
  aligned_iff check_7554250bfca3_8 e
example : tests check_7554250bfca3_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
