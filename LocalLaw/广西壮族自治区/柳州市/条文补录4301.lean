import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第六条（节选）　传统村落所在地乡（镇）人民政府履行下列职责:（一）参与传统村落保护发展规划的编制与实施；（二）开展普查登记工作，实施风貌整治方案，组织实施具体项目；（三）完善传统村落基础设施、公共服务设施，合理利用传统村落资源，改善人居环境；（四）落实消防安全责任；（五）协助做好传统村落的白蚁防治、地质灾害防治工作；（六）协助做好传统村落物质文化遗产、非物质文化遗产的保护工作;（七）指导、督促村（居）民委员会做好传统村落保护工作；（八）依法制止违反传统村落保护相关规定的行为。
逐项分工核对
-/
def check_26db3c0682d0_6 : Rule := ⟨.responsibility, "传统村落所在地乡（镇）人民政府履行下列职责:", ["参与传统村落保护发展规划的编制与实施", "开展普查登记工作，实施风貌整治方案，组织实施具体项目", "完善传统村落基础设施、公共服务设施，合理利用传统村落资源，改善人居环境", "落实消防安全责任", "协助做好传统村落的白蚁防治、地质灾害防治工作", "协助做好传统村落物质文化遗产、非物质文化遗产的保护工作", "指导、督促村（居）民委员会做好传统村落保护工作", "依法制止违反传统村落保护相关规定的行为"]⟩
theorem rule_26db3c0682d0_6 (e : Evidence) (k : Nat) (s : String) (h : check_26db3c0682d0_6.items[k]? = some s) :
    (review check_26db3c0682d0_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_26db3c0682d0_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_26db3c0682d0_6 e k s h, applicable check_26db3c0682d0_6 e k s h⟩
example : probes check_26db3c0682d0_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第十六条（节选）　传统村落保护发展规划应当包括下列内容:（一）保护原则、保护内容和保护范围；（二）核心保护区、建设控制地带和风貌协调区的划定；（三）保护措施、开发强度和建设控制要求；（四）传统格局、不可移动文物、传统建筑、历史环境要素的分类保护要求及措施；（五）非物质文化遗产保护、传承、传播要求；（六）村落发展定位及途径；（七）村落人居环境规划；（八）保护规划实施方案。
逐项履行核对
-/
def check_26db3c0682d0_16 : Rule := ⟨.duty, "传统村落保护发展规划应当包括下列内容:", ["保护原则、保护内容和保护范围", "核心保护区、建设控制地带和风貌协调区的划定", "保护措施、开发强度和建设控制要求", "传统格局、不可移动文物、传统建筑、历史环境要素的分类保护要求及措施", "非物质文化遗产保护、传承、传播要求", "村落发展定位及途径", "村落人居环境规划", "保护规划实施方案"]⟩
theorem rule_26db3c0682d0_16 (e : Evidence) (k : Nat) (s : String) (h : check_26db3c0682d0_16.items[k]? = some s) :
    (review check_26db3c0682d0_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_26db3c0682d0_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_26db3c0682d0_16 e k s h, applicable check_26db3c0682d0_16 e k s h⟩
example : probes check_26db3c0682d0_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第三十二条（节选）　禁止下列损害城市绿化及绿化设施的行为：（一）借树木作为支撑物或者固定物，攀折、刻划树木，擅自采摘花果，践踏地被植物、剥损树皮、破坏植物根系等;（二）在树上张贴广告、悬挂广告牌等物品，在绿篱上晾晒衣物和其他物品;（三）擅自在城市绿地内铺设硬化地面；（四）在城市绿地内挖沙取土、打砖、种菜、用火，倾倒污水、垃圾、渣土等；（五）损坏树木支架、护栏、座椅、园灯、建筑小品、给排水设施等；（六）其他损害城市绿化及绿化设施的行为。
逐项禁令核对
-/
def check_ee089d6b8452_32 : Rule := ⟨.prohibition, "禁止下列损害城市绿化及绿化设施的行为：", ["借树木作为支撑物或者固定物，攀折、刻划树木，擅自采摘花果，践踏地被植物、剥损树皮、破坏植物根系等", "在树上张贴广告、悬挂广告牌等物品，在绿篱上晾晒衣物和其他物品", "擅自在城市绿地内铺设硬化地面", "在城市绿地内挖沙取土、打砖、种菜、用火，倾倒污水、垃圾、渣土等", "损坏树木支架、护栏、座椅、园灯、建筑小品、给排水设施等", "其他损害城市绿化及绿化设施的行为"]⟩
theorem rule_ee089d6b8452_32 (e : Evidence) (k : Nat) (s : String) (h : check_ee089d6b8452_32.items[k]? = some s) :
    (review check_ee089d6b8452_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee089d6b8452_32 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ee089d6b8452_32 e k s h, applicable check_ee089d6b8452_32 e k s h⟩
example : probes check_ee089d6b8452_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第三十条（节选）　任何单位和个人不得有下列影响道路停车泊位使用的行为：（一）擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用；（二）擅自设置、撤除道路停车泊位；（三）擅自挪移、破坏或者拆除道路停车电子收费设备设施。
逐项禁令核对
-/
def check_892e1d1ea7c3_30 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响道路停车泊位使用的行为：", ["擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用", "擅自设置、撤除道路停车泊位", "擅自挪移、破坏或者拆除道路停车电子收费设备设施"]⟩
theorem rule_892e1d1ea7c3_30 (e : Evidence) (k : Nat) (s : String) (h : check_892e1d1ea7c3_30.items[k]? = some s) :
    (review check_892e1d1ea7c3_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_892e1d1ea7c3_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_892e1d1ea7c3_30 e k s h, applicable check_892e1d1ea7c3_30 e k s h⟩
example : probes check_892e1d1ea7c3_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第八条（节选）　任何单位和个人不得实施下列影响电动车消防安全的行为：（一）非法拼装电动车；（二）非法加装、改装电动车动力装置，使其超过原车出厂设置的额定功率，或者拆除、改装电动车限速装置；（三）加装蓄电池、更换不符合原车出厂设置额定电压的蓄电池。
逐项禁令核对
-/
def check_75b5ee52b50e_8 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响电动车消防安全的行为：", ["非法拼装电动车", "非法加装、改装电动车动力装置，使其超过原车出厂设置的额定功率，或者拆除、改装电动车限速装置", "加装蓄电池、更换不符合原车出厂设置额定电压的蓄电池"]⟩
theorem rule_75b5ee52b50e_8 (e : Evidence) (k : Nat) (s : String) (h : check_75b5ee52b50e_8.items[k]? = some s) :
    (review check_75b5ee52b50e_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_75b5ee52b50e_8 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_75b5ee52b50e_8 e k s h, applicable check_75b5ee52b50e_8 e k s h⟩
example : probes check_75b5ee52b50e_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
