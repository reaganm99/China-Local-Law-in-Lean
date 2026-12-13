import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二条（节选）　东湖国家自主创新示范区（以下简称示范区）包括武汉东湖新技术开发区规划建设区域和省人民政府、武汉市人民政府（以下简称省、市人民政府）委托武汉东湖新技术开发区管理的区域。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_db4bbb9103b7_2 : Rule := ⟨"东湖国家自主创新示范区（以下简称示范区）", "武汉东湖新技术开发区规划建设区域和省人民政府、武汉市人民政府（以下简称省、市人民政府）委托武汉东湖新技术开发区管理的区域"⟩
def included_db4bbb9103b7_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_db4bbb9103b7_2.term = .yes ∧
  r.description check_db4bbb9103b7_2.meaning = .yes
theorem rule_db4bbb9103b7_2 (r : Review) (h : included_db4bbb9103b7_2 r) :
    assess check_db4bbb9103b7_2 r = .conflict ↔ r.usage check_db4bbb9103b7_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_db4bbb9103b7_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_db4bbb9103b7_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二条（节选）　专门委员会是省人民代表大会的常设工作机构，受省人民代表大会领导；
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d82efa15a255_2 : Rule := ⟨"省人民代表大会的常设工作机构", "专门委员会"⟩
def included_d82efa15a255_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d82efa15a255_2.term = .yes ∧
  r.description check_d82efa15a255_2.meaning = .yes
theorem rule_d82efa15a255_2 (r : Review) (h : included_d82efa15a255_2 r) :
    assess check_d82efa15a255_2 r = .conflict ↔ r.usage check_d82efa15a255_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d82efa15a255_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d82efa15a255_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二条（节选）　本规定所称代表建议、批评和意见，是指代表在省人民代表大会会议期间和闭会期间分别向省人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b3036c6a0651_2 : Rule := ⟨"本规定所称代表建议、批评和意见", "代表在省人民代表大会会议期间和闭会期间分别向省人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见"⟩
def included_b3036c6a0651_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b3036c6a0651_2.term = .yes ∧
  r.description check_b3036c6a0651_2.meaning = .yes
theorem rule_b3036c6a0651_2 (r : Review) (h : included_b3036c6a0651_2 r) :
    assess check_b3036c6a0651_2 r = .conflict ↔ r.usage check_b3036c6a0651_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b3036c6a0651_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b3036c6a0651_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第五十九条（节选）　养殖水面是指人工开挖或者天然形成的依法用于水产养殖的塘堰水面及相应附属设施用地。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5f82e110aae9_59 : Rule := ⟨"养殖水面", "人工开挖或者天然形成的依法用于水产养殖的塘堰水面及相应附属设施用地"⟩
def included_5f82e110aae9_59 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5f82e110aae9_59.term = .yes ∧
  r.description check_5f82e110aae9_59.meaning = .yes
theorem rule_5f82e110aae9_59 (r : Review) (h : included_5f82e110aae9_59 r) :
    assess check_5f82e110aae9_59 r = .conflict ↔ r.usage check_5f82e110aae9_59.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5f82e110aae9_59 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5f82e110aae9_59 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六十一条（节选）　本条例所称市，是指按照行政建制设立的设区的市和县级市。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8182a9dcd187_61 : Rule := ⟨"本条例所称市", "按照行政建制设立的设区的市和县级市"⟩
def included_8182a9dcd187_61 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8182a9dcd187_61.term = .yes ∧
  r.description check_8182a9dcd187_61.meaning = .yes
theorem rule_8182a9dcd187_61 (r : Review) (h : included_8182a9dcd187_61 r) :
    assess check_8182a9dcd187_61 r = .conflict ↔ r.usage check_8182a9dcd187_61.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8182a9dcd187_61 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8182a9dcd187_61 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六十二条（节选）　紫线是指历史文化名城（镇、村）内的历史文化街区和历史建筑的保护范围界线；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8182a9dcd187_62 : Rule := ⟨"紫线", "历史文化名城（镇、村）内的历史文化街区和历史建筑的保护范围界线"⟩
def included_8182a9dcd187_62 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8182a9dcd187_62.term = .yes ∧
  r.description check_8182a9dcd187_62.meaning = .yes
theorem rule_8182a9dcd187_62 (r : Review) (h : included_8182a9dcd187_62 r) :
    assess check_8182a9dcd187_62 r = .conflict ↔ r.usage check_8182a9dcd187_62.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8182a9dcd187_62 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8182a9dcd187_62 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十一条（节选）　县级以上的地方各级人民代表大会常务委员会的办事机构和代表工作委员会等工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8ce4bcdbcd26_51 : Rule := ⟨"代表执行代表职务的集体服务机构", "县级以上的地方各级人民代表大会常务委员会的办事机构和代表工作委员会等工作机构"⟩
def included_8ce4bcdbcd26_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8ce4bcdbcd26_51.term = .yes ∧
  r.description check_8ce4bcdbcd26_51.meaning = .yes
theorem rule_8ce4bcdbcd26_51 (r : Review) (h : included_8ce4bcdbcd26_51 r) :
    assess check_8ce4bcdbcd26_51 r = .conflict ↔ r.usage check_8ce4bcdbcd26_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8ce4bcdbcd26_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8ce4bcdbcd26_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二条（节选）　科协是科技工作者的群众组织，是代表科技工作者的人民团体，是党和政府联系科技工作者的桥梁和纽带，是推动科技事业发展的重要力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bdaaecb9f166_2 : Rule := ⟨"科技工作者的群众组织", "科协"⟩
def included_bdaaecb9f166_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bdaaecb9f166_2.term = .yes ∧
  r.description check_bdaaecb9f166_2.meaning = .yes
theorem rule_bdaaecb9f166_2 (r : Review) (h : included_bdaaecb9f166_2 r) :
    assess check_bdaaecb9f166_2 r = .conflict ↔ r.usage check_bdaaecb9f166_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bdaaecb9f166_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bdaaecb9f166_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
