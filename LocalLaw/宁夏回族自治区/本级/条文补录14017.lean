import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十一条（节选）　从事旅游业的经营者，应当按照约定的时间和内容，为消费者办好有关旅游手续，
遵照依据核对
-/
def check_3bcca7453f14_11 : Rule := ⟨"从事旅游业的经营者，", .source, "按照", "约定的时间和内容", "为消费者办好有关旅游手续"⟩
theorem rule_3bcca7453f14_11 (e : Evidence) :
    review check_3bcca7453f14_11 e = .met ↔ fulfilled check_3bcca7453f14_11 e :=
  met_iff check_3bcca7453f14_11 e
example : tests check_3bcca7453f14_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十三条（节选）　图书馆、文化馆、博物馆、美术馆、科技馆、青少年宫等场所，应当根据未成年人特点，建立和完善专门面向未成年人的阅读服务设施，
遵照依据核对
-/
def check_3627bc34ca93_23 : Rule := ⟨"图书馆、文化馆、博物馆、美术馆、科技馆、青少年宫等场所，", .source, "根据", "未成年人特点", "建立和完善专门面向未成年人的阅读服务设施"⟩
theorem rule_3627bc34ca93_23 (e : Evidence) :
    review check_3627bc34ca93_23 e = .met ↔ fulfilled check_3627bc34ca93_23 e :=
  met_iff check_3627bc34ca93_23 e
example : tests check_3627bc34ca93_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十条（节选）　家庭服务经营者应当按照劳动合同约定安排家庭服务人员工作，
遵照依据核对
-/
def check_0a83b2fe9373_10 : Rule := ⟨"家庭服务经营者", .source, "按照", "劳动合同约定", "安排家庭服务人员工作"⟩
theorem rule_0a83b2fe9373_10 (e : Evidence) :
    review check_0a83b2fe9373_10 e = .met ↔ fulfilled check_0a83b2fe9373_10 e :=
  met_iff check_0a83b2fe9373_10 e
example : tests check_0a83b2fe9373_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十六条（节选）　档案馆对寄存档案的公布，应当按照约定办理，
遵照依据核对
-/
def check_ebb54f093d10_26 : Rule := ⟨"档案馆对寄存档案的公布，", .source, "按照", "约定", "办理"⟩
theorem rule_ebb54f093d10_26 (e : Evidence) :
    review check_ebb54f093d10_26 e = .met ↔ fulfilled check_ebb54f093d10_26 e :=
  met_iff check_ebb54f093d10_26 e
example : tests check_ebb54f093d10_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十八条（节选）　各级人民政府及其有关部门应当根据干旱灾害发生情况，因地制宜修建中小型蓄水、引水、提水和雨水集蓄利用等抗旱工程，
遵照依据核对
-/
def check_3041c040a94d_18 : Rule := ⟨"各级人民政府及其有关部门", .source, "根据", "干旱灾害发生情况", "因地制宜修建中小型蓄水、引水、提水和雨水集蓄利用等抗旱工程"⟩
theorem rule_3041c040a94d_18 (e : Evidence) :
    review check_3041c040a94d_18 e = .met ↔ fulfilled check_3041c040a94d_18 e :=
  met_iff check_3041c040a94d_18 e
example : tests check_3041c040a94d_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十六条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，
遵照依据核对
-/
def check_5481e0afd7a1_46 : Rule := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", .source, "按照", "排污许可证的要求和有关标准", "规范"⟩
theorem rule_5481e0afd7a1_46 (e : Evidence) :
    review check_5481e0afd7a1_46 e = .met ↔ fulfilled check_5481e0afd7a1_46 e :=
  met_iff check_5481e0afd7a1_46 e
example : tests check_5481e0afd7a1_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十五条（节选）　生产、经营清真食品的企业和个体工商户，应当按照回族等少数民族的清真饮食习惯开展生产、经营活动，
遵照依据核对
-/
def check_90ce0cc03161_15 : Rule := ⟨"生产、经营清真食品的企业和个体工商户，", .source, "按照", "回族等少数民族的清真饮食习惯", "开展生产、经营活动"⟩
theorem rule_90ce0cc03161_15 (e : Evidence) :
    review check_90ce0cc03161_15 e = .met ↔ fulfilled check_90ce0cc03161_15 e :=
  met_iff check_90ce0cc03161_15 e
example : tests check_90ce0cc03161_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十三条（节选）　各级人民政府及有关部门、相关单位应当按照相关标准要求，组织开展卫生城镇、健康社区、健康单位等创建活动，
遵照依据核对
-/
def check_7927c0488fde_13 : Rule := ⟨"各级人民政府及有关部门、相关单位", .source, "按照", "相关标准要求", "组织开展卫生城镇、健康社区、健康单位等创建活动"⟩
theorem rule_7927c0488fde_13 (e : Evidence) :
    review check_7927c0488fde_13 e = .met ↔ fulfilled check_7927c0488fde_13 e :=
  met_iff check_7927c0488fde_13 e
example : tests check_7927c0488fde_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十一条（节选）　幼儿园应当结合幼儿认知发展水平，启蒙幼儿认识自然环境，
结合情形核对
-/
def check_7edd445f21b1_11 : Rule := ⟨"幼儿园", .circumstance, "结合", "幼儿认知发展水平", "启蒙幼儿认识自然环境"⟩
theorem rule_7edd445f21b1_11 (e : Evidence) :
    review check_7edd445f21b1_11 e = .met ↔ fulfilled check_7edd445f21b1_11 e :=
  met_iff check_7edd445f21b1_11 e
example : tests check_7edd445f21b1_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
