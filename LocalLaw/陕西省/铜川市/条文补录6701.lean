import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_75f8636c416e_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_75f8636c416e_4 (e : Evidence) :
    review check_75f8636c416e_4 e = .matched ↔ backed check_75f8636c416e_4 e :=
  matched_iff check_75f8636c416e_4 e
example : tests check_75f8636c416e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十九条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_75f8636c416e_29 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_75f8636c416e_29 (e : Evidence) :
    review check_75f8636c416e_29 e = .matched ↔ backed check_75f8636c416e_29 e :=
  matched_iff check_75f8636c416e_29 e
example : tests check_75f8636c416e_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第七十八条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_75f8636c416e_78 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_75f8636c416e_78 (e : Evidence) :
    review check_75f8636c416e_78 e = .matched ↔ backed check_75f8636c416e_78 e :=
  matched_iff check_75f8636c416e_78 e
example : tests check_75f8636c416e_78 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十四条（节选）　旅游景区景点、车站、商场等场所的经营者或者管理者应当设置文明行为规范宣传设施，
同一记录办理事项核对
-/
def check_f20c5e627f87_34 : Rule :=
  ⟨"旅游景区景点、车站、商场等场所的经营者或者管理者应当", false, .actSetUp, "文明行为规范宣传设施"⟩
theorem rule_f20c5e627f87_34 (e : Evidence) :
    review check_f20c5e627f87_34 e = .matched ↔ backed check_f20c5e627f87_34 e :=
  matched_iff check_f20c5e627f87_34 e
example : tests check_f20c5e627f87_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第四条（节选）　海绵城市建设管理应当遵循生态优先、自然循环，
同一记录办理事项核对
-/
def check_68bf4bd9a833_4 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态优先、自然循环"⟩
theorem rule_68bf4bd9a833_4 (e : Evidence) :
    review check_68bf4bd9a833_4 e = .matched ↔ backed check_68bf4bd9a833_4 e :=
  matched_iff check_68bf4bd9a833_4 e
example : tests check_68bf4bd9a833_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门、机构应当完善耀州窑陶瓷产业园区基础设施、配套服务，
同一记录办理事项核对
-/
def check_5f837c21fe33_15 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、机构应当", false, .actImprove, "耀州窑陶瓷产业园区基础设施、配套服务"⟩
theorem rule_5f837c21fe33_15 (e : Evidence) :
    review check_5f837c21fe33_15 e = .matched ↔ backed check_5f837c21fe33_15 e :=
  matched_iff check_5f837c21fe33_15 e
example : tests check_5f837c21fe33_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第四条（节选）　照金革命旧址保护工作应当遵循保护为主、抢救第一、合理利用、加强管理的方针，
同一记录办理事项核对
-/
def check_0b59817a509b_4 : Rule :=
  ⟨"照金革命旧址保护工作应当", false, .actFollow, "保护为主、抢救第一、合理利用、加强管理的方针"⟩
theorem rule_0b59817a509b_4 (e : Evidence) :
    review check_0b59817a509b_4 e = .matched ↔ backed check_0b59817a509b_4 e :=
  matched_iff check_0b59817a509b_4 e
example : tests check_0b59817a509b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第六条（节选）　市、县（区）人民政府应当设置如下保护设施，
同一记录办理事项核对
-/
def check_7cbd50ff406f_6 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actSetUp, "如下保护设施"⟩
theorem rule_7cbd50ff406f_6 (e : Evidence) :
    review check_7cbd50ff406f_6 e = .matched ↔ backed check_7cbd50ff406f_6 e :=
  matched_iff check_7cbd50ff406f_6 e
example : tests check_7cbd50ff406f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第十五条（节选）　市、县（区）人民政府每年应当组织生态环境、水行政、城市管理执法等负有生态环境保护职责的主管部门，
同一记录办理事项核对
-/
def check_7cbd50ff406f_15 : Rule :=
  ⟨"市、县（区）人民政府每年应当", false, .actOrganize, "生态环境、水行政、城市管理执法等负有生态环境保护职责的主管部门"⟩
theorem rule_7cbd50ff406f_15 (e : Evidence) :
    review check_7cbd50ff406f_15 e = .matched ↔ backed check_7cbd50ff406f_15 e :=
  matched_iff check_7cbd50ff406f_15 e
example : tests check_7cbd50ff406f_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第六条（节选）　市、宜君县人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当落实国家、陕西省长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_81a53972a5c9_6 : Rule :=
  ⟨"市、宜君县人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当", false, .actImplement, "国家、陕西省长城保护总体规划规定的保护措施"⟩
theorem rule_81a53972a5c9_6 (e : Evidence) :
    review check_81a53972a5c9_6 e = .matched ↔ backed check_81a53972a5c9_6 e :=
  matched_iff check_81a53972a5c9_6 e
example : tests check_81a53972a5c9_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
