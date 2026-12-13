import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十六条（节选）　公园内建设项目，建设单位应当对其建设范围内的文物、古树名木实施保护，
对字限定与同案行为核对
-/
def check_91a3e2e534f7_26 : Rule :=
  ⟨"公园内建设项目，建设单位", false, .regarding, "其建设范围内的文物、古树名木", "实施", "保护"⟩
theorem rule_91a3e2e534f7_26 (e : Evidence) :
    review check_91a3e2e534f7_26 e = .matched ↔ confirmed check_91a3e2e534f7_26 e :=
  matched_iff check_91a3e2e534f7_26 e
example : tests check_91a3e2e534f7_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第十七条（节选）　出租汽车经营企业应当将投入运营的车辆列入企业固定资产和会计核算。
将字限定与同案行为核对
-/
def check_eb2336caf7cb_17 : Rule :=
  ⟨"出租汽车经营企业", false, .object, "投入运营的车辆", "列入", "企业固定资产和会计核算"⟩
theorem rule_eb2336caf7cb_17 (e : Evidence) :
    review check_eb2336caf7cb_17 e = .matched ↔ confirmed check_eb2336caf7cb_17 e :=
  matched_iff check_eb2336caf7cb_17 e
example : tests check_eb2336caf7cb_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十六条（节选）　经营者应当为乘客提供方便、及时、安全、文明的客运服务，
为字限定与同案行为核对
-/
def check_eb2336caf7cb_26 : Rule :=
  ⟨"经营者", false, .forParty, "乘客", "提供", "方便、及时、安全、文明的客运服务"⟩
theorem rule_eb2336caf7cb_26 (e : Evidence) :
    review check_eb2336caf7cb_26 e = .matched ↔ confirmed check_eb2336caf7cb_26 e :=
  matched_iff check_eb2336caf7cb_26 e
example : tests check_eb2336caf7cb_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十四条（节选）　公园、商场、机场、车站、广场、码头、自然保护区、旅游景点等各类公共场所的经营管理单位，应当在所辖范围内建立科普宣传栏，
在字限定与同案行为核对
-/
def check_beea3571e9a6_24 : Rule :=
  ⟨"公园、商场、机场、车站、广场、码头、自然保护区、旅游景点等各类公共场所的经营管理单位，", false, .setting, "所辖范围内", "建立", "科普宣传栏"⟩
theorem rule_beea3571e9a6_24 (e : Evidence) :
    review check_beea3571e9a6_24 e = .matched ↔ confirmed check_beea3571e9a6_24 e :=
  matched_iff check_beea3571e9a6_24 e
example : tests check_beea3571e9a6_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
