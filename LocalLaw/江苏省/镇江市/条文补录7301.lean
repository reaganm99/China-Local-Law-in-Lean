import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第三条（节选）　本条例所称农贸市场，是指以零售食用农产品交易为主，由开办者经营管理，为场内经营者和消费者集中提供摊位、商铺、营业房、配套设施和服务的固定场所。
定义的属类与限定语核对
-/
def check_2b7ce37ec522_3 : Rule :=
  ⟨"农贸市场", "以零售食用农产品交易为主，由开办者经营管理，为场内经营者和消费者集中提供摊位、商铺、营业房、配套设施和服务", "固定场所", []⟩
theorem rule_2b7ce37ec522_3 (e : Evidence) :
    review check_2b7ce37ec522_3 e = .matched ↔ fits check_2b7ce37ec522_3 e :=
  matched_iff check_2b7ce37ec522_3 e
example : tests check_2b7ce37ec522_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第三条（节选）　本条例所称非遗代表性传承人，是指经市、辖市（区）文化主管部门认定的，承担非物质文化遗产名录项目传承保护责任，具有一定的代表性、权威性和影响力的传承人。
定义的属类与限定语核对
-/
def check_7da007a04c20_3 : Rule :=
  ⟨"非遗代表性传承人", "经市、辖市（区）文化主管部门认定的，承担非物质文化遗产名录项目传承保护责任，具有一定的代表性、权威性和影响力", "传承人", []⟩
theorem rule_7da007a04c20_3 (e : Evidence) :
    review check_7da007a04c20_3 e = .matched ↔ fits check_7da007a04c20_3 e :=
  matched_iff check_7da007a04c20_3 e
example : tests check_7da007a04c20_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
