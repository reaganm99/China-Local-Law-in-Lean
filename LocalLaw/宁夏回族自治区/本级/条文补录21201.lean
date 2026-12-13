import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二条（节选）　本条例所称代表建议、批评和意见，是指代表团或者代表在自治区人民代表大会会议期间，书面向大会提出的对本行政区域内各方面工作的建议、批评和意见；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8ced354526ef_2 : Rule := ⟨"本条例所称代表建议、批评和意见", "代表团或者代表在自治区人民代表大会会议期间，书面向大会提出的对本行政区域内各方面工作的建议、批评和意见"⟩
def included_8ced354526ef_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8ced354526ef_2.term = .yes ∧
  r.description check_8ced354526ef_2.meaning = .yes
theorem rule_8ced354526ef_2 (r : Review) (h : included_8ced354526ef_2 r) :
    assess check_8ced354526ef_2 r = .conflict ↔ r.usage check_8ced354526ef_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8ced354526ef_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8ced354526ef_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三条（节选）　常务委员会代表联络与选举任免工作委员会是常务委员会的人事任免工作机构，承办人事任免具体事项。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_68a99bfa92ab_3 : Rule := ⟨"常务委员会的人事任免工作机构", "常务委员会代表联络与选举任免工作委员会"⟩
def included_68a99bfa92ab_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_68a99bfa92ab_3.term = .yes ∧
  r.description check_68a99bfa92ab_3.meaning = .yes
theorem rule_68a99bfa92ab_3 (r : Review) (h : included_68a99bfa92ab_3 r) :
    assess check_68a99bfa92ab_3 r = .conflict ↔ r.usage check_68a99bfa92ab_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_68a99bfa92ab_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_68a99bfa92ab_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十九条（节选）　公路包括公路的路基、路面、桥梁、涵洞、渡口、隧道。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1db3dfbe6d54_49 : Rule := ⟨"公路", "公路的路基、路面、桥梁、涵洞、渡口、隧道"⟩
def included_1db3dfbe6d54_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1db3dfbe6d54_49.term = .yes ∧
  r.description check_1db3dfbe6d54_49.meaning = .yes
theorem rule_1db3dfbe6d54_49 (r : Review) (h : included_1db3dfbe6d54_49 r) :
    assess check_1db3dfbe6d54_49 r = .conflict ↔ r.usage check_1db3dfbe6d54_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1db3dfbe6d54_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1db3dfbe6d54_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十五条（节选）　农业机械事故责任分为全部责任、主要责任、同等责任、次要责任和无责任五种。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d56eaefacec4_25 : Rule := ⟨"农业机械事故责任", "全部责任、主要责任、同等责任、次要责任和无责任五种"⟩
def included_d56eaefacec4_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d56eaefacec4_25.term = .yes ∧
  r.description check_d56eaefacec4_25.meaning = .yes
theorem rule_d56eaefacec4_25 (r : Review) (h : included_d56eaefacec4_25 r) :
    assess check_d56eaefacec4_25 r = .conflict ↔ r.usage check_d56eaefacec4_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d56eaefacec4_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d56eaefacec4_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十六条（节选）　发电厂、变电站专用的输水、输油、供热、冲灰管道的保护区，是指两侧各2.5米所形成的两平行线内的区域。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cde6c0e0527e_26 : Rule := ⟨"发电厂、变电站专用的输水、输油、供热、冲灰管道的保护区", "两侧各2.5米所形成的两平行线内的区域"⟩
def included_cde6c0e0527e_26 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cde6c0e0527e_26.term = .yes ∧
  r.description check_cde6c0e0527e_26.meaning = .yes
theorem rule_cde6c0e0527e_26 (r : Review) (h : included_cde6c0e0527e_26 r) :
    assess check_cde6c0e0527e_26 r = .conflict ↔ r.usage check_cde6c0e0527e_26.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cde6c0e0527e_26 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cde6c0e0527e_26 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第三条（节选）　私营企业工会是私营企业职工自愿结合的群众组织，是中国工会的基层组织，是私营企业职工合法权益的代表者和维护者。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7c3127bc424e_3 : Rule := ⟨"私营企业职工自愿结合的群众组织", "私营企业工会"⟩
def included_7c3127bc424e_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7c3127bc424e_3.term = .yes ∧
  r.description check_7c3127bc424e_3.meaning = .yes
theorem rule_7c3127bc424e_3 (r : Review) (h : included_7c3127bc424e_3 r) :
    assess check_7c3127bc424e_3 r = .conflict ↔ r.usage check_7c3127bc424e_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7c3127bc424e_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7c3127bc424e_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第三条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ae48ca3e0447_3 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_ae48ca3e0447_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ae48ca3e0447_3.term = .yes ∧
  r.description check_ae48ca3e0447_3.meaning = .yes
theorem rule_ae48ca3e0447_3 (r : Review) (h : included_ae48ca3e0447_3 r) :
    assess check_ae48ca3e0447_3 r = .conflict ↔ r.usage check_ae48ca3e0447_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ae48ca3e0447_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ae48ca3e0447_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十一条（节选）　农村各类专业技术协会是农民自愿结合的开展科学技术实践活动的群众组织，业务上受县、乡（镇）科协的指导。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ae48ca3e0447_11 : Rule := ⟨"农民自愿结合的开展科学技术实践活动的群众组织", "农村各类专业技术协会"⟩
def included_ae48ca3e0447_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ae48ca3e0447_11.term = .yes ∧
  r.description check_ae48ca3e0447_11.meaning = .yes
theorem rule_ae48ca3e0447_11 (r : Review) (h : included_ae48ca3e0447_11 r) :
    assess check_ae48ca3e0447_11 r = .conflict ↔ r.usage check_ae48ca3e0447_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ae48ca3e0447_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ae48ca3e0447_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第六条（节选）　各级人民政府及其工作部门是行政执法监督机关，负责本行政区域内或者本系统内的行政执法监督工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_59a581020a34_6 : Rule := ⟨"行政执法监督机关", "各级人民政府及其工作部门"⟩
def included_59a581020a34_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_59a581020a34_6.term = .yes ∧
  r.description check_59a581020a34_6.meaning = .yes
theorem rule_59a581020a34_6 (r : Review) (h : included_59a581020a34_6 r) :
    assess check_59a581020a34_6 r = .conflict ↔ r.usage check_59a581020a34_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_59a581020a34_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_59a581020a34_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
