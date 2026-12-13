import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二条（节选）　本条例所称荆州古城是指荆州历史文化名城保护规划确定的古城历史城区。
术语与末尾属类同一对象核对
-/
def check_be6abbd573cf_2 : Rule :=
  ⟨"荆州古城", "荆州历史文化名城保护规划确定", "古城历史城区", none⟩
theorem rule_be6abbd573cf_2 (e : Evidence) :
    positive (review check_be6abbd573cf_2 e) ↔ confirmed check_be6abbd573cf_2 e :=
  positive_iff check_be6abbd573cf_2 e
example : tests check_be6abbd573cf_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第三条（节选）　本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、物料堆放与运输、绿化施工、道路保洁、矿山开采等活动中产生的粉尘颗粒物造成的大气环境污染。
术语与末尾属类同一对象核对
-/
def check_7c25b2964ba1_3 : Rule :=
  ⟨"扬尘污染", "在建设工程施工、建（构）筑物拆除、物料堆放与运输、绿化施工、道路保洁、矿山开采等活动中产生的粉尘颗粒物造成", "大气环境污染", none⟩
theorem rule_7c25b2964ba1_3 (e : Evidence) :
    positive (review check_7c25b2964ba1_3 e) ↔ confirmed check_7c25b2964ba1_3 e :=
  positive_iff check_7c25b2964ba1_3 e
example : tests check_7c25b2964ba1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载蓄电池为辅助能源，具有脚踏骑行功能，能实现电助动或者电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_158a42322335_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池为辅助能源，具有脚踏骑行功能，能实现电助动或者电驱动功能", "两轮自行车", none⟩
theorem rule_158a42322335_3 (e : Evidence) :
    positive (review check_158a42322335_3 e) ↔ confirmed check_158a42322335_3 e :=
  positive_iff check_158a42322335_3 e
example : tests check_158a42322335_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
