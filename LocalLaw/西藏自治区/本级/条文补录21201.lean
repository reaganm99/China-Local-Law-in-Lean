import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第八条（节选）　专项工作评议分为前期准备、调查研究、会议评议和整改落实四个阶段。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_015693da6be6_8 : Rule := ⟨"专项工作评议", "前期准备、调查研究、会议评议和整改落实四个阶段"⟩
def included_015693da6be6_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_015693da6be6_8.term = .yes ∧
  r.description check_015693da6be6_8.meaning = .yes
theorem rule_015693da6be6_8 (r : Review) (h : included_015693da6be6_8 r) :
    assess check_015693da6be6_8 r = .conflict ↔ r.usage check_015693da6be6_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_015693da6be6_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_015693da6be6_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十一条（节选）　人民调解组织是依法设立的调解民间纠纷的群众性组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_396b79cd5006_11 : Rule := ⟨"依法设立的调解民间纠纷的群众性组织", "人民调解组织"⟩
def included_396b79cd5006_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_396b79cd5006_11.term = .yes ∧
  r.description check_396b79cd5006_11.meaning = .yes
theorem rule_396b79cd5006_11 (r : Review) (h : included_396b79cd5006_11 r) :
    assess check_396b79cd5006_11 r = .conflict ↔ r.usage check_396b79cd5006_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_396b79cd5006_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_396b79cd5006_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二条（节选）　居民委员会是基层群众性自治组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_67c994c5df06_2 : Rule := ⟨"基层群众性自治组织", "居民委员会"⟩
def included_67c994c5df06_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_67c994c5df06_2.term = .yes ∧
  r.description check_67c994c5df06_2.meaning = .yes
theorem rule_67c994c5df06_2 (r : Review) (h : included_67c994c5df06_2 r) :
    assess check_67c994c5df06_2 r = .conflict ↔ r.usage check_67c994c5df06_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_67c994c5df06_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_67c994c5df06_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第七条（节选）　县级以上人民政府卫生计生行政部门是献血工作的主管部门，负责推动、指导、监督管理本行政区域内的献血工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_942944ab0fa6_7 : Rule := ⟨"献血工作的主管部门", "县级以上人民政府卫生计生行政部门"⟩
def included_942944ab0fa6_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_942944ab0fa6_7.term = .yes ∧
  r.description check_942944ab0fa6_7.meaning = .yes
theorem rule_942944ab0fa6_7 (r : Review) (h : included_942944ab0fa6_7 r) :
    assess check_942944ab0fa6_7 r = .conflict ↔ r.usage check_942944ab0fa6_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_942944ab0fa6_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_942944ab0fa6_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六条（节选）　各级党政主要领导是平安建设第一责任人，分管领导是直接责任人，其他领导承担分管工作范围内的平安建设职责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_80f33d97f99c_6 : Rule := ⟨"平安建设第一责任人", "各级党政主要领导"⟩
def included_80f33d97f99c_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_80f33d97f99c_6.term = .yes ∧
  r.description check_80f33d97f99c_6.meaning = .yes
theorem rule_80f33d97f99c_6 (r : Review) (h : included_80f33d97f99c_6 r) :
    assess check_80f33d97f99c_6 r = .conflict ↔ r.usage check_80f33d97f99c_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_80f33d97f99c_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_80f33d97f99c_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第六条（节选）　企事业单位工会委员会是职工代表大会的工作机构，负责职工代表大会的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_573444d651a1_6 : Rule := ⟨"职工代表大会的工作机构", "企事业单位工会委员会"⟩
def included_573444d651a1_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_573444d651a1_6.term = .yes ∧
  r.description check_573444d651a1_6.meaning = .yes
theorem rule_573444d651a1_6 (r : Review) (h : included_573444d651a1_6 r) :
    assess check_573444d651a1_6 r = .conflict ↔ r.usage check_573444d651a1_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_573444d651a1_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_573444d651a1_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第八条（节选）　客运经营包括班车客运经营、包车客运经营、旅游客运经营和出租汽车客运经营。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0ee86020247a_8 : Rule := ⟨"客运经营", "班车客运经营、包车客运经营、旅游客运经营和出租汽车客运经营"⟩
def included_0ee86020247a_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0ee86020247a_8.term = .yes ∧
  r.description check_0ee86020247a_8.meaning = .yes
theorem rule_0ee86020247a_8 (r : Review) (h : included_0ee86020247a_8 r) :
    assess check_0ee86020247a_8 r = .conflict ↔ r.usage check_0ee86020247a_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0ee86020247a_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0ee86020247a_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第八条（节选）　自治区邮电管理局是全区邮电通信的行政和行业主管部门。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c351da1cef2c_8 : Rule := ⟨"全区邮电通信的行政和行业主管部门", "自治区邮电管理局"⟩
def included_c351da1cef2c_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c351da1cef2c_8.term = .yes ∧
  r.description check_c351da1cef2c_8.meaning = .yes
theorem rule_c351da1cef2c_8 (r : Review) (h : included_c351da1cef2c_8 r) :
    assess check_c351da1cef2c_8 r = .conflict ↔ r.usage check_c351da1cef2c_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c351da1cef2c_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c351da1cef2c_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
