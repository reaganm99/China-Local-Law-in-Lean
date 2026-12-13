import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第五条（节选）　市及区（市）县城市管理主管部门是同级人民政府城市绿化行政主管部门，负责本辖区城市绿化的规划、建设和管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a3e1d093d421_5 : Rule := ⟨"同级人民政府城市绿化行政主管部门", "市及区（市）县城市管理主管部门"⟩
def included_a3e1d093d421_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a3e1d093d421_5.term = .yes ∧
  r.description check_a3e1d093d421_5.meaning = .yes
theorem rule_a3e1d093d421_5 (r : Review) (h : included_a3e1d093d421_5 r) :
    assess check_a3e1d093d421_5 r = .conflict ↔ r.usage check_a3e1d093d421_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a3e1d093d421_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a3e1d093d421_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第八条（节选）　市及区（市）县人民政府安全生产委员会是本级人民政府安全生产议事协调机构，负责研究部署、统筹协调、指导落实本行政区域安全生产重大事项和重大问题，研究各成员单位安全生产工作任务分工，支持、督促各有关部门依法履行安全生产监督管理职责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a35407d43299_8 : Rule := ⟨"本级人民政府安全生产议事协调机构", "市及区（市）县人民政府安全生产委员会"⟩
def included_a35407d43299_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a35407d43299_8.term = .yes ∧
  r.description check_a35407d43299_8.meaning = .yes
theorem rule_a35407d43299_8 (r : Review) (h : included_a35407d43299_8 r) :
    assess check_a35407d43299_8 r = .conflict ↔ r.usage check_a35407d43299_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a35407d43299_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a35407d43299_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第六十五条（节选）　家庭厨余垃圾是指居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4f9a76a581cd_65 : Rule := ⟨"家庭厨余垃圾", "居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾"⟩
def included_4f9a76a581cd_65 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4f9a76a581cd_65.term = .yes ∧
  r.description check_4f9a76a581cd_65.meaning = .yes
theorem rule_4f9a76a581cd_65 (r : Review) (h : included_4f9a76a581cd_65 r) :
    assess check_4f9a76a581cd_65 r = .conflict ↔ r.usage check_4f9a76a581cd_65.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4f9a76a581cd_65 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4f9a76a581cd_65 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第五条（节选）　大连高新技术产业园区管理委员会（简称高新区管委会）是市人民政府派出机构，在市人民政府领导下对高新区实施管理，行使市人民政府有关经济管理权限和其他相关行政管理职能。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6a15cea3ea74_5 : Rule := ⟨"市人民政府派出机构", "大连高新技术产业园区管理委员会（简称高新区管委会）"⟩
def included_6a15cea3ea74_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6a15cea3ea74_5.term = .yes ∧
  r.description check_6a15cea3ea74_5.meaning = .yes
theorem rule_6a15cea3ea74_5 (r : Review) (h : included_6a15cea3ea74_5 r) :
    assess check_6a15cea3ea74_5 r = .conflict ↔ r.usage check_6a15cea3ea74_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6a15cea3ea74_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6a15cea3ea74_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
