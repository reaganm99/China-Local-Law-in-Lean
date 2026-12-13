import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第二条（节选）　人大街道工委是常务委员会的工作机构，在常务委员会的领导下开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7fc7232fd51f_2 : Rule := ⟨"常务委员会的工作机构", "人大街道工委"⟩
def included_7fc7232fd51f_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7fc7232fd51f_2.term = .yes ∧
  r.description check_7fc7232fd51f_2.meaning = .yes
theorem rule_7fc7232fd51f_2 (r : Review) (h : included_7fc7232fd51f_2 r) :
    assess check_7fc7232fd51f_2 r = .conflict ↔ r.usage check_7fc7232fd51f_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7fc7232fd51f_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7fc7232fd51f_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二条（节选）　乡镇人民代表大会是地方国家权力机关，由选民直接选举代表组成，对人民负责，受人民监督。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_771f7932214d_2 : Rule := ⟨"地方国家权力机关", "乡镇人民代表大会"⟩
def included_771f7932214d_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_771f7932214d_2.term = .yes ∧
  r.description check_771f7932214d_2.meaning = .yes
theorem rule_771f7932214d_2 (r : Review) (h : included_771f7932214d_2 r) :
    assess check_771f7932214d_2 r = .conflict ↔ r.usage check_771f7932214d_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_771f7932214d_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_771f7932214d_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十一条（节选）　收费公路包括政府还贷公路和经营性公路。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_98c9515980b5_31 : Rule := ⟨"收费公路", "政府还贷公路和经营性公路"⟩
def included_98c9515980b5_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_98c9515980b5_31.term = .yes ∧
  r.description check_98c9515980b5_31.meaning = .yes
theorem rule_98c9515980b5_31 (r : Review) (h : included_98c9515980b5_31 r) :
    assess check_98c9515980b5_31 r = .conflict ↔ r.usage check_98c9515980b5_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_98c9515980b5_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_98c9515980b5_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，其主要负责人对本单位的安全生产工作全面负责；
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_030df7071791_4 : Rule := ⟨"安全生产的责任主体", "生产经营单位"⟩
def included_030df7071791_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_030df7071791_4.term = .yes ∧
  r.description check_030df7071791_4.meaning = .yes
theorem rule_030df7071791_4 (r : Review) (h : included_030df7071791_4 r) :
    assess check_030df7071791_4 r = .conflict ↔ r.usage check_030df7071791_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_030df7071791_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_030df7071791_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十二条（节选）　县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_50cc24033005_32 : Rule := ⟨"代表执行代表职务的集体服务机构", "县级以上的地方各级人民代表大会常务委员会的办事机构和工作机构"⟩
def included_50cc24033005_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_50cc24033005_32.term = .yes ∧
  r.description check_50cc24033005_32.meaning = .yes
theorem rule_50cc24033005_32 (r : Review) (h : included_50cc24033005_32 r) :
    assess check_50cc24033005_32 r = .conflict ↔ r.usage check_50cc24033005_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_50cc24033005_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_50cc24033005_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第八条（节选）　计量器具包括计量基准器具、计量标准器具、工作计量器具。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ee598fe0c04e_8 : Rule := ⟨"计量器具", "计量基准器具、计量标准器具、工作计量器具"⟩
def included_ee598fe0c04e_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ee598fe0c04e_8.term = .yes ∧
  r.description check_ee598fe0c04e_8.meaning = .yes
theorem rule_ee598fe0c04e_8 (r : Review) (h : included_ee598fe0c04e_8 r) :
    assess check_ee598fe0c04e_8 r = .conflict ↔ r.usage check_ee598fe0c04e_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ee598fe0c04e_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ee598fe0c04e_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四条（节选）　父母或者其他监护人是对未成年人实施家庭教育的责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b7f049e921a7_4 : Rule := ⟨"对未成年人实施家庭教育的责任主体", "父母或者其他监护人"⟩
def included_b7f049e921a7_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b7f049e921a7_4.term = .yes ∧
  r.description check_b7f049e921a7_4.meaning = .yes
theorem rule_b7f049e921a7_4 (r : Review) (h : included_b7f049e921a7_4 r) :
    assess check_b7f049e921a7_4 r = .conflict ↔ r.usage check_b7f049e921a7_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b7f049e921a7_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b7f049e921a7_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第四条（节选）　村民委员会主任是实施村务公开的主要责任人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1cfec205f617_4 : Rule := ⟨"实施村务公开的主要责任人", "村民委员会主任"⟩
def included_1cfec205f617_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1cfec205f617_4.term = .yes ∧
  r.description check_1cfec205f617_4.meaning = .yes
theorem rule_1cfec205f617_4 (r : Review) (h : included_1cfec205f617_4 r) :
    assess check_1cfec205f617_4 r = .conflict ↔ r.usage check_1cfec205f617_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1cfec205f617_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1cfec205f617_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fc2036c8f60a_3 : Rule := ⟨"中国红十字会的地方组织", "县级以上红十字会"⟩
def included_fc2036c8f60a_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fc2036c8f60a_3.term = .yes ∧
  r.description check_fc2036c8f60a_3.meaning = .yes
theorem rule_fc2036c8f60a_3 (r : Review) (h : included_fc2036c8f60a_3 r) :
    assess check_fc2036c8f60a_3 r = .conflict ↔ r.usage check_fc2036c8f60a_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fc2036c8f60a_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fc2036c8f60a_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十二条（节选）　直接实施行政执法行为的行政执法人员是行政执法直接责任人，对本人的行政执法行为承担直接责任。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_42a641fe546f_42 : Rule := ⟨"行政执法直接责任人", "直接实施行政执法行为的行政执法人员"⟩
def included_42a641fe546f_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_42a641fe546f_42.term = .yes ∧
  r.description check_42a641fe546f_42.meaning = .yes
theorem rule_42a641fe546f_42 (r : Review) (h : included_42a641fe546f_42 r) :
    assess check_42a641fe546f_42 r = .conflict ↔ r.usage check_42a641fe546f_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_42a641fe546f_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_42a641fe546f_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十九条（节选）　本条例所称行政机构，是指本省各级人民政府工作部门和派出机构；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1606ed57b61b_39 : Rule := ⟨"本条例所称行政机构", "本省各级人民政府工作部门和派出机构"⟩
def included_1606ed57b61b_39 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1606ed57b61b_39.term = .yes ∧
  r.description check_1606ed57b61b_39.meaning = .yes
theorem rule_1606ed57b61b_39 (r : Review) (h : included_1606ed57b61b_39 r) :
    assess check_1606ed57b61b_39 r = .conflict ↔ r.usage check_1606ed57b61b_39.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1606ed57b61b_39 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1606ed57b61b_39 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十一条（节选）　道路运输经营者及相关业务经营者是道路运输安全的责任主体，其主要负责人对本单位的道路运输安全工作全面负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_853061e5b1f4_41 : Rule := ⟨"道路运输安全的责任主体", "道路运输经营者及相关业务经营者"⟩
def included_853061e5b1f4_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_853061e5b1f4_41.term = .yes ∧
  r.description check_853061e5b1f4_41.meaning = .yes
theorem rule_853061e5b1f4_41 (r : Review) (h : included_853061e5b1f4_41 r) :
    assess check_853061e5b1f4_41 r = .conflict ↔ r.usage check_853061e5b1f4_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_853061e5b1f4_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_853061e5b1f4_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
