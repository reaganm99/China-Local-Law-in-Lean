import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第三条（节选）　本条例所称农贸市场，是指依法设立，有市场名称、固定场所与相应设施，有经营者进场经营，由农贸市场开办者从事经营服务管理，以集中公开进行农产品、农副产品现货交易为主的场所。
定义的属类与限定语核对
-/
def check_6182c57cd7c0_3 : Rule :=
  ⟨"农贸市场", "依法设立，有市场名称、固定场所与相应设施，有经营者进场经营，由农贸市场开办者从事经营服务管理，以集中公开进行农产品、农副产品现货交易为主", "场所", []⟩
theorem rule_6182c57cd7c0_3 (e : Evidence) :
    review check_6182c57cd7c0_3 e = .matched ↔ fits check_6182c57cd7c0_3 e :=
  matched_iff check_6182c57cd7c0_3 e
example : tests check_6182c57cd7c0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第三十三条（节选）　本条例所称的充电服务企业，是指从事充电基础设施建设、运营、管理等服务的企业。
定义的属类与限定语核对
-/
def check_3d6189a46710_33 : Rule :=
  ⟨"充电服务企业", "从事充电基础设施建设、运营、管理等服务", "企业", []⟩
theorem rule_3d6189a46710_33 (e : Evidence) :
    review check_3d6189a46710_33 e = .matched ↔ fits check_3d6189a46710_33 e :=
  matched_iff check_3d6189a46710_33 e
example : tests check_3d6189a46710_33 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
