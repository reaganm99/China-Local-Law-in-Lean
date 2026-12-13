import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第三条（节选）　本条例所称农贸市场，是指具有固定场所和设施，以食用农产品现货零售交易为主，集中和公开交易的场所。
定义的属类与限定语核对
-/
def check_738bdd90df0a_3 : Rule :=
  ⟨"农贸市场", "具有固定场所和设施，以食用农产品现货零售交易为主，集中和公开交易", "场所", []⟩
theorem rule_738bdd90df0a_3 (e : Evidence) :
    review check_738bdd90df0a_3 e = .matched ↔ fits check_738bdd90df0a_3 e :=
  matched_iff check_738bdd90df0a_3 e
example : tests check_738bdd90df0a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第二条（节选）　本条例所称新型墙体材料，是指符合国家产业政策，有利于资源综合利用、保护环境、节约土地和能源、改善建筑功能，以非粘土原料生产的，用于建筑物墙体的建材产品。
定义的属类与限定语核对
-/
def check_7bbd16edca40_2 : Rule :=
  ⟨"新型墙体材料", "符合国家产业政策，有利于资源综合利用、保护环境、节约土地和能源、改善建筑功能，以非粘土原料生产的，用于建筑物墙体", "建材产品", []⟩
theorem rule_7bbd16edca40_2 (e : Evidence) :
    review check_7bbd16edca40_2 e = .matched ↔ fits check_7bbd16edca40_2 e :=
  matched_iff check_7bbd16edca40_2 e
example : tests check_7bbd16edca40_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二条（节选）　本条例所称管线单位，是指地下管线产权单位或者政府投资建设的地下管线管理使用单位。
定义的属类与限定语核对
-/
def check_34d68d0bc6cb_2 : Rule :=
  ⟨"管线单位", "地下管线产权单位或者政府投资建设", "地下管线管理使用单位", []⟩
theorem rule_34d68d0bc6cb_2 (e : Evidence) :
    review check_34d68d0bc6cb_2 e = .matched ↔ fits check_34d68d0bc6cb_2 e :=
  matched_iff check_34d68d0bc6cb_2 e
example : tests check_34d68d0bc6cb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第三条（节选）　本条例所称房屋租赁，是指房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金的行为。
定义的属类与限定语核对
-/
def check_b73e223be60e_3 : Rule :=
  ⟨"房屋租赁", "房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金", "行为", []⟩
theorem rule_b73e223be60e_3 (e : Evidence) :
    review check_b73e223be60e_3 e = .matched ↔ fits check_b73e223be60e_3 e :=
  matched_iff check_b73e223be60e_3 e
example : tests check_b73e223be60e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二条（节选）　本条例所称城市管理，是指对城市规划、城市市容环境卫生、市政设施、园林绿化、环境保护、道路交通、道路运输等公共事务和秩序的管理。
定义的属类与限定语核对
-/
def check_9618c25b6bd6_2 : Rule :=
  ⟨"城市管理", "对城市规划、城市市容环境卫生、市政设施、园林绿化、环境保护、道路交通、道路运输等公共事务和秩序", "管理", []⟩
theorem rule_9618c25b6bd6_2 (e : Evidence) :
    review check_9618c25b6bd6_2 e = .matched ↔ fits check_9618c25b6bd6_2 e :=
  matched_iff check_9618c25b6bd6_2 e
example : tests check_9618c25b6bd6_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第二条（节选）　本条例所称涉及国家安全事项建设项目，是指可能影响或者危及国家安全的新建、改建、扩建的建设项目。
定义的属类与限定语核对
-/
def check_34ea27415a29_2 : Rule :=
  ⟨"涉及国家安全事项建设项目", "可能影响或者危及国家安全的新建、改建、扩建", "建设项目", []⟩
theorem rule_34ea27415a29_2 (e : Evidence) :
    review check_34ea27415a29_2 e = .matched ↔ fits check_34ea27415a29_2 e :=
  matched_iff check_34ea27415a29_2 e
example : tests check_34ea27415a29_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
