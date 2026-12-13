import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第六条（节选）　网格分为城市社区网格、农村网格和专属网格。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_17b46ae77474_6 : Rule := ⟨"网格", "城市社区网格、农村网格和专属网格"⟩
def included_17b46ae77474_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_17b46ae77474_6.term = .yes ∧
  r.description check_17b46ae77474_6.meaning = .yes
theorem rule_17b46ae77474_6 (r : Review) (h : included_17b46ae77474_6 r) :
    assess check_17b46ae77474_6 r = .conflict ↔ r.usage check_17b46ae77474_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_17b46ae77474_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_17b46ae77474_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十四条（节选）　前款所称基准地价，是指被征地住宅用房所在地段的住宅用地基准楼面地价。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1c9aab94460e_34 : Rule := ⟨"前款所称基准地价", "被征地住宅用房所在地段的住宅用地基准楼面地价"⟩
def included_1c9aab94460e_34 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1c9aab94460e_34.term = .yes ∧
  r.description check_1c9aab94460e_34.meaning = .yes
theorem rule_1c9aab94460e_34 (r : Review) (h : included_1c9aab94460e_34 r) :
    assess check_1c9aab94460e_34 r = .conflict ↔ r.usage check_1c9aab94460e_34.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1c9aab94460e_34 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1c9aab94460e_34 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第五条（节选）　市和区县（市）卫生健康主管部门是本行政区域内献血工作的主管部门。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_34e2718ac47e_5 : Rule := ⟨"本行政区域内献血工作的主管部门", "市和区县（市）卫生健康主管部门"⟩
def included_34e2718ac47e_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_34e2718ac47e_5.term = .yes ∧
  r.description check_34e2718ac47e_5.meaning = .yes
theorem rule_34e2718ac47e_5 (r : Review) (h : included_34e2718ac47e_5 r) :
    assess check_34e2718ac47e_5 r = .conflict ↔ r.usage check_34e2718ac47e_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_34e2718ac47e_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_34e2718ac47e_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第五条（节选）　人力资源和社会保障部门（以下简称人力社保部门）是职业技能培训工作的主管部门，负责本行政区域内职业技能培训的统筹协调、组织推动和监督管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f6abd23a9fe9_5 : Rule := ⟨"职业技能培训工作的主管部门", "人力资源和社会保障部门（以下简称人力社保部门）"⟩
def included_f6abd23a9fe9_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f6abd23a9fe9_5.term = .yes ∧
  r.description check_f6abd23a9fe9_5.meaning = .yes
theorem rule_f6abd23a9fe9_5 (r : Review) (h : included_f6abd23a9fe9_5 r) :
    assess check_f6abd23a9fe9_5 r = .conflict ↔ r.usage check_f6abd23a9fe9_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f6abd23a9fe9_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f6abd23a9fe9_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第五十条（节选）　沿象山港县（市）、区是指奉化市、宁海县、象山县、北仑区和鄞州区。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_28c97f0a803d_50 : Rule := ⟨"沿象山港县（市）、区", "奉化市、宁海县、象山县、北仑区和鄞州区"⟩
def included_28c97f0a803d_50 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_28c97f0a803d_50.term = .yes ∧
  r.description check_28c97f0a803d_50.meaning = .yes
theorem rule_28c97f0a803d_50 (r : Review) (h : included_28c97f0a803d_50 r) :
    assess check_28c97f0a803d_50 r = .conflict ↔ r.usage check_28c97f0a803d_50.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_28c97f0a803d_50 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_28c97f0a803d_50 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
