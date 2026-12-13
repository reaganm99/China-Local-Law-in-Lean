import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十七条（节选）　本市发挥西承东联的区位优势，主动融入粤港澳大湾区、深圳中国特色社会主义先行示范区的建设，对接汕潮揭，推动与粤港澳大湾区、东海岸城市基础设施互联互通、产业互补、市场融合、资源共享，全面提升集聚承载和辐射带动能力，促进全方位高质量发展。
地方行动与政策成效分开记录
-/
def check_485ca466dd1f_27 : Rule :=
  ⟨"本市", ["发挥"], "西承东联的区位优势，主动融入粤港澳大湾区、深圳中国特色社会主义先行示范区的建设，对接汕潮揭，推动与粤港澳大湾区、东海岸城市基础设施互联互通、产业互补、市场融合、资源共享，全面提升集聚承载和辐射带动能力，促进全方位高质量发展"⟩
theorem rule_485ca466dd1f_27 (e : Evidence) (f : String → Fact) :
    ((review check_485ca466dd1f_27 e).1 = .recorded ↔
      check_485ca466dd1f_27.verbs ≠ [] ∧ e.scope check_485ca466dd1f_27.context = .yes ∧
      e.sameSubject check_485ca466dd1f_27.subject = .yes ∧
      ∀ v ∈ check_485ca466dd1f_27.verbs, e.measure v check_485ca466dd1f_27.subject = .yes) ∧
    review check_485ca466dd1f_27 {e with outcome := f} = ((review check_485ca466dd1f_27 e).1, f check_485ca466dd1f_27.subject) :=
  ⟨recorded_iff check_485ca466dd1f_27 e, outcome_independent check_485ca466dd1f_27 e f⟩
example : tests check_485ca466dd1f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十条（节选）　本市加快海洋经济发展，加强与粤港澳大湾区城市在海洋装备制造、海洋生物医药、现代海洋渔业等领域合作，推进涉海交通基础设施共联、海洋产业协同化和海洋科技创新溢出。
地方行动与政策成效分开记录
-/
def check_485ca466dd1f_30 : Rule :=
  ⟨"本市", ["加快"], "海洋经济发展，加强与粤港澳大湾区城市在海洋装备制造、海洋生物医药、现代海洋渔业等领域合作，推进涉海交通基础设施共联、海洋产业协同化和海洋科技创新溢出"⟩
theorem rule_485ca466dd1f_30 (e : Evidence) (f : String → Fact) :
    ((review check_485ca466dd1f_30 e).1 = .recorded ↔
      check_485ca466dd1f_30.verbs ≠ [] ∧ e.scope check_485ca466dd1f_30.context = .yes ∧
      e.sameSubject check_485ca466dd1f_30.subject = .yes ∧
      ∀ v ∈ check_485ca466dd1f_30.verbs, e.measure v check_485ca466dd1f_30.subject = .yes) ∧
    review check_485ca466dd1f_30 {e with outcome := f} = ((review check_485ca466dd1f_30 e).1, f check_485ca466dd1f_30.subject) :=
  ⟨recorded_iff check_485ca466dd1f_30 e, outcome_independent check_485ca466dd1f_30 e f⟩
example : tests check_485ca466dd1f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十三条（节选）　支持海产品加工企业开展技术改造升级，扩大生产规模，加强新工艺、新设备、新产品研发，提升海产品初级加工、精深加工水平。
地方行动与政策成效分开记录
-/
def check_b1902ca1f376_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "海产品加工企业开展技术改造升级，扩大生产规模，加强新工艺、新设备、新产品研发，提升海产品初级加工、精深加工水平"⟩
theorem rule_b1902ca1f376_13 (e : Evidence) (f : String → Fact) :
    ((review check_b1902ca1f376_13 e).1 = .recorded ↔
      check_b1902ca1f376_13.verbs ≠ [] ∧ e.scope check_b1902ca1f376_13.context = .yes ∧
      e.sameSubject check_b1902ca1f376_13.subject = .yes ∧
      ∀ v ∈ check_b1902ca1f376_13.verbs, e.measure v check_b1902ca1f376_13.subject = .yes) ∧
    review check_b1902ca1f376_13 {e with outcome := f} = ((review check_b1902ca1f376_13 e).1, f check_b1902ca1f376_13.subject) :=
  ⟨recorded_iff check_b1902ca1f376_13 e, outcome_independent check_b1902ca1f376_13 e f⟩
example : tests check_b1902ca1f376_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
