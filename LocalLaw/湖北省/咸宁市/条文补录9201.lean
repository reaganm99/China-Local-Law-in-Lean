import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第五十二条（节选）　本条例所称的古民居构件，是指古民居建筑结构和建筑装饰的组成部分，包括柱、梁、桁、枋、椽、斗拱、雀替、柁墩、门、窗和砖木石雕构件、壁画、匾额等。
释义及其明列示例核对
-/
def check_d2cb3a6c9dc7_52 : Rule :=
  ⟨"古民居构件", "古民居建筑结构和建筑装饰", "组成部分", some "柱、梁、桁、枋、椽、斗拱、雀替、柁墩、门、窗和砖木石雕构件、壁画、匾额等"⟩
theorem rule_d2cb3a6c9dc7_52 (e : Evidence) :
    positive (review check_d2cb3a6c9dc7_52 e) ↔ confirmed check_d2cb3a6c9dc7_52 e :=
  positive_iff check_d2cb3a6c9dc7_52 e
example : tests check_d2cb3a6c9dc7_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第三十四条（节选）　（一）淦河干流，是指淦河自发源地通山县黄沙铺镇兰田村至咸安区官埠桥镇雨坛垴村注入斧头湖的主河段；
分项释义同一对象核对
-/
def check_a89886fb643f_34 : Rule :=
  ⟨"淦河干流", "淦河自发源地通山县黄沙铺镇兰田村至咸安区官埠桥镇雨坛垴村注入斧头湖", "主河段", none⟩
theorem rule_a89886fb643f_34 (e : Evidence) :
    positive (review check_a89886fb643f_34 e) ↔ confirmed check_a89886fb643f_34 e :=
  positive_iff check_a89886fb643f_34 e
example : tests check_a89886fb643f_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第五十七条（节选）　（一）陆水干流是指陆水自发源地通城县幕阜山北麓至嘉鱼县陆溪镇洪庙注入长江的河段；
分项释义同一对象核对
-/
def check_4f9ed77475b2_57 : Rule :=
  ⟨"陆水干流", "陆水自发源地通城县幕阜山北麓至嘉鱼县陆溪镇洪庙注入长江", "河段", none⟩
theorem rule_4f9ed77475b2_57 (e : Evidence) :
    positive (review check_4f9ed77475b2_57 e) ↔ confirmed check_4f9ed77475b2_57 e :=
  positive_iff check_4f9ed77475b2_57 e
example : tests check_4f9ed77475b2_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
