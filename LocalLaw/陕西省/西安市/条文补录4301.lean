import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第十四条（节选）　职工代表享有下列权利：（一）参加职工代表大会，有选举权、被选举权和表决权；（二）职工代表大会闭会期间对企业执行职工代表大会决议、决定情况进行监督、检查；（三）对涉及职工权益的有关事项有知情权和建议权；（四）参加企业民主管理活动，工资和其他福利待遇不受影响；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_fbb1087d55a0_14 : Rule := ⟨.right, "职工代表享有下列权利：", ["参加职工代表大会，有选举权、被选举权和表决权", "职工代表大会闭会期间对企业执行职工代表大会决议、决定情况进行监督、检查", "对涉及职工权益的有关事项有知情权和建议权", "参加企业民主管理活动，工资和其他福利待遇不受影响", "法律、法规规定的其他权利"]⟩
theorem rule_fbb1087d55a0_14 (e : Evidence) (k : Nat) (s : String) (h : check_fbb1087d55a0_14.items[k]? = some s) :
    (review check_fbb1087d55a0_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fbb1087d55a0_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_fbb1087d55a0_14 e k s h, applicable check_fbb1087d55a0_14 e k s h⟩
example : probes check_fbb1087d55a0_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十六条（节选）　禁止餐饮服务经营者有下列餐饮浪费行为：（一）诱导、误导消费者超量点餐；（二）强制消费或者变相强制消费；（三）组织鼓励量大多吃、暴饮暴食等违背厉行节约、反对浪费良好风尚的推销活动；（四）以提供套餐服务的方式，推销过量宴席；（五）法律、法规规定的其他禁止行为。
逐项禁令核对
-/
def check_c8d13dc5f9ba_16 : Rule := ⟨.prohibition, "禁止餐饮服务经营者有下列餐饮浪费行为：", ["诱导、误导消费者超量点餐", "强制消费或者变相强制消费", "组织鼓励量大多吃、暴饮暴食等违背厉行节约、反对浪费良好风尚的推销活动", "以提供套餐服务的方式，推销过量宴席", "法律、法规规定的其他禁止行为"]⟩
theorem rule_c8d13dc5f9ba_16 (e : Evidence) (k : Nat) (s : String) (h : check_c8d13dc5f9ba_16.items[k]? = some s) :
    (review check_c8d13dc5f9ba_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c8d13dc5f9ba_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c8d13dc5f9ba_16 e k s h, applicable check_c8d13dc5f9ba_16 e k s h⟩
example : probes check_c8d13dc5f9ba_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十条（节选）　禁止任何单位和个人有下列损毁古树名木的行为：（一）砍伐、擅自移植；（二）攀树折枝、剥损树皮，在树身上敲打、刻划钉钉、缠绕悬挂物品或者以其为支撑物等影响其正常生长；（三）擅自采摘果实；（四）擅自修剪具有重要纪念意义或特殊价值的古树名木，毁其原貌；（五）在古树名木保护范围内挖坑取土、焚烧、堆放物品、倾倒有害废渣废液、埋设管线等危害树木正常生长的行为；（六）其他损毁古树名木的行为。
逐项禁令核对
-/
def check_61d81efdf0f2_20 : Rule := ⟨.prohibition, "禁止任何单位和个人有下列损毁古树名木的行为：", ["砍伐、擅自移植", "攀树折枝、剥损树皮，在树身上敲打、刻划钉钉、缠绕悬挂物品或者以其为支撑物等影响其正常生长", "擅自采摘果实", "擅自修剪具有重要纪念意义或特殊价值的古树名木，毁其原貌", "在古树名木保护范围内挖坑取土、焚烧、堆放物品、倾倒有害废渣废液、埋设管线等危害树木正常生长的行为", "其他损毁古树名木的行为"]⟩
theorem rule_61d81efdf0f2_20 (e : Evidence) (k : Nat) (s : String) (h : check_61d81efdf0f2_20.items[k]? = some s) :
    (review check_61d81efdf0f2_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_61d81efdf0f2_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_61d81efdf0f2_20 e k s h, applicable check_61d81efdf0f2_20 e k s h⟩
example : probes check_61d81efdf0f2_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十三条（节选）　利用道路两侧和道路路口设置户外广告不得有下列情形：（一）跨越道路、延伸扩展至道路上方；（二）违反限高规定；（三）与交通标志颜色和式样相同或者近似；（四）与道路交通信号近似或者设置强光装饰；（五）法律法规禁止的其他情形。
逐项禁令核对
-/
def check_99a294d7202d_13 : Rule := ⟨.prohibition, "利用道路两侧和道路路口设置户外广告不得有下列情形：", ["跨越道路、延伸扩展至道路上方", "违反限高规定", "与交通标志颜色和式样相同或者近似", "与道路交通信号近似或者设置强光装饰", "法律法规禁止的其他情形"]⟩
theorem rule_99a294d7202d_13 (e : Evidence) (k : Nat) (s : String) (h : check_99a294d7202d_13.items[k]? = some s) :
    (review check_99a294d7202d_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_99a294d7202d_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_99a294d7202d_13 e k s h, applicable check_99a294d7202d_13 e k s h⟩
example : probes check_99a294d7202d_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十三条（节选）　建设单位应当在现场查验二十日前向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）共用设施设备清单；（三）设施设备的安装、使用和维护保养等技术资料；（四）物业质量保修文件和物业使用说明文件；（五）业主名册；（六）承接查验所必需的其他资料。
逐项履行核对
-/
def check_299bd6a0a564_53 : Rule := ⟨.duty, "建设单位应当在现场查验二十日前向物业服务企业移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "共用设施设备清单", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "业主名册", "承接查验所必需的其他资料"]⟩
theorem rule_299bd6a0a564_53 (e : Evidence) (k : Nat) (s : String) (h : check_299bd6a0a564_53.items[k]? = some s) :
    (review check_299bd6a0a564_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_299bd6a0a564_53 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_299bd6a0a564_53 e k s h, applicable check_299bd6a0a564_53 e k s h⟩
example : probes check_299bd6a0a564_53 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十三条（节选）　经纪人在经纪活动中享有下列权利：（一）接受交易当事人或其一方的经纪委托；（二）要求委托人提供真实可靠的相关资料；（三）按约定或规定获取佣金和其它费用；（四）合法权益受到侵犯时，依法向仲裁机关申请仲裁或向人民法院起诉。
逐项权利核对
-/
def check_4aaf1f404228_13 : Rule := ⟨.right, "经纪人在经纪活动中享有下列权利：", ["接受交易当事人或其一方的经纪委托", "要求委托人提供真实可靠的相关资料", "按约定或规定获取佣金和其它费用", "合法权益受到侵犯时，依法向仲裁机关申请仲裁或向人民法院起诉"]⟩
theorem rule_4aaf1f404228_13 (e : Evidence) (k : Nat) (s : String) (h : check_4aaf1f404228_13.items[k]? = some s) :
    (review check_4aaf1f404228_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4aaf1f404228_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4aaf1f404228_13 e k s h, applicable check_4aaf1f404228_13 e k s h⟩
example : probes check_4aaf1f404228_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十七条（节选）　用户不得有下列影响供热设施正常运行的行为：（一）擅自排放或者取用供热管道中的热水、蒸汽；（二）擅自改动供热管道、安装管道泵等；（三）擅自改动、破坏用热计量装置、室内温度调控装置或者开启锁闭阀；（四）擅自改变用热性质和方式；（五）其他损坏供热设施或者影响供热与用热的行为。
逐项禁令核对
-/
def check_e4c0864c3966_47 : Rule := ⟨.prohibition, "用户不得有下列影响供热设施正常运行的行为：", ["擅自排放或者取用供热管道中的热水、蒸汽", "擅自改动供热管道、安装管道泵等", "擅自改动、破坏用热计量装置、室内温度调控装置或者开启锁闭阀", "擅自改变用热性质和方式", "其他损坏供热设施或者影响供热与用热的行为"]⟩
theorem rule_e4c0864c3966_47 (e : Evidence) (k : Nat) (s : String) (h : check_e4c0864c3966_47.items[k]? = some s) :
    (review check_e4c0864c3966_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e4c0864c3966_47 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e4c0864c3966_47 e k s h, applicable check_e4c0864c3966_47 e k s h⟩
example : probes check_e4c0864c3966_47 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
