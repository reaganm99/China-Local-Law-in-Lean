import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十条（节选）　公民应当维护公共秩序，自觉遵守下列行为规范：（一）着装整洁得体，言行举止文明；（二）购买商品、接受服务时，依次排队，有序礼让；（三）开展庆典、营销、娱乐、健身等户外活动，不干扰他人正常工作、生活；（四）观看电影、演出和各类比赛时，保持现场秩序和整洁，出入有序；（五）其他维护公共秩序的行为规范。
逐项履行核对
-/
def check_a05c95beddff_10 : Rule := ⟨.duty, "公民应当维护公共秩序，自觉遵守下列行为规范：", ["着装整洁得体，言行举止文明", "购买商品、接受服务时，依次排队，有序礼让", "开展庆典、营销、娱乐、健身等户外活动，不干扰他人正常工作、生活", "观看电影、演出和各类比赛时，保持现场秩序和整洁，出入有序", "其他维护公共秩序的行为规范"]⟩
theorem rule_a05c95beddff_10 (e : Evidence) (k : Nat) (s : String) (h : check_a05c95beddff_10.items[k]? = some s) :
    (review check_a05c95beddff_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a05c95beddff_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a05c95beddff_10 e k s h, applicable check_a05c95beddff_10 e k s h⟩
example : probes check_a05c95beddff_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十一条（节选）　公民应当文明出行，自觉遵守下列行为规范：（一）按照道路交通标志、标线、信号灯指示或者交通警察的指挥通行；（二）驾驶车辆自觉礼让行人，低速通过积水路段，规范使用灯光和喇叭，主动避让执行任务的特种车辆；（三）车辆上下乘客时规范停靠，不妨碍他人通行；（四）停放车辆时规范有序，不妨碍其他车辆、行人正常通行；（五）乘坐公共交通工具遵守秩序，不影响驾驶人安全驾驶，主动为老、弱、病、残、孕和其他有需要的乘客让座；（六）其他文明出行的行为规范。
逐项履行核对
-/
def check_a05c95beddff_11 : Rule := ⟨.duty, "公民应当文明出行，自觉遵守下列行为规范：", ["按照道路交通标志、标线、信号灯指示或者交通警察的指挥通行", "驾驶车辆自觉礼让行人，低速通过积水路段，规范使用灯光和喇叭，主动避让执行任务的特种车辆", "车辆上下乘客时规范停靠，不妨碍他人通行", "停放车辆时规范有序，不妨碍其他车辆、行人正常通行", "乘坐公共交通工具遵守秩序，不影响驾驶人安全驾驶，主动为老、弱、病、残、孕和其他有需要的乘客让座", "其他文明出行的行为规范"]⟩
theorem rule_a05c95beddff_11 (e : Evidence) (k : Nat) (s : String) (h : check_a05c95beddff_11.items[k]? = some s) :
    (review check_a05c95beddff_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a05c95beddff_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a05c95beddff_11 e k s h, applicable check_a05c95beddff_11 e k s h⟩
example : probes check_a05c95beddff_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十二条（节选）　公民应当文明旅游，自觉遵守下列行为规范：（一）尊重旅游地风俗习惯、文化传统和宗教信仰；（二）服从景区、景点工作人员的引导、管理；（三）爱护文物古迹、风景名胜、旅游设施；（四）其他文明旅游的行为规范。
逐项履行核对
-/
def check_a05c95beddff_12 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列行为规范：", ["尊重旅游地风俗习惯、文化传统和宗教信仰", "服从景区、景点工作人员的引导、管理", "爱护文物古迹、风景名胜、旅游设施", "其他文明旅游的行为规范"]⟩
theorem rule_a05c95beddff_12 (e : Evidence) (k : Nat) (s : String) (h : check_a05c95beddff_12.items[k]? = some s) :
    (review check_a05c95beddff_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a05c95beddff_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a05c95beddff_12 e k s h, applicable check_a05c95beddff_12 e k s h⟩
example : probes check_a05c95beddff_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十三条（节选）　公民应当维护社区文明和谐，自觉遵守下列行为规范：（一）邻里之间和睦相处，团结互助；（二）爱护公共设施设备，不占用公用设施、公共区域；（三）饲养宠物采取安全、卫生措施，不遗弃宠物；（四）其他维护社区文明和谐的行为规范。
逐项履行核对
-/
def check_a05c95beddff_13 : Rule := ⟨.duty, "公民应当维护社区文明和谐，自觉遵守下列行为规范：", ["邻里之间和睦相处，团结互助", "爱护公共设施设备，不占用公用设施、公共区域", "饲养宠物采取安全、卫生措施，不遗弃宠物", "其他维护社区文明和谐的行为规范"]⟩
theorem rule_a05c95beddff_13 (e : Evidence) (k : Nat) (s : String) (h : check_a05c95beddff_13.items[k]? = some s) :
    (review check_a05c95beddff_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a05c95beddff_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a05c95beddff_13 e k s h, applicable check_a05c95beddff_13 e k s h⟩
example : probes check_a05c95beddff_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第九条（节选）　市、县（市、区）人民政府及其文化和旅游主管部门应当根据非物质文化遗产代表性项目的属性、特点以及存续状况，实施下列分类保护方式：（一）对丧失传承人、客观存续条件已经消失或者基本消失的项目，组织项目保护单位开展调查，收集文字、图片、音像等资料和实物，建立档案库和数据库，实行记忆性保护；（二）对濒危的、活态传承较为困难的项目，制定抢救性保护方案，记录、整理、保存项目资料和实物，收集、收藏和修缮非物质文化遗产实物、资料、场所，推荐或者招募学艺人员，实行抢救性保护；（三）对受众较为广泛、活态传承基础较好的项目，通过培养或者扶持建设传承基地，记录、整理、出版有关技艺资料，多种渠道培养后继传承人，组织开展研讨、宣传、展演、交流等方式，实行传承性保护；（四）对存续状态较好、有一定消费群体、具有市场潜力，能够转化为文化产品和服务的项目，通过制定生产性保护规划和扶持政策，培育和开发市场潜能，完善和创新产品或者服务等方式，实行生产性保护。
逐项履行核对
-/
def check_32ac79206290_9 : Rule := ⟨.duty, "市、县（市、区）人民政府及其文化和旅游主管部门应当根据非物质文化遗产代表性项目的属性、特点以及存续状况，实施下列分类保护方式：", ["对丧失传承人、客观存续条件已经消失或者基本消失的项目，组织项目保护单位开展调查，收集文字、图片、音像等资料和实物，建立档案库和数据库，实行记忆性保护", "对濒危的、活态传承较为困难的项目，制定抢救性保护方案，记录、整理、保存项目资料和实物，收集、收藏和修缮非物质文化遗产实物、资料、场所，推荐或者招募学艺人员，实行抢救性保护", "对受众较为广泛、活态传承基础较好的项目，通过培养或者扶持建设传承基地，记录、整理、出版有关技艺资料，多种渠道培养后继传承人，组织开展研讨、宣传、展演、交流等方式，实行传承性保护", "对存续状态较好、有一定消费群体、具有市场潜力，能够转化为文化产品和服务的项目，通过制定生产性保护规划和扶持政策，培育和开发市场潜能，完善和创新产品或者服务等方式，实行生产性保护"]⟩
theorem rule_32ac79206290_9 (e : Evidence) (k : Nat) (s : String) (h : check_32ac79206290_9.items[k]? = some s) :
    (review check_32ac79206290_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32ac79206290_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_32ac79206290_9 e k s h, applicable check_32ac79206290_9 e k s h⟩
example : probes check_32ac79206290_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
