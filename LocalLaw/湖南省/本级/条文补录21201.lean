import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第三条（节选）　常务委员会是省人民代表大会的常设机关，依法行使制定地方性法规、审查批准地方性法规和自治条例、单行条例，审查和批准决算、预算调整方案，听取和审议各项工作报告，询问和质询，组织特定问题调查，讨论、决定本省行政区域内重大事项，任免国家机关工作人员以及法律法规规定的其他职权。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6c4c3da238b9_3 : Rule := ⟨"省人民代表大会的常设机关", "常务委员会"⟩
def included_6c4c3da238b9_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6c4c3da238b9_3.term = .yes ∧
  r.description check_6c4c3da238b9_3.meaning = .yes
theorem rule_6c4c3da238b9_3 (r : Review) (h : included_6c4c3da238b9_3 r) :
    assess check_6c4c3da238b9_3 r = .conflict ↔ r.usage check_6c4c3da238b9_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6c4c3da238b9_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6c4c3da238b9_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二条（节选）　县级以下人民代表大会代表的直接选举，包括县、自治县、不设区的市、市辖区人民代表大会代表的选举和乡、民族乡、镇人民代表大会代表的选举。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_27397d0c188a_2 : Rule := ⟨"县级以下人民代表大会代表的直接选举", "县、自治县、不设区的市、市辖区人民代表大会代表的选举和乡、民族乡、镇人民代表大会代表的选举"⟩
def included_27397d0c188a_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_27397d0c188a_2.term = .yes ∧
  r.description check_27397d0c188a_2.meaning = .yes
theorem rule_27397d0c188a_2 (r : Review) (h : included_27397d0c188a_2 r) :
    assess check_27397d0c188a_2 r = .conflict ↔ r.usage check_27397d0c188a_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_27397d0c188a_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_27397d0c188a_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十三条（节选）　招标人是依法提出招标项目、进行招标的法人或者其他组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4067b4996b07_13 : Rule := ⟨"依法提出招标项目、进行招标的法人或者其他组织", "招标人"⟩
def included_4067b4996b07_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4067b4996b07_13.term = .yes ∧
  r.description check_4067b4996b07_13.meaning = .yes
theorem rule_4067b4996b07_13 (r : Review) (h : included_4067b4996b07_13 r) :
    assess check_4067b4996b07_13 r = .conflict ↔ r.usage check_4067b4996b07_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4067b4996b07_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4067b4996b07_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十三条（节选）　建设工程监理分为建设前期阶段监理、设计阶段监理、施工准备阶段监理、施工阶段监理和保修阶段监理。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_abcd02e455d4_13 : Rule := ⟨"建设工程监理", "建设前期阶段监理、设计阶段监理、施工准备阶段监理、施工阶段监理和保修阶段监理"⟩
def included_abcd02e455d4_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_abcd02e455d4_13.term = .yes ∧
  r.description check_abcd02e455d4_13.meaning = .yes
theorem rule_abcd02e455d4_13 (r : Review) (h : included_abcd02e455d4_13 r) :
    assess check_abcd02e455d4_13 r = .conflict ↔ r.usage check_abcd02e455d4_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_abcd02e455d4_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_abcd02e455d4_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第二条（节选）　科学技术协会（以下简称科协）是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是国家发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fd3023166bb4_2 : Rule := ⟨"科学技术工作者的群众组织", "科学技术协会（以下简称科协）"⟩
def included_fd3023166bb4_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fd3023166bb4_2.term = .yes ∧
  r.description check_fd3023166bb4_2.meaning = .yes
theorem rule_fd3023166bb4_2 (r : Review) (h : included_fd3023166bb4_2 r) :
    assess check_fd3023166bb4_2 r = .conflict ↔ r.usage check_fd3023166bb4_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fd3023166bb4_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fd3023166bb4_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第四条（节选）　企业、事业单位工会委员会是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ea90f1dccf19_4 : Rule := ⟨"职工代表大会的工作机构", "企业、事业单位工会委员会"⟩
def included_ea90f1dccf19_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ea90f1dccf19_4.term = .yes ∧
  r.description check_ea90f1dccf19_4.meaning = .yes
theorem rule_ea90f1dccf19_4 (r : Review) (h : included_ea90f1dccf19_4 r) :
    assess check_ea90f1dccf19_4 r = .conflict ↔ r.usage check_ea90f1dccf19_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ea90f1dccf19_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ea90f1dccf19_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
