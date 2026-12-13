import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第四十二条（节选）　动物饲养场包括动物中转、寄养、交易市场等临时饲养场所。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_971ca9ff90e5_42 : Rule := ⟨"动物饲养场", "动物中转、寄养、交易市场等临时饲养场所"⟩
def included_971ca9ff90e5_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_971ca9ff90e5_42.term = .yes ∧
  r.description check_971ca9ff90e5_42.meaning = .yes
theorem rule_971ca9ff90e5_42 (r : Review) (h : included_971ca9ff90e5_42 r) :
    assess check_971ca9ff90e5_42 r = .conflict ↔ r.usage check_971ca9ff90e5_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_971ca9ff90e5_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_971ca9ff90e5_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二条（节选）　居民委员会是居民在法律规定范围内自我管理、自我教育、自我服务的基层群众性自治组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_28a1b24ab163_2 : Rule := ⟨"居民在法律规定范围内自我管理、自我教育、自我服务的基层群众性自治组织", "居民委员会"⟩
def included_28a1b24ab163_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_28a1b24ab163_2.term = .yes ∧
  r.description check_28a1b24ab163_2.meaning = .yes
theorem rule_28a1b24ab163_2 (r : Review) (h : included_28a1b24ab163_2 r) :
    assess check_28a1b24ab163_2 r = .conflict ↔ r.usage check_28a1b24ab163_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_28a1b24ab163_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_28a1b24ab163_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十七条（节选）　企业、事业单位、社会组织的工会委员会是职工代表大会的工作机构，负责职工代表大会日常工作，检查、监督职工代表大会决议的执行。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_77dc3832dd4d_37 : Rule := ⟨"职工代表大会的工作机构", "企业、事业单位、社会组织的工会委员会"⟩
def included_77dc3832dd4d_37 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_77dc3832dd4d_37.term = .yes ∧
  r.description check_77dc3832dd4d_37.meaning = .yes
theorem rule_77dc3832dd4d_37 (r : Review) (h : included_77dc3832dd4d_37 r) :
    assess check_77dc3832dd4d_37 r = .conflict ↔ r.usage check_77dc3832dd4d_37.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_77dc3832dd4d_37 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_77dc3832dd4d_37 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十二条（节选）　母婴保健医学技术鉴定分为省、市、县三级鉴定。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9d360930a176_32 : Rule := ⟨"母婴保健医学技术鉴定", "省、市、县三级鉴定"⟩
def included_9d360930a176_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9d360930a176_32.term = .yes ∧
  r.description check_9d360930a176_32.meaning = .yes
theorem rule_9d360930a176_32 (r : Review) (h : included_9d360930a176_32 r) :
    assess check_9d360930a176_32 r = .conflict ↔ r.usage check_9d360930a176_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9d360930a176_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9d360930a176_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第六条（节选）　供销合作社包括基层供销合作社和供销合作社联合社。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cb02cc99a150_6 : Rule := ⟨"供销合作社", "基层供销合作社和供销合作社联合社"⟩
def included_cb02cc99a150_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cb02cc99a150_6.term = .yes ∧
  r.description check_cb02cc99a150_6.meaning = .yes
theorem rule_cb02cc99a150_6 (r : Review) (h : included_cb02cc99a150_6 r) :
    assess check_cb02cc99a150_6 r = .conflict ↔ r.usage check_cb02cc99a150_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cb02cc99a150_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cb02cc99a150_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十条（节选）　扶贫开发项目主要包括基础设施、产业发展、公共服务、新村建设、能力建设、生态环境改善等项目。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e3cbfb10407a_30 : Rule := ⟨"扶贫开发项目", "基础设施、产业发展、公共服务、新村建设、能力建设、生态环境改善等项目"⟩
def included_e3cbfb10407a_30 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e3cbfb10407a_30.term = .yes ∧
  r.description check_e3cbfb10407a_30.meaning = .yes
theorem rule_e3cbfb10407a_30 (r : Review) (h : included_e3cbfb10407a_30 r) :
    assess check_e3cbfb10407a_30 r = .conflict ↔ r.usage check_e3cbfb10407a_30.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e3cbfb10407a_30 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e3cbfb10407a_30 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第十九条（节选）　理事会是农村集体经济组织的日常管理和执行机构，对成员大会负责，每年向成员大会报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_54a20cbc41e7_19 : Rule := ⟨"农村集体经济组织的日常管理和执行机构", "理事会"⟩
def included_54a20cbc41e7_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_54a20cbc41e7_19.term = .yes ∧
  r.description check_54a20cbc41e7_19.meaning = .yes
theorem rule_54a20cbc41e7_19 (r : Review) (h : included_54a20cbc41e7_19 r) :
    assess check_54a20cbc41e7_19 r = .conflict ↔ r.usage check_54a20cbc41e7_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_54a20cbc41e7_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_54a20cbc41e7_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十七条（节选）　本条例所称用人单位，是指国家机关、企业事业单位、社会团体、民办非企业单位、个体经济组织；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_30f10677ce82_27 : Rule := ⟨"本条例所称用人单位", "国家机关、企业事业单位、社会团体、民办非企业单位、个体经济组织"⟩
def included_30f10677ce82_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_30f10677ce82_27.term = .yes ∧
  r.description check_30f10677ce82_27.meaning = .yes
theorem rule_30f10677ce82_27 (r : Review) (h : included_30f10677ce82_27 r) :
    assess check_30f10677ce82_27 r = .conflict ↔ r.usage check_30f10677ce82_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_30f10677ce82_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_30f10677ce82_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十六条（节选）　规划条件分为规定性条件和指导性条件。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8797dac80494_56 : Rule := ⟨"规划条件", "规定性条件和指导性条件"⟩
def included_8797dac80494_56 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8797dac80494_56.term = .yes ∧
  r.description check_8797dac80494_56.meaning = .yes
theorem rule_8797dac80494_56 (r : Review) (h : included_8797dac80494_56 r) :
    assess check_8797dac80494_56 r = .conflict ↔ r.usage check_8797dac80494_56.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8797dac80494_56 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8797dac80494_56 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第二条（节选）　人大街道工委是市辖区、不设区的市人民代表大会常务委员会（以下简称常务委员会）在街道设立的工作机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ea068b789041_2 : Rule := ⟨"市辖区、不设区的市人民代表大会常务委员会（以下简称常务委员会）在街道设立的工作机构", "人大街道工委"⟩
def included_ea068b789041_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ea068b789041_2.term = .yes ∧
  r.description check_ea068b789041_2.meaning = .yes
theorem rule_ea068b789041_2 (r : Review) (h : included_ea068b789041_2 r) :
    assess check_ea068b789041_2 r = .conflict ↔ r.usage check_ea068b789041_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ea068b789041_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ea068b789041_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第六条（节选）　广播电台、电视台、有线广播电视台是指采编、制作并通过无线或者有线的方式播放广播电视节目的机构。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e334d9eded5e_6 : Rule := ⟨"广播电台、电视台、有线广播电视台", "采编、制作并通过无线或者有线的方式播放广播电视节目的机构"⟩
def included_e334d9eded5e_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e334d9eded5e_6.term = .yes ∧
  r.description check_e334d9eded5e_6.meaning = .yes
theorem rule_e334d9eded5e_6 (r : Review) (h : included_e334d9eded5e_6 r) :
    assess check_e334d9eded5e_6 r = .conflict ↔ r.usage check_e334d9eded5e_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e334d9eded5e_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e334d9eded5e_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第七条（节选）　森林公园分为国家级森林公园、省级森林公园。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ff6dbec764d2_7 : Rule := ⟨"森林公园", "国家级森林公园、省级森林公园"⟩
def included_ff6dbec764d2_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ff6dbec764d2_7.term = .yes ∧
  r.description check_ff6dbec764d2_7.meaning = .yes
theorem rule_ff6dbec764d2_7 (r : Review) (h : included_ff6dbec764d2_7 r) :
    assess check_ff6dbec764d2_7 r = .conflict ↔ r.usage check_ff6dbec764d2_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ff6dbec764d2_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ff6dbec764d2_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十三条（节选）　职业教育包括职业学校教育和职业培训。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3198c03cb11b_13 : Rule := ⟨"职业教育", "职业学校教育和职业培训"⟩
def included_3198c03cb11b_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3198c03cb11b_13.term = .yes ∧
  r.description check_3198c03cb11b_13.meaning = .yes
theorem rule_3198c03cb11b_13 (r : Review) (h : included_3198c03cb11b_13 r) :
    assess check_3198c03cb11b_13 r = .conflict ↔ r.usage check_3198c03cb11b_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3198c03cb11b_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3198c03cb11b_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十四条（节选）　企业、事业单位工会委员会是职工代表大会的工作机构，负责组织职工选举职工代表和职工代表大会的筹备工作以及闭会期间的日常工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_74559b725473_24 : Rule := ⟨"职工代表大会的工作机构", "企业、事业单位工会委员会"⟩
def included_74559b725473_24 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_74559b725473_24.term = .yes ∧
  r.description check_74559b725473_24.meaning = .yes
theorem rule_74559b725473_24 (r : Review) (h : included_74559b725473_24 r) :
    assess check_74559b725473_24 r = .conflict ↔ r.usage check_74559b725473_24.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_74559b725473_24 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_74559b725473_24 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十一条（节选）　县级以上地方人民政府所属工作部门是本系统的行政执法监督机关，负责本系统的行政执法监督工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1f564556526d_11 : Rule := ⟨"本系统的行政执法监督机关", "县级以上地方人民政府所属工作部门"⟩
def included_1f564556526d_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1f564556526d_11.term = .yes ∧
  r.description check_1f564556526d_11.meaning = .yes
theorem rule_1f564556526d_11 (r : Review) (h : included_1f564556526d_11 r) :
    assess check_1f564556526d_11 r = .conflict ↔ r.usage check_1f564556526d_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1f564556526d_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1f564556526d_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十三条（节选）　监督行政执法责任制落实情况，主要包括梳理执法依据、分解执法职权、确定执法责任、完善执法程序、建立考核机制和开展责任追究等情况。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1f564556526d_23 : Rule := ⟨"监督行政执法责任制落实情况", "梳理执法依据、分解执法职权、确定执法责任、完善执法程序、建立考核机制和开展责任追究等情况"⟩
def included_1f564556526d_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1f564556526d_23.term = .yes ∧
  r.description check_1f564556526d_23.meaning = .yes
theorem rule_1f564556526d_23 (r : Review) (h : included_1f564556526d_23 r) :
    assess check_1f564556526d_23 r = .conflict ↔ r.usage check_1f564556526d_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1f564556526d_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1f564556526d_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第四十五条（节选）　本条例酒类经营者包括酒类销售者和餐饮服务提供者。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c970b2b2d406_45 : Rule := ⟨"本条例酒类经营者", "酒类销售者和餐饮服务提供者"⟩
def included_c970b2b2d406_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c970b2b2d406_45.term = .yes ∧
  r.description check_c970b2b2d406_45.meaning = .yes
theorem rule_c970b2b2d406_45 (r : Review) (h : included_c970b2b2d406_45 r) :
    assess check_c970b2b2d406_45 r = .conflict ↔ r.usage check_c970b2b2d406_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c970b2b2d406_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c970b2b2d406_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第七条（节选）　宜宾三江新区管理委员会（以下简称三江新区管委会）是省人民政府的派出机构，委托宜宾市管理。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0f9fd624a703_7 : Rule := ⟨"省人民政府的派出机构", "宜宾三江新区管理委员会（以下简称三江新区管委会）"⟩
def included_0f9fd624a703_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0f9fd624a703_7.term = .yes ∧
  r.description check_0f9fd624a703_7.meaning = .yes
theorem rule_0f9fd624a703_7 (r : Review) (h : included_0f9fd624a703_7 r) :
    assess check_0f9fd624a703_7 r = .conflict ↔ r.usage check_0f9fd624a703_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0f9fd624a703_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0f9fd624a703_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
