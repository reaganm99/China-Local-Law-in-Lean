import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第三条（节选）　继续教育是指对在职专业技术人员进行知识技能补充、更新、拓宽和提高的一种追加教育。
条内完整释义与用语一致性
-/
def check_60835743f05b_3 : Rule :=
  ⟨"继续教育", "对在职专业技术人员进行知识技能补充、更新、拓宽和提高的一种追加教育"⟩
theorem rule_60835743f05b_3 (e : Review) :
    assess check_60835743f05b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_60835743f05b_3.term = .yes ∧
      ((e.description check_60835743f05b_3.meaning = .yes ∧ e.usage check_60835743f05b_3.term = .no) ∨
       (e.description check_60835743f05b_3.meaning = .no ∧ e.usage check_60835743f05b_3.term = .yes)) :=
  conflict_iff check_60835743f05b_3 e
example : tests check_60835743f05b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三条（节选）　本条例所称地方金融组织，包括小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司、从事权益类和大宗商品类交易的交易场所以及法律、行政法规和国务院授权地方人民政府监督管理的从事金融活动的其他组织。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1559be5bd051_3 : Rule := ⟨"地方金融组织", "小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司、从事权益类和大宗商品类交易的交易场所以及法律、行政法规和国务院授权地方人民政府监督管理的从事金融活动的其他组织"⟩
def included_1559be5bd051_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1559be5bd051_3.term = .yes ∧
  r.description check_1559be5bd051_3.meaning = .yes
theorem rule_1559be5bd051_3 (r : Review) (h : included_1559be5bd051_3 r) :
    assess check_1559be5bd051_3 r = .conflict ↔ r.usage check_1559be5bd051_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1559be5bd051_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1559be5bd051_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第二条（节选）　本规定所称台湾学生，系指来福建省就学的台湾居民。
条内完整释义与用语一致性
-/
def check_51b8f05c8d4d_2 : Rule :=
  ⟨"台湾学生", "来福建省就学的台湾居民"⟩
theorem rule_51b8f05c8d4d_2 (e : Review) :
    assess check_51b8f05c8d4d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51b8f05c8d4d_2.term = .yes ∧
      ((e.description check_51b8f05c8d4d_2.meaning = .yes ∧ e.usage check_51b8f05c8d4d_2.term = .no) ∨
       (e.description check_51b8f05c8d4d_2.meaning = .no ∧ e.usage check_51b8f05c8d4d_2.term = .yes)) :=
  conflict_iff check_51b8f05c8d4d_2 e
example : tests check_51b8f05c8d4d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第五十五条（节选）　本条例所称的林业生产经营者包含林业植物及其产品的生产者、经营者和加工者。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cdf282c000bd_55 : Rule := ⟨"林业生产经营者", "林业植物及其产品的生产者、经营者和加工者"⟩
def included_cdf282c000bd_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cdf282c000bd_55.term = .yes ∧
  r.description check_cdf282c000bd_55.meaning = .yes
theorem rule_cdf282c000bd_55 (r : Review) (h : included_cdf282c000bd_55 r) :
    assess check_cdf282c000bd_55 r = .conflict ↔ r.usage check_cdf282c000bd_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cdf282c000bd_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cdf282c000bd_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三十六条（节选）　林改清册是指二十世纪五、六十年代，林木林地权属处理形成的权属登记材料。
条内完整释义与用语一致性
-/
def check_4d05489d519a_36 : Rule :=
  ⟨"林改清册", "二十世纪五、六十年代，林木林地权属处理形成的权属登记材料"⟩
theorem rule_4d05489d519a_36 (e : Review) :
    assess check_4d05489d519a_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d05489d519a_36.term = .yes ∧
      ((e.description check_4d05489d519a_36.meaning = .yes ∧ e.usage check_4d05489d519a_36.term = .no) ∨
       (e.description check_4d05489d519a_36.meaning = .no ∧ e.usage check_4d05489d519a_36.term = .yes)) :=
  conflict_iff check_4d05489d519a_36 e
example : tests check_4d05489d519a_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第四条（节选）　法治宣传教育的内容包括以宪法为核心的中国特色社会主义法律体系和法律制度，以及立法、执法、司法、守法等法治实践活动所体现的社会主义法治理念、法治思维等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a256317e1ab8_4 : Rule := ⟨"法治宣传教育的内容", "以宪法为核心的中国特色社会主义法律体系和法律制度，以及立法、执法、司法、守法等法治实践活动所体现的社会主义法治理念、法治思维等"⟩
def included_a256317e1ab8_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a256317e1ab8_4.term = .yes ∧
  r.description check_a256317e1ab8_4.meaning = .yes
theorem rule_a256317e1ab8_4 (r : Review) (h : included_a256317e1ab8_4 r) :
    assess check_a256317e1ab8_4 r = .conflict ↔ r.usage check_a256317e1ab8_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a256317e1ab8_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a256317e1ab8_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八十七条（节选）　本条例所称物业共用部位包括建筑的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、通风采光井等；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_52156570acf2_87 : Rule := ⟨"物业共用部位", "建筑的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、通风采光井等"⟩
def included_52156570acf2_87 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_52156570acf2_87.term = .yes ∧
  r.description check_52156570acf2_87.meaning = .yes
theorem rule_52156570acf2_87 (r : Review) (h : included_52156570acf2_87 r) :
    assess check_52156570acf2_87 r = .conflict ↔ r.usage check_52156570acf2_87.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_52156570acf2_87 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_52156570acf2_87 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三条（节选）　本条例所称牲畜定点屠宰场点，包括牲畜定点屠宰厂（场）和小型牲畜屠宰点。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f61940fa982d_3 : Rule := ⟨"牲畜定点屠宰场点", "牲畜定点屠宰厂（场）和小型牲畜屠宰点"⟩
def included_f61940fa982d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f61940fa982d_3.term = .yes ∧
  r.description check_f61940fa982d_3.meaning = .yes
theorem rule_f61940fa982d_3 (r : Review) (h : included_f61940fa982d_3 r) :
    assess check_f61940fa982d_3 r = .conflict ↔ r.usage check_f61940fa982d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f61940fa982d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f61940fa982d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第三条（节选）　本规定所称行政监察机关，系指各级人民政府依法行使行政监察职能的专门机构。
条内完整释义与用语一致性
-/
def check_8651ef4bffe6_3 : Rule :=
  ⟨"行政监察机关", "各级人民政府依法行使行政监察职能的专门机构"⟩
theorem rule_8651ef4bffe6_3 (e : Review) :
    assess check_8651ef4bffe6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8651ef4bffe6_3.term = .yes ∧
      ((e.description check_8651ef4bffe6_3.meaning = .yes ∧ e.usage check_8651ef4bffe6_3.term = .no) ∨
       (e.description check_8651ef4bffe6_3.meaning = .no ∧ e.usage check_8651ef4bffe6_3.term = .yes)) :=
  conflict_iff check_8651ef4bffe6_3 e
example : tests check_8651ef4bffe6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一百一十九条（节选）　入场食用农产品销售者，是指通过食用农产品集中交易市场销售食用农产品的自然人、法人和其他组织。
条内完整释义与用语一致性
-/
def check_13c31f72871c_119 : Rule :=
  ⟨"入场食用农产品销售者", "通过食用农产品集中交易市场销售食用农产品的自然人、法人和其他组织"⟩
theorem rule_13c31f72871c_119 (e : Review) :
    assess check_13c31f72871c_119 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_13c31f72871c_119.term = .yes ∧
      ((e.description check_13c31f72871c_119.meaning = .yes ∧ e.usage check_13c31f72871c_119.term = .no) ∨
       (e.description check_13c31f72871c_119.meaning = .no ∧ e.usage check_13c31f72871c_119.term = .yes)) :=
  conflict_iff check_13c31f72871c_119 e
example : tests check_13c31f72871c_119 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
