import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十三条（节选）　传统村落保护发展规划应当包括下列主要内容：（一）保护原则、保护内容和保护范围；（二）保护发展定位以及发展途径；（三）核心保护范围、建设控制地带的划定及其保护要求；（四）村落传统格局、不可移动文物、历史环境要素和传统风貌保护要求以及措施；（五）传统建筑的分类保护要求以及保护措施；（六）非物质文化遗产保护传承措施；（七）基础设施更新改造、人居环境提升和消防安全措施；（八）保护发展规划实施方案以及近期保护项目；（九）其他应当规划的内容。
逐项履行核对
-/
def check_caf39de3900f_13 : Rule := ⟨.duty, "传统村落保护发展规划应当包括下列主要内容：", ["保护原则、保护内容和保护范围", "保护发展定位以及发展途径", "核心保护范围、建设控制地带的划定及其保护要求", "村落传统格局、不可移动文物、历史环境要素和传统风貌保护要求以及措施", "传统建筑的分类保护要求以及保护措施", "非物质文化遗产保护传承措施", "基础设施更新改造、人居环境提升和消防安全措施", "保护发展规划实施方案以及近期保护项目", "其他应当规划的内容"]⟩
theorem rule_caf39de3900f_13 (e : Evidence) (k : Nat) (s : String) (h : check_caf39de3900f_13.items[k]? = some s) :
    (review check_caf39de3900f_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_caf39de3900f_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_caf39de3900f_13 e k s h, applicable check_caf39de3900f_13 e k s h⟩
example : probes check_caf39de3900f_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十八条（节选）　禁止任何单位或者个人进行下列损坏传统建筑的行为：（一）在传统建筑上刻划、涂污；（二）拆卸、转让传统建筑的构件；（三）擅自迁建、拆除传统建筑；（四）其他损害传统建筑的行为。
逐项禁令核对
-/
def check_caf39de3900f_28 : Rule := ⟨.prohibition, "禁止任何单位或者个人进行下列损坏传统建筑的行为：", ["在传统建筑上刻划、涂污", "拆卸、转让传统建筑的构件", "擅自迁建、拆除传统建筑", "其他损害传统建筑的行为"]⟩
theorem rule_caf39de3900f_28 (e : Evidence) (k : Nat) (s : String) (h : check_caf39de3900f_28.items[k]? = some s) :
    (review check_caf39de3900f_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_caf39de3900f_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_caf39de3900f_28 e k s h, applicable check_caf39de3900f_28 e k s h⟩
example : probes check_caf39de3900f_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第六条（节选）　市容和环境卫生责任区的责任人应当履行下列责任:（一）保持环境清洁，做到地面无垃圾、污水、痰迹、油污、废弃物；（二）保持秩序良好，做到无乱设摊、乱搭建、乱堆放、乱占道；（三）保持立面整洁，做到无乱张贴、乱刻画、乱拉挂、乱晾晒；（四）保持绿化良好，做到爱护树木、花草，无乱圈围、乱种植；（五）保持设施完好，做到市容和环境卫生公共设施整洁、完好；（六）其他市容和环境卫生责任。
逐项履行核对
-/
def check_51bfe6fd98bd_6 : Rule := ⟨.duty, "市容和环境卫生责任区的责任人应当履行下列责任:", ["保持环境清洁，做到地面无垃圾、污水、痰迹、油污、废弃物", "保持秩序良好，做到无乱设摊、乱搭建、乱堆放、乱占道", "保持立面整洁，做到无乱张贴、乱刻画、乱拉挂、乱晾晒", "保持绿化良好，做到爱护树木、花草，无乱圈围、乱种植", "保持设施完好，做到市容和环境卫生公共设施整洁、完好", "其他市容和环境卫生责任"]⟩
theorem rule_51bfe6fd98bd_6 (e : Evidence) (k : Nat) (s : String) (h : check_51bfe6fd98bd_6.items[k]? = some s) :
    (review check_51bfe6fd98bd_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_51bfe6fd98bd_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_51bfe6fd98bd_6 e k s h, applicable check_51bfe6fd98bd_6 e k s h⟩
example : probes check_51bfe6fd98bd_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第七条（节选）　村（居）民委员会应当协助做好下列工作：（一）运营、管理居家养老服务设施；（二）宣传居家养老服务政策，提供居家养老服务信息；（三）收集老年人基本信息和养老服务需求；（四）教育和引导村（居）民依法履行赡养、扶养义务，调解养老纠纷；（五）其他与居家养老服务相关的工作。
逐项履行核对
-/
def check_1c4d12b4644d_7 : Rule := ⟨.duty, "村（居）民委员会应当协助做好下列工作：", ["运营、管理居家养老服务设施", "宣传居家养老服务政策，提供居家养老服务信息", "收集老年人基本信息和养老服务需求", "教育和引导村（居）民依法履行赡养、扶养义务，调解养老纠纷", "其他与居家养老服务相关的工作"]⟩
theorem rule_1c4d12b4644d_7 (e : Evidence) (k : Nat) (s : String) (h : check_1c4d12b4644d_7.items[k]? = some s) :
    (review check_1c4d12b4644d_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1c4d12b4644d_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1c4d12b4644d_7 e k s h, applicable check_1c4d12b4644d_7 e k s h⟩
example : probes check_1c4d12b4644d_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
