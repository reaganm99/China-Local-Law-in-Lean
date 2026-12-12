import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十三条（节选）　政府性融资担保机构应当合理确定担保费率，
办理程度核对
-/
def check_5888c4d61225_13 : Rule := ⟨"政府性融资担保机构", .quality, "合理", "确定担保费率"⟩
theorem rule_5888c4d61225_13 (e : Evidence) :
    review check_5888c4d61225_13 e = .met ↔ fulfilled check_5888c4d61225_13 e :=
  met_iff check_5888c4d61225_13 e
example : tests check_5888c4d61225_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十七条（节选）　商务、交通运输、海关等部门应当根据有关规定优化通关流程，
行动与明示依据核对
-/
def check_5888c4d61225_17 : Rule := ⟨"商务、交通运输、海关等部门", .reference, "根据有关规定", "优化通关流程"⟩
theorem rule_5888c4d61225_17 (e : Evidence) :
    review check_5888c4d61225_17 e = .met ↔ fulfilled check_5888c4d61225_17 e :=
  met_iff check_5888c4d61225_17 e
example : tests check_5888c4d61225_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当依法实行行政许可事项清单、行政权力中介服务清单和证明事项清单制度。
行动合法性核对
-/
def check_5888c4d61225_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", .lawful, "依法", "实行行政许可事项清单、行政权力中介服务清单和证明事项清单制度"⟩
theorem rule_5888c4d61225_20 (e : Evidence) :
    review check_5888c4d61225_20 e = .met ↔ fulfilled check_5888c4d61225_20 e :=
  met_iff check_5888c4d61225_20 e
example : tests check_5888c4d61225_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第七条（节选）　停车设施规划、建设应当有效保障基本停车需求，
办理程度核对
-/
def check_ee42c72bc1f9_7 : Rule := ⟨"停车设施规划、建设", .quality, "有效", "保障基本停车需求"⟩
theorem rule_ee42c72bc1f9_7 (e : Evidence) :
    review check_ee42c72bc1f9_7 e = .met ↔ fulfilled check_ee42c72bc1f9_7 e :=
  met_iff check_ee42c72bc1f9_7 e
example : tests check_ee42c72bc1f9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第二十一条（节选）　实行政府定价的，应当按照城市中心区域高于非中心区域、白天高于夜间、拥堵路段高于空闲路段、路内高于路外等原则实行停车服务差别收费，
行动与明示依据核对
-/
def check_ee42c72bc1f9_21 : Rule := ⟨"实行政府定价的，", .reference, "按照城市中心区域高于非中心区域、白天高于夜间、拥堵路段高于空闲路段、路内高于路外等原则", "实行停车服务差别收费"⟩
theorem rule_ee42c72bc1f9_21 (e : Evidence) :
    review check_ee42c72bc1f9_21 e = .met ↔ fulfilled check_ee42c72bc1f9_21 e :=
  met_iff check_ee42c72bc1f9_21 e
example : tests check_ee42c72bc1f9_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十四条（节选）　政府投资的绿地，应当逐步采取政府购买服务的方式实施绿化养护。
办理程度核对
-/
def check_28538618fb8a_24 : Rule := ⟨"政府投资的绿地，", .quality, "逐步", "采取政府购买服务的方式实施绿化养护"⟩
theorem rule_28538618fb8a_24 (e : Evidence) :
    review check_28538618fb8a_24 e = .met ↔ fulfilled check_28538618fb8a_24 e :=
  met_iff check_28538618fb8a_24 e
example : tests check_28538618fb8a_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十七条（节选）　市、县、区人民政府应当合理利用大遗址资源发展文化产业和旅游业，
办理程度核对
-/
def check_6d5f6a366d15_17 : Rule := ⟨"市、县、区人民政府", .quality, "合理", "利用大遗址资源发展文化产业和旅游业"⟩
theorem rule_6d5f6a366d15_17 (e : Evidence) :
    review check_6d5f6a366d15_17 e = .met ↔ fulfilled check_6d5f6a366d15_17 e :=
  met_iff check_6d5f6a366d15_17 e
example : tests check_6d5f6a366d15_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第五条（节选）　居家老年人子女及其他负有赡养、扶养义务的人员，应当依法履行对老年人的经济供养、生活照料、医疗护理、精神慰藉等义务，
行动合法性核对
-/
def check_6bc60f43a4a2_5 : Rule := ⟨"居家老年人子女及其他负有赡养、扶养义务的人员，", .lawful, "依法", "履行对老年人的经济供养、生活照料、医疗护理、精神慰藉等义务"⟩
theorem rule_6bc60f43a4a2_5 (e : Evidence) :
    review check_6bc60f43a4a2_5 e = .met ↔ fulfilled check_6bc60f43a4a2_5 e :=
  met_iff check_6bc60f43a4a2_5 e
example : tests check_6bc60f43a4a2_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第十二条（节选）　依法获得批准的建设项目，应当按照批准的方案进行施工，
行动与明示依据核对
-/
def check_71a5902281b4_12 : Rule := ⟨"依法获得批准的建设项目，", .reference, "按照批准的方案", "进行施工"⟩
theorem rule_71a5902281b4_12 (e : Evidence) :
    review check_71a5902281b4_12 e = .met ↔ fulfilled check_71a5902281b4_12 e :=
  met_iff check_71a5902281b4_12 e
example : tests check_71a5902281b4_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
