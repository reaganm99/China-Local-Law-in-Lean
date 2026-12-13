import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十一条（节选）　推动形成城市社区协商机制。
地方行动与政策成效分开记录
-/
def check_d4a0d6f40023_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "形成城市社区协商机制"⟩
theorem rule_d4a0d6f40023_21 (e : Evidence) (f : String → Fact) :
    ((review check_d4a0d6f40023_21 e).1 = .recorded ↔
      check_d4a0d6f40023_21.verbs ≠ [] ∧ e.scope check_d4a0d6f40023_21.context = .yes ∧
      e.sameSubject check_d4a0d6f40023_21.subject = .yes ∧
      ∀ v ∈ check_d4a0d6f40023_21.verbs, e.measure v check_d4a0d6f40023_21.subject = .yes) ∧
    review check_d4a0d6f40023_21 {e with outcome := f} = ((review check_d4a0d6f40023_21 e).1, f check_d4a0d6f40023_21.subject) :=
  ⟨recorded_iff check_d4a0d6f40023_21 e, outcome_independent check_d4a0d6f40023_21 e f⟩
example : tests check_d4a0d6f40023_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十四条（节选）　加强社区公园、口袋公园等城市公园和绿道的建设，提升绿地率、人均公园绿地面积，为公众提供更多绿色活动空间。
地方行动与政策成效分开记录
-/
def check_a1efe5e31b9a_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "社区公园、口袋公园等城市公园和绿道的建设，提升绿地率、人均公园绿地面积，为公众提供更多绿色活动空间"⟩
theorem rule_a1efe5e31b9a_24 (e : Evidence) (f : String → Fact) :
    ((review check_a1efe5e31b9a_24 e).1 = .recorded ↔
      check_a1efe5e31b9a_24.verbs ≠ [] ∧ e.scope check_a1efe5e31b9a_24.context = .yes ∧
      e.sameSubject check_a1efe5e31b9a_24.subject = .yes ∧
      ∀ v ∈ check_a1efe5e31b9a_24.verbs, e.measure v check_a1efe5e31b9a_24.subject = .yes) ∧
    review check_a1efe5e31b9a_24 {e with outcome := f} = ((review check_a1efe5e31b9a_24 e).1, f check_a1efe5e31b9a_24.subject) :=
  ⟨recorded_iff check_a1efe5e31b9a_24 e, outcome_independent check_a1efe5e31b9a_24 e f⟩
example : tests check_a1efe5e31b9a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十二条（节选）　鼓励城乡社区深入践行“与邻为善，以邻为伴”的理念，动员社区居民和驻地单位为需要帮助的个人和家庭提供志愿服务。
地方行动与政策成效分开记录
-/
def check_f4a13763b3db_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "城乡社区深入践行“与邻为善，以邻为伴”的理念，动员社区居民和驻地单位为需要帮助的个人和家庭提供志愿服务"⟩
theorem rule_f4a13763b3db_32 (e : Evidence) (f : String → Fact) :
    ((review check_f4a13763b3db_32 e).1 = .recorded ↔
      check_f4a13763b3db_32.verbs ≠ [] ∧ e.scope check_f4a13763b3db_32.context = .yes ∧
      e.sameSubject check_f4a13763b3db_32.subject = .yes ∧
      ∀ v ∈ check_f4a13763b3db_32.verbs, e.measure v check_f4a13763b3db_32.subject = .yes) ∧
    review check_f4a13763b3db_32 {e with outcome := f} = ((review check_f4a13763b3db_32 e).1, f check_f4a13763b3db_32.subject) :=
  ⟨recorded_iff check_f4a13763b3db_32 e, outcome_independent check_f4a13763b3db_32 e f⟩
example : tests check_f4a13763b3db_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三条（节选）　市和区、县（市）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_4d4d502c67ce_3 : Rule :=
  ⟨"市和区、县（市）精神文明建设指导委员会", ["统筹"], "推进本行政区域内的文明行为促进工作"⟩
theorem rule_4d4d502c67ce_3 (e : Evidence) (f : String → Fact) :
    ((review check_4d4d502c67ce_3 e).1 = .recorded ↔
      check_4d4d502c67ce_3.verbs ≠ [] ∧ e.scope check_4d4d502c67ce_3.context = .yes ∧
      e.sameSubject check_4d4d502c67ce_3.subject = .yes ∧
      ∀ v ∈ check_4d4d502c67ce_3.verbs, e.measure v check_4d4d502c67ce_3.subject = .yes) ∧
    review check_4d4d502c67ce_3 {e with outcome := f} = ((review check_4d4d502c67ce_3 e).1, f check_4d4d502c67ce_3.subject) :=
  ⟨recorded_iff check_4d4d502c67ce_3 e, outcome_independent check_4d4d502c67ce_3 e f⟩
example : tests check_4d4d502c67ce_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第七条（节选）　鼓励开展气象灾害防御的科学技术研究，培养气象人才，支持气象灾害防御先进技术的推广和应用，提高气象灾害防御的科学技术水平。
地方行动与政策成效分开记录
-/
def check_2fdd046dfc54_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展气象灾害防御的科学技术研究，培养气象人才，支持气象灾害防御先进技术的推广和应用，提高气象灾害防御的科学技术水平"⟩
theorem rule_2fdd046dfc54_7 (e : Evidence) (f : String → Fact) :
    ((review check_2fdd046dfc54_7 e).1 = .recorded ↔
      check_2fdd046dfc54_7.verbs ≠ [] ∧ e.scope check_2fdd046dfc54_7.context = .yes ∧
      e.sameSubject check_2fdd046dfc54_7.subject = .yes ∧
      ∀ v ∈ check_2fdd046dfc54_7.verbs, e.measure v check_2fdd046dfc54_7.subject = .yes) ∧
    review check_2fdd046dfc54_7 {e with outcome := f} = ((review check_2fdd046dfc54_7 e).1, f check_2fdd046dfc54_7.subject) :=
  ⟨recorded_iff check_2fdd046dfc54_7 e, outcome_independent check_2fdd046dfc54_7 e f⟩
example : tests check_2fdd046dfc54_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第八条（节选）　鼓励国家工作人员、医务人员、教师和高等学校在校学生率先献血。
地方行动与政策成效分开记录
-/
def check_ba83d0091929_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "国家工作人员、医务人员、教师和高等学校在校学生率先献血"⟩
theorem rule_ba83d0091929_8 (e : Evidence) (f : String → Fact) :
    ((review check_ba83d0091929_8 e).1 = .recorded ↔
      check_ba83d0091929_8.verbs ≠ [] ∧ e.scope check_ba83d0091929_8.context = .yes ∧
      e.sameSubject check_ba83d0091929_8.subject = .yes ∧
      ∀ v ∈ check_ba83d0091929_8.verbs, e.measure v check_ba83d0091929_8.subject = .yes) ∧
    review check_ba83d0091929_8 {e with outcome := f} = ((review check_ba83d0091929_8 e).1, f check_ba83d0091929_8.subject) :=
  ⟨recorded_iff check_ba83d0091929_8 e, outcome_independent check_ba83d0091929_8 e f⟩
example : tests check_ba83d0091929_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三条（节选）　本市坚持新发展理念，坚持科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，深入实施科教兴市战略、人才强市战略和创新驱动发展战略，坚持教育发展、科技创新、人才培养一体推进，增强自主创新能力，建设创新沈阳。
地方行动与政策成效分开记录
-/
def check_c66ead70a2b7_3 : Rule :=
  ⟨"本市", ["坚持"], "新发展理念，坚持科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，深入实施科教兴市战略、人才强市战略和创新驱动发展战略，坚持教育发展、科技创新、人才培养一体推进，增强自主创新能力，建设创新沈阳"⟩
theorem rule_c66ead70a2b7_3 (e : Evidence) (f : String → Fact) :
    ((review check_c66ead70a2b7_3 e).1 = .recorded ↔
      check_c66ead70a2b7_3.verbs ≠ [] ∧ e.scope check_c66ead70a2b7_3.context = .yes ∧
      e.sameSubject check_c66ead70a2b7_3.subject = .yes ∧
      ∀ v ∈ check_c66ead70a2b7_3.verbs, e.measure v check_c66ead70a2b7_3.subject = .yes) ∧
    review check_c66ead70a2b7_3 {e with outcome := f} = ((review check_c66ead70a2b7_3 e).1, f check_c66ead70a2b7_3.subject) :=
  ⟨recorded_iff check_c66ead70a2b7_3 e, outcome_independent check_c66ead70a2b7_3 e f⟩
example : tests check_c66ead70a2b7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十二条（节选）　本市建立以企业为主体，以市场为导向，企业同科学技术研究开发机构、高等学校紧密合作的技术创新体系，引导和扶持企业技术创新活动，支持企业牵头国家、省和市科技攻关任务，发挥企业在技术创新中的主体作用，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力。
地方行动与政策成效分开记录
-/
def check_c66ead70a2b7_22 : Rule :=
  ⟨"本市", ["建立"], "以企业为主体，以市场为导向，企业同科学技术研究开发机构、高等学校紧密合作的技术创新体系，引导和扶持企业技术创新活动，支持企业牵头国家、省和市科技攻关任务，发挥企业在技术创新中的主体作用，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体，促进各类创新要素向企业集聚，提高企业技术创新能力"⟩
theorem rule_c66ead70a2b7_22 (e : Evidence) (f : String → Fact) :
    ((review check_c66ead70a2b7_22 e).1 = .recorded ↔
      check_c66ead70a2b7_22.verbs ≠ [] ∧ e.scope check_c66ead70a2b7_22.context = .yes ∧
      e.sameSubject check_c66ead70a2b7_22.subject = .yes ∧
      ∀ v ∈ check_c66ead70a2b7_22.verbs, e.measure v check_c66ead70a2b7_22.subject = .yes) ∧
    review check_c66ead70a2b7_22 {e with outcome := f} = ((review check_c66ead70a2b7_22 e).1, f check_c66ead70a2b7_22.subject) :=
  ⟨recorded_iff check_c66ead70a2b7_22 e, outcome_independent check_c66ead70a2b7_22 e f⟩
example : tests check_c66ead70a2b7_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
