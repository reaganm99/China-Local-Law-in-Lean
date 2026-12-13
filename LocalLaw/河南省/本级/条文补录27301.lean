import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三条（节选）　本条例所称建设工程质量包括建设工程的勘察质量、设计质量、施工(含建筑安装，下同)质量、建筑构配件质量和保修期内的保修质量。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_904001405ac8_3 : Rule := ⟨"建设工程质量", "建设工程的勘察质量、设计质量、施工(含建筑安装，下同)质量、建筑构配件质量和保修期内的保修质量"⟩
def included_904001405ac8_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_904001405ac8_3.term = .yes ∧
  r.description check_904001405ac8_3.meaning = .yes
theorem rule_904001405ac8_3 (r : Review) (h : included_904001405ac8_3 r) :
    assess check_904001405ac8_3 r = .conflict ↔ r.usage check_904001405ac8_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_904001405ac8_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_904001405ac8_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三条（节选）　本条例所称林地系指林业用地，包括郁闭度零点二以上的乔木林地，疏林地，灌木林地，采伐迹地，火烧迹地，苗圃地和国家规划的宜林地。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d27e3fa95473_3 : Rule := ⟨"林地", "林业用地，包括郁闭度零点二以上的乔木林地，疏林地，灌木林地，采伐迹地，火烧迹地，苗圃地和国家规划的宜林地"⟩
def included_d27e3fa95473_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d27e3fa95473_3.term = .yes ∧
  r.description check_d27e3fa95473_3.meaning = .yes
theorem rule_d27e3fa95473_3 (r : Review) (h : included_d27e3fa95473_3 r) :
    assess check_d27e3fa95473_3 r = .conflict ↔ r.usage check_d27e3fa95473_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d27e3fa95473_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d27e3fa95473_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
