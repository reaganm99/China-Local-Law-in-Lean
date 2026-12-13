import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第二条（节选）　本条例所称代表建议、批评和意见，包括代表和代表团在自治区人民代表大会会议期间书面提出的建议、批评和意见，代表在自治区人民代表大会闭会期间书面提出的建议、批评和意见。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_845ea936d5af_2 : Rule := ⟨"代表建议、批评和意见", "代表和代表团在自治区人民代表大会会议期间书面提出的建议、批评和意见，代表在自治区人民代表大会闭会期间书面提出的建议、批评和意见"⟩
def included_845ea936d5af_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_845ea936d5af_2.term = .yes ∧
  r.description check_845ea936d5af_2.meaning = .yes
theorem rule_845ea936d5af_2 (r : Review) (h : included_845ea936d5af_2 r) :
    assess check_845ea936d5af_2 r = .conflict ↔ r.usage check_845ea936d5af_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_845ea936d5af_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_845ea936d5af_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三条（节选）　残疾人是指在心理、生理、人体结构，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
条内完整释义与用语一致性
-/
def check_1dfd55235607_3 : Rule :=
  ⟨"残疾人", "在心理、生理、人体结构，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人"⟩
theorem rule_1dfd55235607_3 (e : Review) :
    assess check_1dfd55235607_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1dfd55235607_3.term = .yes ∧
      ((e.description check_1dfd55235607_3.meaning = .yes ∧ e.usage check_1dfd55235607_3.term = .no) ∨
       (e.description check_1dfd55235607_3.meaning = .no ∧ e.usage check_1dfd55235607_3.term = .yes)) :=
  conflict_iff check_1dfd55235607_3 e
example : tests check_1dfd55235607_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十八条（节选）　本办法所称的医疗、保健机构，包括各级妇幼保健机构、卫生健康行政部门批准并登记注册的医疗机构以及计划生育技术服务机构。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2d3f842df26e_28 : Rule := ⟨"医疗、保健机构", "各级妇幼保健机构、卫生健康行政部门批准并登记注册的医疗机构以及计划生育技术服务机构"⟩
def included_2d3f842df26e_28 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2d3f842df26e_28.term = .yes ∧
  r.description check_2d3f842df26e_28.meaning = .yes
theorem rule_2d3f842df26e_28 (r : Review) (h : included_2d3f842df26e_28 r) :
    assess check_2d3f842df26e_28 r = .conflict ↔ r.usage check_2d3f842df26e_28.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2d3f842df26e_28 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2d3f842df26e_28 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十六条（节选）　科普工作者是指从事科普研究、创作、编译、教育、展示、出版和青少年科技教育的人员，企业和事业单位、社会团体等机构的科普工作人员，以及科普志愿工作者。
条内完整释义与用语一致性
-/
def check_e2d48b415f45_26 : Rule :=
  ⟨"科普工作者", "从事科普研究、创作、编译、教育、展示、出版和青少年科技教育的人员，企业和事业单位、社会团体等机构的科普工作人员，以及科普志愿工作者"⟩
theorem rule_e2d48b415f45_26 (e : Review) :
    assess check_e2d48b415f45_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2d48b415f45_26.term = .yes ∧
      ((e.description check_e2d48b415f45_26.meaning = .yes ∧ e.usage check_e2d48b415f45_26.term = .no) ∨
       (e.description check_e2d48b415f45_26.meaning = .no ∧ e.usage check_e2d48b415f45_26.term = .yes)) :=
  conflict_iff check_e2d48b415f45_26 e
example : tests check_e2d48b415f45_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十五条（节选）　承包经营合同的主要内容包括双方的权利和义务，承包使用的草原面积、类型、等级、四至界限、期限、用途、违约责任等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8d22e6f31869_15 : Rule := ⟨"承包经营合同的主要内容", "双方的权利和义务，承包使用的草原面积、类型、等级、四至界限、期限、用途、违约责任等"⟩
def included_8d22e6f31869_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8d22e6f31869_15.term = .yes ∧
  r.description check_8d22e6f31869_15.meaning = .yes
theorem rule_8d22e6f31869_15 (r : Review) (h : included_8d22e6f31869_15 r) :
    assess check_8d22e6f31869_15 r = .conflict ↔ r.usage check_8d22e6f31869_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8d22e6f31869_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8d22e6f31869_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十八条（节选）　疏林草地是指林木郁闭度在0.2以下的疏林草地。
条内完整释义与用语一致性
-/
def check_8d22e6f31869_58 : Rule :=
  ⟨"疏林草地", "林木郁闭度在0.2以下的疏林草地"⟩
theorem rule_8d22e6f31869_58 (e : Review) :
    assess check_8d22e6f31869_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d22e6f31869_58.term = .yes ∧
      ((e.description check_8d22e6f31869_58.meaning = .yes ∧ e.usage check_8d22e6f31869_58.term = .no) ∨
       (e.description check_8d22e6f31869_58.meaning = .no ∧ e.usage check_8d22e6f31869_58.term = .yes)) :=
  conflict_iff check_8d22e6f31869_58 e
example : tests check_8d22e6f31869_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第七十三条（节选）　本条例所称“单位”包括国家机关、社会团体、企业、事业单位和其他组织以及文物保护单位和宗教活动场所。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a62c00e7ea04_73 : Rule := ⟨"“单位”", "国家机关、社会团体、企业、事业单位和其他组织以及文物保护单位和宗教活动场所"⟩
def included_a62c00e7ea04_73 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a62c00e7ea04_73.term = .yes ∧
  r.description check_a62c00e7ea04_73.meaning = .yes
theorem rule_a62c00e7ea04_73 (r : Review) (h : included_a62c00e7ea04_73 r) :
    assess check_a62c00e7ea04_73 r = .conflict ↔ r.usage check_a62c00e7ea04_73.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a62c00e7ea04_73 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a62c00e7ea04_73 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三十五条（节选）　价格认定基准日是指涉案财物的状况及其价格所对应的时间。
条内完整释义与用语一致性
-/
def check_d7f4c34d8333_35 : Rule :=
  ⟨"价格认定基准日", "涉案财物的状况及其价格所对应的时间"⟩
theorem rule_d7f4c34d8333_35 (e : Review) :
    assess check_d7f4c34d8333_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d7f4c34d8333_35.term = .yes ∧
      ((e.description check_d7f4c34d8333_35.meaning = .yes ∧ e.usage check_d7f4c34d8333_35.term = .no) ∨
       (e.description check_d7f4c34d8333_35.meaning = .no ∧ e.usage check_d7f4c34d8333_35.term = .yes)) :=
  conflict_iff check_d7f4c34d8333_35 e
example : tests check_d7f4c34d8333_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
