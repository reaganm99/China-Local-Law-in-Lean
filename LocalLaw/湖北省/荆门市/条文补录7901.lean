import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第十一条（节选）　建筑垃圾运输单位应当在施工现场配备运输管理人员对运输车辆作业进行监督管理，并遵守下列规定：（一）随车携带县级城市管理主管部门配发的建筑垃圾运输车辆标识；（二）按照建筑垃圾分类标准分类运输；（三）运输车辆配备装卸记录仪和具有卫星定位功能的汽车行驶记录仪，并正常使用；（四）运输车辆车门两侧标注运输单位名称，车顶加装车辆识别灯，并保持车辆识别灯正常使用；（五）运输车辆按照规定的时间和路线实行全密闭运输，不得沿途丢弃、遗撒建筑垃圾；（六）运输至县级以上人民政府同意设立的建筑垃圾处理场；（七）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_7d02ce5c07da_11 : Rule :=
  ⟨"建筑垃圾运输单位应当在施工现场配备运输管理人员对运输车辆作业进行监督管理，并遵守下列规定：", .joint, "随车携带县级城市管理主管部门配发的建筑垃圾运输车辆标识", "按照建筑垃圾分类标准分类运输", ["运输车辆配备装卸记录仪和具有卫星定位功能的汽车行驶记录仪，并正常使用",
   "运输车辆车门两侧标注运输单位名称，车顶加装车辆识别灯，并保持车辆识别灯正常使用",
   "运输车辆按照规定的时间和路线实行全密闭运输，不得沿途丢弃、遗撒建筑垃圾",
   "运输至县级以上人民政府同意设立的建筑垃圾处理场",
   "法律、法规规定的其他要求"]⟩
theorem rule_7d02ce5c07da_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7d02ce5c07da_11 s xs = hit check_7d02ce5c07da_11.mode ↔
      s = .yes ∧ xs.length = count check_7d02ce5c07da_11 ∧ witness check_7d02ce5c07da_11.mode ∈ xs :=
  hit_iff check_7d02ce5c07da_11 s xs
example : tests check_7d02ce5c07da_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
