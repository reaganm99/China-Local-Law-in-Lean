import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第八条（节选）　地方立法应当遵循立法法确立的基本原则，
同一记录办理事项核对
-/
def check_88a1a68cbcbc_8 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "立法法确立的基本原则"⟩
theorem rule_88a1a68cbcbc_8 (e : Evidence) :
    review check_88a1a68cbcbc_8 e = .matched ↔ backed check_88a1a68cbcbc_8 e :=
  matched_iff check_88a1a68cbcbc_8 e
example : tests check_88a1a68cbcbc_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十四条（节选）　市人民代表大会有关专门委员会审议或者常务委员会有关工作机构研究法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_88a1a68cbcbc_44 : Rule :=
  ⟨"市人民代表大会有关专门委员会审议或者常务委员会有关工作机构研究法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_88a1a68cbcbc_44 (e : Evidence) :
    review check_88a1a68cbcbc_44 e = .matched ↔ backed check_88a1a68cbcbc_44 e :=
  matched_iff check_88a1a68cbcbc_44 e
example : tests check_88a1a68cbcbc_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十九条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_88a1a68cbcbc_69 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_88a1a68cbcbc_69 (e : Evidence) :
    review check_88a1a68cbcbc_69 e = .matched ↔ backed check_88a1a68cbcbc_69 e :=
  matched_iff check_88a1a68cbcbc_69 e
example : tests check_88a1a68cbcbc_69 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第七十一条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_88a1a68cbcbc_71 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_88a1a68cbcbc_71 (e : Evidence) :
    review check_88a1a68cbcbc_71 e = .matched ↔ backed check_88a1a68cbcbc_71 e :=
  matched_iff check_88a1a68cbcbc_71 e
example : tests check_88a1a68cbcbc_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十四条（节选）　公交车、出租车和网约车驾驶人应当遵守行业规范，
同一记录办理事项核对
-/
def check_4a9ba984cbda_14 : Rule :=
  ⟨"公交车、出租车和网约车驾驶人应当", false, .actObserve, "行业规范"⟩
theorem rule_4a9ba984cbda_14 (e : Evidence) :
    review check_4a9ba984cbda_14 e = .matched ↔ backed check_4a9ba984cbda_14 e :=
  matched_iff check_4a9ba984cbda_14 e
example : tests check_4a9ba984cbda_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十条（节选）　学校和其他教育机构应当建立校园文明行为规范，
同一记录办理事项核对
-/
def check_4a9ba984cbda_20 : Rule :=
  ⟨"学校和其他教育机构应当", false, .actBuild, "校园文明行为规范"⟩
theorem rule_4a9ba984cbda_20 (e : Evidence) :
    review check_4a9ba984cbda_20 e = .matched ↔ backed check_4a9ba984cbda_20 e :=
  matched_iff check_4a9ba984cbda_20 e
example : tests check_4a9ba984cbda_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十七条（节选）　物业服务费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_464a96bedbd1_37 : Rule :=
  ⟨"物业服务费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_464a96bedbd1_37 (e : Evidence) :
    review check_464a96bedbd1_37 e = .matched ↔ backed check_464a96bedbd1_37 e :=
  matched_iff check_464a96bedbd1_37 e
example : tests check_464a96bedbd1_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十条（节选）　用火单位或者个人在用火时应当遵守用火规定，
同一记录办理事项核对
-/
def check_f817f495db3f_10 : Rule :=
  ⟨"用火单位或者个人在用火时应当", false, .actObserve, "用火规定"⟩
theorem rule_f817f495db3f_10 (e : Evidence) :
    review check_f817f495db3f_10 e = .matched ↔ backed check_f817f495db3f_10 e :=
  matched_iff check_f817f495db3f_10 e
example : tests check_f817f495db3f_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
