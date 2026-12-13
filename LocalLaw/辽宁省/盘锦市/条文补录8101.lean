import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第十八条（节选）　建设单位应当与物业服务企业签订承接查验协议。
与字限定与同案行为核对
-/
def check_7ec2117abf3f_18 : Rule :=
  ⟨"建设单位", false, .withParty, "物业服务企业", "签订", "承接查验协议"⟩
theorem rule_7ec2117abf3f_18 (e : Evidence) :
    review check_7ec2117abf3f_18 e = .matched ↔ confirmed check_7ec2117abf3f_18 e :=
  matched_iff check_7ec2117abf3f_18 e
example : tests check_7ec2117abf3f_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第二十六条（节选）　文明单位、文明村镇、文明家庭、文明校园等精神文明创建活动，应当将生活垃圾分类的实施纳入评选标准。
将字限定与同案行为核对
-/
def check_89320eefb500_26 : Rule :=
  ⟨"文明单位、文明村镇、文明家庭、文明校园等精神文明创建活动，", false, .object, "生活垃圾分类的实施", "纳入", "评选标准"⟩
theorem rule_89320eefb500_26 (e : Evidence) :
    review check_89320eefb500_26 e = .matched ↔ confirmed check_89320eefb500_26 e :=
  matched_iff check_89320eefb500_26 e
example : tests check_89320eefb500_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第三十一条（节选）　物业服务合同（含前期物业服务合同）应当对生活垃圾分类相关内容进行约定。
对字限定与同案行为核对
-/
def check_89320eefb500_31 : Rule :=
  ⟨"物业服务合同（含前期物业服务合同）", false, .regarding, "生活垃圾分类相关内容", "进行", "约定"⟩
theorem rule_89320eefb500_31 (e : Evidence) :
    review check_89320eefb500_31 e = .matched ↔ confirmed check_89320eefb500_31 e :=
  matched_iff check_89320eefb500_31 e
example : tests check_89320eefb500_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十八条（节选）　市、县（区）人民政府应当将节约用水工作所需经费列入财政预算，
将字限定与同案行为核对
-/
def check_53638b5fc022_28 : Rule :=
  ⟨"市、县（区）人民政府", false, .object, "节约用水工作所需经费", "列入", "财政预算"⟩
theorem rule_53638b5fc022_28 (e : Evidence) :
    review check_53638b5fc022_28 e = .matched ↔ confirmed check_53638b5fc022_28 e :=
  matched_iff check_53638b5fc022_28 e
example : tests check_53638b5fc022_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
