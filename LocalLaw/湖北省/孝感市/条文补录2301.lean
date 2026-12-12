import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十二条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_94b268257578_12 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_94b268257578_12 (e : Evidence) :
    review check_94b268257578_12 e = .met ↔ fulfilled check_94b268257578_12 e :=
  met_iff check_94b268257578_12 e
example : tests check_94b268257578_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十一条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_94b268257578_51 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_94b268257578_51 (e : Evidence) :
    review check_94b268257578_51 e = .met ↔ fulfilled check_94b268257578_51 e :=
  met_iff check_94b268257578_51 e
example : tests check_94b268257578_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十六条（节选）　法规通过后，有关法规实施机关应当起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见，
并列行为核对
-/
def check_94b268257578_56 : Rule := ⟨"法规通过后，有关法规实施机关", "起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见"⟩
theorem rule_94b268257578_56 (e : Evidence) :
    review check_94b268257578_56 e = .met ↔ fulfilled check_94b268257578_56 e :=
  met_iff check_94b268257578_56 e
example : tests check_94b268257578_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十条（节选）　建设单位应当在销售房屋时公布住宅小区内规划配建的车位（库）及租售方案，明确车位（库）的权属及数量、租售价格、价格有效期等，并报房屋行政主管部门备案。
并列行为核对
-/
def check_da7643d3e17b_40 : Rule := ⟨"建设单位", "在销售房屋时公布住宅小区内规划配建的车位（库）及租售方案，明确车位（库）的权属及数量、租售价格、价格有效期等", .none, "报房屋行政主管部门备案"⟩
theorem rule_da7643d3e17b_40 (e : Evidence) :
    review check_da7643d3e17b_40 e = .met ↔ fulfilled check_da7643d3e17b_40 e :=
  met_iff check_da7643d3e17b_40 e
example : tests check_da7643d3e17b_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第三十条（节选）　农村公路养护资金使用情况应当接受交通运输、财政、审计等部门的监督检查，并按照有关规定向社会公开。
并列行为核对
-/
def check_755d4a1cd18f_30 : Rule := ⟨"农村公路养护资金使用情况", "接受交通运输、财政、审计等部门的监督检查", .none, "按照有关规定向社会公开"⟩
theorem rule_755d4a1cd18f_30 (e : Evidence) :
    review check_755d4a1cd18f_30 e = .met ↔ fulfilled check_755d4a1cd18f_30 e :=
  met_iff check_755d4a1cd18f_30 e
example : tests check_755d4a1cd18f_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第七条（节选）　新闻媒体应当采取多种形式开展府澴河流域保护宣传报道，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_8876d6ab3c17_7 : Rule := ⟨"新闻媒体", "采取多种形式开展府澴河流域保护宣传报道", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_8876d6ab3c17_7 (e : Evidence) :
    review check_8876d6ab3c17_7 e = .met ↔ fulfilled check_8876d6ab3c17_7 e :=
  met_iff check_8876d6ab3c17_7 e
example : tests check_8876d6ab3c17_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十二条（节选）　县（市、区）人民政府应当根据省人民政府下达的重点水污染物排放总量控制指标，组织制定并实施府澴河流域重点水污染物排放总量控制方案。
并列行为核对
-/
def check_8876d6ab3c17_22 : Rule := ⟨"县（市、区）人民政府", "根据省人民政府下达的重点水污染物排放总量控制指标，组织制定", .none, "实施府澴河流域重点水污染物排放总量控制方案"⟩
theorem rule_8876d6ab3c17_22 (e : Evidence) :
    review check_8876d6ab3c17_22 e = .met ↔ fulfilled check_8876d6ab3c17_22 e :=
  met_iff check_8876d6ab3c17_22 e
example : tests check_8876d6ab3c17_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十四条（节选）　市、县（市、区）人民政府水行政、自然资源和城乡建设等主管部门应当根据府澴河流域水环境保护的实际需要，在府澴河干流、支流和流域湖泊、水库岸线保护范围内，加强水源涵养林、水土保持林等生态公益林的建设与保护，并逐步扩大生态公益林面积。
并列行为核对
-/
def check_8876d6ab3c17_34 : Rule := ⟨"市、县（市、区）人民政府水行政、自然资源和城乡建设等主管部门", "根据府澴河流域水环境保护的实际需要，在府澴河干流、支流和流域湖泊、水库岸线保护范围内，加强水源涵养林、水土保持林等生态公益林的建设与保护", .none, "逐步扩大生态公益林面积"⟩
theorem rule_8876d6ab3c17_34 (e : Evidence) :
    review check_8876d6ab3c17_34 e = .met ↔ fulfilled check_8876d6ab3c17_34 e :=
  met_iff check_8876d6ab3c17_34 e
example : tests check_8876d6ab3c17_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当组织生态环境等有关部门对饮用水水源水质、水量和水生态环境保护情况进行定期评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。
并列行为核对
-/
def check_0e4efea901d2_26 : Rule := ⟨"市、县（市、区）人民政府", "组织生态环境等有关部门对饮用水水源水质、水量和水生态环境保护情况进行定期评估，筛查可能存在的污染风险因素", .none, "采取相应的风险防范措施"⟩
theorem rule_0e4efea901d2_26 (e : Evidence) :
    review check_0e4efea901d2_26 e = .met ↔ fulfilled check_0e4efea901d2_26 e :=
  met_iff check_0e4efea901d2_26 e
example : tests check_0e4efea901d2_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
