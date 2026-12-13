import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十八条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处理的企业应当取得城市生活垃圾经营性清扫、收集、运输、处理服务许可，并遵守下列规定：（一）按照城市管理主管部门规定的时间、地点以及相关要求，实施分类收集、分类运输作业，完成作业后及时将垃圾收集容器复位并清理作业场地；（二）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得丢弃、遗撒生活垃圾；（三）不得擅自停业、歇业；（四）不得擅自关闭、闲置或者拆除生活垃圾处理设施和场所；（五）建立管理台账，设置运输车辆定位系统，如实记录生活垃圾来源、类别、数量、去向等。
逐项履行和适用性核对
-/
def check_45e070625b82_28 : Rule :=
  ⟨"从事城市生活垃圾经营性清扫、收集、运输、处理的企业应当取得城市生活垃圾经营性清扫、收集、运输、处理服务许可，并遵守下列规定：", .joint, "按照城市管理主管部门规定的时间、地点以及相关要求，实施分类收集、分类运输作业，完成作业后及时将垃圾收集容器复位并清理作业场地", "配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得丢弃、遗撒生活垃圾", ["不得擅自停业、歇业",
   "不得擅自关闭、闲置或者拆除生活垃圾处理设施和场所",
   "建立管理台账，设置运输车辆定位系统，如实记录生活垃圾来源、类别、数量、去向等"]⟩
theorem rule_45e070625b82_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_45e070625b82_28 s xs = hit check_45e070625b82_28.mode ↔
      s = .yes ∧ xs.length = count check_45e070625b82_28 ∧ witness check_45e070625b82_28.mode ∈ xs :=
  hit_iff check_45e070625b82_28 s xs
example : tests check_45e070625b82_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
