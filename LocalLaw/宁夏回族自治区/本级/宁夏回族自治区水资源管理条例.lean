import Std

/- 《宁夏回族自治区水资源管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水资源管理条例»

/- 原文
第十一条　国民经济和社会发展规划、国土空间总体规划的编制以及重大产业政策的制定，应当与水资源条件和防洪要求相适应，并进行科学论证。
工业、农业、畜牧业、林草业、能源、交通运输、旅游、自然资源开发等专项规划和开发区、新区规划等，涉及水资源开发利用的，应当进行规划水资源论证。未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
-/

/- 第二款规划水资源论证。涉及水资源开发利用的所列规划，未经论证或论证未达强制控制指标，审批机关不得批准。 -/
def approvalBarred (inScope assessed meetsIndicators : Bool) : Bool :=
  inScope && (!assessed || !meetsIndicators)

theorem unassessed_plan_barred (meetsIndicators : Bool) :
    approvalBarred true false meetsIndicators = true := by
  cases meetsIndicators <;> rfl

example : approvalBarred true true false = true := rfl
example : approvalBarred true true true = false := rfl

/- 原文
第二十条　自治区实行强制性用水定额管理制度，以及高耗水产业准入负面清单和淘汰类高耗水产业目录制度。
用水定额由自治区人民政府有关行业主管部门提出，经自治区人民政府水行政、标准化主管部门审核同意后，由自治区人民政府公布，并报国务院水行政、标准化主管部门备案。
用水单位应当严格执行强制性用水定额，超过强制性用水定额的，应当限期实施节水技术改造。
对列入高耗水产业准入负面清单和淘汰类高耗水产业目录的建设项目，取水申请不予批准。
-/

/- 第三款超定额用水。用水超过强制性用水定额的单位应限期实施节水技术改造。 -/
def retrofitRequired (usage quota : Nat) : Prop :=
  quota < usage

theorem quota_equality_excluded (quota : Nat) :
    ¬ retrofitRequired quota quota := by
  exact Nat.lt_irrefl quota

example : retrofitRequired 101 100 := by unfold retrofitRequired; decide
example : ¬ retrofitRequired 99 100 := by unfold retrofitRequired; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区水资源管理条例»
