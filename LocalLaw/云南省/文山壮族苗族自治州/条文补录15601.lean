import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十四条（节选）　鼓励乡村畜禽养殖实行圈养，人畜分离，采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，实现就地就近资源化利用。
地方行动与政策成效分开记录
-/
def check_f9aa647760df_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "乡村畜禽养殖实行圈养，人畜分离，采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，实现就地就近资源化利用"⟩
theorem rule_f9aa647760df_14 (e : Evidence) (f : String → Fact) :
    ((review check_f9aa647760df_14 e).1 = .recorded ↔
      check_f9aa647760df_14.verbs ≠ [] ∧ e.scope check_f9aa647760df_14.context = .yes ∧
      e.sameSubject check_f9aa647760df_14.subject = .yes ∧
      ∀ v ∈ check_f9aa647760df_14.verbs, e.measure v check_f9aa647760df_14.subject = .yes) ∧
    review check_f9aa647760df_14 {e with outcome := f} = ((review check_f9aa647760df_14 e).1, f check_f9aa647760df_14.subject) :=
  ⟨recorded_iff check_f9aa647760df_14 e, outcome_independent check_f9aa647760df_14 e f⟩
example : tests check_f9aa647760df_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十一条（节选）　支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供村（社区）助餐服务。
地方行动与政策成效分开记录
-/
def check_c051385cd0d4_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供村（社区）助餐服务"⟩
theorem rule_c051385cd0d4_21 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_21 e).1 = .recorded ↔
      check_c051385cd0d4_21.verbs ≠ [] ∧ e.scope check_c051385cd0d4_21.context = .yes ∧
      e.sameSubject check_c051385cd0d4_21.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_21.verbs, e.measure v check_c051385cd0d4_21.subject = .yes) ∧
    review check_c051385cd0d4_21 {e with outcome := f} = ((review check_c051385cd0d4_21 e).1, f check_c051385cd0d4_21.subject) :=
  ⟨recorded_iff check_c051385cd0d4_21 e, outcome_independent check_c051385cd0d4_21 e f⟩
example : tests check_c051385cd0d4_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十一条（节选）　支持符合条件的医疗机构设立养老服务机构，开展康复和护理医疗服务。
地方行动与政策成效分开记录
-/
def check_c051385cd0d4_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "符合条件的医疗机构设立养老服务机构，开展康复和护理医疗服务"⟩
theorem rule_c051385cd0d4_31 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_31 e).1 = .recorded ↔
      check_c051385cd0d4_31.verbs ≠ [] ∧ e.scope check_c051385cd0d4_31.context = .yes ∧
      e.sameSubject check_c051385cd0d4_31.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_31.verbs, e.measure v check_c051385cd0d4_31.subject = .yes) ∧
    review check_c051385cd0d4_31 {e with outcome := f} = ((review check_c051385cd0d4_31 e).1, f check_c051385cd0d4_31.subject) :=
  ⟨recorded_iff check_c051385cd0d4_31 e, outcome_independent check_c051385cd0d4_31 e f⟩
example : tests check_c051385cd0d4_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十四条（节选）　鼓励和支持相关企业、行业培育以康养产业为主体的养老服务产业，依托旅游、多元民族文化、特色中医药、少数民族医药等资源优势，开发老年休闲度假服务项目、养生养老项目以及老年医疗药品、绿色保健食品等健康产品。
同一事项的两项地方行动记录
-/
def check_c051385cd0d4_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "相关企业、行业培育以康养产业为主体的养老服务产业，依托旅游、多元民族文化、特色中医药、少数民族医药等资源优势，开发老年休闲度假服务项目、养生养老项目以及老年医疗药品、绿色保健食品等健康产品"⟩
theorem rule_c051385cd0d4_34 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_34 e).1 = .recorded ↔
      check_c051385cd0d4_34.verbs ≠ [] ∧ e.scope check_c051385cd0d4_34.context = .yes ∧
      e.sameSubject check_c051385cd0d4_34.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_34.verbs, e.measure v check_c051385cd0d4_34.subject = .yes) ∧
    review check_c051385cd0d4_34 {e with outcome := f} = ((review check_c051385cd0d4_34 e).1, f check_c051385cd0d4_34.subject) :=
  ⟨recorded_iff check_c051385cd0d4_34 e, outcome_independent check_c051385cd0d4_34 e f⟩
example : tests check_c051385cd0d4_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
