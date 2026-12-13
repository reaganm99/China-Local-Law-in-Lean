import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第三条（节选）　继续教育是指对专业技术人员进行的以更新、拓展知识，提高创新能力和专业技术水平为目的的教育。
条内完整释义与用语一致性
-/
def check_8d91c83b2b61_3 : Rule :=
  ⟨"继续教育", "对专业技术人员进行的以更新、拓展知识，提高创新能力和专业技术水平为目的的教育"⟩
theorem rule_8d91c83b2b61_3 (e : Review) :
    assess check_8d91c83b2b61_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8d91c83b2b61_3.term = .yes ∧
      ((e.description check_8d91c83b2b61_3.meaning = .yes ∧ e.usage check_8d91c83b2b61_3.term = .no) ∨
       (e.description check_8d91c83b2b61_3.meaning = .no ∧ e.usage check_8d91c83b2b61_3.term = .yes)) :=
  conflict_iff check_8d91c83b2b61_3 e
example : tests check_8d91c83b2b61_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十一条（节选）　人才预测规划的范围包括公务员、经营管理人员、专业技术人才、技能人才、农村实用人才、民族民间文化人才等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f96a3e24ac96_11 : Rule := ⟨"人才预测规划的范围", "公务员、经营管理人员、专业技术人才、技能人才、农村实用人才、民族民间文化人才等"⟩
def included_f96a3e24ac96_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f96a3e24ac96_11.term = .yes ∧
  r.description check_f96a3e24ac96_11.meaning = .yes
theorem rule_f96a3e24ac96_11 (r : Review) (h : included_f96a3e24ac96_11 r) :
    assess check_f96a3e24ac96_11 r = .conflict ↔ r.usage check_f96a3e24ac96_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f96a3e24ac96_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f96a3e24ac96_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十三条（节选）　供用电事故是指供电企业、用户或者第三人在供用电过程中，因违反法律、法规、规章和国家有关技术标准，造成停电或者人身损害、财产损失的事故。
条内完整释义与用语一致性
-/
def check_84dfb87b5f1a_33 : Rule :=
  ⟨"供用电事故", "供电企业、用户或者第三人在供用电过程中，因违反法律、法规、规章和国家有关技术标准，造成停电或者人身损害、财产损失的事故"⟩
theorem rule_84dfb87b5f1a_33 (e : Review) :
    assess check_84dfb87b5f1a_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84dfb87b5f1a_33.term = .yes ∧
      ((e.description check_84dfb87b5f1a_33.meaning = .yes ∧ e.usage check_84dfb87b5f1a_33.term = .no) ∨
       (e.description check_84dfb87b5f1a_33.meaning = .no ∧ e.usage check_84dfb87b5f1a_33.term = .yes)) :=
  conflict_iff check_84dfb87b5f1a_33 e
example : tests check_84dfb87b5f1a_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第八条（节选）　农村医疗卫生机构是指县级医疗卫生机构、乡镇卫生院、村卫生室以及其他主要为农村居民提供基本医疗、公共卫生等服务的医疗卫生机构。
条内完整释义与用语一致性
-/
def check_60583ffdd8c4_8 : Rule :=
  ⟨"农村医疗卫生机构", "县级医疗卫生机构、乡镇卫生院、村卫生室以及其他主要为农村居民提供基本医疗、公共卫生等服务的医疗卫生机构"⟩
theorem rule_60583ffdd8c4_8 (e : Review) :
    assess check_60583ffdd8c4_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_60583ffdd8c4_8.term = .yes ∧
      ((e.description check_60583ffdd8c4_8.meaning = .yes ∧ e.usage check_60583ffdd8c4_8.term = .no) ∨
       (e.description check_60583ffdd8c4_8.meaning = .no ∧ e.usage check_60583ffdd8c4_8.term = .yes)) :=
  conflict_iff check_60583ffdd8c4_8 e
example : tests check_60583ffdd8c4_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第三条（节选）　本条例所称地方志，包括地方志书、地方年鉴。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d100e2576239_3 : Rule := ⟨"地方志", "地方志书、地方年鉴"⟩
def included_d100e2576239_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d100e2576239_3.term = .yes ∧
  r.description check_d100e2576239_3.meaning = .yes
theorem rule_d100e2576239_3 (r : Review) (h : included_d100e2576239_3 r) :
    assess check_d100e2576239_3 r = .conflict ↔ r.usage check_d100e2576239_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d100e2576239_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d100e2576239_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二条（节选）　水土流失是指各种自然因素和人为因素造成的水土资源的破坏和损失。
条内完整释义与用语一致性
-/
def check_0ce113956418_2 : Rule :=
  ⟨"水土流失", "各种自然因素和人为因素造成的水土资源的破坏和损失"⟩
theorem rule_0ce113956418_2 (e : Review) :
    assess check_0ce113956418_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ce113956418_2.term = .yes ∧
      ((e.description check_0ce113956418_2.meaning = .yes ∧ e.usage check_0ce113956418_2.term = .no) ∨
       (e.description check_0ce113956418_2.meaning = .no ∧ e.usage check_0ce113956418_2.term = .yes)) :=
  conflict_iff check_0ce113956418_2 e
example : tests check_0ce113956418_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十六条（节选）　本条例所称建设工程勘察范围包括建设工程项目的岩土工程、水文地质、工程测量勘察等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_15849bb47fa9_46 : Rule := ⟨"建设工程勘察范围", "建设工程项目的岩土工程、水文地质、工程测量勘察等"⟩
def included_15849bb47fa9_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_15849bb47fa9_46.term = .yes ∧
  r.description check_15849bb47fa9_46.meaning = .yes
theorem rule_15849bb47fa9_46 (r : Review) (h : included_15849bb47fa9_46 r) :
    assess check_15849bb47fa9_46 r = .conflict ↔ r.usage check_15849bb47fa9_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_15849bb47fa9_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_15849bb47fa9_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三条（节选）　本条例所称林地包括郁闭度0.2以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地、县级以上人民政府规划的宜林地和其他林业用地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_728fa0ad8392_3 : Rule := ⟨"林地", "郁闭度0.2以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地、县级以上人民政府规划的宜林地和其他林业用地"⟩
def included_728fa0ad8392_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_728fa0ad8392_3.term = .yes ∧
  r.description check_728fa0ad8392_3.meaning = .yes
theorem rule_728fa0ad8392_3 (r : Review) (h : included_728fa0ad8392_3 r) :
    assess check_728fa0ad8392_3 r = .conflict ↔ r.usage check_728fa0ad8392_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_728fa0ad8392_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_728fa0ad8392_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第九条（节选）　示范区规划和建设的重点内容包括经济发展、文化繁荣、生态文明、教育振兴、民生保障、法治建设、人才培养、工作创新、理论研究、民族关系和谐等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2591f34581ed_9 : Rule := ⟨"示范区规划和建设的重点内容", "经济发展、文化繁荣、生态文明、教育振兴、民生保障、法治建设、人才培养、工作创新、理论研究、民族关系和谐等"⟩
def included_2591f34581ed_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2591f34581ed_9.term = .yes ∧
  r.description check_2591f34581ed_9.meaning = .yes
theorem rule_2591f34581ed_9 (r : Review) (h : included_2591f34581ed_9 r) :
    assess check_2591f34581ed_9 r = .conflict ↔ r.usage check_2591f34581ed_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2591f34581ed_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2591f34581ed_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三条（节选）　本条例所称的电力设施包括已建和在建的发电、变电、电力线路、电力调度、电力市场交易设施以及其他有关辅助设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b5cedd6ce132_3 : Rule := ⟨"电力设施", "已建和在建的发电、变电、电力线路、电力调度、电力市场交易设施以及其他有关辅助设施"⟩
def included_b5cedd6ce132_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b5cedd6ce132_3.term = .yes ∧
  r.description check_b5cedd6ce132_3.meaning = .yes
theorem rule_b5cedd6ce132_3 (r : Review) (h : included_b5cedd6ce132_3 r) :
    assess check_b5cedd6ce132_3 r = .conflict ↔ r.usage check_b5cedd6ce132_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b5cedd6ce132_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b5cedd6ce132_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十五条（节选）　电力调度设施的保护范围包括电力调度场所、电力调度通信设施、电网调度自动化设施、电网运行控制设施及其他有关辅助设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b5cedd6ce132_15 : Rule := ⟨"电力调度设施的保护范围", "电力调度场所、电力调度通信设施、电网调度自动化设施、电网运行控制设施及其他有关辅助设施"⟩
def included_b5cedd6ce132_15 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b5cedd6ce132_15.term = .yes ∧
  r.description check_b5cedd6ce132_15.meaning = .yes
theorem rule_b5cedd6ce132_15 (r : Review) (h : included_b5cedd6ce132_15 r) :
    assess check_b5cedd6ce132_15 r = .conflict ↔ r.usage check_b5cedd6ce132_15.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b5cedd6ce132_15 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b5cedd6ce132_15 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第五十二条（节选）　电力设施损失的计算范围包括电量损失金额、设备材料购置费以及更换、修复的人工和运输费用等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b5cedd6ce132_52 : Rule := ⟨"电力设施损失的计算范围", "电量损失金额、设备材料购置费以及更换、修复的人工和运输费用等"⟩
def included_b5cedd6ce132_52 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b5cedd6ce132_52.term = .yes ∧
  r.description check_b5cedd6ce132_52.meaning = .yes
theorem rule_b5cedd6ce132_52 (r : Review) (h : included_b5cedd6ce132_52 r) :
    assess check_b5cedd6ce132_52 r = .conflict ↔ r.usage check_b5cedd6ce132_52.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b5cedd6ce132_52 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b5cedd6ce132_52 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三条（节选）　本条例所称花卉产业包括花卉的研究开发、生产加工、贮运、营销、售后服务以及与花卉产业配套的设施建设、物资供应、技术服务等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a9c82b6ba4c4_3 : Rule := ⟨"花卉产业", "花卉的研究开发、生产加工、贮运、营销、售后服务以及与花卉产业配套的设施建设、物资供应、技术服务等"⟩
def included_a9c82b6ba4c4_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a9c82b6ba4c4_3.term = .yes ∧
  r.description check_a9c82b6ba4c4_3.meaning = .yes
theorem rule_a9c82b6ba4c4_3 (r : Review) (h : included_a9c82b6ba4c4_3 r) :
    assess check_a9c82b6ba4c4_3 r = .conflict ↔ r.usage check_a9c82b6ba4c4_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a9c82b6ba4c4_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a9c82b6ba4c4_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第四十二条（节选）　本条例所称的花卉新品种，包括国家已经授予品种权的新品种；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a9c82b6ba4c4_42 : Rule := ⟨"花卉新品种", "国家已经授予品种权的新品种"⟩
def included_a9c82b6ba4c4_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a9c82b6ba4c4_42.term = .yes ∧
  r.description check_a9c82b6ba4c4_42.meaning = .yes
theorem rule_a9c82b6ba4c4_42 (r : Review) (h : included_a9c82b6ba4c4_42 r) :
    assess check_a9c82b6ba4c4_42 r = .conflict ↔ r.usage check_a9c82b6ba4c4_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a9c82b6ba4c4_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a9c82b6ba4c4_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三十七条（节选）　边境通道是指经省级人民政府批准开通的供边境地区居民出入国境探亲访友、求医治病、从事商品交易以及参加传统民族节日联谊等活动的道路和渡口。
条内完整释义与用语一致性
-/
def check_7c834a18e29e_37 : Rule :=
  ⟨"边境通道", "经省级人民政府批准开通的供边境地区居民出入国境探亲访友、求医治病、从事商品交易以及参加传统民族节日联谊等活动的道路和渡口"⟩
theorem rule_7c834a18e29e_37 (e : Review) :
    assess check_7c834a18e29e_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7c834a18e29e_37.term = .yes ∧
      ((e.description check_7c834a18e29e_37.meaning = .yes ∧ e.usage check_7c834a18e29e_37.term = .no) ∨
       (e.description check_7c834a18e29e_37.meaning = .no ∧ e.usage check_7c834a18e29e_37.term = .yes)) :=
  conflict_iff check_7c834a18e29e_37 e
example : tests check_7c834a18e29e_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十九条（节选）　机动车驾驶员培训业务包括对初学机动车驾驶人员、增加准驾车型的驾驶人员和道路运输驾驶人员所进行的驾驶培训、继续教育以及机动车驾驶员培训教练场经营等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6110da471c08_29 : Rule := ⟨"机动车驾驶员培训业务", "对初学机动车驾驶人员、增加准驾车型的驾驶人员和道路运输驾驶人员所进行的驾驶培训、继续教育以及机动车驾驶员培训教练场经营等"⟩
def included_6110da471c08_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6110da471c08_29.term = .yes ∧
  r.description check_6110da471c08_29.meaning = .yes
theorem rule_6110da471c08_29 (r : Review) (h : included_6110da471c08_29 r) :
    assess check_6110da471c08_29 r = .conflict ↔ r.usage check_6110da471c08_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6110da471c08_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6110da471c08_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
