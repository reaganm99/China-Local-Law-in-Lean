import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会是本级地方国家权力机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2469a33f4d6e_2 : Rule := ⟨"本级地方国家权力机关", "乡、民族乡、镇人民代表大会"⟩
def included_2469a33f4d6e_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2469a33f4d6e_2.term = .yes ∧
  r.description check_2469a33f4d6e_2.meaning = .yes
theorem rule_2469a33f4d6e_2 (r : Review) (h : included_2469a33f4d6e_2 r) :
    assess check_2469a33f4d6e_2 r = .conflict ↔ r.usage check_2469a33f4d6e_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2469a33f4d6e_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2469a33f4d6e_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第四十九条（节选）　本条例所称“双随机、一公开”，是指采取随机抽取检查对象、随机选派执法人员的方式实施监督检查，并将监督检查的情况及时向社会公开。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_36aa6ed1d30c_49 : Rule := ⟨"本条例所称“双随机、一公开”", "采取随机抽取检查对象、随机选派执法人员的方式实施监督检查，并将监督检查的情况及时向社会公开"⟩
def included_36aa6ed1d30c_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_36aa6ed1d30c_49.term = .yes ∧
  r.description check_36aa6ed1d30c_49.meaning = .yes
theorem rule_36aa6ed1d30c_49 (r : Review) (h : included_36aa6ed1d30c_49 r) :
    assess check_36aa6ed1d30c_49 r = .conflict ↔ r.usage check_36aa6ed1d30c_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_36aa6ed1d30c_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_36aa6ed1d30c_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第六条（节选）　市供销合作社是区县（自治县）供销合作社的联合组织，区县（自治县）供销合作社是市供销合作社的成员社。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b6d4c568f101_6 : Rule := ⟨"区县（自治县）供销合作社的联合组织", "市供销合作社"⟩
def included_b6d4c568f101_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b6d4c568f101_6.term = .yes ∧
  r.description check_b6d4c568f101_6.meaning = .yes
theorem rule_b6d4c568f101_6 (r : Review) (h : included_b6d4c568f101_6 r) :
    assess check_b6d4c568f101_6 r = .conflict ↔ r.usage check_b6d4c568f101_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b6d4c568f101_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b6d4c568f101_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第二条（节选）　人大街道工委是区县（自治县）人民代表大会常务委员会在街道设立的工作机构，在区县（自治县）人民代表大会常务委员会的领导下开展工作，对常务委员会负责，并向其报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_678f18e02841_2 : Rule := ⟨"区县（自治县）人民代表大会常务委员会在街道设立的工作机构", "人大街道工委"⟩
def included_678f18e02841_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_678f18e02841_2.term = .yes ∧
  r.description check_678f18e02841_2.meaning = .yes
theorem rule_678f18e02841_2 (r : Review) (h : included_678f18e02841_2 r) :
    assess check_678f18e02841_2 r = .conflict ↔ r.usage check_678f18e02841_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_678f18e02841_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_678f18e02841_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十二条（节选）　房屋租赁包括现房租赁和商品房预租。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5ac1555f3637_32 : Rule := ⟨"房屋租赁", "现房租赁和商品房预租"⟩
def included_5ac1555f3637_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5ac1555f3637_32.term = .yes ∧
  r.description check_5ac1555f3637_32.meaning = .yes
theorem rule_5ac1555f3637_32 (r : Review) (h : included_5ac1555f3637_32 r) :
    assess check_5ac1555f3637_32 r = .conflict ↔ r.usage check_5ac1555f3637_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5ac1555f3637_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5ac1555f3637_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十六条（节选）　市、区县（自治县）人民代表大会常务委员会工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a75e051f3c19_56 : Rule := ⟨"代表执行代表职务的集体服务机构", "市、区县（自治县）人民代表大会常务委员会工作机构"⟩
def included_a75e051f3c19_56 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a75e051f3c19_56.term = .yes ∧
  r.description check_a75e051f3c19_56.meaning = .yes
theorem rule_a75e051f3c19_56 (r : Review) (h : included_a75e051f3c19_56 r) :
    assess check_a75e051f3c19_56 r = .conflict ↔ r.usage check_a75e051f3c19_56.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a75e051f3c19_56 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a75e051f3c19_56 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十二条（节选）　母婴保健医学技术鉴定分为市和区县（自治县）二级鉴定。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e957d3c4857e_32 : Rule := ⟨"母婴保健医学技术鉴定", "市和区县（自治县）二级鉴定"⟩
def included_e957d3c4857e_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e957d3c4857e_32.term = .yes ∧
  r.description check_e957d3c4857e_32.meaning = .yes
theorem rule_e957d3c4857e_32 (r : Review) (h : included_e957d3c4857e_32 r) :
    assess check_e957d3c4857e_32 r = .conflict ↔ r.usage check_e957d3c4857e_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e957d3c4857e_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e957d3c4857e_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第五条（节选）　重庆市总工会是本市工会组织的领导机关，负责全市的工会工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bbaa37f8d789_5 : Rule := ⟨"本市工会组织的领导机关", "重庆市总工会"⟩
def included_bbaa37f8d789_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bbaa37f8d789_5.term = .yes ∧
  r.description check_bbaa37f8d789_5.meaning = .yes
theorem rule_bbaa37f8d789_5 (r : Review) (h : included_bbaa37f8d789_5 r) :
    assess check_bbaa37f8d789_5 r = .conflict ↔ r.usage check_bbaa37f8d789_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bbaa37f8d789_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bbaa37f8d789_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第四十条（节选）　本条例所称假冒伪劣烟草专卖品、走私烟草专卖品货值是指按同一品名的非假冒伪劣烟草专卖品、合法进口烟草专卖品的市场批发价计算所得的金额。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a833291cc530_40 : Rule := ⟨"本条例所称假冒伪劣烟草专卖品、走私烟草专卖品货值", "按同一品名的非假冒伪劣烟草专卖品、合法进口烟草专卖品的市场批发价计算所得的金额"⟩
def included_a833291cc530_40 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a833291cc530_40.term = .yes ∧
  r.description check_a833291cc530_40.meaning = .yes
theorem rule_a833291cc530_40 (r : Review) (h : included_a833291cc530_40 r) :
    assess check_a833291cc530_40 r = .conflict ↔ r.usage check_a833291cc530_40.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a833291cc530_40 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a833291cc530_40 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第八条（节选）　企业事业单位科协和乡、镇（街道）科协是科协的基层组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0f5af2aa51fa_8 : Rule := ⟨"科协的基层组织", "企业事业单位科协和乡、镇（街道）科协"⟩
def included_0f5af2aa51fa_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0f5af2aa51fa_8.term = .yes ∧
  r.description check_0f5af2aa51fa_8.meaning = .yes
theorem rule_0f5af2aa51fa_8 (r : Review) (h : included_0f5af2aa51fa_8 r) :
    assess check_0f5af2aa51fa_8 r = .conflict ↔ r.usage check_0f5af2aa51fa_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0f5af2aa51fa_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0f5af2aa51fa_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第七条（节选）　直接实施行政执法行为的行政执法人员是行政执法责任人，对本人的行政执法行为承担直接责任。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a1cf67ed8b99_7 : Rule := ⟨"行政执法责任人", "直接实施行政执法行为的行政执法人员"⟩
def included_a1cf67ed8b99_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a1cf67ed8b99_7.term = .yes ∧
  r.description check_a1cf67ed8b99_7.meaning = .yes
theorem rule_a1cf67ed8b99_7 (r : Review) (h : included_a1cf67ed8b99_7 r) :
    assess check_a1cf67ed8b99_7 r = .conflict ↔ r.usage check_a1cf67ed8b99_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a1cf67ed8b99_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a1cf67ed8b99_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
