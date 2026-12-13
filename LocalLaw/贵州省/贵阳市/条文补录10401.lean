import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十三条（节选）　鼓励、支持符合条件的旅游企业进入资本市场，以发行股票、债券等融资方式吸纳社会资金。
两项措施逐项核对
-/
def check_fbcf66140d21_13 : Rule :=
  ⟨"", ["鼓励", "支持"], "符合条件的旅游企业进入资本市场，以发行股票、债券等融资方式吸纳社会资金"⟩
theorem rule_fbcf66140d21_13 (e : Evidence) (f : String → Fact) :
    ((review check_fbcf66140d21_13 e).1 = .recorded ↔
      check_fbcf66140d21_13.verbs ≠ [] ∧ e.scope check_fbcf66140d21_13.context = .yes ∧
      e.sameSubject check_fbcf66140d21_13.subject = .yes ∧
      ∀ v ∈ check_fbcf66140d21_13.verbs, e.measure v check_fbcf66140d21_13.subject = .yes) ∧
    review check_fbcf66140d21_13 {e with outcome := f} = ((review check_fbcf66140d21_13 e).1, f check_fbcf66140d21_13.subject) :=
  ⟨recorded_iff check_fbcf66140d21_13 e, outcome_independent check_fbcf66140d21_13 e f⟩
example : tests check_fbcf66140d21_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三十八条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_01f462d4213f_38 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_01f462d4213f_38 (e : Evidence) (f : String → Fact) :
    ((review check_01f462d4213f_38 e).1 = .recorded ↔
      check_01f462d4213f_38.verbs ≠ [] ∧ e.scope check_01f462d4213f_38.context = .yes ∧
      e.sameSubject check_01f462d4213f_38.subject = .yes ∧
      ∀ v ∈ check_01f462d4213f_38.verbs, e.measure v check_01f462d4213f_38.subject = .yes) ∧
    review check_01f462d4213f_38 {e with outcome := f} = ((review check_01f462d4213f_38 e).1, f check_01f462d4213f_38.subject) :=
  ⟨recorded_iff check_01f462d4213f_38 e, outcome_independent check_01f462d4213f_38 e f⟩
example : tests check_01f462d4213f_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十三条（节选）　专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_01f462d4213f_53 : Rule :=
  ⟨"专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_01f462d4213f_53 (e : Evidence) (f : String → Fact) :
    ((review check_01f462d4213f_53 e).1 = .recorded ↔
      check_01f462d4213f_53.verbs ≠ [] ∧ e.scope check_01f462d4213f_53.context = .yes ∧
      e.sameSubject check_01f462d4213f_53.subject = .yes ∧
      ∀ v ∈ check_01f462d4213f_53.verbs, e.measure v check_01f462d4213f_53.subject = .yes) ∧
    review check_01f462d4213f_53 {e with outcome := f} = ((review check_01f462d4213f_53 e).1, f check_01f462d4213f_53.subject) :=
  ⟨recorded_iff check_01f462d4213f_53 e, outcome_independent check_01f462d4213f_53 e f⟩
example : tests check_01f462d4213f_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十三条（节选）　乡（镇）人民政府、村民委员会或者村集体经济组织应当组织村民开展村寨绿化建设，组织村民对适宜绿化的荒山、荒地、半石山、疏林地、灌丛地以及河塘、道路周边的空隙地等进行绿化。
工作措施与目标分列核对
-/
def check_43158a6b936e_13 : Rule :=
  ⟨"乡（镇）人民政府、村民委员会或者村集体经济组织应当", ["组织"], "村民开展村寨绿化建设，组织村民对适宜绿化的荒山、荒地、半石山、疏林地、灌丛地以及河塘、道路周边的空隙地等进行绿化"⟩
theorem rule_43158a6b936e_13 (e : Evidence) (f : String → Fact) :
    ((review check_43158a6b936e_13 e).1 = .recorded ↔
      check_43158a6b936e_13.verbs ≠ [] ∧ e.scope check_43158a6b936e_13.context = .yes ∧
      e.sameSubject check_43158a6b936e_13.subject = .yes ∧
      ∀ v ∈ check_43158a6b936e_13.verbs, e.measure v check_43158a6b936e_13.subject = .yes) ∧
    review check_43158a6b936e_13 {e with outcome := f} = ((review check_43158a6b936e_13 e).1, f check_43158a6b936e_13.subject) :=
  ⟨recorded_iff check_43158a6b936e_13 e, outcome_independent check_43158a6b936e_13 e f⟩
example : tests check_43158a6b936e_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
