import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第七条（节选）　公共职业介绍机构和职业中介机构可以从事下列业务：（一）收集和发布职业供求信息；（二）为择业求职者介绍用人单位，为用人单位推荐择业求职者；（三）开展职业指导、职业培训、咨询服务；（四）组织劳动力、人才交流洽谈会；（五）法律、法规规定允许开展的其他业务。
逐项权限核对
-/
def check_114b03176ccc_7 : Rule := ⟨.option, "公共职业介绍机构和职业中介机构可以从事下列业务：", ["收集和发布职业供求信息", "为择业求职者介绍用人单位，为用人单位推荐择业求职者", "开展职业指导、职业培训、咨询服务", "组织劳动力、人才交流洽谈会", "法律、法规规定允许开展的其他业务"]⟩
theorem rule_114b03176ccc_7 (e : Evidence) (k : Nat) (s : String) (h : check_114b03176ccc_7.items[k]? = some s) :
    (review check_114b03176ccc_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_114b03176ccc_7 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_114b03176ccc_7 e k s h, applicable check_114b03176ccc_7 e k s h⟩
example : probes check_114b03176ccc_7 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十八条（节选）　任何单位和个人不得有下列影响城市公共汽车客运服务设施正常使用的行为：（一）损坏、关闭、拆除城市公共汽车客运服务设施或者移作他用；（二）在城市公共汽车站停放非公共汽车客运车辆、设置摊点、堆放物品；（三）覆盖、涂改、污损、毁坏或者迁移、拆除站牌、标识；（四）其他影响城市公共汽车客运服务设施正常使用的行为。
逐项禁令核对
-/
def check_843d252c2bb0_18 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响城市公共汽车客运服务设施正常使用的行为：", ["损坏、关闭、拆除城市公共汽车客运服务设施或者移作他用", "在城市公共汽车站停放非公共汽车客运车辆、设置摊点、堆放物品", "覆盖、涂改、污损、毁坏或者迁移、拆除站牌、标识", "其他影响城市公共汽车客运服务设施正常使用的行为"]⟩
theorem rule_843d252c2bb0_18 (e : Evidence) (k : Nat) (s : String) (h : check_843d252c2bb0_18.items[k]? = some s) :
    (review check_843d252c2bb0_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_843d252c2bb0_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_843d252c2bb0_18 e k s h, applicable check_843d252c2bb0_18 e k s h⟩
example : probes check_843d252c2bb0_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第十八条（节选）　志愿者享有下列权利：（一）获得与所从事的志愿服务活动相关的信息、必要条件和保障；（二）自主决定参加志愿服务活动；（三）获得从事志愿服务所需知识和技能培训；（四）对志愿者服务组织及其活动进行监督，提出意见和建议；（五）自愿加入或者退出志愿服务组织；（六）自身需要他人帮助时优先获得志愿服务；（七）法律、法规及志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_194f17f0e88d_18 : Rule := ⟨.right, "志愿者享有下列权利：", ["获得与所从事的志愿服务活动相关的信息、必要条件和保障", "自主决定参加志愿服务活动", "获得从事志愿服务所需知识和技能培训", "对志愿者服务组织及其活动进行监督，提出意见和建议", "自愿加入或者退出志愿服务组织", "自身需要他人帮助时优先获得志愿服务", "法律、法规及志愿服务组织章程规定的其他权利"]⟩
theorem rule_194f17f0e88d_18 (e : Evidence) (k : Nat) (s : String) (h : check_194f17f0e88d_18.items[k]? = some s) :
    (review check_194f17f0e88d_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_194f17f0e88d_18 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_194f17f0e88d_18 e k s h, applicable check_194f17f0e88d_18 e k s h⟩
example : probes check_194f17f0e88d_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第四十二条（节选）　市、旗县区人民政府燃气主管部门进行监督检查，有权采取下列措施：（一）查阅复制有关文件和资料；（二）现场查验；（三）要求被检查的单位和个人就有关问题作出说明。
逐项权利核对
-/
def check_7ab5320e6888_42 : Rule := ⟨.right, "市、旗县区人民政府燃气主管部门进行监督检查，有权采取下列措施：", ["查阅复制有关文件和资料", "现场查验", "要求被检查的单位和个人就有关问题作出说明"]⟩
theorem rule_7ab5320e6888_42 (e : Evidence) (k : Nat) (s : String) (h : check_7ab5320e6888_42.items[k]? = some s) :
    (review check_7ab5320e6888_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7ab5320e6888_42 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7ab5320e6888_42 e k s h, applicable check_7ab5320e6888_42 e k s h⟩
example : probes check_7ab5320e6888_42 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第十九条（节选）　业主委员会应当在物业管理区域内显著位置公布下列情况和资料：（一）业主委员会名称和成员名单；（二）管理规约、业主大会议事规则；（三）业主大会和业主委员会的决定和决议；（四）物业服务合同；（五）物业共有部分的使用和经营收益的收支情况；（六）房屋专项维修资金的筹集、使用情况；（七）业主大会和业主委员会工作经费的收支情况、业主委员会委员的工作补贴以及标准；（八）其他应当向业主公布的情况和资料。
逐项履行核对
-/
def check_e2279b50fbf3_19 : Rule := ⟨.duty, "业主委员会应当在物业管理区域内显著位置公布下列情况和资料：", ["业主委员会名称和成员名单", "管理规约、业主大会议事规则", "业主大会和业主委员会的决定和决议", "物业服务合同", "物业共有部分的使用和经营收益的收支情况", "房屋专项维修资金的筹集、使用情况", "业主大会和业主委员会工作经费的收支情况、业主委员会委员的工作补贴以及标准", "其他应当向业主公布的情况和资料"]⟩
theorem rule_e2279b50fbf3_19 (e : Evidence) (k : Nat) (s : String) (h : check_e2279b50fbf3_19.items[k]? = some s) :
    (review check_e2279b50fbf3_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2279b50fbf3_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e2279b50fbf3_19 e k s h, applicable check_e2279b50fbf3_19 e k s h⟩
example : probes check_e2279b50fbf3_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
