import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第三条（节选）　本条例所称保障性住房，是指政府投资建设或者通过其他途径筹集的，以限定的标准和价格，向符合条件的住房困难家庭和单身居民出租或者出售的住房，包括公共租赁住房、经济适用住房、安居型商品房等多种形式。
释义及其明列示例核对
-/
def check_7257f4aa1490_3 : Rule :=
  ⟨"保障性住房", "政府投资建设或者通过其他途径筹集的，以限定的标准和价格，向符合条件的住房困难家庭和单身居民出租或者出售", "住房", some "公共租赁住房、经济适用住房、安居型商品房等多种形式"⟩
theorem rule_7257f4aa1490_3 (e : Evidence) :
    positive (review check_7257f4aa1490_3 e) ↔ confirmed check_7257f4aa1490_3 e :=
  positive_iff check_7257f4aa1490_3 e
example : tests check_7257f4aa1490_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十七条（节选）　（一）公共租赁住房，是指政府提供政策优惠，限定套型面积和出租价格，按照合理标准筹集，面向符合条件的户籍中低收入居民、为社会提供基本公共服务的相关行业人员、先进制造业职工等群体出租的具有保障性质的住房。
分项释义同一对象核对
-/
def check_7257f4aa1490_57 : Rule :=
  ⟨"公共租赁住房", "政府提供政策优惠，限定套型面积和出租价格，按照合理标准筹集，面向符合条件的户籍中低收入居民、为社会提供基本公共服务的相关行业人员、先进制造业职工等群体出租的具有保障性质", "住房", none⟩
theorem rule_7257f4aa1490_57 (e : Evidence) :
    positive (review check_7257f4aa1490_57 e) ↔ confirmed check_7257f4aa1490_57 e :=
  positive_iff check_7257f4aa1490_57 e
example : tests check_7257f4aa1490_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第三条（节选）　（二）机动车停放，是指机动车在停车场、道路临时停放路段和住宅区内的停放；
分项释义同一对象核对
-/
def check_e77d893e5646_3 : Rule :=
  ⟨"机动车停放", "机动车在停车场、道路临时停放路段和住宅区内", "停放", none⟩
theorem rule_e77d893e5646_3 (e : Evidence) :
    positive (review check_e77d893e5646_3 e) ↔ confirmed check_e77d893e5646_3 e :=
  positive_iff check_e77d893e5646_3 e
example : tests check_e77d893e5646_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十八条（节选）　（一）正常工作时间，是指用人单位在法定工作时间内所确定的工作时间；
分项释义同一对象核对
-/
def check_6ddc9235b69d_58 : Rule :=
  ⟨"正常工作时间", "用人单位在法定工作时间内所确定", "工作时间", none⟩
theorem rule_6ddc9235b69d_58 (e : Evidence) :
    positive (review check_6ddc9235b69d_58 e) ↔ confirmed check_6ddc9235b69d_58 e :=
  positive_iff check_6ddc9235b69d_58 e
example : tests check_6ddc9235b69d_58 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第六条（节选）　（二）选派法官配合司法行政部门培训人民调解员，指导人民调解委员会的工作；
分项释义同一对象核对
-/
def check_121760d8b423_6 : Rule :=
  ⟨"选派法官配合司法行政部门培训人民调解员", "导人民调解委员会", "工作", none⟩
theorem rule_121760d8b423_6 (e : Evidence) :
    positive (review check_121760d8b423_6 e) ↔ confirmed check_121760d8b423_6 e :=
  positive_iff check_121760d8b423_6 e
example : tests check_121760d8b423_6 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二条（节选）　本办法所称会员，是指依法加入工会的职工。
术语与末尾属类同一对象核对
-/
def check_9e380eab44db_2 : Rule :=
  ⟨"会员", "依法加入工会", "职工", none⟩
theorem rule_9e380eab44db_2 (e : Evidence) :
    positive (review check_9e380eab44db_2 e) ↔ confirmed check_9e380eab44db_2 e :=
  positive_iff check_9e380eab44db_2 e
example : tests check_9e380eab44db_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第三条（节选）　本条例所称建设工程质量是指法律、法规、规章、技术标准、设计文件和依法订立的合同中，对工程的安全、适用、耐久、经济、美观、环境等特性的综合要求。
术语与末尾属类同一对象核对
-/
def check_0fff5969e256_3 : Rule :=
  ⟨"建设工程质量", "法律、法规、规章、技术标准、设计文件和依法订立的合同中，对工程的安全、适用、耐久、经济、美观、环境等特性", "综合要求", none⟩
theorem rule_0fff5969e256_3 (e : Evidence) :
    positive (review check_0fff5969e256_3 e) ↔ confirmed check_0fff5969e256_3 e :=
  positive_iff check_0fff5969e256_3 e
example : tests check_0fff5969e256_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第六十九条（节选）　（三）客船，指核定载客十二人及以上的船舶。
分项释义同一对象核对
-/
def check_160e86615b3c_69 : Rule :=
  ⟨"客船", "核定载客十二人及以上", "船舶", none⟩
theorem rule_160e86615b3c_69 (e : Evidence) :
    positive (review check_160e86615b3c_69 e) ↔ confirmed check_160e86615b3c_69 e :=
  positive_iff check_160e86615b3c_69 e
example : tests check_160e86615b3c_69 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三条（节选）　本条例所称职业训练是指以职业标准、职业规范为主要内容，以培养、提高劳动者职业技能为主要目标的职业教育活动，包括从业前训练、在岗训练、转岗转业训练、再就业训练以及其他技能性训练。
释义及其明列示例核对
-/
def check_7dfff63d680e_3 : Rule :=
  ⟨"职业训练", "以职业标准、职业规范为主要内容，以培养、提高劳动者职业技能为主要目标", "职业教育活动", some "从业前训练、在岗训练、转岗转业训练、再就业训练以及其他技能性训练"⟩
theorem rule_7dfff63d680e_3 (e : Evidence) :
    positive (review check_7dfff63d680e_3 e) ↔ confirmed check_7dfff63d680e_3 e :=
  positive_iff check_7dfff63d680e_3 e
example : tests check_7dfff63d680e_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
