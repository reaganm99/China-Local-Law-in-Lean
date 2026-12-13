import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第二条（节选）　本条例所称涉企行政检查是指行政机关、法律法规授权的具有管理公共事务职能的组织（以下统称行政检查主体），依照法定职权和程序，对企业遵守法律、法规、规章和执行行政命令、行政决定的情况进行巡查、核验的行政行为。
定义的属类与限定语核对
-/
def check_a7fbb1ecba24_2 : Rule :=
  ⟨"涉企行政检查", "行政机关、法律法规授权的具有管理公共事务职能的组织（以下统称行政检查主体），依照法定职权和程序，对企业遵守法律、法规、规章和执行行政命令、行政决定的情况进行巡查、核验", "行政行为", []⟩
theorem rule_a7fbb1ecba24_2 (e : Evidence) :
    review check_a7fbb1ecba24_2 e = .matched ↔ fits check_a7fbb1ecba24_2 e :=
  matched_iff check_a7fbb1ecba24_2 e
example : tests check_a7fbb1ecba24_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三条（节选）　本条例所称农贸市场，是指有固定摊位、商铺和相应设施，以批发、零售食用农产品为主的交易场所。
定义的属类与限定语核对
-/
def check_713f456be461_3 : Rule :=
  ⟨"农贸市场", "有固定摊位、商铺和相应设施，以批发、零售食用农产品为主", "交易场所", []⟩
theorem rule_713f456be461_3 (e : Evidence) :
    review check_713f456be461_3 e = .matched ↔ fits check_713f456be461_3 e :=
  matched_iff check_713f456be461_3 e
example : tests check_713f456be461_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第四条（节选）　本条例所称店招标牌的设置，是指在经营地、办公地的建（构）筑物以及其附属设施上，设置用于表示名称、标识、字号、商号的招牌、标牌、灯箱、霓虹灯、字体符号的行为。
定义的属类与限定语核对
-/
def check_7efeecd3398a_4 : Rule :=
  ⟨"店招标牌的设置", "在经营地、办公地的建（构）筑物以及其附属设施上，设置用于表示名称、标识、字号、商号的招牌、标牌、灯箱、霓虹灯、字体符号", "行为", []⟩
theorem rule_7efeecd3398a_4 (e : Evidence) :
    review check_7efeecd3398a_4 e = .matched ↔ fits check_7efeecd3398a_4 e :=
  matched_iff check_7efeecd3398a_4 e
example : tests check_7efeecd3398a_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_8c9cd573149f_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_8c9cd573149f_3 (e : Evidence) :
    review check_8c9cd573149f_3 e = .matched ↔ fits check_8c9cd573149f_3 e :=
  matched_iff check_8c9cd573149f_3 e
example : tests check_8c9cd573149f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路、广场和绿地、水系等生态系统对雨水的吸纳、蓄滞和净化作用，有效控制雨水径流、面源污染，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_2e2b94654fd9_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路、广场和绿地、水系等生态系统对雨水的吸纳、蓄滞和净化作用，有效控制雨水径流、面源污染，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_2e2b94654fd9_3 (e : Evidence) :
    review check_2e2b94654fd9_3 e = .matched ↔ fits check_2e2b94654fd9_3 e :=
  matched_iff check_2e2b94654fd9_3 e
example : tests check_2e2b94654fd9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
