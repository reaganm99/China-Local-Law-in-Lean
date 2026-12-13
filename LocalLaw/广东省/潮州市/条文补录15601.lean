import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十三条（节选）　鼓励支持茶叶生产经营主体因地制宜研制、使用符合国家有关质量管理体系认证标准的采茶机、茶叶摇青机、杀青机、揉捻机、理条机、烘干（焙）机、色选机等茶叶加工机械，鼓励优先使用符合国家农业机械推广鉴定的机械，提高茶叶加工水平。
地方行动与政策成效分开记录
-/
def check_11821b26a3c3_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持茶叶生产经营主体因地制宜研制、使用符合国家有关质量管理体系认证标准的采茶机、茶叶摇青机、杀青机、揉捻机、理条机、烘干（焙）机、色选机等茶叶加工机械，鼓励优先使用符合国家农业机械推广鉴定的机械，提高茶叶加工水平"⟩
theorem rule_11821b26a3c3_23 (e : Evidence) (f : String → Fact) :
    ((review check_11821b26a3c3_23 e).1 = .recorded ↔
      check_11821b26a3c3_23.verbs ≠ [] ∧ e.scope check_11821b26a3c3_23.context = .yes ∧
      e.sameSubject check_11821b26a3c3_23.subject = .yes ∧
      ∀ v ∈ check_11821b26a3c3_23.verbs, e.measure v check_11821b26a3c3_23.subject = .yes) ∧
    review check_11821b26a3c3_23 {e with outcome := f} = ((review check_11821b26a3c3_23 e).1, f check_11821b26a3c3_23.subject) :=
  ⟨recorded_iff check_11821b26a3c3_23 e, outcome_independent check_11821b26a3c3_23 e f⟩
example : tests check_11821b26a3c3_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十七条（节选）　鼓励法人和非法人组织制定行业规范、团体章程、学生守则等，对文明行为予以具体约定。
地方行动与政策成效分开记录
-/
def check_16a035487d98_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "法人和非法人组织制定行业规范、团体章程、学生守则等，对文明行为予以具体约定"⟩
theorem rule_16a035487d98_27 (e : Evidence) (f : String → Fact) :
    ((review check_16a035487d98_27 e).1 = .recorded ↔
      check_16a035487d98_27.verbs ≠ [] ∧ e.scope check_16a035487d98_27.context = .yes ∧
      e.sameSubject check_16a035487d98_27.subject = .yes ∧
      ∀ v ∈ check_16a035487d98_27.verbs, e.measure v check_16a035487d98_27.subject = .yes) ∧
    review check_16a035487d98_27 {e with outcome := f} = ((review check_16a035487d98_27 e).1, f check_16a035487d98_27.subject) :=
  ⟨recorded_iff check_16a035487d98_27 e, outcome_independent check_16a035487d98_27 e f⟩
example : tests check_16a035487d98_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十四条（节选）　鼓励和支持企业、院校、科研机构等企事业单位和社会组织开展生物多样性保护研究，参与有关保护设施建设。
同一事项的两项地方行动记录
-/
def check_6de722df97af_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业、院校、科研机构等企事业单位和社会组织开展生物多样性保护研究，参与有关保护设施建设"⟩
theorem rule_6de722df97af_14 (e : Evidence) (f : String → Fact) :
    ((review check_6de722df97af_14 e).1 = .recorded ↔
      check_6de722df97af_14.verbs ≠ [] ∧ e.scope check_6de722df97af_14.context = .yes ∧
      e.sameSubject check_6de722df97af_14.subject = .yes ∧
      ∀ v ∈ check_6de722df97af_14.verbs, e.measure v check_6de722df97af_14.subject = .yes) ∧
    review check_6de722df97af_14 {e with outcome := f} = ((review check_6de722df97af_14 e).1, f check_6de722df97af_14.subject) :=
  ⟨recorded_iff check_6de722df97af_14 e, outcome_independent check_6de722df97af_14 e f⟩
example : tests check_6de722df97af_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
