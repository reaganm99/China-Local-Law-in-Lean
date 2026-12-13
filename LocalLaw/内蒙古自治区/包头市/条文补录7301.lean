import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第三条（节选）　本条例所称城市公共汽车客运，是指在市、旗县区人民政府确定的范围内，运用符合国家有关标准和规定的公共汽车和客运服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的活动。
定义的属类与限定语核对
-/
def check_843d252c2bb0_3 : Rule :=
  ⟨"城市公共汽车客运", "在市、旗县区人民政府确定的范围内，运用符合国家有关标准和规定的公共汽车和客运服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务", "活动", []⟩
theorem rule_843d252c2bb0_3 (e : Evidence) :
    review check_843d252c2bb0_3 e = .matched ↔ fits check_843d252c2bb0_3 e :=
  matched_iff check_843d252c2bb0_3 e
example : tests check_843d252c2bb0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二条（节选）　本条例所称城市房地产开发经营，是指房地产开发企业在取得国有土地使用权的土地上进行房屋、基础设施建设，并转让房地产开发项目，销售、出租商品房及其他附着物的行为。
定义的属类与限定语核对
-/
def check_8b7e46a3ca14_2 : Rule :=
  ⟨"城市房地产开发经营", "房地产开发企业在取得国有土地使用权的土地上进行房屋、基础设施建设，并转让房地产开发项目，销售、出租商品房及其他附着物", "行为", []⟩
theorem rule_8b7e46a3ca14_2 (e : Evidence) :
    review check_8b7e46a3ca14_2 e = .matched ↔ fits check_8b7e46a3ca14_2 e :=
  matched_iff check_8b7e46a3ca14_2 e
example : tests check_8b7e46a3ca14_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第十六条（节选）　本条例所称志愿者，是指利用自己的时间、知识和技能等，自愿、无偿参与志愿服务，并在志愿服务组织登记注册的人员。
定义的属类与限定语核对
-/
def check_194f17f0e88d_16 : Rule :=
  ⟨"志愿者", "利用自己的时间、知识和技能等，自愿、无偿参与志愿服务，并在志愿服务组织登记注册", "人员", []⟩
theorem rule_194f17f0e88d_16 (e : Evidence) :
    review check_194f17f0e88d_16 e = .matched ↔ fits check_194f17f0e88d_16 e :=
  matched_iff check_194f17f0e88d_16 e
example : tests check_194f17f0e88d_16 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十条（节选）　本条例所称志愿服务，是指志愿者自愿、无偿地服务他人和社会的公益性行为。
定义的属类与限定语核对
-/
def check_194f17f0e88d_20 : Rule :=
  ⟨"志愿服务", "志愿者自愿、无偿地服务他人和社会", "公益性行为", []⟩
theorem rule_194f17f0e88d_20 (e : Evidence) :
    review check_194f17f0e88d_20 e = .matched ↔ fits check_194f17f0e88d_20 e :=
  matched_iff check_194f17f0e88d_20 e
example : tests check_194f17f0e88d_20 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第三条（节选）　本条例所称永久基本农田储备区，是指具有良好农田基础设施、具备补充划定为永久基本农田的耕地集中分布区域。
定义的属类与限定语核对
-/
def check_e86f86c458f6_3 : Rule :=
  ⟨"永久基本农田储备区", "具有良好农田基础设施、具备补充划定为永久基本农田", "耕地集中分布区域", []⟩
theorem rule_e86f86c458f6_3 (e : Evidence) :
    review check_e86f86c458f6_3 e = .matched ↔ fits check_e86f86c458f6_3 e :=
  matched_iff check_e86f86c458f6_3 e
example : tests check_e86f86c458f6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_a54a85d9a01c_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_a54a85d9a01c_2 (e : Evidence) :
    review check_a54a85d9a01c_2 e = .matched ↔ fits check_a54a85d9a01c_2 e :=
  matched_iff check_a54a85d9a01c_2 e
example : tests check_a54a85d9a01c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
