import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第八条（节选）　施工单位应当建立施工现场质量、安全生产、文明施工管理体系，履行下列管理责任：（一）设置质量、安全生产管理机构，配备专职质量、安全管理人员；（二）按照建筑业质量、安全作业规程和标准、施工方案以及设计要求施工；（三）落实和执行施工现场质量、安全生产、文明施工及扬尘防治的各项制度和措施；（四）按照规定投入和使用安全文明施工费用，不得将其挪作他用。
逐项履行核对
-/
def check_d299359a93b4_8 : Rule := ⟨.duty, "施工单位应当建立施工现场质量、安全生产、文明施工管理体系，履行下列管理责任：", ["设置质量、安全生产管理机构，配备专职质量、安全管理人员", "按照建筑业质量、安全作业规程和标准、施工方案以及设计要求施工", "落实和执行施工现场质量、安全生产、文明施工及扬尘防治的各项制度和措施", "按照规定投入和使用安全文明施工费用，不得将其挪作他用"]⟩
theorem rule_d299359a93b4_8 (e : Evidence) (k : Nat) (s : String) (h : check_d299359a93b4_8.items[k]? = some s) :
    (review check_d299359a93b4_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d299359a93b4_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d299359a93b4_8 e k s h, applicable check_d299359a93b4_8 e k s h⟩
example : probes check_d299359a93b4_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二十六条（节选）　禁止任何单位和个人从事下列危害房屋使用安全的行为：（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案，变动建筑主体和承重结构；（二）降低底层室内标高；（三）超过设计标准、规范，增加房屋使用荷载的；（四）安装设施、设备影响房屋结构安全的；（五）法律、法规以及（临时）管理规约禁止的其他危及房屋使用安全的行为。
逐项禁令核对
-/
def check_fdf4e9e1e583_26 : Rule := ⟨.prohibition, "禁止任何单位和个人从事下列危害房屋使用安全的行为：", ["未经原设计单位或者具有相应资质等级的设计单位提出设计方案，变动建筑主体和承重结构", "降低底层室内标高", "超过设计标准、规范，增加房屋使用荷载的", "安装设施、设备影响房屋结构安全的", "法律、法规以及（临时）管理规约禁止的其他危及房屋使用安全的行为"]⟩
theorem rule_fdf4e9e1e583_26 (e : Evidence) (k : Nat) (s : String) (h : check_fdf4e9e1e583_26.items[k]? = some s) :
    (review check_fdf4e9e1e583_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fdf4e9e1e583_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_fdf4e9e1e583_26 e k s h, applicable check_fdf4e9e1e583_26 e k s h⟩
example : probes check_fdf4e9e1e583_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第二十四条（节选）　住建主管部门及其所属监督机构应当按照各自职责和项目管理权限，依据法律法规和绿色建筑执行要求，采取下列措施进行监督检查：（一）要求被检查单位提供有关工程质量的文件和资料；（二）进入被检查单位施工现场进行检查；（三）发现有影响工程质量的问题时，责令限期改正。
逐项履行核对
-/
def check_f0914e60044f_24 : Rule := ⟨.duty, "住建主管部门及其所属监督机构应当按照各自职责和项目管理权限，依据法律法规和绿色建筑执行要求，采取下列措施进行监督检查：", ["要求被检查单位提供有关工程质量的文件和资料", "进入被检查单位施工现场进行检查", "发现有影响工程质量的问题时，责令限期改正"]⟩
theorem rule_f0914e60044f_24 (e : Evidence) (k : Nat) (s : String) (h : check_f0914e60044f_24.items[k]? = some s) :
    (review check_f0914e60044f_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0914e60044f_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f0914e60044f_24 e k s h, applicable check_f0914e60044f_24 e k s h⟩
example : probes check_f0914e60044f_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第五条（节选）　市和区（市）县人民政府对本行政区域内的饮用水水源的水环境质量和饮用水安全负责，履行下列保护和管理职责：（一）制定本辖区饮用水水源保护规划和具体措施，并组织实施；（二）加大对饮用水水源保护的投入，合理布局和调整饮用水水源保护区及上游地区的产业结构；（三）因地制宜推进集中式供水，减少分散式供水；（四）加强饮用水水源污染事故应急能力建设，组织编制饮用水水源污染事故处理应急预案；（五）法律、法规规定的其他饮用水水源保护职责。
逐项分工核对
-/
def check_316db6803b46_5 : Rule := ⟨.responsibility, "市和区（市）县人民政府对本行政区域内的饮用水水源的水环境质量和饮用水安全负责，履行下列保护和管理职责：", ["制定本辖区饮用水水源保护规划和具体措施，并组织实施", "加大对饮用水水源保护的投入，合理布局和调整饮用水水源保护区及上游地区的产业结构", "因地制宜推进集中式供水，减少分散式供水", "加强饮用水水源污染事故应急能力建设，组织编制饮用水水源污染事故处理应急预案", "法律、法规规定的其他饮用水水源保护职责"]⟩
theorem rule_316db6803b46_5 (e : Evidence) (k : Nat) (s : String) (h : check_316db6803b46_5.items[k]? = some s) :
    (review check_316db6803b46_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_316db6803b46_5 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_316db6803b46_5 e k s h, applicable check_316db6803b46_5 e k s h⟩
example : probes check_316db6803b46_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十二条（节选）　禁止在地下水饮用水水源一级保护区内从事下列活动：（一）建设与取水无关的建筑物或者构筑物；（二）法律、法规和本条例第二十一条禁止的行为。
逐项禁令核对
-/
def check_316db6803b46_22 : Rule := ⟨.prohibition, "禁止在地下水饮用水水源一级保护区内从事下列活动：", ["建设与取水无关的建筑物或者构筑物", "法律、法规和本条例第二十一条禁止的行为"]⟩
theorem rule_316db6803b46_22 (e : Evidence) (k : Nat) (s : String) (h : check_316db6803b46_22.items[k]? = some s) :
    (review check_316db6803b46_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_316db6803b46_22 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_316db6803b46_22 e k s h, applicable check_316db6803b46_22 e k s h⟩
example : probes check_316db6803b46_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
