import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第九条（节选）　鼓励公民和组织以捐赠、出借、志愿服务等方式，参与元谋人遗址的保护、管理和利用。
工作措施与目标分列核对
-/
def check_faceed255dce_9 : Rule :=
  ⟨"", ["鼓励"], "公民和组织以捐赠、出借、志愿服务等方式，参与元谋人遗址的保护、管理和利用"⟩
theorem rule_faceed255dce_9 (e : Evidence) (f : String → Fact) :
    ((review check_faceed255dce_9 e).1 = .recorded ↔
      check_faceed255dce_9.verbs ≠ [] ∧ e.scope check_faceed255dce_9.context = .yes ∧
      e.sameSubject check_faceed255dce_9.subject = .yes ∧
      ∀ v ∈ check_faceed255dce_9.verbs, e.measure v check_faceed255dce_9.subject = .yes) ∧
    review check_faceed255dce_9 {e with outcome := f} = ((review check_faceed255dce_9 e).1, f check_faceed255dce_9.subject) :=
  ⟨recorded_iff check_faceed255dce_9 e, outcome_independent check_faceed255dce_9 e f⟩
example : tests check_faceed255dce_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十五条（节选）　鼓励建筑设计单位采用穿斗、拱架、木楞、垂柱等建筑构件，融合世居民族的文化元素进行艺术设计，建设生态、美观、经济、适用的特色建筑。
工作措施与目标分列核对
-/
def check_0425870c453e_15 : Rule :=
  ⟨"", ["鼓励"], "建筑设计单位采用穿斗、拱架、木楞、垂柱等建筑构件，融合世居民族的文化元素进行艺术设计，建设生态、美观、经济、适用的特色建筑"⟩
theorem rule_0425870c453e_15 (e : Evidence) (f : String → Fact) :
    ((review check_0425870c453e_15 e).1 = .recorded ↔
      check_0425870c453e_15.verbs ≠ [] ∧ e.scope check_0425870c453e_15.context = .yes ∧
      e.sameSubject check_0425870c453e_15.subject = .yes ∧
      ∀ v ∈ check_0425870c453e_15.verbs, e.measure v check_0425870c453e_15.subject = .yes) ∧
    review check_0425870c453e_15 {e with outcome := f} = ((review check_0425870c453e_15 e).1, f check_0425870c453e_15.subject) :=
  ⟨recorded_iff check_0425870c453e_15 e, outcome_independent check_0425870c453e_15 e f⟩
example : tests check_0425870c453e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
