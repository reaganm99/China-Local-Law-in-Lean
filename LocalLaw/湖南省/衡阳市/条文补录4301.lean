import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第六条（节选）　村（居）民委员会应当根据本地实际情况做好下列工作：（一）协助市、县（市、区）人民政府及其有关部门、乡镇人民政府或者街道办事处做好秸秆露天禁烧和综合利用工作；（二）将秸秆露天禁烧纳入村规民约、居民公约，并组织实施；（三）发现露天焚烧秸秆的违法行为，及时进行劝阻和制止，并向乡镇人民政府、街道办事处或者生态环境主管部门报告。
逐项履行核对
-/
def check_d9b303518fd9_6 : Rule := ⟨.duty, "村（居）民委员会应当根据本地实际情况做好下列工作：", ["协助市、县（市、区）人民政府及其有关部门、乡镇人民政府或者街道办事处做好秸秆露天禁烧和综合利用工作", "将秸秆露天禁烧纳入村规民约、居民公约，并组织实施", "发现露天焚烧秸秆的违法行为，及时进行劝阻和制止，并向乡镇人民政府、街道办事处或者生态环境主管部门报告"]⟩
theorem rule_d9b303518fd9_6 (e : Evidence) (k : Nat) (s : String) (h : check_d9b303518fd9_6.items[k]? = some s) :
    (review check_d9b303518fd9_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d9b303518fd9_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d9b303518fd9_6 e k s h, applicable check_d9b303518fd9_6 e k s h⟩
example : probes check_d9b303518fd9_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十四条（节选）　禁止下列破坏旅游秩序、损害游客合法权益的行为:（一）偷逃门票和组织、协助偷逃门票；（二）冒充景区工作人员、导游人员、宗教教职人员，欺骗游客消费；（三）追逐、围堵、拦截游客驾驶的车辆，推销商品或者介绍消费服务；（四）欺骗、诱导、胁迫游客施行求签、祈福、开运、参拜等活动；（五）纠缠游客递塞佩饰、挂饰、符牌、雕塑、佛珠、绶带、符箓等物品。
逐项禁令核对
-/
def check_9713ae27cae4_14 : Rule := ⟨.prohibition, "禁止下列破坏旅游秩序、损害游客合法权益的行为:", ["偷逃门票和组织、协助偷逃门票", "冒充景区工作人员、导游人员、宗教教职人员，欺骗游客消费", "追逐、围堵、拦截游客驾驶的车辆，推销商品或者介绍消费服务", "欺骗、诱导、胁迫游客施行求签、祈福、开运、参拜等活动", "纠缠游客递塞佩饰、挂饰、符牌、雕塑、佛珠、绶带、符箓等物品"]⟩
theorem rule_9713ae27cae4_14 (e : Evidence) (k : Nat) (s : String) (h : check_9713ae27cae4_14.items[k]? = some s) :
    (review check_9713ae27cae4_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9713ae27cae4_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9713ae27cae4_14 e k s h, applicable check_9713ae27cae4_14 e k s h⟩
example : probes check_9713ae27cae4_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第十一条（节选）　市容环境卫生责任人应当履行下列职责：（一）保持责任区内市容整洁，无乱搭建、乱堆放、乱设摊、乱停车、乱张贴、乱涂写、乱刻画、乱吊挂等行为;（二）保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水、恶臭等现象;（三）按照规定设置环境卫生设施，保持整洁、完好;（四）与城市管理部门约定的市容环境卫生责任；（五）法律、法规、规章规定的其他市容环境卫生责任。
逐项履行核对
-/
def check_756c57fa6d76_11 : Rule := ⟨.duty, "市容环境卫生责任人应当履行下列职责：", ["保持责任区内市容整洁，无乱搭建、乱堆放、乱设摊、乱停车、乱张贴、乱涂写、乱刻画、乱吊挂等行为", "保持责任区内环境卫生整洁，无暴露垃圾、粪便、污水、恶臭等现象", "按照规定设置环境卫生设施，保持整洁、完好", "与城市管理部门约定的市容环境卫生责任", "法律、法规、规章规定的其他市容环境卫生责任"]⟩
theorem rule_756c57fa6d76_11 (e : Evidence) (k : Nat) (s : String) (h : check_756c57fa6d76_11.items[k]? = some s) :
    (review check_756c57fa6d76_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_756c57fa6d76_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_756c57fa6d76_11 e k s h, applicable check_756c57fa6d76_11 e k s h⟩
example : probes check_756c57fa6d76_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十一条（节选）　预拌混凝土和预拌砂浆生产单位应当采取下列扬尘污染防治措施：（一）厂站出入口及场区地面硬化，出入口设置车辆冲洗设施，车辆冲洗干净后方可驶出；（二）粉料仓上料口采用密闭接口装置，对粉料仓收尘装置经常进行维护保养；（三）物料堆放场采取建设密闭或者半密闭罩棚、挡风墙等防尘措施，场外临时堆存的物料采用防尘网（布）等覆盖；（四）装卸物料的操作区域设置喷淋装置或者其他抑尘设施；（五）设置罐车专用清洗设施和砂石分离装置；（六）污水浆通过沉淀池沉淀处理后重复使用，不能重复使用的，采取污染防治措施。
逐项履行核对
-/
def check_0fa6217eeb6c_11 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产单位应当采取下列扬尘污染防治措施：", ["厂站出入口及场区地面硬化，出入口设置车辆冲洗设施，车辆冲洗干净后方可驶出", "粉料仓上料口采用密闭接口装置，对粉料仓收尘装置经常进行维护保养", "物料堆放场采取建设密闭或者半密闭罩棚、挡风墙等防尘措施，场外临时堆存的物料采用防尘网（布）等覆盖", "装卸物料的操作区域设置喷淋装置或者其他抑尘设施", "设置罐车专用清洗设施和砂石分离装置", "污水浆通过沉淀池沉淀处理后重复使用，不能重复使用的，采取污染防治措施"]⟩
theorem rule_0fa6217eeb6c_11 (e : Evidence) (k : Nat) (s : String) (h : check_0fa6217eeb6c_11.items[k]? = some s) :
    (review check_0fa6217eeb6c_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0fa6217eeb6c_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0fa6217eeb6c_11 e k s h, applicable check_0fa6217eeb6c_11 e k s h⟩
example : probes check_0fa6217eeb6c_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十四条（节选）　堆放易产生扬尘污染物料的场所应当采取下列扬尘污染防治措施：（一）对堆场地面进行硬化处理，在出口处设置车辆冲洗设施，车辆冲洗干净后方可驶出；（二）采用密闭仓储设施或者设置不低于堆放物高度的严密围挡，并配备喷淋或者其他抑尘设施；（三）在密闭式堆场装卸或者传送物料的，在装卸处配备吸尘、喷淋等防尘设施并保持防尘设施的正常使用，在非密闭式堆场装卸或者传送物料的，采取覆盖或者设置自动喷淋洒水系统等防尘措施；（四）码头堆场、河道管理范围内砂场、建筑垃圾堆场、建筑土方和工程渣土堆场实施分区作业，并采取有效措施防治扬尘污染。
逐项履行核对
-/
def check_0fa6217eeb6c_14 : Rule := ⟨.duty, "堆放易产生扬尘污染物料的场所应当采取下列扬尘污染防治措施：", ["对堆场地面进行硬化处理，在出口处设置车辆冲洗设施，车辆冲洗干净后方可驶出", "采用密闭仓储设施或者设置不低于堆放物高度的严密围挡，并配备喷淋或者其他抑尘设施", "在密闭式堆场装卸或者传送物料的，在装卸处配备吸尘、喷淋等防尘设施并保持防尘设施的正常使用，在非密闭式堆场装卸或者传送物料的，采取覆盖或者设置自动喷淋洒水系统等防尘措施", "码头堆场、河道管理范围内砂场、建筑垃圾堆场、建筑土方和工程渣土堆场实施分区作业，并采取有效措施防治扬尘污染"]⟩
theorem rule_0fa6217eeb6c_14 (e : Evidence) (k : Nat) (s : String) (h : check_0fa6217eeb6c_14.items[k]? = some s) :
    (review check_0fa6217eeb6c_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0fa6217eeb6c_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0fa6217eeb6c_14 e k s h, applicable check_0fa6217eeb6c_14 e k s h⟩
example : probes check_0fa6217eeb6c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
