import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第三条（节选）　本条例所称农贸市场，是指依法设立，以食用农产品交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务的场所。
定义的属类与限定语核对
-/
def check_f239a5ad7142_3 : Rule :=
  ⟨"农贸市场", "依法设立，以食用农产品交易为主，为买卖双方提供经常、公开和固定的交易场地、配套设施和服务", "场所", []⟩
theorem rule_f239a5ad7142_3 (e : Evidence) :
    review check_f239a5ad7142_3 e = .matched ↔ fits check_f239a5ad7142_3 e :=
  matched_iff check_f239a5ad7142_3 e
example : tests check_f239a5ad7142_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二条（节选）　本条例所称城市公共汽车客运，是指在城市人民政府确定的区域内，运用城市公共汽车及其客运设施，按照核准的线路、站点、票价和时间运营，为公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_a1349aab887a_2 : Rule :=
  ⟨"城市公共汽车客运", "在城市人民政府确定的区域内，运用城市公共汽车及其客运设施，按照核准的线路、站点、票价和时间运营，为公众提供基本出行服务", "活动", []⟩
theorem rule_a1349aab887a_2 (e : Evidence) :
    review check_a1349aab887a_2 e = .matched ↔ fits check_a1349aab887a_2 e :=
  matched_iff check_a1349aab887a_2 e
example : tests check_a1349aab887a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_18b744163704_2 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_18b744163704_2 (e : Evidence) :
    review check_18b744163704_2 e = .matched ↔ fits check_18b744163704_2 e :=
  matched_iff check_18b744163704_2 e
example : tests check_18b744163704_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
