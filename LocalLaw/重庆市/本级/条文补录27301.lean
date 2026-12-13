import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二条（节选）　本条例所称公园是公益性的城市基础设施，具有游憩、休闲功能和良好的生态环境，向公众开放的场所。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_52d3e02b61e6_2 : Rule := ⟨"公园", "公益性的城市基础设施，具有游憩、休闲功能和良好的生态环境，向公众开放的场所"⟩
def included_52d3e02b61e6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_52d3e02b61e6_2.term = .yes ∧
  r.description check_52d3e02b61e6_2.meaning = .yes
theorem rule_52d3e02b61e6_2 (r : Review) (h : included_52d3e02b61e6_2 r) :
    assess check_52d3e02b61e6_2 r = .conflict ↔ r.usage check_52d3e02b61e6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_52d3e02b61e6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_52d3e02b61e6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七十四条（节选）　本条例所称主城区指渝中区、大渡口区、江北区、沙坪坝区、九龙坡区、南岸区、北碚区、渝北区、巴南区等九区的行政区域。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2d3be3925d68_74 : Rule := ⟨"主城区", "渝中区、大渡口区、江北区、沙坪坝区、九龙坡区、南岸区、北碚区、渝北区、巴南区等九区的行政区域"⟩
def included_2d3be3925d68_74 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2d3be3925d68_74.term = .yes ∧
  r.description check_2d3be3925d68_74.meaning = .yes
theorem rule_2d3be3925d68_74 (r : Review) (h : included_2d3be3925d68_74 r) :
    assess check_2d3be3925d68_74 r = .conflict ↔ r.usage check_2d3be3925d68_74.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2d3be3925d68_74 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2d3be3925d68_74 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第三条（节选）　本条例所称林地系指林业用地，包括郁闭度零点二以上的乔木林地、疏林地、灌木林地、竹林地、经济林地、未成林造林地、采伐迹地、火烧迹地、苗圃地、科学试验林地和经县级以上人民政府规划的宜林地以及其他林业用地。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2e959ad86fb5_3 : Rule := ⟨"林地", "林业用地，包括郁闭度零点二以上的乔木林地、疏林地、灌木林地、竹林地、经济林地、未成林造林地、采伐迹地、火烧迹地、苗圃地、科学试验林地和经县级以上人民政府规划的宜林地以及其他林业用地"⟩
def included_2e959ad86fb5_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2e959ad86fb5_3.term = .yes ∧
  r.description check_2e959ad86fb5_3.meaning = .yes
theorem rule_2e959ad86fb5_3 (r : Review) (h : included_2e959ad86fb5_3 r) :
    assess check_2e959ad86fb5_3 r = .conflict ↔ r.usage check_2e959ad86fb5_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2e959ad86fb5_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2e959ad86fb5_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
