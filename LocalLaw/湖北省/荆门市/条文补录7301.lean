import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三条（节选）　本条例所称城市管理，是指各级人民政府及其城市管理主管部门和相关主管部门依法对城市规划实施、市政公用设施、市容环境卫生、园林绿化、环境保护、道路交通、应急等公共事务和秩序进行管理和服务的活动。
定义的属类与限定语核对
-/
def check_0369012b6af4_3 : Rule :=
  ⟨"城市管理", "各级人民政府及其城市管理主管部门和相关主管部门依法对城市规划实施、市政公用设施、市容环境卫生、园林绿化、环境保护、道路交通、应急等公共事务和秩序进行管理和服务", "活动", []⟩
theorem rule_0369012b6af4_3 (e : Evidence) :
    review check_0369012b6af4_3 e = .matched ↔ fits check_0369012b6af4_3 e :=
  matched_iff check_0369012b6af4_3 e
example : tests check_0369012b6af4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第三条（节选）　本条例所称民用建筑装饰装修，是指采用装饰装修材料，对已交付使用的住宅或者公共建筑内外表层及空间进行的各种处理活动。
定义的属类与限定语核对
-/
def check_b688ea95188a_3 : Rule :=
  ⟨"民用建筑装饰装修", "采用装饰装修材料，对已交付使用的住宅或者公共建筑内外表层及空间进行", "各种处理活动", []⟩
theorem rule_b688ea95188a_3 (e : Evidence) :
    review check_b688ea95188a_3 e = .matched ↔ fits check_b688ea95188a_3 e :=
  matched_iff check_b688ea95188a_3 e
example : tests check_b688ea95188a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
