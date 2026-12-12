import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十五条（节选）　大力实施人才安居工程，编制住房建设发展规划应当明确人才住房有关内容，并通过配建、租赁、出售、补贴等相结合的方式为人才提供住房保障。
并列行为核对
-/
def check_dc288d5eb02b_35 : Rule := ⟨"大力实施人才安居工程，编制住房建设发展规划", "明确人才住房有关内容", .none, "通过配建、租赁、出售、补贴等相结合的方式为人才提供住房保障"⟩
theorem rule_dc288d5eb02b_35 (e : Evidence) :
    review check_dc288d5eb02b_35 e = .met ↔ fulfilled check_dc288d5eb02b_35 e :=
  met_iff check_dc288d5eb02b_35 e
example : tests check_dc288d5eb02b_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第八条（节选）　代表联名提出议案应当在代表议案专用纸上签名，并通过市人大代表议案建议处理系统提交。
并列行为核对
-/
def check_c2046ba81427_8 : Rule := ⟨"代表联名提出议案", "在代表议案专用纸上签名", .none, "通过市人大代表议案建议处理系统提交"⟩
theorem rule_c2046ba81427_8 (e : Evidence) :
    review check_c2046ba81427_8 e = .met ↔ fulfilled check_c2046ba81427_8 e :=
  met_iff check_c2046ba81427_8 e
example : tests check_c2046ba81427_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五条（节选）　市、县（市、区）人民政府以及有关部门应当结合实际，在法治框架内探索优化营商环境创新举措，并推广行之有效的改革措施。
并列行为核对
-/
def check_2def7840c361_5 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "结合实际，在法治框架内探索优化营商环境创新举措", .none, "推广行之有效的改革措施"⟩
theorem rule_2def7840c361_5 (e : Evidence) :
    review check_2def7840c361_5 e = .met ↔ fulfilled check_2def7840c361_5 e :=
  met_iff check_2def7840c361_5 e
example : tests check_2def7840c361_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十条（节选）　市、县级人民政府应当根据国民经济和社会发展规划，按照全域旅游、资源整合、区域联动、产业融合的要求，组织编制、实施全域旅游发展规划，并对执行情况进行评估，
并列行为核对
-/
def check_b5ae21e98051_10 : Rule := ⟨"市、县级人民政府", "根据国民经济和社会发展规划，按照全域旅游、资源整合、区域联动、产业融合的要求，组织编制、实施全域旅游发展规划", .none, "对执行情况进行评估"⟩
theorem rule_b5ae21e98051_10 (e : Evidence) :
    review check_b5ae21e98051_10 e = .met ↔ fulfilled check_b5ae21e98051_10 e :=
  met_iff check_b5ae21e98051_10 e
example : tests check_b5ae21e98051_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第九条（节选）　市、县级人民政府应当按照人均用地不少于零点二平方米的标准，分区分级合理布局养老服务设施，并且将各类养老服务设施建设用地纳入国土空间规划和年度用地计划，
并列行为核对
-/
def check_0b0128ef2a8e_9 : Rule := ⟨"市、县级人民政府", "按照人均用地不少于零点二平方米的标准，分区分级合理布局养老服务设施", .none, "将各类养老服务设施建设用地纳入国土空间规划和年度用地计划"⟩
theorem rule_0b0128ef2a8e_9 (e : Evidence) :
    review check_0b0128ef2a8e_9 e = .met ↔ fulfilled check_0b0128ef2a8e_9 e :=
  met_iff check_0b0128ef2a8e_9 e
example : tests check_0b0128ef2a8e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十四条（节选）　为老年人提供智能服务时，应当充分尊重老年人的习惯，保留并完善传统服务方式。
并列行为核对
-/
def check_0b0128ef2a8e_44 : Rule := ⟨"为老年人提供智能服务时，", "充分尊重老年人的习惯，保留", .none, "完善传统服务方式"⟩
theorem rule_0b0128ef2a8e_44 (e : Evidence) :
    review check_0b0128ef2a8e_44 e = .met ↔ fulfilled check_0b0128ef2a8e_44 e :=
  met_iff check_0b0128ef2a8e_44 e
example : tests check_0b0128ef2a8e_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第九条（节选）　畜禽养殖专业户、畜禽散养户应当建设相应的畜禽粪便、污水与雨水分流设施，畜禽粪便、污水的贮存设施，并确保其正常运行。
并列行为核对
-/
def check_e4888f7058ec_9 : Rule := ⟨"畜禽养殖专业户、畜禽散养户", "建设相应的畜禽粪便、污水与雨水分流设施，畜禽粪便、污水的贮存设施", .none, "确保其正常运行"⟩
theorem rule_e4888f7058ec_9 (e : Evidence) :
    review check_e4888f7058ec_9 e = .met ↔ fulfilled check_e4888f7058ec_9 e :=
  met_iff check_e4888f7058ec_9 e
example : tests check_e4888f7058ec_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第八条（节选）　森林公园总体规划应当按照规定程序报送审批，并向社会公布。
并列公开核对
-/
def check_8ff9306daebf_8 : Rule := ⟨"森林公园总体规划", "按照规定程序报送审批", .audience "向社会", "公布"⟩
theorem rule_8ff9306daebf_8 (e : Evidence) :
    review check_8ff9306daebf_8 e = .met ↔ fulfilled check_8ff9306daebf_8 e :=
  met_iff check_8ff9306daebf_8 e
example : tests check_8ff9306daebf_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
