import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十七条（节选）　鼓励和支持村民委员会组织开展村庄清洁行动，引导村民对住宅庭院、房前屋后进行清洁，清除庭院内外的杂物、垃圾和其他废弃物，整齐堆放生产工具、农用物资、生活用品、秸秆柴草，规范有序停放车辆，保持庭院内外整洁有序。
同一事项的两项地方行动记录
-/
def check_3599a8bb4526_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "村民委员会组织开展村庄清洁行动，引导村民对住宅庭院、房前屋后进行清洁，清除庭院内外的杂物、垃圾和其他废弃物，整齐堆放生产工具、农用物资、生活用品、秸秆柴草，规范有序停放车辆，保持庭院内外整洁有序"⟩
theorem rule_3599a8bb4526_47 (e : Evidence) (f : String → Fact) :
    ((review check_3599a8bb4526_47 e).1 = .recorded ↔
      check_3599a8bb4526_47.verbs ≠ [] ∧ e.scope check_3599a8bb4526_47.context = .yes ∧
      e.sameSubject check_3599a8bb4526_47.subject = .yes ∧
      ∀ v ∈ check_3599a8bb4526_47.verbs, e.measure v check_3599a8bb4526_47.subject = .yes) ∧
    review check_3599a8bb4526_47 {e with outcome := f} = ((review check_3599a8bb4526_47 e).1, f check_3599a8bb4526_47.subject) :=
  ⟨recorded_iff check_3599a8bb4526_47 e, outcome_independent check_3599a8bb4526_47 e f⟩
example : tests check_3599a8bb4526_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十七条（节选）　加强水土流失区域的精准治理和深层治理，对不同水土流失区因地制宜、分类施策，恢复植被，控制水土流失，维护绿水青山生态系统的长期稳定。
地方行动与政策成效分开记录
-/
def check_02ca895d971c_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "水土流失区域的精准治理和深层治理，对不同水土流失区因地制宜、分类施策，恢复植被，控制水土流失，维护绿水青山生态系统的长期稳定"⟩
theorem rule_02ca895d971c_17 (e : Evidence) (f : String → Fact) :
    ((review check_02ca895d971c_17 e).1 = .recorded ↔
      check_02ca895d971c_17.verbs ≠ [] ∧ e.scope check_02ca895d971c_17.context = .yes ∧
      e.sameSubject check_02ca895d971c_17.subject = .yes ∧
      ∀ v ∈ check_02ca895d971c_17.verbs, e.measure v check_02ca895d971c_17.subject = .yes) ∧
    review check_02ca895d971c_17 {e with outcome := f} = ((review check_02ca895d971c_17 e).1, f check_02ca895d971c_17.subject) :=
  ⟨recorded_iff check_02ca895d971c_17 e, outcome_independent check_02ca895d971c_17 e f⟩
example : tests check_02ca895d971c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
