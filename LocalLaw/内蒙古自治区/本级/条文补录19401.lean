import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十一条（节选）　人工影响天气服务包括预防或者减轻旱情、防雹减灾、森林草原防火灭火、水库增水蓄水和荒漠化治理及其他防灾减灾救灾、生态环境保护与修复、重大活动保障、重大突发事件应急保障等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7472505594c4_11 : Rule := ⟨"人工影响天气服务", "预防或者减轻旱情、防雹减灾、森林草原防火灭火、水库增水蓄水和荒漠化治理及其他防灾减灾救灾、生态环境保护与修复、重大活动保障、重大突发事件应急保障等内容"⟩
def included_7472505594c4_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7472505594c4_11.term = .yes ∧
  r.description check_7472505594c4_11.meaning = .yes
theorem rule_7472505594c4_11 (r : Review) (h : included_7472505594c4_11 r) :
    assess check_7472505594c4_11 r = .conflict ↔ r.usage check_7472505594c4_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7472505594c4_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7472505594c4_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第十一条（节选）　公共信用信息包括信息主体的基础信息、增信信息、一般失信信息、严重失信信息和风险提示信息。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d3c87271b1e8_11 : Rule := ⟨"公共信用信息", "信息主体的基础信息、增信信息、一般失信信息、严重失信信息和风险提示信息"⟩
def included_d3c87271b1e8_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d3c87271b1e8_11.term = .yes ∧
  r.description check_d3c87271b1e8_11.meaning = .yes
theorem rule_d3c87271b1e8_11 (r : Review) (h : included_d3c87271b1e8_11 r) :
    assess check_d3c87271b1e8_11 r = .conflict ↔ r.usage check_d3c87271b1e8_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d3c87271b1e8_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d3c87271b1e8_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第四十二条（节选）　传统药，是指按照传统医学理论指导用于预防和治疗疾病的物质。
条内完整释义与用语一致性
-/
def check_a3bd5ca8520a_42 : Rule :=
  ⟨"传统药", "按照传统医学理论指导用于预防和治疗疾病的物质"⟩
theorem rule_a3bd5ca8520a_42 (e : Review) :
    assess check_a3bd5ca8520a_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a3bd5ca8520a_42.term = .yes ∧
      ((e.description check_a3bd5ca8520a_42.meaning = .yes ∧ e.usage check_a3bd5ca8520a_42.term = .no) ∨
       (e.description check_a3bd5ca8520a_42.meaning = .no ∧ e.usage check_a3bd5ca8520a_42.term = .yes)) :=
  conflict_iff check_a3bd5ca8520a_42 e
example : tests check_a3bd5ca8520a_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十条（节选）　引绰济辽工程管理范围按照水利部和自治区人民政府水行政主管部门批准的设计文件划定，包括依法征收的土地、工程建筑物及附属设备设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_41255d3280e0_10 : Rule := ⟨"引绰济辽工程管理范围按照水利部和自治区人民政府水行政主管部门批准的设计文件划定", "依法征收的土地、工程建筑物及附属设备设施"⟩
def included_41255d3280e0_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_41255d3280e0_10.term = .yes ∧
  r.description check_41255d3280e0_10.meaning = .yes
theorem rule_41255d3280e0_10 (r : Review) (h : included_41255d3280e0_10 r) :
    assess check_41255d3280e0_10 r = .conflict ↔ r.usage check_41255d3280e0_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_41255d3280e0_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_41255d3280e0_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第五十一条（节选）　本条例所称精神卫生医疗机构，包括精神卫生专科医疗机构和设立精神科的综合医疗机构、中医医疗机构、蒙医医疗机构等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b498fa8ea938_51 : Rule := ⟨"精神卫生医疗机构", "精神卫生专科医疗机构和设立精神科的综合医疗机构、中医医疗机构、蒙医医疗机构等"⟩
def included_b498fa8ea938_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b498fa8ea938_51.term = .yes ∧
  r.description check_b498fa8ea938_51.meaning = .yes
theorem rule_b498fa8ea938_51 (r : Review) (h : included_b498fa8ea938_51 r) :
    assess check_b498fa8ea938_51 r = .conflict ↔ r.usage check_b498fa8ea938_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b498fa8ea938_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b498fa8ea938_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
