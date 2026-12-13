import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第八条（节选）　建设监察职责包括依法行使对城市规划、建设、市政公用事业、市容环境卫生、园林绿化、风景名胜、房地产、建筑市场、勘察设计咨询等方面执法情况以及违法行为的监察。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3ba6a20c9171_8 : Rule := ⟨"建设监察职责", "依法行使对城市规划、建设、市政公用事业、市容环境卫生、园林绿化、风景名胜、房地产、建筑市场、勘察设计咨询等方面执法情况以及违法行为的监察"⟩
def included_3ba6a20c9171_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3ba6a20c9171_8.term = .yes ∧
  r.description check_3ba6a20c9171_8.meaning = .yes
theorem rule_3ba6a20c9171_8 (r : Review) (h : included_3ba6a20c9171_8 r) :
    assess check_3ba6a20c9171_8 r = .conflict ↔ r.usage check_3ba6a20c9171_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3ba6a20c9171_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3ba6a20c9171_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三条（节选）　本条例所称房地产交易，包括房地产转让、房地产抵押和房屋租赁。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3134aba95732_3 : Rule := ⟨"房地产交易", "房地产转让、房地产抵押和房屋租赁"⟩
def included_3134aba95732_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3134aba95732_3.term = .yes ∧
  r.description check_3134aba95732_3.meaning = .yes
theorem rule_3134aba95732_3 (r : Review) (h : included_3134aba95732_3 r) :
    assess check_3134aba95732_3 r = .conflict ↔ r.usage check_3134aba95732_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3134aba95732_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3134aba95732_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十六条（节选）　本条例所称宗教活动场所，包括寺观教堂和其他固定宗教活动处所。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_761811f510b9_16 : Rule := ⟨"宗教活动场所", "寺观教堂和其他固定宗教活动处所"⟩
def included_761811f510b9_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_761811f510b9_16.term = .yes ∧
  r.description check_761811f510b9_16.meaning = .yes
theorem rule_761811f510b9_16 (r : Review) (h : included_761811f510b9_16 r) :
    assess check_761811f510b9_16 r = .conflict ↔ r.usage check_761811f510b9_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_761811f510b9_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_761811f510b9_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三十一条（节选）　本办法所指医疗保健机构系指各级妇幼保健院（所）以及卫生健康主管部门批准并登记注册的医疗机构。
条内完整释义与用语一致性
-/
def check_69b69d4a2061_31 : Rule :=
  ⟨"医疗保健机构", "各级妇幼保健院（所）以及卫生健康主管部门批准并登记注册的医疗机构"⟩
theorem rule_69b69d4a2061_31 (e : Review) :
    assess check_69b69d4a2061_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_69b69d4a2061_31.term = .yes ∧
      ((e.description check_69b69d4a2061_31.meaning = .yes ∧ e.usage check_69b69d4a2061_31.term = .no) ∨
       (e.description check_69b69d4a2061_31.meaning = .no ∧ e.usage check_69b69d4a2061_31.term = .yes)) :=
  conflict_iff check_69b69d4a2061_31 e
example : tests check_69b69d4a2061_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第五十四条（节选）　本条例所称能源利用状况，包括能源消费情况、能源利用效率、节能目标完成情况和节能效益分析、节能措施等内容。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2b082d3eb167_54 : Rule := ⟨"能源利用状况", "能源消费情况、能源利用效率、节能目标完成情况和节能效益分析、节能措施等内容"⟩
def included_2b082d3eb167_54 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2b082d3eb167_54.term = .yes ∧
  r.description check_2b082d3eb167_54.meaning = .yes
theorem rule_2b082d3eb167_54 (r : Review) (h : included_2b082d3eb167_54 r) :
    assess check_2b082d3eb167_54 r = .conflict ↔ r.usage check_2b082d3eb167_54.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2b082d3eb167_54 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2b082d3eb167_54 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第四十条（节选）　疫水，是指含有血吸虫尾蚴的水体。
条内完整释义与用语一致性
-/
def check_8719fa7cbd7e_40 : Rule :=
  ⟨"疫水", "含有血吸虫尾蚴的水体"⟩
theorem rule_8719fa7cbd7e_40 (e : Review) :
    assess check_8719fa7cbd7e_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8719fa7cbd7e_40.term = .yes ∧
      ((e.description check_8719fa7cbd7e_40.meaning = .yes ∧ e.usage check_8719fa7cbd7e_40.term = .no) ∨
       (e.description check_8719fa7cbd7e_40.meaning = .no ∧ e.usage check_8719fa7cbd7e_40.term = .yes)) :=
  conflict_iff check_8719fa7cbd7e_40 e
example : tests check_8719fa7cbd7e_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
