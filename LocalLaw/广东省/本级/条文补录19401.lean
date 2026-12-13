import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二条（节选）　本条例所称轨道交通包括地方铁路和城市轨道交通。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_aa3c24ee55fb_2 : Rule := ⟨"轨道交通", "地方铁路和城市轨道交通"⟩
def included_aa3c24ee55fb_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_aa3c24ee55fb_2.term = .yes ∧
  r.description check_aa3c24ee55fb_2.meaning = .yes
theorem rule_aa3c24ee55fb_2 (r : Review) (h : included_aa3c24ee55fb_2 r) :
    assess check_aa3c24ee55fb_2 r = .conflict ↔ r.usage check_aa3c24ee55fb_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_aa3c24ee55fb_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_aa3c24ee55fb_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第三条（节选）　本规定所称代表建议、批评和意见包括代表或者代表团向本级人民代表大会或者人民代表大会常务委员会，乡、民族乡、镇（以下简称乡镇）人民代表大会主席团提出的对本行政区域内各方面工作的建议、批评和意见，以及经本级人民代表大会主席团决定作为建议、批评和意见处理的代表提出的议案。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_80a74871a5b7_3 : Rule := ⟨"代表建议、批评和意见", "代表或者代表团向本级人民代表大会或者人民代表大会常务委员会，乡、民族乡、镇（以下简称乡镇）人民代表大会主席团提出的对本行政区域内各方面工作的建议、批评和意见，以及经本级人民代表大会主席团决定作为建议、批评和意见处理的代表提出的议案"⟩
def included_80a74871a5b7_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_80a74871a5b7_3.term = .yes ∧
  r.description check_80a74871a5b7_3.meaning = .yes
theorem rule_80a74871a5b7_3 (r : Review) (h : included_80a74871a5b7_3 r) :
    assess check_80a74871a5b7_3 r = .conflict ↔ r.usage check_80a74871a5b7_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_80a74871a5b7_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_80a74871a5b7_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第八条（节选）　公司登记事项包括名称、住所、法定代表人、注册资本、公司类型、经营范围、营业期限、有限责任公司股东或者股份有限公司发起人姓名或者名称。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9722add26f57_8 : Rule := ⟨"公司登记事项", "名称、住所、法定代表人、注册资本、公司类型、经营范围、营业期限、有限责任公司股东或者股份有限公司发起人姓名或者名称"⟩
def included_9722add26f57_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9722add26f57_8.term = .yes ∧
  r.description check_9722add26f57_8.meaning = .yes
theorem rule_9722add26f57_8 (r : Review) (h : included_9722add26f57_8 r) :
    assess check_9722add26f57_8 r = .conflict ↔ r.usage check_9722add26f57_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9722add26f57_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9722add26f57_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十条（节选）　个人独资企业的登记事项包括名称、经营场所、投资人姓名及居所、经营范围。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9722add26f57_10 : Rule := ⟨"个人独资企业的登记事项", "名称、经营场所、投资人姓名及居所、经营范围"⟩
def included_9722add26f57_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9722add26f57_10.term = .yes ∧
  r.description check_9722add26f57_10.meaning = .yes
theorem rule_9722add26f57_10 (r : Review) (h : included_9722add26f57_10 r) :
    assess check_9722add26f57_10 r = .conflict ↔ r.usage check_9722add26f57_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9722add26f57_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9722add26f57_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十一条（节选）　分支机构的登记事项包括名称、经营场所、经营范围、负责人。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9722add26f57_11 : Rule := ⟨"分支机构的登记事项", "名称、经营场所、经营范围、负责人"⟩
def included_9722add26f57_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9722add26f57_11.term = .yes ∧
  r.description check_9722add26f57_11.meaning = .yes
theorem rule_9722add26f57_11 (r : Review) (h : included_9722add26f57_11 r) :
    assess check_9722add26f57_11 r = .conflict ↔ r.usage check_9722add26f57_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9722add26f57_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9722add26f57_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十二条（节选）　个体工商户的登记事项包括经营者姓名及住所、组成形式、经营场所、经营范围。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9722add26f57_12 : Rule := ⟨"个体工商户的登记事项", "经营者姓名及住所、组成形式、经营场所、经营范围"⟩
def included_9722add26f57_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9722add26f57_12.term = .yes ∧
  r.description check_9722add26f57_12.meaning = .yes
theorem rule_9722add26f57_12 (r : Review) (h : included_9722add26f57_12 r) :
    assess check_9722add26f57_12 r = .conflict ↔ r.usage check_9722add26f57_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9722add26f57_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9722add26f57_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十六条（节选）　计量器具的计量性能评定方式包括计量检定、计量校准两种。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ee598fe0c04e_16 : Rule := ⟨"计量器具的计量性能评定方式", "计量检定、计量校准两种"⟩
def included_ee598fe0c04e_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ee598fe0c04e_16.term = .yes ∧
  r.description check_ee598fe0c04e_16.meaning = .yes
theorem rule_ee598fe0c04e_16 (r : Review) (h : included_ee598fe0c04e_16 r) :
    assess check_ee598fe0c04e_16 r = .conflict ↔ r.usage check_ee598fe0c04e_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ee598fe0c04e_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ee598fe0c04e_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第四十二条（节选）　本条例所称工艺美术，包括传统工艺美术和新兴工艺美术。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b2616f76cfd7_42 : Rule := ⟨"工艺美术", "传统工艺美术和新兴工艺美术"⟩
def included_b2616f76cfd7_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b2616f76cfd7_42.term = .yes ∧
  r.description check_b2616f76cfd7_42.meaning = .yes
theorem rule_b2616f76cfd7_42 (r : Review) (h : included_b2616f76cfd7_42 r) :
    assess check_b2616f76cfd7_42 r = .conflict ↔ r.usage check_b2616f76cfd7_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b2616f76cfd7_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b2616f76cfd7_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第五十一条（节选）　本办法所称近亲属包括配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d7af62f10d57_51 : Rule := ⟨"近亲属", "配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
def included_d7af62f10d57_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d7af62f10d57_51.term = .yes ∧
  r.description check_d7af62f10d57_51.meaning = .yes
theorem rule_d7af62f10d57_51 (r : Review) (h : included_d7af62f10d57_51 r) :
    assess check_d7af62f10d57_51 r = .conflict ↔ r.usage check_d7af62f10d57_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d7af62f10d57_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d7af62f10d57_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三条（节选）　本条例所称的盐产品（含固体盐、液体盐）包括食盐、工业用盐和其他用盐。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c7a0b5ac66f3_3 : Rule := ⟨"盐产品（含固体盐、液体盐）", "食盐、工业用盐和其他用盐"⟩
def included_c7a0b5ac66f3_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c7a0b5ac66f3_3.term = .yes ∧
  r.description check_c7a0b5ac66f3_3.meaning = .yes
theorem rule_c7a0b5ac66f3_3 (r : Review) (h : included_c7a0b5ac66f3_3 r) :
    assess check_c7a0b5ac66f3_3 r = .conflict ↔ r.usage check_c7a0b5ac66f3_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c7a0b5ac66f3_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c7a0b5ac66f3_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十条（节选）　行政执法监督的范围包括行政执法的合法性，行政执法责任制，重大行政执法决定法制审核、行政执法全过程记录、行政执法和刑事司法衔接、纠错问责等制度的落实情况，以及法律、法规、规章规定的其他事项。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c63a87e21e80_10 : Rule := ⟨"行政执法监督的范围", "行政执法的合法性，行政执法责任制，重大行政执法决定法制审核、行政执法全过程记录、行政执法和刑事司法衔接、纠错问责等制度的落实情况，以及法律、法规、规章规定的其他事项"⟩
def included_c63a87e21e80_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c63a87e21e80_10.term = .yes ∧
  r.description check_c63a87e21e80_10.meaning = .yes
theorem rule_c63a87e21e80_10 (r : Review) (h : included_c63a87e21e80_10 r) :
    assess check_c63a87e21e80_10 r = .conflict ↔ r.usage check_c63a87e21e80_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c63a87e21e80_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c63a87e21e80_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
