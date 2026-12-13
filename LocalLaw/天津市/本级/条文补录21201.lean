import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十三条（节选）　历史风貌建筑划分为特殊保护、重点保护和一般保护三个保护等级。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_69180cb24895_13 : Rule := ⟨"历史风貌建筑", "特殊保护、重点保护和一般保护三个保护等级"⟩
def included_69180cb24895_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_69180cb24895_13.term = .yes ∧
  r.description check_69180cb24895_13.meaning = .yes
theorem rule_69180cb24895_13 (r : Review) (h : included_69180cb24895_13 r) :
    assess check_69180cb24895_13 r = .conflict ↔ r.usage check_69180cb24895_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_69180cb24895_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_69180cb24895_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第六条（节选）　地下空间规划分为总体规划和详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d03b7849f840_6 : Rule := ⟨"地下空间规", "总体规划和详细规划"⟩
def included_d03b7849f840_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d03b7849f840_6.term = .yes ∧
  r.description check_d03b7849f840_6.meaning = .yes
theorem rule_d03b7849f840_6 (r : Review) (h : included_d03b7849f840_6 r) :
    assess check_d03b7849f840_6 r = .conflict ↔ r.usage check_d03b7849f840_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d03b7849f840_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d03b7849f840_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十五条（节选）　市和区人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_05ecc0f8c64e_45 : Rule := ⟨"代表执行代表职务的集体服务机构", "市和区人民代表大会常务委员会的办事机构和工作机构"⟩
def included_05ecc0f8c64e_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_05ecc0f8c64e_45.term = .yes ∧
  r.description check_05ecc0f8c64e_45.meaning = .yes
theorem rule_05ecc0f8c64e_45 (r : Review) (h : included_05ecc0f8c64e_45 r) :
    assess check_05ecc0f8c64e_45 r = .conflict ↔ r.usage check_05ecc0f8c64e_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_05ecc0f8c64e_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_05ecc0f8c64e_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第四十七条（节选）　本办法所称取水工程或者设施，是指闸、坝、渠道、人工河道、虹吸管、水泵、水井以及水电站等。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_47bcc89184c6_47 : Rule := ⟨"本办法所称取水工程或者设施", "闸、坝、渠道、人工河道、虹吸管、水泵、水井以及水电站等"⟩
def included_47bcc89184c6_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_47bcc89184c6_47.term = .yes ∧
  r.description check_47bcc89184c6_47.meaning = .yes
theorem rule_47bcc89184c6_47 (r : Review) (h : included_47bcc89184c6_47 r) :
    assess check_47bcc89184c6_47 r = .conflict ↔ r.usage check_47bcc89184c6_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_47bcc89184c6_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_47bcc89184c6_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第三十八条（节选）　道路运输以及道路运输相关业务经营者是道路运输安全的责任主体，其主要负责人对本单位的道路运输安全工作全面负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b31ded5f9ff3_38 : Rule := ⟨"道路运输安全的责任主体", "道路运输以及道路运输相关业务经营者"⟩
def included_b31ded5f9ff3_38 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b31ded5f9ff3_38.term = .yes ∧
  r.description check_b31ded5f9ff3_38.meaning = .yes
theorem rule_b31ded5f9ff3_38 (r : Review) (h : included_b31ded5f9ff3_38 r) :
    assess check_b31ded5f9ff3_38 r = .conflict ↔ r.usage check_b31ded5f9ff3_38.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b31ded5f9ff3_38 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b31ded5f9ff3_38 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
