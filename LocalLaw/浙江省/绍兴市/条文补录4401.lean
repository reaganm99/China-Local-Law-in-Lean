import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十条（节选）　市、县（市、区）文化旅游主管部门应当会同自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村等主管部门，利用在线监控、卫星遥感、无人机航摄等技术，运用数字化管理手段，加强对浙东唐诗之路文化资源的动态监测和保护信息数据共享。
会同办理义务核对
-/
def check_4f57cfc90048_20 : Rule := ⟨"", "市、县（市、区）文化旅游主管部门", .duty, .joint, "自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村等主管部门", "利用在线监控、卫星遥感、无人机航摄等技术，运用数字化管理手段，加强对浙东唐诗之路文化资源的动态监测和保护信息数据共享"⟩
theorem rule_4f57cfc90048_20 (e : Evidence) :
    review check_4f57cfc90048_20 e = outcome .duty (e check_4f57cfc90048_20).performed ∧
      outcome .duty (e check_4f57cfc90048_20).performed ≠ .pending ↔
    corresponds check_4f57cfc90048_20 e ∧ outcome .duty (e check_4f57cfc90048_20).performed ≠ .pending :=
  review_iff check_4f57cfc90048_20 e
example : tests check_4f57cfc90048_20 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
