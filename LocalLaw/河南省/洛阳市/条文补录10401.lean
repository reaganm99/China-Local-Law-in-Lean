import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第七条（节选）　市人民政府组织编制市域城镇体系规划，用于指导区域性城镇体系规划、县域村镇体系规划和城市总体规划、镇总体规划的编制。
工作措施与目标分列核对
-/
def check_a3a759068a4b_7 : Rule :=
  ⟨"市人民政府", ["组织"], "编制市域城镇体系规划，用于指导区域性城镇体系规划、县域村镇体系规划和城市总体规划、镇总体规划的编制"⟩
theorem rule_a3a759068a4b_7 (e : Evidence) (f : String → Fact) :
    ((review check_a3a759068a4b_7 e).1 = .recorded ↔
      check_a3a759068a4b_7.verbs ≠ [] ∧ e.scope check_a3a759068a4b_7.context = .yes ∧
      e.sameSubject check_a3a759068a4b_7.subject = .yes ∧
      ∀ v ∈ check_a3a759068a4b_7.verbs, e.measure v check_a3a759068a4b_7.subject = .yes) ∧
    review check_a3a759068a4b_7 {e with outcome := f} = ((review check_a3a759068a4b_7 e).1, f check_a3a759068a4b_7.subject) :=
  ⟨recorded_iff check_a3a759068a4b_7 e, outcome_independent check_a3a759068a4b_7 e f⟩
example : tests check_a3a759068a4b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第六条（节选）　提倡种子生产者直接租用农户承包土地生产夏玉米种子。
工作措施与目标分列核对
-/
def check_0fd3b75f2297_6 : Rule :=
  ⟨"", ["提倡"], "种子生产者直接租用农户承包土地生产夏玉米种子"⟩
theorem rule_0fd3b75f2297_6 (e : Evidence) (f : String → Fact) :
    ((review check_0fd3b75f2297_6 e).1 = .recorded ↔
      check_0fd3b75f2297_6.verbs ≠ [] ∧ e.scope check_0fd3b75f2297_6.context = .yes ∧
      e.sameSubject check_0fd3b75f2297_6.subject = .yes ∧
      ∀ v ∈ check_0fd3b75f2297_6.verbs, e.measure v check_0fd3b75f2297_6.subject = .yes) ∧
    review check_0fd3b75f2297_6 {e with outcome := f} = ((review check_0fd3b75f2297_6 e).1, f check_0fd3b75f2297_6.subject) :=
  ⟨recorded_iff check_0fd3b75f2297_6 e, outcome_independent check_0fd3b75f2297_6 e f⟩
example : tests check_0fd3b75f2297_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第五条（节选）　市、县（市）人民政府鼓励和支持市政设施科学技术研究，推广先进技术，使用先进设备和新型材料，提高市政设施管理的科学技术水平。
两项措施逐项核对
-/
def check_9ed1898c7425_5 : Rule :=
  ⟨"市、县（市）人民政府", ["鼓励", "支持"], "市政设施科学技术研究，推广先进技术，使用先进设备和新型材料，提高市政设施管理的科学技术水平"⟩
theorem rule_9ed1898c7425_5 (e : Evidence) (f : String → Fact) :
    ((review check_9ed1898c7425_5 e).1 = .recorded ↔
      check_9ed1898c7425_5.verbs ≠ [] ∧ e.scope check_9ed1898c7425_5.context = .yes ∧
      e.sameSubject check_9ed1898c7425_5.subject = .yes ∧
      ∀ v ∈ check_9ed1898c7425_5.verbs, e.measure v check_9ed1898c7425_5.subject = .yes) ∧
    review check_9ed1898c7425_5 {e with outcome := f} = ((review check_9ed1898c7425_5 e).1, f check_9ed1898c7425_5.subject) :=
  ⟨recorded_iff check_9ed1898c7425_5 e, outcome_independent check_9ed1898c7425_5 e f⟩
example : tests check_9ed1898c7425_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十七条（节选）　支持洛阳牡丹品牌建设，鼓励相关企业、行业协会申请洛阳牡丹相关地理标志、证明商标、集体商标以及中国驰名商标、中华老字号等。
工作措施与目标分列核对
-/
def check_7028c42ba2d4_37 : Rule :=
  ⟨"", ["支持"], "洛阳牡丹品牌建设，鼓励相关企业、行业协会申请洛阳牡丹相关地理标志、证明商标、集体商标以及中国驰名商标、中华老字号等"⟩
theorem rule_7028c42ba2d4_37 (e : Evidence) (f : String → Fact) :
    ((review check_7028c42ba2d4_37 e).1 = .recorded ↔
      check_7028c42ba2d4_37.verbs ≠ [] ∧ e.scope check_7028c42ba2d4_37.context = .yes ∧
      e.sameSubject check_7028c42ba2d4_37.subject = .yes ∧
      ∀ v ∈ check_7028c42ba2d4_37.verbs, e.measure v check_7028c42ba2d4_37.subject = .yes) ∧
    review check_7028c42ba2d4_37 {e with outcome := f} = ((review check_7028c42ba2d4_37 e).1, f check_7028c42ba2d4_37.subject) :=
  ⟨recorded_iff check_7028c42ba2d4_37 e, outcome_independent check_7028c42ba2d4_37 e f⟩
example : tests check_7028c42ba2d4_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第四十三条（节选）　鼓励金融机构加大牡丹产业信贷支持力度，鼓励保险机构开发牡丹相关保险产品，支持符合条件的牡丹相关企业上市。
工作措施与目标分列核对
-/
def check_7028c42ba2d4_43 : Rule :=
  ⟨"", ["鼓励"], "金融机构加大牡丹产业信贷支持力度，鼓励保险机构开发牡丹相关保险产品，支持符合条件的牡丹相关企业上市"⟩
theorem rule_7028c42ba2d4_43 (e : Evidence) (f : String → Fact) :
    ((review check_7028c42ba2d4_43 e).1 = .recorded ↔
      check_7028c42ba2d4_43.verbs ≠ [] ∧ e.scope check_7028c42ba2d4_43.context = .yes ∧
      e.sameSubject check_7028c42ba2d4_43.subject = .yes ∧
      ∀ v ∈ check_7028c42ba2d4_43.verbs, e.measure v check_7028c42ba2d4_43.subject = .yes) ∧
    review check_7028c42ba2d4_43 {e with outcome := f} = ((review check_7028c42ba2d4_43 e).1, f check_7028c42ba2d4_43.subject) :=
  ⟨recorded_iff check_7028c42ba2d4_43 e, outcome_independent check_7028c42ba2d4_43 e f⟩
example : tests check_7028c42ba2d4_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十二条（节选）　支持科研机构、高等院校和企业完善技术转移机制，鼓励企业加大科技创新成果转化与产业化的投入。
工作措施与目标分列核对
-/
def check_9bd25fc7e989_12 : Rule :=
  ⟨"", ["支持"], "科研机构、高等院校和企业完善技术转移机制，鼓励企业加大科技创新成果转化与产业化的投入"⟩
theorem rule_9bd25fc7e989_12 (e : Evidence) (f : String → Fact) :
    ((review check_9bd25fc7e989_12 e).1 = .recorded ↔
      check_9bd25fc7e989_12.verbs ≠ [] ∧ e.scope check_9bd25fc7e989_12.context = .yes ∧
      e.sameSubject check_9bd25fc7e989_12.subject = .yes ∧
      ∀ v ∈ check_9bd25fc7e989_12.verbs, e.measure v check_9bd25fc7e989_12.subject = .yes) ∧
    review check_9bd25fc7e989_12 {e with outcome := f} = ((review check_9bd25fc7e989_12 e).1, f check_9bd25fc7e989_12.subject) :=
  ⟨recorded_iff check_9bd25fc7e989_12 e, outcome_independent check_9bd25fc7e989_12 e f⟩
example : tests check_9bd25fc7e989_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
