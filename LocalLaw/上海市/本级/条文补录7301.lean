import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第二条（节选）　本条例所称中小企业，是指在本市行政区域内依法设立的有利于满足社会需要，增加就业，符合国家产业政策，生产经营规模符合国家中小企业划分标准的各种所有制和各种形式的企业。
定义的属类与限定语核对
-/
def check_475433db1909_2 : Rule :=
  ⟨"中小企业", "在本市行政区域内依法设立的有利于满足社会需要，增加就业，符合国家产业政策，生产经营规模符合国家中小企业划分标准的各种所有制和各种形式", "企业", []⟩
theorem rule_475433db1909_2 (e : Evidence) :
    review check_475433db1909_2 e = .matched ↔ fits check_475433db1909_2 e :=
  matched_iff check_475433db1909_2 e
example : tests check_475433db1909_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第三条（节选）　本条例所称的不正当竞争，是指经营者在市场交易中，违反自愿、平等、公平、诚实信用的原则和公认的商业道德而损害其他经营者的合法权益、扰乱社会经济秩序的行为。
定义的属类与限定语核对
-/
def check_e8af45c92c0a_3 : Rule :=
  ⟨"不正当竞争", "经营者在市场交易中，违反自愿、平等、公平、诚实信用的原则和公认的商业道德而损害其他经营者的合法权益、扰乱社会经济秩序", "行为", []⟩
theorem rule_e8af45c92c0a_3 (e : Evidence) :
    review check_e8af45c92c0a_3 e = .matched ↔ fits check_e8af45c92c0a_3 e :=
  matched_iff check_e8af45c92c0a_3 e
example : tests check_e8af45c92c0a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二条（节选）　本条例所称古树是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_494cf19965a3_2 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_494cf19965a3_2 (e : Evidence) :
    review check_494cf19965a3_2 e = .matched ↔ fits check_494cf19965a3_2 e :=
  matched_iff check_494cf19965a3_2 e
example : tests check_494cf19965a3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_48d2c42b3aa9_2 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_48d2c42b3aa9_2 (e : Evidence) :
    review check_48d2c42b3aa9_2 e = .matched ↔ fits check_48d2c42b3aa9_2 e :=
  matched_iff check_48d2c42b3aa9_2 e
example : tests check_48d2c42b3aa9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二条（节选）　本条例所称的商品交易市场，是指由市场经营管理者经营管理、集中多个商品经营者在场内各自独立进行现货商品交易的固定场所。
定义的属类与限定语核对
-/
def check_4f1af66b8aff_2 : Rule :=
  ⟨"商品交易市场", "由市场经营管理者经营管理、集中多个商品经营者在场内各自独立进行现货商品交易", "固定场所", []⟩
theorem rule_4f1af66b8aff_2 (e : Evidence) :
    review check_4f1af66b8aff_2 e = .matched ↔ fits check_4f1af66b8aff_2 e :=
  matched_iff check_4f1af66b8aff_2 e
example : tests check_4f1af66b8aff_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第三十四条（节选）　本条例所称结建，是指由同一主体结合地上建筑一并开发地下空间的建筑活动。
定义的属类与限定语核对
-/
def check_4e0a855a74b7_34 : Rule :=
  ⟨"结建", "由同一主体结合地上建筑一并开发地下空间", "建筑活动", []⟩
theorem rule_4e0a855a74b7_34 (e : Evidence) :
    review check_4e0a855a74b7_34 e = .matched ↔ fits check_4e0a855a74b7_34 e :=
  matched_iff check_4e0a855a74b7_34 e
example : tests check_4e0a855a74b7_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三条（节选）　本条例所称的志愿服务，是指不以获取报酬为目的，自愿以智力、体力、技能等为他人和社会提供服务和帮助的公益性活动。
定义的属类与限定语核对
-/
def check_bfa4b7a34e12_3 : Rule :=
  ⟨"志愿服务", "不以获取报酬为目的，自愿以智力、体力、技能等为他人和社会提供服务和帮助", "公益性活动", []⟩
theorem rule_bfa4b7a34e12_3 (e : Evidence) :
    review check_bfa4b7a34e12_3 e = .matched ↔ fits check_bfa4b7a34e12_3 e :=
  matched_iff check_bfa4b7a34e12_3 e
example : tests check_bfa4b7a34e12_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二条（节选）　本条例所称的旅游经营者，是指旅行社、导游服务公司、旅馆、旅游集散站、景区（点）经营者、网络旅游经营者和旅游线路经营者等从事旅游经营活动的单位或者个人。
定义的列明主体择一核对
-/
def check_e522a675232f_2 : Rule :=
  ⟨"旅游经营者", "旅行社、导游服务公司、旅馆、旅游集散站、景区（点）经营者、网络旅游经营者和旅游线路经营者等从事旅游经营活动", "单位", ["个人"]⟩
theorem rule_e522a675232f_2 (e : Evidence) :
    review check_e522a675232f_2 e = .matched ↔ fits check_e522a675232f_2 e :=
  matched_iff check_e522a675232f_2 e
example : tests check_e522a675232f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四十三条（节选）　本条例所称的地方标准化技术委员会，是指由市标准化行政主管部门统一组建，在一定专业领域内，从事标准起草和技术审查等标准化工作的非法人技术组织。
定义的属类与限定语核对
-/
def check_d4b3f4024383_43 : Rule :=
  ⟨"地方标准化技术委员会", "由市标准化行政主管部门统一组建，在一定专业领域内，从事标准起草和技术审查等标准化工作", "非法人技术组织", []⟩
theorem rule_d4b3f4024383_43 (e : Evidence) :
    review check_d4b3f4024383_43 e = .matched ↔ fits check_d4b3f4024383_43 e :=
  matched_iff check_d4b3f4024383_43 e
example : tests check_d4b3f4024383_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第三条（节选）　本条例所称检验检测，是指依据相关标准、技术规范或者约定的方法，利用仪器设备、环境设施等技术条件和专业技能，确定被检对象的特性，并出具数据、结果的活动。
定义的属类与限定语核对
-/
def check_7efc45a17005_3 : Rule :=
  ⟨"检验检测", "依据相关标准、技术规范或者约定的方法，利用仪器设备、环境设施等技术条件和专业技能，确定被检对象的特性，并出具数据、结果", "活动", []⟩
theorem rule_7efc45a17005_3 (e : Evidence) :
    review check_7efc45a17005_3 e = .matched ↔ fits check_7efc45a17005_3 e :=
  matched_iff check_7efc45a17005_3 e
example : tests check_7efc45a17005_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五十四条（节选）　本条例所称信用服务机构，是指依法设立，向社会提供信用产品、从事信用咨询、信用风险控制等相关经营活动的专业服务机构。
定义的属类与限定语核对
-/
def check_a75a1106ebe2_54 : Rule :=
  ⟨"信用服务机构", "依法设立，向社会提供信用产品、从事信用咨询、信用风险控制等相关经营活动", "专业服务机构", []⟩
theorem rule_a75a1106ebe2_54 (e : Evidence) :
    review check_a75a1106ebe2_54 e = .matched ↔ fits check_a75a1106ebe2_54 e :=
  matched_iff check_a75a1106ebe2_54 e
example : tests check_a75a1106ebe2_54 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十九条（节选）　本条例所称绿化设施，是指绿地中供人游览、观赏、休憩的各类构筑物，以及用于绿化养护管理的各种辅助设施。
定义的属类与限定语核对
-/
def check_56ed3d6c96c9_49 : Rule :=
  ⟨"绿化设施", "绿地中供人游览、观赏、休憩的各类构筑物，以及用于绿化养护管理", "各种辅助设施", []⟩
theorem rule_56ed3d6c96c9_49 (e : Evidence) :
    review check_56ed3d6c96c9_49 e = .matched ↔ fits check_56ed3d6c96c9_49 e :=
  matched_iff check_56ed3d6c96c9_49 e
example : tests check_56ed3d6c96c9_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三条（节选）　本条例所称的集体协商，是指企业职工一方与企业就劳动关系有关事项进行平等协商的活动。
定义的属类与限定语核对
-/
def check_1a6e6038a7bd_3 : Rule :=
  ⟨"集体协商", "企业职工一方与企业就劳动关系有关事项进行平等协商", "活动", []⟩
theorem rule_1a6e6038a7bd_3 (e : Evidence) :
    review check_1a6e6038a7bd_3 e = .matched ↔ fits check_1a6e6038a7bd_3 e :=
  matched_iff check_1a6e6038a7bd_3 e
example : tests check_1a6e6038a7bd_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
