import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十三条（节选）　前款所称三岔湖湖区水域，是指三岔湖设计正常蓄水位（海拔高程462.5米）以内区域。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fd93cda3a578_13 : Rule := ⟨"前款所称三岔湖湖区水域", "三岔湖设计正常蓄水位（海拔高程462.5米）以内区域"⟩
def included_fd93cda3a578_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fd93cda3a578_13.term = .yes ∧
  r.description check_fd93cda3a578_13.meaning = .yes
theorem rule_fd93cda3a578_13 (r : Review) (h : included_fd93cda3a578_13 r) :
    assess check_fd93cda3a578_13 r = .conflict ↔ r.usage check_fd93cda3a578_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fd93cda3a578_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fd93cda3a578_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第四十三条（节选）　本条例所称非公共载体，是指企业法人、社会团体、其他组织、个人和集体经济组织所有或者具有使用权的土地及地上附着物；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1d3a7abe210d_43 : Rule := ⟨"本条例所称非公共载体", "企业法人、社会团体、其他组织、个人和集体经济组织所有或者具有使用权的土地及地上附着物"⟩
def included_1d3a7abe210d_43 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1d3a7abe210d_43.term = .yes ∧
  r.description check_1d3a7abe210d_43.meaning = .yes
theorem rule_1d3a7abe210d_43 (r : Review) (h : included_1d3a7abe210d_43 r) :
    assess check_1d3a7abe210d_43 r = .conflict ↔ r.usage check_1d3a7abe210d_43.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1d3a7abe210d_43 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1d3a7abe210d_43 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第四条（节选）　市和区（市）县司法行政部门是法制宣传教育工作的主管部门，负责本条例的组织实施。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f7b7ac4345d5_4 : Rule := ⟨"法制宣传教育工作的主管部门", "市和区（市）县司法行政部门"⟩
def included_f7b7ac4345d5_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f7b7ac4345d5_4.term = .yes ∧
  r.description check_f7b7ac4345d5_4.meaning = .yes
theorem rule_f7b7ac4345d5_4 (r : Review) (h : included_f7b7ac4345d5_4 r) :
    assess check_f7b7ac4345d5_4 r = .conflict ↔ r.usage check_f7b7ac4345d5_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f7b7ac4345d5_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f7b7ac4345d5_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
