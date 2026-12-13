import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文节选
第八条（节选）　客运出租汽车经营者应当遵守下列规定：（一）开展驾驶员法规政策、安全营运、职业道德、服务规范等教育培训，规范驾驶员营运服务行为；（二）建立乘客服务和投诉处理制度，公布受理渠道，及时受理乘客服务和投诉事宜；（三）组织车辆按照规定参加审验和安全性能检测，保证车辆技术状况良好，设施设备正常运转，营运标识完好；（四）按照规定及时报告、处置运输安全事故，遇有抢险救灾、重大活动保障等政府指令性运输任务时，服从相关部门统一调度；（五）法律、法规和规章规定的其他要求。
逐项履行和适用性核对
-/
def check_d84e3e4c5e29_8 : Rule :=
  ⟨"客运出租汽车经营者应当遵守下列规定：", .joint, "开展驾驶员法规政策、安全营运、职业道德、服务规范等教育培训，规范驾驶员营运服务行为", "建立乘客服务和投诉处理制度，公布受理渠道，及时受理乘客服务和投诉事宜", ["组织车辆按照规定参加审验和安全性能检测，保证车辆技术状况良好，设施设备正常运转，营运标识完好",
   "按照规定及时报告、处置运输安全事故，遇有抢险救灾、重大活动保障等政府指令性运输任务时，服从相关部门统一调度",
   "法律、法规和规章规定的其他要求"]⟩
theorem rule_d84e3e4c5e29_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d84e3e4c5e29_8 s xs = hit check_d84e3e4c5e29_8.mode ↔
      s = .yes ∧ xs.length = count check_d84e3e4c5e29_8 ∧ witness check_d84e3e4c5e29_8.mode ∈ xs :=
  hit_iff check_d84e3e4c5e29_8 s xs
example : tests check_d84e3e4c5e29_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
