import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三条（节选）　本条例所称工资是指用人单位按照国家规定和劳动合同的约定，以货币形式支付给劳动者的劳动报酬。
术语与末尾属类同一对象核对
-/
def check_6a04c9e59538_3 : Rule :=
  ⟨"工资", "用人单位按照国家规定和劳动合同的约定，以货币形式支付给劳动者", "劳动报酬", none⟩
theorem rule_6a04c9e59538_3 (e : Evidence) :
    positive (review check_6a04c9e59538_3 e) ↔ confirmed check_6a04c9e59538_3 e :=
  positive_iff check_6a04c9e59538_3 e
example : tests check_6a04c9e59538_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三条（节选）　本条例所称的社会保障性住房，是指政府提供优惠，限定户型、面积，向本市低收入、中等偏下收入住房困难家庭提供的具有保障性质的住房。
术语与末尾属类同一对象核对
-/
def check_8714938a5e45_3 : Rule :=
  ⟨"社会保障性住房", "政府提供优惠，限定户型、面积，向本市低收入、中等偏下收入住房困难家庭提供的具有保障性质", "住房", none⟩
theorem rule_8714938a5e45_3 (e : Evidence) :
    positive (review check_8714938a5e45_3 e) ↔ confirmed check_8714938a5e45_3 e :=
  positive_iff check_8714938a5e45_3 e
example : tests check_8714938a5e45_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二条（节选）　本办法所称厦门老字号，是指在厦门市行政区域内，传承独特的产品、技艺或者服务，具有一定的历史背景、鲜明的地域特色和文化底蕴，得到社会广泛认同，形成良好信誉的企业名称、商号或者注册商标等，依照法定程序和条件认定的称号。
术语与末尾属类同一对象核对
-/
def check_43d34c56fa59_2 : Rule :=
  ⟨"厦门老字号", "在厦门市行政区域内，传承独特的产品、技艺或者服务，具有一定的历史背景、鲜明的地域特色和文化底蕴，得到社会广泛认同，形成良好信誉的企业名称、商号或者注册商标等，依照法定程序和条件认定", "称号", none⟩
theorem rule_43d34c56fa59_2 (e : Evidence) :
    positive (review check_43d34c56fa59_2 e) ↔ confirmed check_43d34c56fa59_2 e :=
  positive_iff check_43d34c56fa59_2 e
example : tests check_43d34c56fa59_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
