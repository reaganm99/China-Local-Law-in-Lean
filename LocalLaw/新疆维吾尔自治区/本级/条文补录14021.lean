import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十三条（节选）　公路建设工程项目试运营期满后，建设单位应当向交通运输主管部门申请竣工验收。
向字限定与同案行为核对
-/
def check_296239ff5565_13 : Rule :=
  ⟨"公路建设工程项目试运营期满后，建设单位", false, .toward, "交通运输主管部门", "申请", "竣工验收"⟩
theorem rule_296239ff5565_13 (e : Evidence) :
    review check_296239ff5565_13 e = .matched ↔ confirmed check_296239ff5565_13 e :=
  matched_iff check_296239ff5565_13 e
example : tests check_296239ff5565_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十三条（节选）　以在建房屋设定抵押的，登记机构应当向抵押人和抵押权人出具登记证明；
向字限定与同案行为核对
-/
def check_9305dbd0e8f0_43 : Rule :=
  ⟨"以在建房屋设定抵押的，登记机构", false, .toward, "抵押人和抵押权人", "出具", "登记证明"⟩
theorem rule_9305dbd0e8f0_43 (e : Evidence) :
    review check_9305dbd0e8f0_43 e = .matched ↔ confirmed check_9305dbd0e8f0_43 e :=
  matched_iff check_9305dbd0e8f0_43 e
example : tests check_9305dbd0e8f0_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十三条（节选）　有关水行政主管部门或者流域管理机构应当对水功能区的水质状况进行监测，
对字限定与同案行为核对
-/
def check_8786994bacf9_33 : Rule :=
  ⟨"有关水行政主管部门或者流域管理机构", false, .regarding, "水功能区的水质状况", "进行", "监测"⟩
theorem rule_8786994bacf9_33 (e : Evidence) :
    review check_8786994bacf9_33 e = .matched ↔ confirmed check_8786994bacf9_33 e :=
  matched_iff check_8786994bacf9_33 e
example : tests check_8786994bacf9_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十八条（节选）　重点区域内的州、市（地）、县（市、区）人民政府生态环境主管部门应当与兵团所属师市生态环境机构建立区域沟通协调机制，
与字限定与同案行为核对
-/
def check_651d17aa03ad_58 : Rule :=
  ⟨"重点区域内的州、市（地）、县（市、区）人民政府生态环境主管部门", false, .withParty, "兵团所属师市生态环境机构", "建立", "区域沟通协调机制"⟩
theorem rule_651d17aa03ad_58 (e : Evidence) :
    review check_651d17aa03ad_58 e = .matched ↔ confirmed check_651d17aa03ad_58 e :=
  matched_iff check_651d17aa03ad_58 e
example : tests check_651d17aa03ad_58 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第六条（节选）　从事水产养殖的单位和个人应当向县级以上人民政府渔业行政主管部门提出使用全民所有的养殖水域、滩涂的申请，
向字限定与同案行为核对
-/
def check_671a464ead47_6 : Rule :=
  ⟨"从事水产养殖的单位和个人", false, .toward, "县级以上人民政府渔业行政主管部门", "提出", "使用全民所有的养殖水域、滩涂的申请"⟩
theorem rule_671a464ead47_6 (e : Evidence) :
    review check_671a464ead47_6 e = .matched ↔ confirmed check_671a464ead47_6 e :=
  matched_iff check_671a464ead47_6 e
example : tests check_671a464ead47_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十三条（节选）　综合经营的商场、超市、集贸市场、宾馆等设置的食用清真食品饮食习惯民族的禁忌食品或者物品的摊位、柜台，应当与清真食品的摊位、柜台保持适当距离，
与字限定与同案行为核对
-/
def check_570a15be391c_13 : Rule :=
  ⟨"综合经营的商场、超市、集贸市场、宾馆等设置的食用清真食品饮食习惯民族的禁忌食品或者物品的摊位、柜台，", false, .withParty, "清真食品的摊位、柜台", "保持", "适当距离"⟩
theorem rule_570a15be391c_13 (e : Evidence) :
    review check_570a15be391c_13 e = .matched ↔ confirmed check_570a15be391c_13 e :=
  matched_iff check_570a15be391c_13 e
example : tests check_570a15be391c_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十七条（节选）　探矿权人可以对适宜边探边采的复杂类型矿床进行开采，
对字限定与同案行为核对
-/
def check_262cd64c1084_27 : Rule :=
  ⟨"探矿权人", true, .regarding, "适宜边探边采的复杂类型矿床", "进行", "开采"⟩
theorem rule_262cd64c1084_27 (e : Evidence) :
    review check_262cd64c1084_27 e = .matched ↔ confirmed check_262cd64c1084_27 e :=
  matched_iff check_262cd64c1084_27 e
example : tests check_262cd64c1084_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十一条（节选）　交通运输主管部门应当与相关部门建立管理信息互通互联机制，
与字限定与同案行为核对
-/
def check_cf90d061170f_41 : Rule :=
  ⟨"交通运输主管部门", false, .withParty, "相关部门", "建立", "管理信息互通互联机制"⟩
theorem rule_cf90d061170f_41 (e : Evidence) :
    review check_cf90d061170f_41 e = .matched ↔ confirmed check_cf90d061170f_41 e :=
  matched_iff check_cf90d061170f_41 e
example : tests check_cf90d061170f_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十四条（节选）　用人单位应当为协商代表提供开展集体协商所必需的工作条件和工作时间，
为字限定与同案行为核对
-/
def check_505ecf508649_24 : Rule :=
  ⟨"用人单位", false, .forParty, "协商代表", "提供", "开展集体协商所必需的工作条件和工作时间"⟩
theorem rule_505ecf508649_24 (e : Evidence) :
    review check_505ecf508649_24 e = .matched ↔ confirmed check_505ecf508649_24 e :=
  matched_iff check_505ecf508649_24 e
example : tests check_505ecf508649_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
