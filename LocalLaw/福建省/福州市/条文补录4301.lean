import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第十八条（节选）　志愿者享有下列权利：（一）自愿参加或者退出志愿服务组织；（二）自主选择参加志愿服务活动；（三）获得所参与志愿服务活动真实、准确、完整的信息；（四）获得从事志愿服务活动所必要的物质条件和安全保障；（五）获得志愿服务所需的知识和技能培训；（六）对志愿服务活动提出建议，对志愿服务组织进行监督；（七）自身遇到困难时优先获得志愿服务；（八）法律法规规定的其他权利。
逐项权利核对
-/
def check_7493a0f21be0_18 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿参加或者退出志愿服务组织", "自主选择参加志愿服务活动", "获得所参与志愿服务活动真实、准确、完整的信息", "获得从事志愿服务活动所必要的物质条件和安全保障", "获得志愿服务所需的知识和技能培训", "对志愿服务活动提出建议，对志愿服务组织进行监督", "自身遇到困难时优先获得志愿服务", "法律法规规定的其他权利"]⟩
theorem rule_7493a0f21be0_18 (e : Evidence) (k : Nat) (s : String) (h : check_7493a0f21be0_18.items[k]? = some s) :
    (review check_7493a0f21be0_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7493a0f21be0_18 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7493a0f21be0_18 e k s h, applicable check_7493a0f21be0_18 e k s h⟩
example : probes check_7493a0f21be0_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十条（节选）　公民应当自觉遵守下列文明行为基本规范：（一）热爱祖国，遵纪守法，维护国家和公共利益；（二）遵守社会公德，遵循市民公约、乡规民约、行业规章、团体章程、学生守则等社会规范；（三）恪守职业道德，诚实守信，爱岗敬业；（四）崇尚科学，移风易俗，反对封建迷信，摒弃陈规陋习；（五）保护生态环境；（六）传承家庭美德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结。
逐项履行核对
-/
def check_f90cb62a7e56_10 : Rule := ⟨.duty, "公民应当自觉遵守下列文明行为基本规范：", ["热爱祖国，遵纪守法，维护国家和公共利益", "遵守社会公德，遵循市民公约、乡规民约、行业规章、团体章程、学生守则等社会规范", "恪守职业道德，诚实守信，爱岗敬业", "崇尚科学，移风易俗，反对封建迷信，摒弃陈规陋习", "保护生态环境", "传承家庭美德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结"]⟩
theorem rule_f90cb62a7e56_10 (e : Evidence) (k : Nat) (s : String) (h : check_f90cb62a7e56_10.items[k]? = some s) :
    (review check_f90cb62a7e56_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f90cb62a7e56_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f90cb62a7e56_10 e k s h, applicable check_f90cb62a7e56_10 e k s h⟩
example : probes check_f90cb62a7e56_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十三条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）按照交通信号指示通行，主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；（二）驾驶车辆时不拨打接听手持电话，不违反规定使用灯光，规范有序停放车辆，不妨碍他人通行，不占用盲道；（三）驾驶机动车，遇前方排队或者缓慢行驶，自觉排队等候，行经人行横道或者积水路段，主动减速通行，遇行人正在通过人行横道，应当停车让行；（四）驾驶非机动车，应当在规定车道行驶，不逆向、超速行驶，不违规载人载物；（五）使用共享车辆应当遵守服务协议约定，有序停放，不损毁、侵占共享车辆；（六）乘坐公共交通工具时，有序上下，文明礼让，不抢占座位，不大声喧哗、进食和打闹，不影响驾驶员正常安全行车；（七）法律、法规规定的其他交通文明行为规范。
逐项履行核对
-/
def check_f90cb62a7e56_13 : Rule := ⟨.duty, "公民应当自觉遵守下列交通文明行为规范：", ["按照交通信号指示通行，主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆", "驾驶车辆时不拨打接听手持电话，不违反规定使用灯光，规范有序停放车辆，不妨碍他人通行，不占用盲道", "驾驶机动车，遇前方排队或者缓慢行驶，自觉排队等候，行经人行横道或者积水路段，主动减速通行，遇行人正在通过人行横道，应当停车让行", "驾驶非机动车，应当在规定车道行驶，不逆向、超速行驶，不违规载人载物", "使用共享车辆应当遵守服务协议约定，有序停放，不损毁、侵占共享车辆", "乘坐公共交通工具时，有序上下，文明礼让，不抢占座位，不大声喧哗、进食和打闹，不影响驾驶员正常安全行车", "法律、法规规定的其他交通文明行为规范"]⟩
theorem rule_f90cb62a7e56_13 (e : Evidence) (k : Nat) (s : String) (h : check_f90cb62a7e56_13.items[k]? = some s) :
    (review check_f90cb62a7e56_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f90cb62a7e56_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f90cb62a7e56_13 e k s h, applicable check_f90cb62a7e56_13 e k s h⟩
example : probes check_f90cb62a7e56_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十四条（节选）　公民应当自觉遵守下列社区公共文明行为规范：（一）邻里之间互谦互让，相互尊重文化习俗，和谐友善相处；（二）爱惜共用设施设备，不侵占共用部位；（三）在指定场所有序停放电动自行车，不违规布设电动自行车充电装置；（四）不占用、堵塞、封闭疏散通道、安全出口或者消防车通道；（五）不在公共空间堆放、吊挂物品，不从建筑物内向外抛掷物品；（六）室内进行装修装饰作业不干扰周边居民正常生活；（七）法律、法规规定的其他社区公共文明行为规范。
逐项履行核对
-/
def check_f90cb62a7e56_14 : Rule := ⟨.duty, "公民应当自觉遵守下列社区公共文明行为规范：", ["邻里之间互谦互让，相互尊重文化习俗，和谐友善相处", "爱惜共用设施设备，不侵占共用部位", "在指定场所有序停放电动自行车，不违规布设电动自行车充电装置", "不占用、堵塞、封闭疏散通道、安全出口或者消防车通道", "不在公共空间堆放、吊挂物品，不从建筑物内向外抛掷物品", "室内进行装修装饰作业不干扰周边居民正常生活", "法律、法规规定的其他社区公共文明行为规范"]⟩
theorem rule_f90cb62a7e56_14 (e : Evidence) (k : Nat) (s : String) (h : check_f90cb62a7e56_14.items[k]? = some s) :
    (review check_f90cb62a7e56_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f90cb62a7e56_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f90cb62a7e56_14 e k s h, applicable check_f90cb62a7e56_14 e k s h⟩
example : probes check_f90cb62a7e56_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十五条（节选）　国家机关工作人员在执行公务活动中，应当自觉遵守下列文明行为规范：（一）着装整洁规范；（二）平等对待服务对象；（三）使用文明规范用语，语气平和，态度和蔼；（四）按照规定主动出示工作证件或者其他执行公务证件，亮明身份；（五）不拒绝、不推诿属于职责范围内的事项；（六）法律、法规规定的其他文明行为规范。
逐项履行核对
-/
def check_f90cb62a7e56_15 : Rule := ⟨.duty, "国家机关工作人员在执行公务活动中，应当自觉遵守下列文明行为规范：", ["着装整洁规范", "平等对待服务对象", "使用文明规范用语，语气平和，态度和蔼", "按照规定主动出示工作证件或者其他执行公务证件，亮明身份", "不拒绝、不推诿属于职责范围内的事项", "法律、法规规定的其他文明行为规范"]⟩
theorem rule_f90cb62a7e56_15 (e : Evidence) (k : Nat) (s : String) (h : check_f90cb62a7e56_15.items[k]? = some s) :
    (review check_f90cb62a7e56_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f90cb62a7e56_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f90cb62a7e56_15 e k s h, applicable check_f90cb62a7e56_15 e k s h⟩
example : probes check_f90cb62a7e56_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十七条（节选）　任何单位和个人不得在城市噪声敏感建筑物集中区域实施下列行为：（一）在商业经营场所外安装、使用音响器材播放音乐和广告等，采用音响器材沿街叫买叫卖招揽顾客，在夜市摊点高声喧哗；（二）在午、夜间从事产生噪声扰民的室内装修、制作家具、室外修缮、货物装卸等活动；（三）在午、夜间进行产生环境噪声污染、影响周边居民正常休息的体育锻炼和播放音乐、吹奏乐器、歌咏等活动；（四）饲养动物产生噪声干扰他人正常休息、生活；（五）其他产生环境噪声污染的行为。
逐项禁令核对
-/
def check_64e94754a8af_17 : Rule := ⟨.prohibition, "任何单位和个人不得在城市噪声敏感建筑物集中区域实施下列行为：", ["在商业经营场所外安装、使用音响器材播放音乐和广告等，采用音响器材沿街叫买叫卖招揽顾客，在夜市摊点高声喧哗", "在午、夜间从事产生噪声扰民的室内装修、制作家具、室外修缮、货物装卸等活动", "在午、夜间进行产生环境噪声污染、影响周边居民正常休息的体育锻炼和播放音乐、吹奏乐器、歌咏等活动", "饲养动物产生噪声干扰他人正常休息、生活", "其他产生环境噪声污染的行为"]⟩
theorem rule_64e94754a8af_17 (e : Evidence) (k : Nat) (s : String) (h : check_64e94754a8af_17.items[k]? = some s) :
    (review check_64e94754a8af_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64e94754a8af_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_64e94754a8af_17 e k s h, applicable check_64e94754a8af_17 e k s h⟩
example : probes check_64e94754a8af_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十一条（节选）　市商务行政主管部门应当对闽菜技艺保护名录项目，采取下列保护措施：（一）对濒临失传的品种和技艺采用文字和数字化等方式进行抢救，对已失传的品种和技艺进行补救或者发掘；（二）收集整理资料，并登记、建档；（三）鼓励、支持开展带徒、传艺、交流等活动；（四）鼓励、支持申报非物质文化遗产代表性名录项目。
逐项履行核对
-/
def check_00618cc66b09_11 : Rule := ⟨.duty, "市商务行政主管部门应当对闽菜技艺保护名录项目，采取下列保护措施：", ["对濒临失传的品种和技艺采用文字和数字化等方式进行抢救，对已失传的品种和技艺进行补救或者发掘", "收集整理资料，并登记、建档", "鼓励、支持开展带徒、传艺、交流等活动", "鼓励、支持申报非物质文化遗产代表性名录项目"]⟩
theorem rule_00618cc66b09_11 (e : Evidence) (k : Nat) (s : String) (h : check_00618cc66b09_11.items[k]? = some s) :
    (review check_00618cc66b09_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_00618cc66b09_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_00618cc66b09_11 e k s h, applicable check_00618cc66b09_11 e k s h⟩
example : probes check_00618cc66b09_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
