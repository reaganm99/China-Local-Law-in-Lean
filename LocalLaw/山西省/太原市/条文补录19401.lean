import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十九条（节选）　本条例中的有关区（县）是指迎泽区、杏花岭区、晋源区、万柏林区、小店区、尖草坪区、阳曲县、清徐县。
条内完整释义与用语一致性
-/
def check_12753e8c963d_29 : Rule :=
  ⟨"本条例中的有关区（县）", "迎泽区、杏花岭区、晋源区、万柏林区、小店区、尖草坪区、阳曲县、清徐县"⟩
theorem rule_12753e8c963d_29 (e : Review) :
    assess check_12753e8c963d_29 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_12753e8c963d_29.term = .yes ∧
      ((e.description check_12753e8c963d_29.meaning = .yes ∧ e.usage check_12753e8c963d_29.term = .no) ∨
       (e.description check_12753e8c963d_29.meaning = .no ∧ e.usage check_12753e8c963d_29.term = .yes)) :=
  conflict_iff check_12753e8c963d_29 e
example : tests check_12753e8c963d_29 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十一条（节选）　本市历史文化名城保护规划体系包括历史文化名城、名镇、名村保护规划，传统村落保护发展规划，历史文化街区保护规划和历史建筑保护规划等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0484d56bea63_21 : Rule := ⟨"本市历史文化名城保护规划体系", "历史文化名城、名镇、名村保护规划，传统村落保护发展规划，历史文化街区保护规划和历史建筑保护规划等"⟩
def included_0484d56bea63_21 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0484d56bea63_21.term = .yes ∧
  r.description check_0484d56bea63_21.meaning = .yes
theorem rule_0484d56bea63_21 (r : Review) (h : included_0484d56bea63_21 r) :
    assess check_0484d56bea63_21 r = .conflict ↔ r.usage check_0484d56bea63_21.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0484d56bea63_21 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0484d56bea63_21 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第三十一条（节选）　城乡环境卫生收集设施，包括生活垃圾收集点、生活垃圾收集站、废物箱、水域保洁以及垃圾收集设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a40f2a7cf73e_31 : Rule := ⟨"城乡环境卫生收集设施", "生活垃圾收集点、生活垃圾收集站、废物箱、水域保洁以及垃圾收集设施等"⟩
def included_a40f2a7cf73e_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a40f2a7cf73e_31.term = .yes ∧
  r.description check_a40f2a7cf73e_31.meaning = .yes
theorem rule_a40f2a7cf73e_31 (r : Review) (h : included_a40f2a7cf73e_31 r) :
    assess check_a40f2a7cf73e_31 r = .conflict ↔ r.usage check_a40f2a7cf73e_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a40f2a7cf73e_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a40f2a7cf73e_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三条（节选）　本条例所称城市地下管网（以下简称地下管网）包括城市地下管线和城市地下综合管廊。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_95e8e9156565_3 : Rule := ⟨"城市地下管网（以下简称地下管网）", "城市地下管线和城市地下综合管廊"⟩
def included_95e8e9156565_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_95e8e9156565_3.term = .yes ∧
  r.description check_95e8e9156565_3.meaning = .yes
theorem rule_95e8e9156565_3 (r : Review) (h : included_95e8e9156565_3 r) :
    assess check_95e8e9156565_3 r = .conflict ↔ r.usage check_95e8e9156565_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_95e8e9156565_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_95e8e9156565_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十九条（节选）　特殊检测是指当城市桥梁遭遇地震、洪水等自然灾害或者撞击等人为事故后所进行的可靠性检测评估。
条内完整释义与用语一致性
-/
def check_51625aff058f_19 : Rule :=
  ⟨"特殊检测", "当城市桥梁遭遇地震、洪水等自然灾害或者撞击等人为事故后所进行的可靠性检测评估"⟩
theorem rule_51625aff058f_19 (e : Review) :
    assess check_51625aff058f_19 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51625aff058f_19.term = .yes ∧
      ((e.description check_51625aff058f_19.meaning = .yes ∧ e.usage check_51625aff058f_19.term = .no) ∨
       (e.description check_51625aff058f_19.meaning = .no ∧ e.usage check_51625aff058f_19.term = .yes)) :=
  conflict_iff check_51625aff058f_19 e
example : tests check_51625aff058f_19 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第五十二条（节选）　本条例中公众聚集场所是指学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等。
条内完整释义与用语一致性
-/
def check_efcbc5125ba5_52 : Rule :=
  ⟨"本条例中公众聚集场所", "学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等"⟩
theorem rule_efcbc5125ba5_52 (e : Review) :
    assess check_efcbc5125ba5_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_efcbc5125ba5_52.term = .yes ∧
      ((e.description check_efcbc5125ba5_52.meaning = .yes ∧ e.usage check_efcbc5125ba5_52.term = .no) ∨
       (e.description check_efcbc5125ba5_52.meaning = .no ∧ e.usage check_efcbc5125ba5_52.term = .yes)) :=
  conflict_iff check_efcbc5125ba5_52 e
example : tests check_efcbc5125ba5_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
