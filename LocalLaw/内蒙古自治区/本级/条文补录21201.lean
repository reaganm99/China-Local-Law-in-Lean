import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第二条（节选）　本办法所称代表建议、批评和意见，是指代表在自治区人民代表大会会议期间和闭会期间分别向自治区人民代表大会、自治区人民代表大会常务委员会提出的对自治区各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9fc243516b90_2 : Rule := ⟨"本办法所称代表建议、批评和意见", "代表在自治区人民代表大会会议期间和闭会期间分别向自治区人民代表大会、自治区人民代表大会常务委员会提出的对自治区各方面工作的建议、批评和意见"⟩
def included_9fc243516b90_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9fc243516b90_2.term = .yes ∧
  r.description check_9fc243516b90_2.meaning = .yes
theorem rule_9fc243516b90_2 (r : Review) (h : included_9fc243516b90_2 r) :
    assess check_9fc243516b90_2 r = .conflict ↔ r.usage check_9fc243516b90_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9fc243516b90_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9fc243516b90_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二条（节选）　常务委员会是自治区人民代表大会的常设机关，对自治区人民代表大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3f6593e7d9cb_2 : Rule := ⟨"自治区人民代表大会的常设机关", "常务委员会"⟩
def included_3f6593e7d9cb_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3f6593e7d9cb_2.term = .yes ∧
  r.description check_3f6593e7d9cb_2.meaning = .yes
theorem rule_3f6593e7d9cb_2 (r : Review) (h : included_3f6593e7d9cb_2 r) :
    assess check_3f6593e7d9cb_2 r = .conflict ↔ r.usage check_3f6593e7d9cb_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3f6593e7d9cb_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3f6593e7d9cb_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第三条（节选）　本条例所称的职工董事、职工监事是指由公司职工通过职工代表大会、职工大会或者其他形式民主选举产生的董事和监事。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_71d722be9832_3 : Rule := ⟨"本条例所称的职工董事、职工监事", "由公司职工通过职工代表大会、职工大会或者其他形式民主选举产生的董事和监事"⟩
def included_71d722be9832_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_71d722be9832_3.term = .yes ∧
  r.description check_71d722be9832_3.meaning = .yes
theorem rule_71d722be9832_3 (r : Review) (h : included_71d722be9832_3 r) :
    assess check_71d722be9832_3 r = .conflict ↔ r.usage check_71d722be9832_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_71d722be9832_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_71d722be9832_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十三条（节选）　农村牧区扶贫开发范围主要包括国家和自治区确定的集中连片特困地区和重点旗县(市、区)、贫困嘎查村和贫困户。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c79355125bd7_13 : Rule := ⟨"农村牧区扶贫开发范围", "国家和自治区确定的集中连片特困地区和重点旗县(市、区)、贫困嘎查村和贫困户"⟩
def included_c79355125bd7_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c79355125bd7_13.term = .yes ∧
  r.description check_c79355125bd7_13.meaning = .yes
theorem rule_c79355125bd7_13 (r : Review) (h : included_c79355125bd7_13 r) :
    assess check_c79355125bd7_13 r = .conflict ↔ r.usage check_c79355125bd7_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c79355125bd7_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c79355125bd7_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第四条（节选）　执法检查的对象是本级法律、法规实施主管机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1c0ce60d7837_4 : Rule := ⟨"本级法律、法规实施主管机关", "执法检查的对象"⟩
def included_1c0ce60d7837_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1c0ce60d7837_4.term = .yes ∧
  r.description check_1c0ce60d7837_4.meaning = .yes
theorem rule_1c0ce60d7837_4 (r : Review) (h : included_1c0ce60d7837_4 r) :
    assess check_1c0ce60d7837_4 r = .conflict ↔ r.usage check_1c0ce60d7837_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1c0ce60d7837_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1c0ce60d7837_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三条（节选）　本条例所指城镇基本医疗保险包括职工基本医疗保险和城镇居民基本医疗保险。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0900a18a86fb_3 : Rule := ⟨"本条例所指城镇基本医疗保险", "职工基本医疗保险和城镇居民基本医疗保险"⟩
def included_0900a18a86fb_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0900a18a86fb_3.term = .yes ∧
  r.description check_0900a18a86fb_3.meaning = .yes
theorem rule_0900a18a86fb_3 (r : Review) (h : included_0900a18a86fb_3 r) :
    assess check_0900a18a86fb_3 r = .conflict ↔ r.usage check_0900a18a86fb_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0900a18a86fb_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0900a18a86fb_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fafc701849f9_4 : Rule := ⟨"安全生产的责任主体", "生产经营单位"⟩
def included_fafc701849f9_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fafc701849f9_4.term = .yes ∧
  r.description check_fafc701849f9_4.meaning = .yes
theorem rule_fafc701849f9_4 (r : Review) (h : included_fafc701849f9_4 r) :
    assess check_fafc701849f9_4 r = .conflict ↔ r.usage check_fafc701849f9_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fafc701849f9_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fafc701849f9_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十一条（节选）　旗县级以上的各级人民代表大会常务委员会的办事机构和工作机构是代表执行代表职务的集体服务机构，为代表执行代表职务提供服务保障。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_527de15b9cc5_51 : Rule := ⟨"代表执行代表职务的集体服务机构", "旗县级以上的各级人民代表大会常务委员会的办事机构和工作机构"⟩
def included_527de15b9cc5_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_527de15b9cc5_51.term = .yes ∧
  r.description check_527de15b9cc5_51.meaning = .yes
theorem rule_527de15b9cc5_51 (r : Review) (h : included_527de15b9cc5_51 r) :
    assess check_527de15b9cc5_51 r = .conflict ↔ r.usage check_527de15b9cc5_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_527de15b9cc5_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_527de15b9cc5_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四十七条（节选）　消费者权益保护委员会是依法成立的对商品和服务进行社会监督的保护消费者合法权益的公益性社会组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ea70e8b522a3_47 : Rule := ⟨"依法成立的对商品和服务进行社会监督的保护消费者合法权益的公益性社会组织", "消费者权益保护委员会"⟩
def included_ea70e8b522a3_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ea70e8b522a3_47.term = .yes ∧
  r.description check_ea70e8b522a3_47.meaning = .yes
theorem rule_ea70e8b522a3_47 (r : Review) (h : included_ea70e8b522a3_47 r) :
    assess check_ea70e8b522a3_47 r = .conflict ↔ r.usage check_ea70e8b522a3_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ea70e8b522a3_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ea70e8b522a3_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二条（节选）　旗县级人民代表大会常务委员会是旗县级人民代表大会的常设机关，对本级人民代表大会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_af4a7468d5b3_2 : Rule := ⟨"旗县级人民代表大会的常设机关", "旗县级人民代表大会常务委员会"⟩
def included_af4a7468d5b3_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_af4a7468d5b3_2.term = .yes ∧
  r.description check_af4a7468d5b3_2.meaning = .yes
theorem rule_af4a7468d5b3_2 (r : Review) (h : included_af4a7468d5b3_2 r) :
    assess check_af4a7468d5b3_2 r = .conflict ↔ r.usage check_af4a7468d5b3_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_af4a7468d5b3_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_af4a7468d5b3_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十二条（节选）　常务委员会办公室是常务委员会的综合办事机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_af4a7468d5b3_42 : Rule := ⟨"常务委员会的综合办事机构", "常务委员会办公室"⟩
def included_af4a7468d5b3_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_af4a7468d5b3_42.term = .yes ∧
  r.description check_af4a7468d5b3_42.meaning = .yes
theorem rule_af4a7468d5b3_42 (r : Review) (h : included_af4a7468d5b3_42 r) :
    assess check_af4a7468d5b3_42 r = .conflict ↔ r.usage check_af4a7468d5b3_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_af4a7468d5b3_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_af4a7468d5b3_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三条（节选）　旗县级以上红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6d56e5c5938b_3 : Rule := ⟨"中国红十字会的地方组织", "旗县级以上红十字会"⟩
def included_6d56e5c5938b_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6d56e5c5938b_3.term = .yes ∧
  r.description check_6d56e5c5938b_3.meaning = .yes
theorem rule_6d56e5c5938b_3 (r : Review) (h : included_6d56e5c5938b_3 r) :
    assess check_6d56e5c5938b_3 r = .conflict ↔ r.usage check_6d56e5c5938b_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6d56e5c5938b_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6d56e5c5938b_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第四条（节选）　旗县级以上人民政府司法行政部门是本级人民政府的行政执法监督机构，具体负责本行政区域内的行政执法监督工作，并接受上级人民政府司法行政部门的业务指导。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b978bc9677f3_4 : Rule := ⟨"本级人民政府的行政执法监督机构", "旗县级以上人民政府司法行政部门"⟩
def included_b978bc9677f3_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b978bc9677f3_4.term = .yes ∧
  r.description check_b978bc9677f3_4.meaning = .yes
theorem rule_b978bc9677f3_4 (r : Review) (h : included_b978bc9677f3_4 r) :
    assess check_b978bc9677f3_4 r = .conflict ↔ r.usage check_b978bc9677f3_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b978bc9677f3_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b978bc9677f3_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
