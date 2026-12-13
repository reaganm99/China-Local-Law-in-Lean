import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二条（节选）　本条例所称房地产中介服务，是指为房地产转让、抵押和租赁等提供咨询、经纪以及房地产价格评估的经营性服务行为。
定义的属类与限定语核对
-/
def check_b8ecd6139c28_2 : Rule :=
  ⟨"房地产中介服务", "为房地产转让、抵押和租赁等提供咨询、经纪以及房地产价格评估", "经营性服务行为", []⟩
theorem rule_b8ecd6139c28_2 (e : Evidence) :
    review check_b8ecd6139c28_2 e = .matched ↔ fits check_b8ecd6139c28_2 e :=
  matched_iff check_b8ecd6139c28_2 e
example : tests check_b8ecd6139c28_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十九条（节选）　本条例所称公共排水设施，是指政府或者其他主体投资建设、供公众使用的排水设施。
定义的属类与限定语核对
-/
def check_ec3525720597_59 : Rule :=
  ⟨"公共排水设施", "政府或者其他主体投资建设、供公众使用", "排水设施", []⟩
theorem rule_ec3525720597_59 (e : Evidence) :
    review check_ec3525720597_59 e = .matched ↔ fits check_ec3525720597_59 e :=
  matched_iff check_ec3525720597_59 e
example : tests check_ec3525720597_59 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三条（节选）　本条例所称社会工作服务，是指社会工作服务机构安排社会工作者，运用社会工作专业知识、方法和技能，为有需要的个人、家庭、社区、单位等提供困难救助、矛盾调处、人文关怀、心理疏导、行为矫治、关系调适、资源协调等服务的活动。
定义的属类与限定语核对
-/
def check_6b7cfa451e48_3 : Rule :=
  ⟨"社会工作服务", "社会工作服务机构安排社会工作者，运用社会工作专业知识、方法和技能，为有需要的个人、家庭、社区、单位等提供困难救助、矛盾调处、人文关怀、心理疏导、行为矫治、关系调适、资源协调等服务", "活动", []⟩
theorem rule_6b7cfa451e48_3 (e : Evidence) :
    review check_6b7cfa451e48_3 e = .matched ↔ fits check_6b7cfa451e48_3 e :=
  matched_iff check_6b7cfa451e48_3 e
example : tests check_6b7cfa451e48_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第三十一条（节选）　本规定所称餐饮场所是指通过即时制作加工、商业销售和服务性劳动等经营活动，向消费者提供食品、消费场所和设施的服务场所。
定义的属类与限定语核对
-/
def check_daa0d0b27457_31 : Rule :=
  ⟨"餐饮场所", "通过即时制作加工、商业销售和服务性劳动等经营活动，向消费者提供食品、消费场所和设施", "服务场所", []⟩
theorem rule_daa0d0b27457_31 (e : Evidence) :
    review check_daa0d0b27457_31 e = .matched ↔ fits check_daa0d0b27457_31 e :=
  matched_iff check_daa0d0b27457_31 e
example : tests check_daa0d0b27457_31 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
