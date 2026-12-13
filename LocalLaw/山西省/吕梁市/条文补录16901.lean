import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十九条（节选）　本条例中有关专业用语的含义：（一）专有部分，是指在构造上和利用上具有独立性、由单个业主独立使用、处分的物业部位，一般包括：门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；业主自用的门窗、卫生洁具和通向总管的供水、排水、供暖、燃气管道、电线以及水、电、气、热户表等设备。（二）共有部分，是指由物业服务区域内全体业主或者部分业主共有的部位，一般包括：物业的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道等。
按共同前提逐项核对前两项归属
-/
def check_704841aea4cf_59 : Rule :=
  ⟨"本条例中有关专业用语的含义", .member, "专有部分，是指在构造上和利用上具有独立性、由单个业主独立使用、处分的物业部位，一般包括：门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；业主自用的门窗、卫生洁具和通向总管的供水、排水、供暖、燃气管道、电线以及水、电、气、热户表等设备", "共有部分，是指由物业服务区域内全体业主或者部分业主共有的部位，一般包括：物业的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道等"⟩
theorem rule_704841aea4cf_59 (e : Evidence) (i : Position) :
    review check_704841aea4cf_59 e i = .listed ↔
    e.applies check_704841aea4cf_59 i (words check_704841aea4cf_59 i) = .yes ∧
    e.fact check_704841aea4cf_59 i (words check_704841aea4cf_59 i) = .yes :=
  positive_iff check_704841aea4cf_59 e i
example : tests check_704841aea4cf_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十六条（节选）　单位和个人应当维护社区秩序，遵守下列规定：（一）饲养宠物采取必要的安全、卫生措施，不得干扰他人正常生活和危及他人人身安全，不得在城市居民小区饲养家禽、家畜；（二）不得从建筑物、构筑物内向外抛掷物品；
按共同前提逐项核对前两项归属
-/
def check_bc072e6bf9dd_16 : Rule :=
  ⟨"单位和个人应当维护社区秩序，遵守下列规定", .member, "饲养宠物采取必要的安全、卫生措施，不得干扰他人正常生活和危及他人人身安全，不得在城市居民小区饲养家禽、家畜", "不得从建筑物、构筑物内向外抛掷物品"⟩
theorem rule_bc072e6bf9dd_16 (e : Evidence) (i : Position) :
    review check_bc072e6bf9dd_16 e i = .listed ↔
    e.applies check_bc072e6bf9dd_16 i (words check_bc072e6bf9dd_16 i) = .yes ∧
    e.fact check_bc072e6bf9dd_16 i (words check_bc072e6bf9dd_16 i) = .yes :=
  positive_iff check_bc072e6bf9dd_16 e i
example : tests check_bc072e6bf9dd_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十九条（节选）　机动车维修企业应当遵守以下规定:（一）配备排气污染治理专业技术人员和合格的测量设备；（二）维修合格后向机动车所有人提供修理清单；
按共同前提逐项核对前两项归属
-/
def check_5b4100ec8d2b_19 : Rule :=
  ⟨"机动车维修企业应当遵守以下规定", .member, "配备排气污染治理专业技术人员和合格的测量设备", "维修合格后向机动车所有人提供修理清单"⟩
theorem rule_5b4100ec8d2b_19 (e : Evidence) (i : Position) :
    review check_5b4100ec8d2b_19 e i = .listed ↔
    e.applies check_5b4100ec8d2b_19 i (words check_5b4100ec8d2b_19 i) = .yes ∧
    e.fact check_5b4100ec8d2b_19 i (words check_5b4100ec8d2b_19 i) = .yes :=
  positive_iff check_5b4100ec8d2b_19 e i
example : tests check_5b4100ec8d2b_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第五十六条（节选）　本条例下列用语的含义是：（一）集中供热：是指利用热电联产、区域锅炉、工业余热等集中热源所产生的蒸汽、热水通过供热设施为热用户提供生产和生活用热的行为。（二）集中供热设施：是指热源厂区外至建筑区划外之间的供热管网、换热站等供热设施。
按共同前提逐项核对前两项归属
-/
def check_a3c4bd92e616_56 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "集中供热：是指利用热电联产、区域锅炉、工业余热等集中热源所产生的蒸汽、热水通过供热设施为热用户提供生产和生活用热的行为", "集中供热设施：是指热源厂区外至建筑区划外之间的供热管网、换热站等供热设施"⟩
theorem rule_a3c4bd92e616_56 (e : Evidence) (i : Position) :
    review check_a3c4bd92e616_56 e i = .listed ↔
    e.applies check_a3c4bd92e616_56 i (words check_a3c4bd92e616_56 i) = .yes ∧
    e.fact check_a3c4bd92e616_56 i (words check_a3c4bd92e616_56 i) = .yes :=
  positive_iff check_a3c4bd92e616_56 e i
example : tests check_a3c4bd92e616_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十四条（节选）　市、县（市、区）人民政府对非物质文化遗产代表性项目及其代表性传承人实行分级保护：（一）对国家级非物质文化遗产代表性项目应当编制专项保护计划，配套单项扶持资金，设立展示场馆，为代表性传承人提供必要的传习场所；（二）对省级非物质文化遗产代表性项目应当编制专项保护计划，配套必要的保护经费，设立必要的展示场所，对代表性传承人提供必要的传习场所；
按共同前提逐项核对前两项归属
-/
def check_ee9e0fdf7f8b_14 : Rule :=
  ⟨"市、县（市、区）人民政府对非物质文化遗产代表性项目及其代表性传承人实行分级保护", .member, "对国家级非物质文化遗产代表性项目应当编制专项保护计划，配套单项扶持资金，设立展示场馆，为代表性传承人提供必要的传习场所", "对省级非物质文化遗产代表性项目应当编制专项保护计划，配套必要的保护经费，设立必要的展示场所，对代表性传承人提供必要的传习场所"⟩
theorem rule_ee9e0fdf7f8b_14 (e : Evidence) (i : Position) :
    review check_ee9e0fdf7f8b_14 e i = .listed ↔
    e.applies check_ee9e0fdf7f8b_14 i (words check_ee9e0fdf7f8b_14 i) = .yes ∧
    e.fact check_ee9e0fdf7f8b_14 i (words check_ee9e0fdf7f8b_14 i) = .yes :=
  positive_iff check_ee9e0fdf7f8b_14 e i
example : tests check_ee9e0fdf7f8b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
