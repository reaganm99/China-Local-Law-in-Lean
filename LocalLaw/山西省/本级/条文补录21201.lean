import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二条（节选）　省人民代表大会常务委员会是省人民代表大会的常设机关，对省人民代表大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_091aa65d4696_2 : Rule := ⟨"省人民代表大会的常设机关", "省人民代表大会常务委员会"⟩
def included_091aa65d4696_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_091aa65d4696_2.term = .yes ∧
  r.description check_091aa65d4696_2.meaning = .yes
theorem rule_091aa65d4696_2 (r : Review) (h : included_091aa65d4696_2 r) :
    assess check_091aa65d4696_2 r = .conflict ↔ r.usage check_091aa65d4696_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_091aa65d4696_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_091aa65d4696_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十六条（节选）　常务委员会各工作委员会是常务委员会的工作机构，在主任会议领导下工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_091aa65d4696_46 : Rule := ⟨"常务委员会的工作机构", "常务委员会各工作委员会"⟩
def included_091aa65d4696_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_091aa65d4696_46.term = .yes ∧
  r.description check_091aa65d4696_46.meaning = .yes
theorem rule_091aa65d4696_46 (r : Review) (h : included_091aa65d4696_46 r) :
    assess check_091aa65d4696_46 r = .conflict ↔ r.usage check_091aa65d4696_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_091aa65d4696_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_091aa65d4696_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十八条（节选）　常务委员会办公厅、研究室、信访局是常务委员会的办事机构，在秘书长领导下工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_091aa65d4696_48 : Rule := ⟨"常务委员会的办事机构", "常务委员会办公厅、研究室、信访局"⟩
def included_091aa65d4696_48 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_091aa65d4696_48.term = .yes ∧
  r.description check_091aa65d4696_48.meaning = .yes
theorem rule_091aa65d4696_48 (r : Review) (h : included_091aa65d4696_48 r) :
    assess check_091aa65d4696_48 r = .conflict ↔ r.usage check_091aa65d4696_48.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_091aa65d4696_48 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_091aa65d4696_48 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三条（节选）　外商投资企业工会是职工自愿结合的工人阶级的群众组织，是中国工会的基层组织，是职工利益的代表。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0fb94d727ff2_3 : Rule := ⟨"职工自愿结合的工人阶级的群众组织", "外商投资企业工会"⟩
def included_0fb94d727ff2_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0fb94d727ff2_3.term = .yes ∧
  r.description check_0fb94d727ff2_3.meaning = .yes
theorem rule_0fb94d727ff2_3 (r : Review) (h : included_0fb94d727ff2_3 r) :
    assess check_0fb94d727ff2_3 r = .conflict ↔ r.usage check_0fb94d727ff2_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0fb94d727ff2_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0fb94d727ff2_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第五十五条（节选）　本条例所称地表水是指河流、湖泊、沼泽等地表水体，地下水是指储存于地下含水层的松散层孔隙水、基岩裂隙水、岩溶水（含地下热水、矿泉水）等水体，非常规水是指可利用的再生水、集蓄雨水、微咸水、矿坑水等。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1afa8a0a96d5_55 : Rule := ⟨"本条例所称地表水", "河流、湖泊、沼泽等地表水体，地下水是指储存于地下含水层的松散层孔隙水、基岩裂隙水、岩溶水（含地下热水、矿泉水）等水体，非常规水是指可利用的再生水、集蓄雨水、微咸水、矿坑水等"⟩
def included_1afa8a0a96d5_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1afa8a0a96d5_55.term = .yes ∧
  r.description check_1afa8a0a96d5_55.meaning = .yes
theorem rule_1afa8a0a96d5_55 (r : Review) (h : included_1afa8a0a96d5_55 r) :
    assess check_1afa8a0a96d5_55 r = .conflict ↔ r.usage check_1afa8a0a96d5_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1afa8a0a96d5_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1afa8a0a96d5_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第三条（节选）　私营企业工会是私营企业职工自愿结合的工人阶级的群众组织，是职工利益的代表，是中国工会的基层组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8ebf19f43179_3 : Rule := ⟨"私营企业职工自愿结合的工人阶级的群众组织", "私营企业工会"⟩
def included_8ebf19f43179_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8ebf19f43179_3.term = .yes ∧
  r.description check_8ebf19f43179_3.meaning = .yes
theorem rule_8ebf19f43179_3 (r : Review) (h : included_8ebf19f43179_3 r) :
    assess check_8ebf19f43179_3 r = .conflict ↔ r.usage check_8ebf19f43179_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8ebf19f43179_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8ebf19f43179_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二条（节选）　科学技术协会是科学技术工作者组成的人民团体，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_07071f8c04c6_2 : Rule := ⟨"科学技术工作者组成的人民团体", "科学技术协会"⟩
def included_07071f8c04c6_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_07071f8c04c6_2.term = .yes ∧
  r.description check_07071f8c04c6_2.meaning = .yes
theorem rule_07071f8c04c6_2 (r : Review) (h : included_07071f8c04c6_2 r) :
    assess check_07071f8c04c6_2 r = .conflict ↔ r.usage check_07071f8c04c6_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_07071f8c04c6_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_07071f8c04c6_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第二十九条（节选）　道路运输经营者是道路运输安全的责任主体，其主要负责人是本单位道路运输安全生产第一责任人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_299b4f41a4cb_29 : Rule := ⟨"道路运输安全的责任主体", "道路运输经营者"⟩
def included_299b4f41a4cb_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_299b4f41a4cb_29.term = .yes ∧
  r.description check_299b4f41a4cb_29.meaning = .yes
theorem rule_299b4f41a4cb_29 (r : Review) (h : included_299b4f41a4cb_29 r) :
    assess check_299b4f41a4cb_29 r = .conflict ↔ r.usage check_299b4f41a4cb_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_299b4f41a4cb_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_299b4f41a4cb_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
