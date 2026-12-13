import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十七条（节选）　建立和完善产业科创人才梯度培养机制，加大对青年科技人才的培养力度，建立自然科学基金等对青年科技人才的稳定支持机制，强化对创新创业人才的培养。
地方治理明确措施的记录
-/
def check_a3dfeb309317_17 : Rule :=
  ⟨"建立和完善产业科创人才梯度培养机制，", ["加大"], "对青年科技人才的培养力度"⟩
theorem rule_a3dfeb309317_17 (e : Evidence) (f : String → Fact) :
    ((review check_a3dfeb309317_17 e).1 = .recorded ↔
      check_a3dfeb309317_17.verbs ≠ [] ∧ e.scope check_a3dfeb309317_17.context = .yes ∧
      e.sameSubject check_a3dfeb309317_17.subject = .yes ∧
      ∀ v ∈ check_a3dfeb309317_17.verbs, e.measure v check_a3dfeb309317_17.subject = .yes) ∧
    review check_a3dfeb309317_17 {e with outcome := f} = ((review check_a3dfeb309317_17 e).1, f check_a3dfeb309317_17.subject) :=
  ⟨recorded_iff check_a3dfeb309317_17 e, outcome_independent check_a3dfeb309317_17 e f⟩
example : tests check_a3dfeb309317_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第六条（节选）　加强与相关城市优化营商环境的交流合作，以长江三角洲区域城市群、南京都市圈、宁镇扬一体化为重点，推进政务服务标准统一、资质互认、区域通办，促进市场要素有序自由流动，加强立法、执法、司法合作协同。
地方治理明确措施的记录
-/
def check_e58a39aaac9d_6 : Rule :=
  ⟨"加强与相关城市优化营商环境的交流合作，以长江三角洲区域城市群、南京都市圈、宁镇扬一体化为重点，", ["推进"], "政务服务标准统一、资质互认、区域通办"⟩
theorem rule_e58a39aaac9d_6 (e : Evidence) (f : String → Fact) :
    ((review check_e58a39aaac9d_6 e).1 = .recorded ↔
      check_e58a39aaac9d_6.verbs ≠ [] ∧ e.scope check_e58a39aaac9d_6.context = .yes ∧
      e.sameSubject check_e58a39aaac9d_6.subject = .yes ∧
      ∀ v ∈ check_e58a39aaac9d_6.verbs, e.measure v check_e58a39aaac9d_6.subject = .yes) ∧
    review check_e58a39aaac9d_6 {e with outcome := f} = ((review check_e58a39aaac9d_6 e).1, f check_e58a39aaac9d_6.subject) :=
  ⟨recorded_iff check_e58a39aaac9d_6 e, outcome_independent check_e58a39aaac9d_6 e f⟩
example : tests check_e58a39aaac9d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十条（节选）　依法平等保护各类市场主体合法权益，保障各类市场主体在经济活动中的权利平等、机会平等、规则平等，依法保护企业经营者人身权、财产权和经营自主权。
地方治理明确措施的记录
-/
def check_e58a39aaac9d_40 : Rule :=
  ⟨"依法平等保护各类市场主体合法权益，", ["保障"], "各类市场主体在经济活动中的权利平等、机会平等、规则平等"⟩
theorem rule_e58a39aaac9d_40 (e : Evidence) (f : String → Fact) :
    ((review check_e58a39aaac9d_40 e).1 = .recorded ↔
      check_e58a39aaac9d_40.verbs ≠ [] ∧ e.scope check_e58a39aaac9d_40.context = .yes ∧
      e.sameSubject check_e58a39aaac9d_40.subject = .yes ∧
      ∀ v ∈ check_e58a39aaac9d_40.verbs, e.measure v check_e58a39aaac9d_40.subject = .yes) ∧
    review check_e58a39aaac9d_40 {e with outcome := f} = ((review check_e58a39aaac9d_40 e).1, f check_e58a39aaac9d_40.subject) :=
  ⟨recorded_iff check_e58a39aaac9d_40 e, outcome_independent check_e58a39aaac9d_40 e f⟩
example : tests check_e58a39aaac9d_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第五条（节选）　扬州市世界遗产保护管理办公室（大运河遗产保护管理办公室）负责开展大运河文化遗产的价值研究、文化传承和宣传弘扬等工作，推动大运河文化遗产活化利用和文旅融合发展，并维护、运行大运河文化遗产监测管理平台。
地方治理明确措施的记录
-/
def check_cf5176a3d232_5 : Rule :=
  ⟨"扬州市世界遗产保护管理办公室（大运河遗产保护管理办公室）负责", ["开展"], "大运河文化遗产的价值研究、文化传承和宣传弘扬等工作"⟩
theorem rule_cf5176a3d232_5 (e : Evidence) (f : String → Fact) :
    ((review check_cf5176a3d232_5 e).1 = .recorded ↔
      check_cf5176a3d232_5.verbs ≠ [] ∧ e.scope check_cf5176a3d232_5.context = .yes ∧
      e.sameSubject check_cf5176a3d232_5.subject = .yes ∧
      ∀ v ∈ check_cf5176a3d232_5.verbs, e.measure v check_cf5176a3d232_5.subject = .yes) ∧
    review check_cf5176a3d232_5 {e with outcome := f} = ((review check_cf5176a3d232_5 e).1, f check_cf5176a3d232_5.subject) :=
  ⟨recorded_iff check_cf5176a3d232_5 e, outcome_independent check_cf5176a3d232_5 e f⟩
example : tests check_cf5176a3d232_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
