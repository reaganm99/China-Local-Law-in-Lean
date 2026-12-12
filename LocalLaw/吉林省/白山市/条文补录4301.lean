import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十七条（节选）　禁止下列盗用城市公共供水行为：（一）擅自在城市公共供水管道及其附属设施上打孔、连接管道取水;（二）绕越计量水表取水；（三）改动计量水表封印取水；（四）人为致使计量水表停滞、失灵、逆行等，使水表少计量或不计量取水；（五）其他盗用城市公共供水的行为。
逐项禁令核对
-/
def check_7c72b167ed04_17 : Rule := ⟨.prohibition, "禁止下列盗用城市公共供水行为：", ["擅自在城市公共供水管道及其附属设施上打孔、连接管道取水", "绕越计量水表取水", "改动计量水表封印取水", "人为致使计量水表停滞、失灵、逆行等，使水表少计量或不计量取水", "其他盗用城市公共供水的行为"]⟩
theorem rule_7c72b167ed04_17 (e : Evidence) (k : Nat) (s : String) (h : check_7c72b167ed04_17.items[k]? = some s) :
    (review check_7c72b167ed04_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7c72b167ed04_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7c72b167ed04_17 e k s h, applicable check_7c72b167ed04_17 e k s h⟩
example : probes check_7c72b167ed04_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十五条（节选）　责任人享有下列权利：（一）要求有关环境卫生保洁作业单位及时清运本责任区内的公共垃圾、恢复环境卫生状况；（二）要求有关部门查处损毁、破坏环境卫生设施的违法行为人；（三）监督有关部门履行城市环境卫生管理职责；（四）举报破坏环境卫生的违法行为；（五）法律法规规定的其他权利。
逐项权利核对
-/
def check_042c20f82110_15 : Rule := ⟨.right, "责任人享有下列权利：", ["要求有关环境卫生保洁作业单位及时清运本责任区内的公共垃圾、恢复环境卫生状况", "要求有关部门查处损毁、破坏环境卫生设施的违法行为人", "监督有关部门履行城市环境卫生管理职责", "举报破坏环境卫生的违法行为", "法律法规规定的其他权利"]⟩
theorem rule_042c20f82110_15 (e : Evidence) (k : Nat) (s : String) (h : check_042c20f82110_15.items[k]? = some s) :
    (review check_042c20f82110_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_042c20f82110_15 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_042c20f82110_15 e k s h, applicable check_042c20f82110_15 e k s h⟩
example : probes check_042c20f82110_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十条（节选）　公民应当遵守下列社区文明行为规范：（一）遵守社区居民公约、管理规约；（二）邻里之间和睦相处、互谅互助，构建和谐的邻里关系；（三）不得私搭乱建，不得在公共区域堆放杂物、闲置物，不得占用公共绿地种菜；（四）不得违反用电安全规定私拉电线为电动车充电；（五）装修作业或者进行娱乐、健身等活动时，应当采取有效措施控制音量，合理安排时间，避免干扰他人正常生活；（六）按规定停放车辆，不得妨碍共有道路通行，不得擅自占用他人停车位，不得堵塞他人车库出入口，不得占用、堵塞消防通道，及时移离废旧车辆；（七）不得向室外抛物；（八）应当遵守的其他社区文明行为规范。
逐项履行核对
-/
def check_bc323a212755_10 : Rule := ⟨.duty, "公民应当遵守下列社区文明行为规范：", ["遵守社区居民公约、管理规约", "邻里之间和睦相处、互谅互助，构建和谐的邻里关系", "不得私搭乱建，不得在公共区域堆放杂物、闲置物，不得占用公共绿地种菜", "不得违反用电安全规定私拉电线为电动车充电", "装修作业或者进行娱乐、健身等活动时，应当采取有效措施控制音量，合理安排时间，避免干扰他人正常生活", "按规定停放车辆，不得妨碍共有道路通行，不得擅自占用他人停车位，不得堵塞他人车库出入口，不得占用、堵塞消防通道，及时移离废旧车辆", "不得向室外抛物", "应当遵守的其他社区文明行为规范"]⟩
theorem rule_bc323a212755_10 (e : Evidence) (k : Nat) (s : String) (h : check_bc323a212755_10.items[k]? = some s) :
    (review check_bc323a212755_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bc323a212755_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_bc323a212755_10 e k s h, applicable check_bc323a212755_10 e k s h⟩
example : probes check_bc323a212755_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十六条（节选）　经营者应当遵守下列经营文明行为规范：（一）文明经商、热情服务、礼貌待客；（二）诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费；（三）不得使用高音喇叭或者发出噪声等方式招揽顾客；（四）落实门前包保责任制，不得违反规定摆摊设点、店外经营；（五）不得私自占用公共停车泊位，不得在人行道、公共场地上设置隔离桩、地锁等设施；（六）应当遵守的其他经营文明行为规范。
逐项履行核对
-/
def check_bc323a212755_16 : Rule := ⟨.duty, "经营者应当遵守下列经营文明行为规范：", ["文明经商、热情服务、礼貌待客", "诚信经营，提供商品和服务应当明码标价，不得欺诈、诱骗、误导或者强迫消费", "不得使用高音喇叭或者发出噪声等方式招揽顾客", "落实门前包保责任制，不得违反规定摆摊设点、店外经营", "不得私自占用公共停车泊位，不得在人行道、公共场地上设置隔离桩、地锁等设施", "应当遵守的其他经营文明行为规范"]⟩
theorem rule_bc323a212755_16 (e : Evidence) (k : Nat) (s : String) (h : check_bc323a212755_16.items[k]? = some s) :
    (review check_bc323a212755_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bc323a212755_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_bc323a212755_16 e k s h, applicable check_bc323a212755_16 e k s h⟩
example : probes check_bc323a212755_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
