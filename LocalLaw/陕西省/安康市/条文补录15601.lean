import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第二十一条（节选）　支持执业医师和注册护士到居家养老服务机构内设医疗机构、医养结合机构多点执业；
地方行动与政策成效分开记录
-/
def check_7b9186209e1a_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "执业医师和注册护士到居家养老服务机构内设医疗机构、医养结合机构多点执业"⟩
theorem rule_7b9186209e1a_21 (e : Evidence) (f : String → Fact) :
    ((review check_7b9186209e1a_21 e).1 = .recorded ↔
      check_7b9186209e1a_21.verbs ≠ [] ∧ e.scope check_7b9186209e1a_21.context = .yes ∧
      e.sameSubject check_7b9186209e1a_21.subject = .yes ∧
      ∀ v ∈ check_7b9186209e1a_21.verbs, e.measure v check_7b9186209e1a_21.subject = .yes) ∧
    review check_7b9186209e1a_21 {e with outcome := f} = ((review check_7b9186209e1a_21 e).1, f check_7b9186209e1a_21.subject) :=
  ⟨recorded_iff check_7b9186209e1a_21 e, outcome_independent check_7b9186209e1a_21 e f⟩
example : tests check_7b9186209e1a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十条（节选）　鼓励探索建立校团合作办学、人才定向培养等办学机制。
地方行动与政策成效分开记录
-/
def check_5b9ac36e4944_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "探索建立校团合作办学、人才定向培养等办学机制"⟩
theorem rule_5b9ac36e4944_10 (e : Evidence) (f : String → Fact) :
    ((review check_5b9ac36e4944_10 e).1 = .recorded ↔
      check_5b9ac36e4944_10.verbs ≠ [] ∧ e.scope check_5b9ac36e4944_10.context = .yes ∧
      e.sameSubject check_5b9ac36e4944_10.subject = .yes ∧
      ∀ v ∈ check_5b9ac36e4944_10.verbs, e.measure v check_5b9ac36e4944_10.subject = .yes) ∧
    review check_5b9ac36e4944_10 {e with outcome := f} = ((review check_5b9ac36e4944_10 e).1, f check_5b9ac36e4944_10.subject) :=
  ⟨recorded_iff check_5b9ac36e4944_10 e, outcome_independent check_5b9ac36e4944_10 e f⟩
example : tests check_5b9ac36e4944_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四条（节选）　建立完善市、县（市、区）、镇人民政府或者街道办事处、村（居）民委员会四级物业服务与管理工作的监管体系。
地方行动与政策成效分开记录
-/
def check_653562bb8a03_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善市、县（市、区）、镇人民政府或者街道办事处、村（居）民委员会四级物业服务与管理工作的监管体系"⟩
theorem rule_653562bb8a03_4 (e : Evidence) (f : String → Fact) :
    ((review check_653562bb8a03_4 e).1 = .recorded ↔
      check_653562bb8a03_4.verbs ≠ [] ∧ e.scope check_653562bb8a03_4.context = .yes ∧
      e.sameSubject check_653562bb8a03_4.subject = .yes ∧
      ∀ v ∈ check_653562bb8a03_4.verbs, e.measure v check_653562bb8a03_4.subject = .yes) ∧
    review check_653562bb8a03_4 {e with outcome := f} = ((review check_653562bb8a03_4 e).1, f check_653562bb8a03_4.subject) :=
  ⟨recorded_iff check_653562bb8a03_4 e, outcome_independent check_653562bb8a03_4 e f⟩
example : tests check_653562bb8a03_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十四条（节选）　市、县（市、区）人民政府支持企业、事业单位、高等学校、科研院所及其他组织和个人开展硒资源保护与利用基础和应用研究。
地方行动与政策成效分开记录
-/
def check_cb192b0190a6_14 : Rule :=
  ⟨"市、县（市、区）人民政府", ["支持"], "企业、事业单位、高等学校、科研院所及其他组织和个人开展硒资源保护与利用基础和应用研究"⟩
theorem rule_cb192b0190a6_14 (e : Evidence) (f : String → Fact) :
    ((review check_cb192b0190a6_14 e).1 = .recorded ↔
      check_cb192b0190a6_14.verbs ≠ [] ∧ e.scope check_cb192b0190a6_14.context = .yes ∧
      e.sameSubject check_cb192b0190a6_14.subject = .yes ∧
      ∀ v ∈ check_cb192b0190a6_14.verbs, e.measure v check_cb192b0190a6_14.subject = .yes) ∧
    review check_cb192b0190a6_14 {e with outcome := f} = ((review check_cb192b0190a6_14 e).1, f check_cb192b0190a6_14.subject) :=
  ⟨recorded_iff check_cb192b0190a6_14 e, outcome_independent check_cb192b0190a6_14 e f⟩
example : tests check_cb192b0190a6_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
