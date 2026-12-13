import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二条（节选）　本条例规定的代表建议、批评和意见，包括代表在市人民代表大会会议期间和闭会期间书面提出的建议、批评和意见，以及市人民代表大会主席团审议决定作为建议、批评和意见处理的议案。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c744bcdb48a6_2 : Rule := ⟨"本条例规定的代表建议、批评和意见", "代表在市人民代表大会会议期间和闭会期间书面提出的建议、批评和意见，以及市人民代表大会主席团审议决定作为建议、批评和意见处理的议案"⟩
def included_c744bcdb48a6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c744bcdb48a6_2.term = .yes ∧
  r.description check_c744bcdb48a6_2.meaning = .yes
theorem rule_c744bcdb48a6_2 (r : Review) (h : included_c744bcdb48a6_2 r) :
    assess check_c744bcdb48a6_2 r = .conflict ↔ r.usage check_c744bcdb48a6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c744bcdb48a6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c744bcdb48a6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二十三条（节选）　本规定所称“讨论、决定”，包括市人大常委会就提请的重大事项听取委员、代表的意见，审查、审议重大事项的议案或者报告，提出审议意见，以及作出决议、决定等情况。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e3ac9ceea7c0_23 : Rule := ⟨"“讨论、决定”", "市人大常委会就提请的重大事项听取委员、代表的意见，审查、审议重大事项的议案或者报告，提出审议意见，以及作出决议、决定等情况"⟩
def included_e3ac9ceea7c0_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e3ac9ceea7c0_23.term = .yes ∧
  r.description check_e3ac9ceea7c0_23.meaning = .yes
theorem rule_e3ac9ceea7c0_23 (r : Review) (h : included_e3ac9ceea7c0_23 r) :
    assess check_e3ac9ceea7c0_23 r = .conflict ↔ r.usage check_e3ac9ceea7c0_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e3ac9ceea7c0_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e3ac9ceea7c0_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第四十三条（节选）　本条例所称科技成果包括专利技术、计算机软件、技术秘密、集成电路布图设计、植物新品种、新药、设计图、配方等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_832c2986d018_43 : Rule := ⟨"科技成果", "专利技术、计算机软件、技术秘密、集成电路布图设计、植物新品种、新药、设计图、配方等"⟩
def included_832c2986d018_43 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_832c2986d018_43.term = .yes ∧
  r.description check_832c2986d018_43.meaning = .yes
theorem rule_832c2986d018_43 (r : Review) (h : included_832c2986d018_43 r) :
    assess check_832c2986d018_43 r = .conflict ↔ r.usage check_832c2986d018_43.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_832c2986d018_43 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_832c2986d018_43 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第九十二条（节选）　本条例所称的违法建设包括城镇违法建设和乡村违法建设。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6265f046b122_92 : Rule := ⟨"违法建设", "城镇违法建设和乡村违法建设"⟩
def included_6265f046b122_92 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6265f046b122_92.term = .yes ∧
  r.description check_6265f046b122_92.meaning = .yes
theorem rule_6265f046b122_92 (r : Review) (h : included_6265f046b122_92 r) :
    assess check_6265f046b122_92 r = .conflict ↔ r.usage check_6265f046b122_92.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6265f046b122_92 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6265f046b122_92 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十五条（节选）　本条例所称的科普工作者，包括专业和非专业科普工作者。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d02355c26278_25 : Rule := ⟨"科普工作者", "专业和非专业科普工作者"⟩
def included_d02355c26278_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d02355c26278_25.term = .yes ∧
  r.description check_d02355c26278_25.meaning = .yes
theorem rule_d02355c26278_25 (r : Review) (h : included_d02355c26278_25 r) :
    assess check_d02355c26278_25 r = .conflict ↔ r.usage check_d02355c26278_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d02355c26278_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d02355c26278_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十九条（节选）　本条例所称货运经营者，包括在本市道路上从事专业性货物运输的企业和个体工商户，以及其他为社会或本企业提供货运服务、具有经营性质的货物运输者。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_80728dd05c7f_69 : Rule := ⟨"货运经营者", "在本市道路上从事专业性货物运输的企业和个体工商户，以及其他为社会或本企业提供货运服务、具有经营性质的货物运输者"⟩
def included_80728dd05c7f_69 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_80728dd05c7f_69.term = .yes ∧
  r.description check_80728dd05c7f_69.meaning = .yes
theorem rule_80728dd05c7f_69 (r : Review) (h : included_80728dd05c7f_69 r) :
    assess check_80728dd05c7f_69 r = .conflict ↔ r.usage check_80728dd05c7f_69.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_80728dd05c7f_69 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_80728dd05c7f_69 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
