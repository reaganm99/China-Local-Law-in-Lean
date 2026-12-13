import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第四条（节选）　市、县（市、区)人民政府应当将城市市容和环境卫生事业纳入当地国民经济和社会发展规划，
将字限定与同案行为核对
-/
def check_aa906319a45d_4 : Rule :=
  ⟨"市、县（市、区)人民政府", false, .object, "城市市容和环境卫生事业", "纳入", "当地国民经济和社会发展规划"⟩
theorem rule_aa906319a45d_4 (e : Evidence) :
    review check_aa906319a45d_4 e = .matched ↔ confirmed check_aa906319a45d_4 e :=
  matched_iff check_aa906319a45d_4 e
example : tests check_aa906319a45d_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十九条（节选）　石油、化工及其他使用有机溶剂的化工企业，应当对管道、设备、贮罐进行日常维护、维修，
对字限定与同案行为核对
-/
def check_ccb20c851112_19 : Rule :=
  ⟨"石油、化工及其他使用有机溶剂的化工企业，", false, .regarding, "管道、设备、贮罐", "进行", "日常维护、维修"⟩
theorem rule_ccb20c851112_19 (e : Evidence) :
    review check_ccb20c851112_19 e = .matched ↔ confirmed check_ccb20c851112_19 e :=
  matched_iff check_ccb20c851112_19 e
example : tests check_ccb20c851112_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十条（节选）　建设项目的海绵城市建设工程档案资料，应当在竣工验收合格后三个月内报送城建档案管理机构。
在字限定与同案行为核对
-/
def check_cf90b48eede3_20 : Rule :=
  ⟨"建设项目的海绵城市建设工程档案资料，", false, .setting, "竣工验收合格后三个月内", "报送", "城建档案管理机构"⟩
theorem rule_cf90b48eede3_20 (e : Evidence) :
    review check_cf90b48eede3_20 e = .matched ↔ confirmed check_cf90b48eede3_20 e :=
  matched_iff check_cf90b48eede3_20 e
example : tests check_cf90b48eede3_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
