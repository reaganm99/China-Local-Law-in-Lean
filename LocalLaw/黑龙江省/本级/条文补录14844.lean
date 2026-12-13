import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十一条（节选）　以初乳为原料的企业按照规定标准可以收购初乳。
可选行为记录
-/
def check_0256bb63654b_21 : Rule :=
  ⟨"以初乳为原料的企业按照规定标准", "收购初乳", .ordinary⟩
theorem rule_0256bb63654b_21 (e : Evidence) :
    (review check_0256bb63654b_21 e = success check_0256bb63654b_21.mode ↔
      e.scope check_0256bb63654b_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0256bb63654b_21 e = .yes ∧ e.actionRecord check_0256bb63654b_21.action = .yes) ∧
    (review check_0256bb63654b_21 e = .unused ↔
      e.scope check_0256bb63654b_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0256bb63654b_21 e, unused_iff check_0256bb63654b_21 e⟩
example : tests check_0256bb63654b_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十条（节选）　地处偏远的地区，经县级以上畜牧行政管理部门批准，可以允许相临奶站设立固定收奶点。
可选行为记录
-/
def check_0256bb63654b_30 : Rule :=
  ⟨"地处偏远的地区，经县级以上畜牧行政管理部门批准，", "允许相临奶站设立固定收奶点", .ordinary⟩
theorem rule_0256bb63654b_30 (e : Evidence) :
    (review check_0256bb63654b_30 e = success check_0256bb63654b_30.mode ↔
      e.scope check_0256bb63654b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0256bb63654b_30 e = .yes ∧ e.actionRecord check_0256bb63654b_30.action = .yes) ∧
    (review check_0256bb63654b_30 e = .unused ↔
      e.scope check_0256bb63654b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0256bb63654b_30 e, unused_iff check_0256bb63654b_30 e⟩
example : tests check_0256bb63654b_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十一条（节选）　台湾同胞投资者投资的财产、工业产权、投资收益和其他合法权益，可以依法转让和继承。
可选行为记录
-/
def check_8c060a090c18_11 : Rule :=
  ⟨"台湾同胞投资者投资的财产、工业产权、投资收益和其他合法权益，", "依法转让和继承", .ordinary⟩
theorem rule_8c060a090c18_11 (e : Evidence) :
    (review check_8c060a090c18_11 e = success check_8c060a090c18_11.mode ↔
      e.scope check_8c060a090c18_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c060a090c18_11 e = .yes ∧ e.actionRecord check_8c060a090c18_11.action = .yes) ∧
    (review check_8c060a090c18_11 e = .unused ↔
      e.scope check_8c060a090c18_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c060a090c18_11 e, unused_iff check_8c060a090c18_11 e⟩
example : tests check_8c060a090c18_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十一条（节选）　居民委员会主任、副主任和委员，由本居住地区全体有选举权的居民或者由每户派代表选举产生，根据居民意见，也可以由每个居民小组推选代表二至三人选举产生。
可选行为记录
-/
def check_caba268d0afc_11 : Rule :=
  ⟨"居民委员会主任、副主任和委员，由本居住地区全体有选举权的居民或者由每户派代表选举产生，根据居民意见，也", "由每个居民小组推选代表二至三人选举产生", .ordinary⟩
theorem rule_caba268d0afc_11 (e : Evidence) :
    (review check_caba268d0afc_11 e = success check_caba268d0afc_11.mode ↔
      e.scope check_caba268d0afc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_caba268d0afc_11 e = .yes ∧ e.actionRecord check_caba268d0afc_11.action = .yes) ∧
    (review check_caba268d0afc_11 e = .unused ↔
      e.scope check_caba268d0afc_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_caba268d0afc_11 e, unused_iff check_caba268d0afc_11 e⟩
example : tests check_caba268d0afc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第二条（节选）　根据需要可以建立行业红十字会组织。
可选行为记录
-/
def check_bc1c7fcb64f3_2 : Rule :=
  ⟨"根据需要", "建立行业红十字会组织", .ordinary⟩
theorem rule_bc1c7fcb64f3_2 (e : Evidence) :
    (review check_bc1c7fcb64f3_2 e = success check_bc1c7fcb64f3_2.mode ↔
      e.scope check_bc1c7fcb64f3_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bc1c7fcb64f3_2 e = .yes ∧ e.actionRecord check_bc1c7fcb64f3_2.action = .yes) ∧
    (review check_bc1c7fcb64f3_2 e = .unused ↔
      e.scope check_bc1c7fcb64f3_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bc1c7fcb64f3_2 e, unused_iff check_bc1c7fcb64f3_2 e⟩
example : tests check_bc1c7fcb64f3_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十一条（节选）　审计机关根据工作需要，可以在其审计管辖范围内的部门或地方派出审计特派员。
可选行为记录
-/
def check_b8b5bce993c6_11 : Rule :=
  ⟨"审计机关根据工作需要，", "在其审计管辖范围内的部门或地方派出审计特派员", .ordinary⟩
theorem rule_b8b5bce993c6_11 (e : Evidence) :
    (review check_b8b5bce993c6_11 e = success check_b8b5bce993c6_11.mode ↔
      e.scope check_b8b5bce993c6_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8b5bce993c6_11 e = .yes ∧ e.actionRecord check_b8b5bce993c6_11.action = .yes) ∧
    (review check_b8b5bce993c6_11 e = .unused ↔
      e.scope check_b8b5bce993c6_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8b5bce993c6_11 e, unused_iff check_b8b5bce993c6_11 e⟩
example : tests check_b8b5bce993c6_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十三条（节选）　审计机关根据工作需要，可以聘请具有与审计事项相关专业知识的人员参加审计工作。
可选行为记录
-/
def check_b8b5bce993c6_13 : Rule :=
  ⟨"审计机关根据工作需要，", "聘请具有与审计事项相关专业知识的人员参加审计工作", .ordinary⟩
theorem rule_b8b5bce993c6_13 (e : Evidence) :
    (review check_b8b5bce993c6_13 e = success check_b8b5bce993c6_13.mode ↔
      e.scope check_b8b5bce993c6_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8b5bce993c6_13 e = .yes ∧ e.actionRecord check_b8b5bce993c6_13.action = .yes) ∧
    (review check_b8b5bce993c6_13 e = .unused ↔
      e.scope check_b8b5bce993c6_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8b5bce993c6_13 e, unused_iff check_b8b5bce993c6_13 e⟩
example : tests check_b8b5bce993c6_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十二条（节选）　招收有语言无文字少数民族学生的民族学校，可以用本民族语言辅助教学。
可选行为记录
-/
def check_a82d1d841bfd_12 : Rule :=
  ⟨"招收有语言无文字少数民族学生的民族学校，", "用本民族语言辅助教学", .ordinary⟩
theorem rule_a82d1d841bfd_12 (e : Evidence) :
    (review check_a82d1d841bfd_12 e = success check_a82d1d841bfd_12.mode ↔
      e.scope check_a82d1d841bfd_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a82d1d841bfd_12 e = .yes ∧ e.actionRecord check_a82d1d841bfd_12.action = .yes) ∧
    (review check_a82d1d841bfd_12 e = .unused ↔
      e.scope check_a82d1d841bfd_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a82d1d841bfd_12 e, unused_iff check_a82d1d841bfd_12 e⟩
example : tests check_a82d1d841bfd_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十七条（节选）　价格鉴证人员凭价格鉴证机构的证明，可以就有关涉案物价格鉴证情况向有关单位和人员进行调查，被调查者有协助调查和如实提供有关情况、资料的义务。
可选行为记录
-/
def check_70c73e77f330_17 : Rule :=
  ⟨"价格鉴证人员凭价格鉴证机构的证明，", "就有关涉案物价格鉴证情况向有关单位和人员进行调查，被调查者有协助调查和如实提供有关情况、资料的义务", .ordinary⟩
theorem rule_70c73e77f330_17 (e : Evidence) :
    (review check_70c73e77f330_17 e = success check_70c73e77f330_17.mode ↔
      e.scope check_70c73e77f330_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_70c73e77f330_17 e = .yes ∧ e.actionRecord check_70c73e77f330_17.action = .yes) ∧
    (review check_70c73e77f330_17 e = .unused ↔
      e.scope check_70c73e77f330_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_70c73e77f330_17 e, unused_iff check_70c73e77f330_17 e⟩
example : tests check_70c73e77f330_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十五条（节选）　高等职业学校的毕业生经过考试、考核合格，可以进入普通高等学校的本科阶段继续学习。
可选行为记录
-/
def check_98b9df1fa250_15 : Rule :=
  ⟨"高等职业学校的毕业生经过考试、考核合格，", "进入普通高等学校的本科阶段继续学习", .ordinary⟩
theorem rule_98b9df1fa250_15 (e : Evidence) :
    (review check_98b9df1fa250_15 e = success check_98b9df1fa250_15.mode ↔
      e.scope check_98b9df1fa250_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98b9df1fa250_15 e = .yes ∧ e.actionRecord check_98b9df1fa250_15.action = .yes) ∧
    (review check_98b9df1fa250_15 e = .unused ↔
      e.scope check_98b9df1fa250_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98b9df1fa250_15 e, unused_iff check_98b9df1fa250_15 e⟩
example : tests check_98b9df1fa250_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十二条（节选）　邮电、金融、保险、外汇以及海关、商检等部门、机构，必要时可以在合作区内设立派出机构或者派驻人员，办理有关事务。
可选行为记录
-/
def check_dbb87c3a9025_12 : Rule :=
  ⟨"邮电、金融、保险、外汇以及海关、商检等部门、机构，必要时", "在合作区内设立派出机构或者派驻人员，办理有关事务", .ordinary⟩
theorem rule_dbb87c3a9025_12 (e : Evidence) :
    (review check_dbb87c3a9025_12 e = success check_dbb87c3a9025_12.mode ↔
      e.scope check_dbb87c3a9025_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dbb87c3a9025_12 e = .yes ∧ e.actionRecord check_dbb87c3a9025_12.action = .yes) ∧
    (review check_dbb87c3a9025_12 e = .unused ↔
      e.scope check_dbb87c3a9025_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dbb87c3a9025_12 e, unused_iff check_dbb87c3a9025_12 e⟩
example : tests check_dbb87c3a9025_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
