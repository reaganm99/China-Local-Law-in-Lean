import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十七条（节选）　营养费，指受伤害学生为恢复健康确实需要补充营养所支付的费用。
条内完整释义与用语一致性
-/
def check_911c981b2ee7_17 : Rule :=
  ⟨"营养费", "受伤害学生为恢复健康确实需要补充营养所支付的费用"⟩
theorem rule_911c981b2ee7_17 (e : Review) :
    assess check_911c981b2ee7_17 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_911c981b2ee7_17.term = .yes ∧
      ((e.description check_911c981b2ee7_17.meaning = .yes ∧ e.usage check_911c981b2ee7_17.term = .no) ∨
       (e.description check_911c981b2ee7_17.meaning = .no ∧ e.usage check_911c981b2ee7_17.term = .yes)) :=
  conflict_iff check_911c981b2ee7_17 e
example : tests check_911c981b2ee7_17 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第二条（节选）　格式条款是指格式条款的提供方（以下简称提供方）为了重复使用而预先拟定，并在订立合同时未与对方协商的条款。
条内完整释义与用语一致性
-/
def check_c6cf1b4271b6_2 : Rule :=
  ⟨"格式条款", "格式条款的提供方（以下简称提供方）为了重复使用而预先拟定，并在订立合同时未与对方协商的条款"⟩
theorem rule_c6cf1b4271b6_2 (e : Review) :
    assess check_c6cf1b4271b6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c6cf1b4271b6_2.term = .yes ∧
      ((e.description check_c6cf1b4271b6_2.meaning = .yes ∧ e.usage check_c6cf1b4271b6_2.term = .no) ∨
       (e.description check_c6cf1b4271b6_2.meaning = .no ∧ e.usage check_c6cf1b4271b6_2.term = .yes)) :=
  conflict_iff check_c6cf1b4271b6_2 e
example : tests check_c6cf1b4271b6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十七条（节选）　重大市政工程，是指易受地面沉降影响的轨道交通、高铁、磁浮、高架道路、越江隧道、跨海跨江桥梁、防汛墙、海堤、高压油气管道等线状市政工程。
条内完整释义与用语一致性
-/
def check_655bb45f217c_37 : Rule :=
  ⟨"重大市政工程", "易受地面沉降影响的轨道交通、高铁、磁浮、高架道路、越江隧道、跨海跨江桥梁、防汛墙、海堤、高压油气管道等线状市政工程"⟩
theorem rule_655bb45f217c_37 (e : Review) :
    assess check_655bb45f217c_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_655bb45f217c_37.term = .yes ∧
      ((e.description check_655bb45f217c_37.meaning = .yes ∧ e.usage check_655bb45f217c_37.term = .no) ∨
       (e.description check_655bb45f217c_37.meaning = .no ∧ e.usage check_655bb45f217c_37.term = .yes)) :=
  conflict_iff check_655bb45f217c_37 e
example : tests check_655bb45f217c_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十条（节选）　最低生活保障家庭，是指在本市共同生活的家庭成员人均可支配收入低于本市最低生活保障标准，且符合最低生活保障家庭财产标准规定的本市户籍家庭。
条内完整释义与用语一致性
-/
def check_f63336d1b683_10 : Rule :=
  ⟨"最低生活保障家庭", "在本市共同生活的家庭成员人均可支配收入低于本市最低生活保障标准，且符合最低生活保障家庭财产标准规定的本市户籍家庭"⟩
theorem rule_f63336d1b683_10 (e : Review) :
    assess check_f63336d1b683_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f63336d1b683_10.term = .yes ∧
      ((e.description check_f63336d1b683_10.meaning = .yes ∧ e.usage check_f63336d1b683_10.term = .no) ∨
       (e.description check_f63336d1b683_10.meaning = .no ∧ e.usage check_f63336d1b683_10.term = .yes)) :=
  conflict_iff check_f63336d1b683_10 e
example : tests check_f63336d1b683_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十四条（节选）　自然灾害受灾人员，是指因本市行政区域内发生自然灾害，导致其基本生活受到严重影响的人员。
条内完整释义与用语一致性
-/
def check_f63336d1b683_14 : Rule :=
  ⟨"自然灾害受灾人员", "因本市行政区域内发生自然灾害，导致其基本生活受到严重影响的人员"⟩
theorem rule_f63336d1b683_14 (e : Review) :
    assess check_f63336d1b683_14 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f63336d1b683_14.term = .yes ∧
      ((e.description check_f63336d1b683_14.meaning = .yes ∧ e.usage check_f63336d1b683_14.term = .no) ∨
       (e.description check_f63336d1b683_14.meaning = .no ∧ e.usage check_f63336d1b683_14.term = .yes)) :=
  conflict_iff check_f63336d1b683_14 e
example : tests check_f63336d1b683_14 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第五十五条（节选）　本条例所称的补充医疗保障计划，包括职工医疗互助保障计划、社区医疗互助帮困计划、少儿住院医疗互助基金等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f63336d1b683_55 : Rule := ⟨"补充医疗保障计划", "职工医疗互助保障计划、社区医疗互助帮困计划、少儿住院医疗互助基金等"⟩
def included_f63336d1b683_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f63336d1b683_55.term = .yes ∧
  r.description check_f63336d1b683_55.meaning = .yes
theorem rule_f63336d1b683_55 (r : Review) (h : included_f63336d1b683_55 r) :
    assess check_f63336d1b683_55 r = .conflict ↔ r.usage check_f63336d1b683_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f63336d1b683_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f63336d1b683_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十九条（节选）　本条例所指的开发区公司，是指经上海市人民政府批准的、从事开发区的开发建设和经营管理的经济实体。
条内完整释义与用语一致性
-/
def check_7e9c7fa3b794_29 : Rule :=
  ⟨"开发区公司", "经上海市人民政府批准的、从事开发区的开发建设和经营管理的经济实体"⟩
theorem rule_7e9c7fa3b794_29 (e : Review) :
    assess check_7e9c7fa3b794_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7e9c7fa3b794_29.term = .yes ∧
      ((e.description check_7e9c7fa3b794_29.meaning = .yes ∧ e.usage check_7e9c7fa3b794_29.term = .no) ∨
       (e.description check_7e9c7fa3b794_29.meaning = .no ∧ e.usage check_7e9c7fa3b794_29.term = .yes)) :=
  conflict_iff check_7e9c7fa3b794_29 e
example : tests check_7e9c7fa3b794_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十五条（节选）　防汛工程设施，包括河道堤防（含防汛墙、海塘）、水闸、水文站、泵站、排水管道等能够防御和减轻台风、暴雨、高潮和洪水引起的灾害的工程设施，以及防汛信息系统等辅助性设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_80cb2a349fed_15 : Rule := ⟨"防汛工程设施", "河道堤防（含防汛墙、海塘）、水闸、水文站、泵站、排水管道等能够防御和减轻台风、暴雨、高潮和洪水引起的灾害的工程设施，以及防汛信息系统等辅助性设施"⟩
def included_80cb2a349fed_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_80cb2a349fed_15.term = .yes ∧
  r.description check_80cb2a349fed_15.meaning = .yes
theorem rule_80cb2a349fed_15 (r : Review) (h : included_80cb2a349fed_15 r) :
    assess check_80cb2a349fed_15 r = .conflict ↔ r.usage check_80cb2a349fed_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_80cb2a349fed_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_80cb2a349fed_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百一十四条（节选）　小型餐饮服务提供者，是指有固定经营场所、经营面积及规模相对较小、设施简单的餐饮服务提供者。
条内完整释义与用语一致性
-/
def check_aabc3adf7d85_114 : Rule :=
  ⟨"小型餐饮服务提供者", "有固定经营场所、经营面积及规模相对较小、设施简单的餐饮服务提供者"⟩
theorem rule_aabc3adf7d85_114 (e : Review) :
    assess check_aabc3adf7d85_114 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aabc3adf7d85_114.term = .yes ∧
      ((e.description check_aabc3adf7d85_114.meaning = .yes ∧ e.usage check_aabc3adf7d85_114.term = .no) ∨
       (e.description check_aabc3adf7d85_114.meaning = .no ∧ e.usage check_aabc3adf7d85_114.term = .yes)) :=
  conflict_iff check_aabc3adf7d85_114 e
example : tests check_aabc3adf7d85_114 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
