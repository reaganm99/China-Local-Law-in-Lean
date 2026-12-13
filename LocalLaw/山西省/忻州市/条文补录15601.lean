import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四条（节选）　代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
地方行动与政策成效分开记录
-/
def check_7984eee300de_4 : Rule :=
  ⟨"代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_7984eee300de_4 (e : Evidence) (f : String → Fact) :
    ((review check_7984eee300de_4 e).1 = .recorded ↔
      check_7984eee300de_4.verbs ≠ [] ∧ e.scope check_7984eee300de_4.context = .yes ∧
      e.sameSubject check_7984eee300de_4.subject = .yes ∧
      ∀ v ∈ check_7984eee300de_4.verbs, e.measure v check_7984eee300de_4.subject = .yes) ∧
    review check_7984eee300de_4 {e with outcome := f} = ((review check_7984eee300de_4 e).1, f check_7984eee300de_4.subject) :=
  ⟨recorded_iff check_7984eee300de_4 e, outcome_independent check_7984eee300de_4 e f⟩
example : tests check_7984eee300de_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十三条（节选）　推动数字技术和法兰产业深度融合，实现生产设备与信息系统互联互通，设计、生产、管理、服务等全流程数字化改造升级。
地方行动与政策成效分开记录
-/
def check_30a8bf37de5d_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "数字技术和法兰产业深度融合，实现生产设备与信息系统互联互通，设计、生产、管理、服务等全流程数字化改造升级"⟩
theorem rule_30a8bf37de5d_13 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_13 e).1 = .recorded ↔
      check_30a8bf37de5d_13.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_13.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_13.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_13.verbs, e.measure v check_30a8bf37de5d_13.subject = .yes) ∧
    review check_30a8bf37de5d_13 {e with outcome := f} = ((review check_30a8bf37de5d_13 e).1, f check_30a8bf37de5d_13.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_13 e, outcome_independent check_30a8bf37de5d_13 e f⟩
example : tests check_30a8bf37de5d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十四条（节选）　鼓励法兰企业加强能量系统优化、余热余压利用、高效节能装备应用、可再生能源利用等，支持企业创建绿色工厂、绿色供应链管理企业。
地方行动与政策成效分开记录
-/
def check_30a8bf37de5d_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "法兰企业加强能量系统优化、余热余压利用、高效节能装备应用、可再生能源利用等，支持企业创建绿色工厂、绿色供应链管理企业"⟩
theorem rule_30a8bf37de5d_14 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_14 e).1 = .recorded ↔
      check_30a8bf37de5d_14.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_14.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_14.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_14.verbs, e.measure v check_30a8bf37de5d_14.subject = .yes) ∧
    review check_30a8bf37de5d_14 {e with outcome := f} = ((review check_30a8bf37de5d_14 e).1, f check_30a8bf37de5d_14.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_14 e, outcome_independent check_30a8bf37de5d_14 e f⟩
example : tests check_30a8bf37de5d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十七条（节选）　鼓励金融机构开发针对法兰产业的金融产品，完善授信制度，降低法兰企业融资门槛，支持引导法兰企业对接多层次资本市场，拓宽融资渠道，鼓励符合条件的法兰企业挂牌、上市、发债。
地方行动与政策成效分开记录
-/
def check_30a8bf37de5d_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构开发针对法兰产业的金融产品，完善授信制度，降低法兰企业融资门槛，支持引导法兰企业对接多层次资本市场，拓宽融资渠道，鼓励符合条件的法兰企业挂牌、上市、发债"⟩
theorem rule_30a8bf37de5d_27 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_27 e).1 = .recorded ↔
      check_30a8bf37de5d_27.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_27.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_27.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_27.verbs, e.measure v check_30a8bf37de5d_27.subject = .yes) ∧
    review check_30a8bf37de5d_27 {e with outcome := f} = ((review check_30a8bf37de5d_27 e).1, f check_30a8bf37de5d_27.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_27 e, outcome_independent check_30a8bf37de5d_27 e f⟩
example : tests check_30a8bf37de5d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
