import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_c2820e8b8453_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_c2820e8b8453_4 (e : Evidence) :
    review check_c2820e8b8453_4 e = .matched ↔ backed check_c2820e8b8453_4 e :=
  matched_iff check_c2820e8b8453_4 e
example : tests check_c2820e8b8453_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第九条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_c2820e8b8453_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_c2820e8b8453_9 (e : Evidence) :
    review check_c2820e8b8453_9 e = .matched ↔ backed check_c2820e8b8453_9 e :=
  matched_iff check_c2820e8b8453_9 e
example : tests check_c2820e8b8453_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十九条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_c2820e8b8453_29 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_c2820e8b8453_29 (e : Evidence) :
    review check_c2820e8b8453_29 e = .matched ↔ backed check_c2820e8b8453_29 e :=
  matched_iff check_c2820e8b8453_29 e
example : tests check_c2820e8b8453_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六十四条（节选）　市地方性法规颁布后，全市各级国家机关应当落实执法司法普法责任，
同一记录办理事项核对
-/
def check_c2820e8b8453_64 : Rule :=
  ⟨"市地方性法规颁布后，全市各级国家机关应当", false, .actImplement, "执法司法普法责任"⟩
theorem rule_c2820e8b8453_64 (e : Evidence) :
    review check_c2820e8b8453_64 e = .matched ↔ backed check_c2820e8b8453_64 e :=
  matched_iff check_c2820e8b8453_64 e
example : tests check_c2820e8b8453_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第八条（节选）　国家机关、事业单位、社会团体、企业、学校、新闻媒体、群众性自治组织等，应当开展大气污染防治法律法规、科普知识宣传教育，
同一记录办理事项核对
-/
def check_baec4ad0fda2_8 : Rule :=
  ⟨"国家机关、事业单位、社会团体、企业、学校、新闻媒体、群众性自治组织等，应当", false, .actCarryOut, "大气污染防治法律法规、科普知识宣传教育"⟩
theorem rule_baec4ad0fda2_8 (e : Evidence) :
    review check_baec4ad0fda2_8 e = .matched ↔ backed check_baec4ad0fda2_8 e :=
  matched_iff check_baec4ad0fda2_8 e
example : tests check_baec4ad0fda2_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第六条（节选）　市、县（市、区）人民政府应当落实饮用水水源地生态保护补偿资金，
同一记录办理事项核对
-/
def check_a51a1a7c7a97_6 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actImplement, "饮用水水源地生态保护补偿资金"⟩
theorem rule_a51a1a7c7a97_6 (e : Evidence) :
    review check_a51a1a7c7a97_6 e = .matched ↔ backed check_a51a1a7c7a97_6 e :=
  matched_iff check_a51a1a7c7a97_6 e
example : tests check_a51a1a7c7a97_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第六条（节选）　市、魏长城所在地的县（市）人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当落实国家、陕西省长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_96824477e22c_6 : Rule :=
  ⟨"市、魏长城所在地的县（市）人民政府制定本行政区域的国民经济和社会发展规划、国土空间总体规划和相关专项规划，应当", false, .actImplement, "国家、陕西省长城保护总体规划规定的保护措施"⟩
theorem rule_96824477e22c_6 (e : Evidence) :
    review check_96824477e22c_6 e = .matched ↔ backed check_96824477e22c_6 e :=
  matched_iff check_96824477e22c_6 e
example : tests check_96824477e22c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
