import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第五十条（节选）　本条例所称大型户外广告设施，是指任一边边长大于等于四米或单面面积大于等于十平方米的户外广告设施。
定义的属类与限定语核对
-/
def check_4e484efeb2e1_50 : Rule :=
  ⟨"大型户外广告设施", "任一边边长大于等于四米或单面面积大于等于十平方米", "户外广告设施", []⟩
theorem rule_4e484efeb2e1_50 (e : Evidence) :
    review check_4e484efeb2e1_50 e = .matched ↔ fits check_4e484efeb2e1_50 e :=
  matched_iff check_4e484efeb2e1_50 e
example : tests check_4e484efeb2e1_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第二条（节选）　本规定所称茅洲河流域，是指本市行政区域内茅洲河干流及其支流形成的集水区域。
定义的属类与限定语核对
-/
def check_5f2ea196e95c_2 : Rule :=
  ⟨"茅洲河流域", "本市行政区域内茅洲河干流及其支流形成", "集水区域", []⟩
theorem rule_5f2ea196e95c_2 (e : Evidence) :
    review check_5f2ea196e95c_2 e = .matched ↔ fits check_5f2ea196e95c_2 e :=
  matched_iff check_5f2ea196e95c_2 e
example : tests check_5f2ea196e95c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
