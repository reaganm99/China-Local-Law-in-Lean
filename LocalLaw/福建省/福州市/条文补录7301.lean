import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第二条（节选）　本办法所称立法听证，是指市人民代表大会常务委员会在立法过程中，以公开举行会议的形式，听取、收集公众对法规案意见的活动。
定义的属类与限定语核对
-/
def check_71a1000ee845_2 : Rule :=
  ⟨"立法听证", "市人民代表大会常务委员会在立法过程中，以公开举行会议的形式，听取、收集公众对法规案意见", "活动", []⟩
theorem rule_71a1000ee845_2 (e : Evidence) :
    review check_71a1000ee845_2 e = .matched ↔ fits check_71a1000ee845_2 e :=
  matched_iff check_71a1000ee845_2 e
example : tests check_71a1000ee845_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三条（节选）　本办法所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_b3096f3b2d62_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_b3096f3b2d62_3 (e : Evidence) :
    review check_b3096f3b2d62_3 e = .matched ↔ fits check_b3096f3b2d62_3 e :=
  matched_iff check_b3096f3b2d62_3 e
example : tests check_b3096f3b2d62_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三条（节选）　本条例所称志愿服务，是指不以获取报酬为目的，自愿奉献时间、智力、体力和技能等，帮助他人、服务社会的公益行为。
定义的属类与限定语核对
-/
def check_7493a0f21be0_3 : Rule :=
  ⟨"志愿服务", "不以获取报酬为目的，自愿奉献时间、智力、体力和技能等，帮助他人、服务社会", "公益行为", []⟩
theorem rule_7493a0f21be0_3 (e : Evidence) :
    review check_7493a0f21be0_3 e = .matched ↔ fits check_7493a0f21be0_3 e :=
  matched_iff check_7493a0f21be0_3 e
example : tests check_7493a0f21be0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，遵循社会公序良俗，引领社会进步风尚的行为。
定义的属类与限定语核对
-/
def check_f90cb62a7e56_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合社会主义道德要求，遵循社会公序良俗，引领社会进步风尚", "行为", []⟩
theorem rule_f90cb62a7e56_3 (e : Evidence) :
    review check_f90cb62a7e56_3 e = .matched ↔ fits check_f90cb62a7e56_3 e :=
  matched_iff check_f90cb62a7e56_3 e
example : tests check_f90cb62a7e56_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第三条（节选）　本条例所称水工程是指防洪、防潮、排涝、蓄水、引水、提水、灌溉、供水、控制河水流向、水力发电等水资源保护、利用和防治水害的工程。
定义的属类与限定语核对
-/
def check_2a1923a44b40_3 : Rule :=
  ⟨"水工程", "防洪、防潮、排涝、蓄水、引水、提水、灌溉、供水、控制河水流向、水力发电等水资源保护、利用和防治水害", "工程", []⟩
theorem rule_2a1923a44b40_3 (e : Evidence) :
    review check_2a1923a44b40_3 e = .matched ↔ fits check_2a1923a44b40_3 e :=
  matched_iff check_2a1923a44b40_3 e
example : tests check_2a1923a44b40_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二条（节选）　本条例所称蔬菜基地，是指本市行政区域内由市人民政府划定的从事商品蔬菜生产的耕地。
定义的属类与限定语核对
-/
def check_32a5609c54be_2 : Rule :=
  ⟨"蔬菜基地", "本市行政区域内由市人民政府划定的从事商品蔬菜生产", "耕地", []⟩
theorem rule_32a5609c54be_2 (e : Evidence) :
    review check_32a5609c54be_2 e = .matched ↔ fits check_32a5609c54be_2 e :=
  matched_iff check_32a5609c54be_2 e
example : tests check_32a5609c54be_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
