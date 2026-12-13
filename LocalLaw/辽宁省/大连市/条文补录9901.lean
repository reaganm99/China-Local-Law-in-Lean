import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十条（节选）　经国家有关主管部门或者其授权的机构批准，国内外银行、保险、证券、基金公司等金融机构，资产管理、融资租赁、商业保理等地方金融组织以及创业投资企业，可以在保税区内设立经营机构，从事相关业务，并接受行业监督管理。
可选行为记录
-/
def check_4b01f9299330_10 : Rule :=
  ⟨"经国家有关主管部门或者其授权的机构批准，国内外银行、保险、证券、基金公司等金融机构，资产管理、融资租赁、商业保理等地方金融组织以及创业投资企业，", "在保税区内设立经营机构，从事相关业务，并接受行业监督管理", .ordinary⟩
theorem rule_4b01f9299330_10 (e : Evidence) :
    (review check_4b01f9299330_10 e = success check_4b01f9299330_10.mode ↔
      e.scope check_4b01f9299330_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b01f9299330_10 e = .yes ∧ e.actionRecord check_4b01f9299330_10.action = .yes) ∧
    (review check_4b01f9299330_10 e = .unused ↔
      e.scope check_4b01f9299330_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b01f9299330_10 e, unused_iff check_4b01f9299330_10 e⟩
example : tests check_4b01f9299330_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十三条（节选）　对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
可选行为记录
-/
def check_36c6976a8d08_83 : Rule :=
  ⟨"对现行有效的地方性法规进行清理，", "采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案", .ordinary⟩
theorem rule_36c6976a8d08_83 (e : Evidence) :
    (review check_36c6976a8d08_83 e = success check_36c6976a8d08_83.mode ↔
      e.scope check_36c6976a8d08_83.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_36c6976a8d08_83 e = .yes ∧ e.actionRecord check_36c6976a8d08_83.action = .yes) ∧
    (review check_36c6976a8d08_83 e = .unused ↔
      e.scope check_36c6976a8d08_83.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_36c6976a8d08_83 e, unused_iff check_36c6976a8d08_83 e⟩
example : tests check_36c6976a8d08_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，可以组织代表研读讨论拟提请会议审议的地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_212099df0f53_10 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，", "组织代表研读讨论拟提请会议审议的地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_212099df0f53_10 (e : Evidence) :
    (review check_212099df0f53_10 e = success check_212099df0f53_10.mode ↔
      e.scope check_212099df0f53_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_212099df0f53_10 e = .yes ∧ e.actionRecord check_212099df0f53_10.action = .yes) ∧
    (review check_212099df0f53_10 e = .unused ↔
      e.scope check_212099df0f53_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_212099df0f53_10 e, unused_iff check_212099df0f53_10 e⟩
example : tests check_212099df0f53_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十条（节选）　代表联名提出的议案不符合议案基本要求的，秘书处可以建议提议案人进行修改、完善，或者建议提议案人将议案改作建议、批评和意见提出。
可选行为记录
-/
def check_212099df0f53_30 : Rule :=
  ⟨"代表联名提出的议案不符合议案基本要求的，秘书处", "建议提议案人进行修改、完善，或者建议提议案人将议案改作建议、批评和意见提出", .ordinary⟩
theorem rule_212099df0f53_30 (e : Evidence) :
    (review check_212099df0f53_30 e = success check_212099df0f53_30.mode ↔
      e.scope check_212099df0f53_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_212099df0f53_30 e = .yes ∧ e.actionRecord check_212099df0f53_30.action = .yes) ∧
    (review check_212099df0f53_30 e = .unused ↔
      e.scope check_212099df0f53_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_212099df0f53_30 e, unused_iff check_212099df0f53_30 e⟩
example : tests check_212099df0f53_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十三条（节选）　华侨出国定居前租住的公有住房，可以由其同住亲属继续租住，并按照当地标准缴纳房租。
可选行为记录
-/
def check_54ae7fbd9045_23 : Rule :=
  ⟨"华侨出国定居前租住的公有住房，", "由其同住亲属继续租住，并按照当地标准缴纳房租", .ordinary⟩
theorem rule_54ae7fbd9045_23 (e : Evidence) :
    (review check_54ae7fbd9045_23 e = success check_54ae7fbd9045_23.mode ↔
      e.scope check_54ae7fbd9045_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54ae7fbd9045_23 e = .yes ∧ e.actionRecord check_54ae7fbd9045_23.action = .yes) ∧
    (review check_54ae7fbd9045_23 e = .unused ↔
      e.scope check_54ae7fbd9045_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54ae7fbd9045_23 e, unused_iff check_54ae7fbd9045_23 e⟩
example : tests check_54ae7fbd9045_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十六条（节选）　经有批准权的机关批准后的历史文化街区保护规划，大专院校总体规划，工业园区内大型独立厂区总体规划，机场、港区总体规划等具有特殊管理区域特征的规划可以作为详细规划。
可选行为记录
-/
def check_a10de80f26eb_16 : Rule :=
  ⟨"经有批准权的机关批准后的历史文化街区保护规划，大专院校总体规划，工业园区内大型独立厂区总体规划，机场、港区总体规划等具有特殊管理区域特征的规划", "作为详细规划", .ordinary⟩
theorem rule_a10de80f26eb_16 (e : Evidence) :
    (review check_a10de80f26eb_16 e = success check_a10de80f26eb_16.mode ↔
      e.scope check_a10de80f26eb_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a10de80f26eb_16 e = .yes ∧ e.actionRecord check_a10de80f26eb_16.action = .yes) ∧
    (review check_a10de80f26eb_16 e = .unused ↔
      e.scope check_a10de80f26eb_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a10de80f26eb_16 e, unused_iff check_a10de80f26eb_16 e⟩
example : tests check_a10de80f26eb_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第九条（节选）　合法技术的拥有者可以将其技术作价向技术交易的另一方投资入股。
可选行为记录
-/
def check_24e467591258_9 : Rule :=
  ⟨"合法技术的拥有者", "将其技术作价向技术交易的另一方投资入股", .ordinary⟩
theorem rule_24e467591258_9 (e : Evidence) :
    (review check_24e467591258_9 e = success check_24e467591258_9.mode ↔
      e.scope check_24e467591258_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_24e467591258_9 e = .yes ∧ e.actionRecord check_24e467591258_9.action = .yes) ∧
    (review check_24e467591258_9 e = .unused ↔
      e.scope check_24e467591258_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_24e467591258_9 e, unused_iff check_24e467591258_9 e⟩
example : tests check_24e467591258_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
