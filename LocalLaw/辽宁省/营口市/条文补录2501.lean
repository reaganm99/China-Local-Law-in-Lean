import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十八条（节选）　市、县（市）区人民政府及其有关部门应当全面构建亲清政商关系，
办理程度核对
-/
def check_f29c50d73e8b_28 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .quality, "全面", "构建亲清政商关系"⟩
theorem rule_f29c50d73e8b_28 (e : Evidence) :
    review check_f29c50d73e8b_28 e = .met ↔ fulfilled check_f29c50d73e8b_28 e :=
  met_iff check_f29c50d73e8b_28 e
example : tests check_f29c50d73e8b_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十九条（节选）　市、县（市）区人民政府及其有关部门应当依法依规履行涉企政策调整程序，
行动合法性核对
-/
def check_f29c50d73e8b_29 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .lawful, "依法依规", "履行涉企政策调整程序"⟩
theorem rule_f29c50d73e8b_29 (e : Evidence) :
    review check_f29c50d73e8b_29 e = .met ↔ fulfilled check_f29c50d73e8b_29 e :=
  met_iff check_f29c50d73e8b_29 e
example : tests check_f29c50d73e8b_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第八条（节选）　老年人的子女及其他依法负有赡养、扶养义务的人员，应当依法履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
行动合法性核对
-/
def check_55da72512b7b_8 : Rule := ⟨"老年人的子女及其他依法负有赡养、扶养义务的人员，", .lawful, "依法", "履行对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_55da72512b7b_8 (e : Evidence) :
    review check_55da72512b7b_8 e = .met ↔ fulfilled check_55da72512b7b_8 e :=
  met_iff check_55da72512b7b_8 e
example : tests check_55da72512b7b_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十条（节选）　市、县（市）区人民政府应当逐步推进长期护理保险制度工作，
办理程度核对
-/
def check_55da72512b7b_40 : Rule := ⟨"市、县（市）区人民政府", .quality, "逐步", "推进长期护理保险制度工作"⟩
theorem rule_55da72512b7b_40 (e : Evidence) :
    review check_55da72512b7b_40 e = .met ↔ fulfilled check_55da72512b7b_40 e :=
  met_iff check_55da72512b7b_40 e
example : tests check_55da72512b7b_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十三条（节选）　新建、改建、扩建城市供水工程，建设单位应当依法办理规划和施工许可。
行动合法性核对
-/
def check_32a51c9df1f8_13 : Rule := ⟨"新建、改建、扩建城市供水工程，建设单位", .lawful, "依法", "办理规划和施工许可"⟩
theorem rule_32a51c9df1f8_13 (e : Evidence) :
    review check_32a51c9df1f8_13 e = .met ↔ fulfilled check_32a51c9df1f8_13 e :=
  met_iff check_32a51c9df1f8_13 e
example : tests check_32a51c9df1f8_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四十三条（节选）　新建、改建、扩建项目的供水工程应当按照一户一表、计量出户的要求进行设计和建设，
行动与明示依据核对
-/
def check_32a51c9df1f8_43 : Rule := ⟨"新建、改建、扩建项目的供水工程", .reference, "按照一户一表、计量出户的要求", "进行设计和建设"⟩
theorem rule_32a51c9df1f8_43 (e : Evidence) :
    review check_32a51c9df1f8_43 e = .met ↔ fulfilled check_32a51c9df1f8_43 e :=
  met_iff check_32a51c9df1f8_43 e
example : tests check_32a51c9df1f8_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第二十九条（节选）　市、县（市）区政府及其有关部门应当逐步优化产业布局，
办理程度核对
-/
def check_326ad5b7b7fa_29 : Rule := ⟨"市、县（市）区政府及其有关部门", .quality, "逐步", "优化产业布局"⟩
theorem rule_326ad5b7b7fa_29 (e : Evidence) :
    review check_326ad5b7b7fa_29 e = .met ↔ fulfilled check_326ad5b7b7fa_29 e :=
  met_iff check_326ad5b7b7fa_29 e
example : tests check_326ad5b7b7fa_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十七条（节选）　已建成码头应当逐步实施岸基供电设施改造。
办理程度核对
-/
def check_326ad5b7b7fa_37 : Rule := ⟨"已建成码头", .quality, "逐步", "实施岸基供电设施改造"⟩
theorem rule_326ad5b7b7fa_37 (e : Evidence) :
    review check_326ad5b7b7fa_37 e = .met ↔ fulfilled check_326ad5b7b7fa_37 e :=
  met_iff check_326ad5b7b7fa_37 e
example : tests check_326ad5b7b7fa_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第八条（节选）　公民、法人及其他组织应当主动参与文明行为促进工作。
办理程度核对
-/
def check_1af973c245bb_8 : Rule := ⟨"公民、法人及其他组织", .quality, "主动", "参与文明行为促进工作"⟩
theorem rule_1af973c245bb_8 (e : Evidence) :
    review check_1af973c245bb_8 e = .met ↔ fulfilled check_1af973c245bb_8 e :=
  met_iff check_1af973c245bb_8 e
example : tests check_1af973c245bb_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第九条（节选）　新闻媒体应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_1af973c245bb_9 : Rule := ⟨"新闻媒体", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_1af973c245bb_9 (e : Evidence) :
    review check_1af973c245bb_9 e = .met ↔ fulfilled check_1af973c245bb_9 e :=
  met_iff check_1af973c245bb_9 e
example : tests check_1af973c245bb_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第六条（节选）　市、县（市）区人民政府及其有关部门应当积极发展金融、保险气象服务，
办理程度核对
-/
def check_ecbdbed0905e_6 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .quality, "积极", "发展金融、保险气象服务"⟩
theorem rule_ecbdbed0905e_6 (e : Evidence) :
    review check_ecbdbed0905e_6 e = .met ↔ fulfilled check_ecbdbed0905e_6 e :=
  met_iff check_ecbdbed0905e_6 e
example : tests check_ecbdbed0905e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十一条（节选）　对物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人应当依法予以配合。
行动合法性核对
-/
def check_c3e7ee6c0924_31 : Rule := ⟨"对物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_c3e7ee6c0924_31 (e : Evidence) :
    review check_c3e7ee6c0924_31 e = .met ↔ fulfilled check_c3e7ee6c0924_31 e :=
  met_iff check_c3e7ee6c0924_31 e
example : tests check_c3e7ee6c0924_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
