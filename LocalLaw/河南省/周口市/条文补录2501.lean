import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第四十一条（节选）　垃圾消纳场所、中转场所应当按照规定设置遮挡围墙和车辆清洗设施，
行动与明示依据核对
-/
def check_36b59f62c8a6_41 : Rule := ⟨"垃圾消纳场所、中转场所", .reference, "按照规定", "设置遮挡围墙和车辆清洗设施"⟩
theorem rule_36b59f62c8a6_41 (e : Evidence) :
    review check_36b59f62c8a6_41 e = .met ↔ fulfilled check_36b59f62c8a6_41 e :=
  met_iff check_36b59f62c8a6_41 e
example : tests check_36b59f62c8a6_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十四条（节选）　政府投资的城市绿化工程，应当依法采取招投标方式确定设计、监理、施工单位。
行动合法性核对
-/
def check_c638dae2c9b7_14 : Rule := ⟨"政府投资的城市绿化工程，", .lawful, "依法", "采取招投标方式确定设计、监理、施工单位"⟩
theorem rule_c638dae2c9b7_14 (e : Evidence) :
    review check_c638dae2c9b7_14 e = .met ↔ fulfilled check_c638dae2c9b7_14 e :=
  met_iff check_c638dae2c9b7_14 e
example : tests check_c638dae2c9b7_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第六条（节选）　工会、共青团、妇联等群团组织，应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_eb4b1286092b_6 : Rule := ⟨"工会、共青团、妇联等群团组织，", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_eb4b1286092b_6 (e : Evidence) :
    review check_eb4b1286092b_6 e = .met ↔ fulfilled check_eb4b1286092b_6 e :=
  met_iff check_eb4b1286092b_6 e
example : tests check_eb4b1286092b_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第十条（节选）　市、贾鲁河流域县、区人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_d6b620e80e3c_10 : Rule := ⟨"市、贾鲁河流域县、区人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_d6b620e80e3c_10 (e : Evidence) :
    review check_d6b620e80e3c_10 e = .met ↔ fulfilled check_d6b620e80e3c_10 e :=
  met_iff check_d6b620e80e3c_10 e
example : tests check_d6b620e80e3c_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十条（节选）　贾鲁河流域内畜禽养殖场应当依据有关法律、法规的规定处理畜禽粪污；
行动与明示依据核对
-/
def check_d6b620e80e3c_30 : Rule := ⟨"贾鲁河流域内畜禽养殖场", .reference, "依据有关法律、法规的规定", "处理畜禽粪污"⟩
theorem rule_d6b620e80e3c_30 (e : Evidence) :
    review check_d6b620e80e3c_30 e = .met ↔ fulfilled check_d6b620e80e3c_30 e :=
  met_iff check_d6b620e80e3c_30 e
example : tests check_d6b620e80e3c_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十九条（节选）　市、贾鲁河流域县、区人民政府应当充分利用本行政区域内具有革命纪念意义的文物和遗址、遗迹，
办理程度核对
-/
def check_d6b620e80e3c_49 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .quality, "充分", "利用本行政区域内具有革命纪念意义的文物和遗址、遗迹"⟩
theorem rule_d6b620e80e3c_49 (e : Evidence) :
    review check_d6b620e80e3c_49 e = .met ↔ fulfilled check_d6b620e80e3c_49 e :=
  met_iff check_d6b620e80e3c_49 e
example : tests check_d6b620e80e3c_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
