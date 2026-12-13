import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十九条（节选）　南京历史文化名城的保护规划体系包括南京历史文化名城保护规划、各类保护对象的保护规划以及专项历史文化资源保护规划等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9c6f3c48c5e0_19 : Rule := ⟨"南京历史文化名城的保护规划体系", "南京历史文化名城保护规划、各类保护对象的保护规划以及专项历史文化资源保护规划等"⟩
def included_9c6f3c48c5e0_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9c6f3c48c5e0_19.term = .yes ∧
  r.description check_9c6f3c48c5e0_19.meaning = .yes
theorem rule_9c6f3c48c5e0_19 (r : Review) (h : included_9c6f3c48c5e0_19 r) :
    assess check_9c6f3c48c5e0_19 r = .conflict ↔ r.usage check_9c6f3c48c5e0_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9c6f3c48c5e0_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9c6f3c48c5e0_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第三条（节选）　本条例所称中小学、幼儿园，包括全日制小学、初中、普通高中和幼儿园。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2b08650ee011_3 : Rule := ⟨"中小学、幼儿园", "全日制小学、初中、普通高中和幼儿园"⟩
def included_2b08650ee011_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2b08650ee011_3.term = .yes ∧
  r.description check_2b08650ee011_3.meaning = .yes
theorem rule_2b08650ee011_3 (r : Review) (h : included_2b08650ee011_3 r) :
    assess check_2b08650ee011_3 r = .conflict ↔ r.usage check_2b08650ee011_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2b08650ee011_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2b08650ee011_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第八条（节选）　农田水利规划包括灌溉排水需求分析、水资源供需平衡分析、水源工程和灌排工程布局、工程建设、工程管护、节水措施应用、生态保障措施等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_48671c1c494c_8 : Rule := ⟨"农田水利规划", "灌溉排水需求分析、水资源供需平衡分析、水源工程和灌排工程布局、工程建设、工程管护、节水措施应用、生态保障措施等内容"⟩
def included_48671c1c494c_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_48671c1c494c_8.term = .yes ∧
  r.description check_48671c1c494c_8.meaning = .yes
theorem rule_48671c1c494c_8 (r : Review) (h : included_48671c1c494c_8 r) :
    assess check_48671c1c494c_8 r = .conflict ↔ r.usage check_48671c1c494c_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_48671c1c494c_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_48671c1c494c_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四十六条（节选）　本条例所称律师，包括专职律师、兼职律师、公职律师、公司律师和法律援助律师。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b837f99564d0_46 : Rule := ⟨"律师", "专职律师、兼职律师、公职律师、公司律师和法律援助律师"⟩
def included_b837f99564d0_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b837f99564d0_46.term = .yes ∧
  r.description check_b837f99564d0_46.meaning = .yes
theorem rule_b837f99564d0_46 (r : Review) (h : included_b837f99564d0_46 r) :
    assess check_b837f99564d0_46 r = .conflict ↔ r.usage check_b837f99564d0_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b837f99564d0_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b837f99564d0_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十一条（节选）　自然人的基础信息包括姓名、身份号码、婚姻状况、就业就学、资格资质等信息。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_515e0fb155dc_21 : Rule := ⟨"自然人的基础信息", "姓名、身份号码、婚姻状况、就业就学、资格资质等信息"⟩
def included_515e0fb155dc_21 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_515e0fb155dc_21.term = .yes ∧
  r.description check_515e0fb155dc_21.meaning = .yes
theorem rule_515e0fb155dc_21 (r : Review) (h : included_515e0fb155dc_21 r) :
    assess check_515e0fb155dc_21 r = .conflict ↔ r.usage check_515e0fb155dc_21.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_515e0fb155dc_21 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_515e0fb155dc_21 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
