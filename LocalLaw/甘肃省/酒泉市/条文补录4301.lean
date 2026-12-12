import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十三条（节选）　在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业管理所必需的其他资料。
逐项履行核对
-/
def check_a0ee6a018fa7_23 : Rule := ⟨.duty, "在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业管理所必需的其他资料"]⟩
theorem rule_a0ee6a018fa7_23 (e : Evidence) (k : Nat) (s : String) (h : check_a0ee6a018fa7_23.items[k]? = some s) :
    (review check_a0ee6a018fa7_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a0ee6a018fa7_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a0ee6a018fa7_23 e k s h, applicable check_a0ee6a018fa7_23 e k s h⟩
example : probes check_a0ee6a018fa7_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第八条（节选）　公民应当维护公共秩序，自觉遵守下列规范：（一）文明使用公共设施，不侵占、损毁或者以不当方式使用；（二）在公共场所着装得体、举止文明，不吸烟、不大声喧哗、不酗酒滋事，使用电子设备时保持静音或者控制外放音量；（三）开展娱乐健身、商业宣传、网络直播等活动应当合理使用场地、设施，使用音响器材时不影响他人正常生活，不在人员密集区进行妨碍他人安全的健身活动；（四）参加集会和观看文艺演出、体育比赛、各类展览时，服从现场管理，不影响他人和公共秩序；（五）履行监护责任，避免被监护人在公共场所影响他人；（六）乘坐电梯、购买商品、等候服务时，自觉排队，不插队抢先；（七）进行施工作业时，加强现场管理、控制作业时间，防止扬尘、噪声扰民；（八）遇到突发事件，服从现场指挥，积极配合各项应急处置措施，不聚集、围观、起哄或恶意传播网络视频和照片；（九）禁止高空抛物，防止高空坠物；（十）法律、法规的其他规定。
逐项履行核对
-/
def check_59343dd7948c_8 : Rule := ⟨.duty, "公民应当维护公共秩序，自觉遵守下列规范：", ["文明使用公共设施，不侵占、损毁或者以不当方式使用", "在公共场所着装得体、举止文明，不吸烟、不大声喧哗、不酗酒滋事，使用电子设备时保持静音或者控制外放音量", "开展娱乐健身、商业宣传、网络直播等活动应当合理使用场地、设施，使用音响器材时不影响他人正常生活，不在人员密集区进行妨碍他人安全的健身活动", "参加集会和观看文艺演出、体育比赛、各类展览时，服从现场管理，不影响他人和公共秩序", "履行监护责任，避免被监护人在公共场所影响他人", "乘坐电梯、购买商品、等候服务时，自觉排队，不插队抢先", "进行施工作业时，加强现场管理、控制作业时间，防止扬尘、噪声扰民", "遇到突发事件，服从现场指挥，积极配合各项应急处置措施，不聚集、围观、起哄或恶意传播网络视频和照片", "禁止高空抛物，防止高空坠物", "法律、法规的其他规定"]⟩
theorem rule_59343dd7948c_8 (e : Evidence) (k : Nat) (s : String) (h : check_59343dd7948c_8.items[k]? = some s) :
    (review check_59343dd7948c_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59343dd7948c_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_59343dd7948c_8 e k s h, applicable check_59343dd7948c_8 e k s h⟩
example : probes check_59343dd7948c_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十一条（节选）　公民应当文明旅游，自觉遵守下列规范：（一）遵守旅游管理规定，尊重当地历史文化传统和风俗习惯；（二）遵守景区景点秩序，服从引导和管理，不得有危及他人以及自身人身财产安全的行为；（三）遵守参观礼仪规范，爱护英雄烈士纪念设施，不得有损害纪念英雄烈士环境和氛围的行为；（四）遵守旅游景区规章制度，自觉抵制不文明旅游行为，不破坏、毁损公共设施、旅游资源和文物古迹；（五）法律、法规的其他规定。
逐项履行核对
-/
def check_59343dd7948c_11 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列规范：", ["遵守旅游管理规定，尊重当地历史文化传统和风俗习惯", "遵守景区景点秩序，服从引导和管理，不得有危及他人以及自身人身财产安全的行为", "遵守参观礼仪规范，爱护英雄烈士纪念设施，不得有损害纪念英雄烈士环境和氛围的行为", "遵守旅游景区规章制度，自觉抵制不文明旅游行为，不破坏、毁损公共设施、旅游资源和文物古迹", "法律、法规的其他规定"]⟩
theorem rule_59343dd7948c_11 (e : Evidence) (k : Nat) (s : String) (h : check_59343dd7948c_11.items[k]? = some s) :
    (review check_59343dd7948c_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59343dd7948c_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_59343dd7948c_11 e k s h, applicable check_59343dd7948c_11 e k s h⟩
example : probes check_59343dd7948c_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十三条（节选）　公民应当用良好家风涵育道德品行，自觉遵守下列规范：（一）尊老爱幼，孝老爱亲，传承良好家风家教；（二）家庭成员之间互敬互爱、平等相待、勤俭持家、和谐相处；（三）夫妻和睦，忠诚友善，禁止家庭暴力；（四）履行监护责任，重视言传身教，以健康的思想、品行和适当的方法教育未成年人，注重未成年人隐私和个人信息保护。
逐项履行核对
-/
def check_59343dd7948c_13 : Rule := ⟨.duty, "公民应当用良好家风涵育道德品行，自觉遵守下列规范：", ["尊老爱幼，孝老爱亲，传承良好家风家教", "家庭成员之间互敬互爱、平等相待、勤俭持家、和谐相处", "夫妻和睦，忠诚友善，禁止家庭暴力", "履行监护责任，重视言传身教，以健康的思想、品行和适当的方法教育未成年人，注重未成年人隐私和个人信息保护"]⟩
theorem rule_59343dd7948c_13 (e : Evidence) (k : Nat) (s : String) (h : check_59343dd7948c_13.items[k]? = some s) :
    (review check_59343dd7948c_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59343dd7948c_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_59343dd7948c_13 e k s h, applicable check_59343dd7948c_13 e k s h⟩
example : probes check_59343dd7948c_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十四条（节选）　公民应当诚实守信，自觉遵守下列规范：（一）遵循诚信原则，信守约定、自觉履行义务；（二）秉承言行一致，讲究信用、自觉践行承诺；（三）善意行使权利，不诈不欺，尊重他人利益和社会利益。
逐项履行核对
-/
def check_59343dd7948c_14 : Rule := ⟨.duty, "公民应当诚实守信，自觉遵守下列规范：", ["遵循诚信原则，信守约定、自觉履行义务", "秉承言行一致，讲究信用、自觉践行承诺", "善意行使权利，不诈不欺，尊重他人利益和社会利益"]⟩
theorem rule_59343dd7948c_14 (e : Evidence) (k : Nat) (s : String) (h : check_59343dd7948c_14.items[k]? = some s) :
    (review check_59343dd7948c_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59343dd7948c_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_59343dd7948c_14 e k s h, applicable check_59343dd7948c_14 e k s h⟩
example : probes check_59343dd7948c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十七条（节选）　公民应当主动参与网络文明建设，自觉遵守下列规范：（一）坚持文明办网、文明用网、文明上网、文明兴网，不利用网络和相关信息技术侵害国家利益、社会公共利益和他人合法权益，不擅自泄露他人隐私和信息；（二）自觉抵制在网上拜金、炫富、扮丑、猎奇等不良风气，积极举报互联网违法和不良信息；（三）养成科学文明上网习惯，自觉抵制网络不文明行为，文明互动、理性表达，不制作、复制、发布、传播色情低俗、网络谣言等虚假有害信息。
逐项履行核对
-/
def check_59343dd7948c_17 : Rule := ⟨.duty, "公民应当主动参与网络文明建设，自觉遵守下列规范：", ["坚持文明办网、文明用网、文明上网、文明兴网，不利用网络和相关信息技术侵害国家利益、社会公共利益和他人合法权益，不擅自泄露他人隐私和信息", "自觉抵制在网上拜金、炫富、扮丑、猎奇等不良风气，积极举报互联网违法和不良信息", "养成科学文明上网习惯，自觉抵制网络不文明行为，文明互动、理性表达，不制作、复制、发布、传播色情低俗、网络谣言等虚假有害信息"]⟩
theorem rule_59343dd7948c_17 (e : Evidence) (k : Nat) (s : String) (h : check_59343dd7948c_17.items[k]? = some s) :
    (review check_59343dd7948c_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_59343dd7948c_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_59343dd7948c_17 e k s h, applicable check_59343dd7948c_17 e k s h⟩
example : probes check_59343dd7948c_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十三条（节选）　任何单位和个人不得对电动车实施下列行为：（一）加装、改装电动机和蓄电池或者更换不符合国家标准的电动机和蓄电池等动力装置；（二）改装、拆除电动车限速装置或者拆除电动自行车脚踏骑行设备、车速提示音装置；（三）加装或者改装灯光、车厢、遮雨（阳）篷、座位等影响通行安全的装置；（四）擅自喷涂、安装、使用特种车辆专用或者与其相类似的标志图案、警报器、标志灯具；（五）其他拼装、加装、改装的行为。
逐项禁令核对
-/
def check_dd769864939c_13 : Rule := ⟨.prohibition, "任何单位和个人不得对电动车实施下列行为：", ["加装、改装电动机和蓄电池或者更换不符合国家标准的电动机和蓄电池等动力装置", "改装、拆除电动车限速装置或者拆除电动自行车脚踏骑行设备、车速提示音装置", "加装或者改装灯光、车厢、遮雨（阳）篷、座位等影响通行安全的装置", "擅自喷涂、安装、使用特种车辆专用或者与其相类似的标志图案、警报器、标志灯具", "其他拼装、加装、改装的行为"]⟩
theorem rule_dd769864939c_13 (e : Evidence) (k : Nat) (s : String) (h : check_dd769864939c_13.items[k]? = some s) :
    (review check_dd769864939c_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dd769864939c_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_dd769864939c_13 e k s h, applicable check_dd769864939c_13 e k s h⟩
example : probes check_dd769864939c_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十七条（节选）　禁止在饮用水水源一级保护区内从事下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；（三）丢弃和掩埋动物尸体；（四）采石、采砂、取土；（五）集训、露营、野炊；（六）洗刷车辆、农机农具、衣物和其他器具；（七）法律、法规和本条例禁止的其他行为。
逐项禁令核对
-/
def check_0d34ae0a35ec_17 : Rule := ⟨.prohibition, "禁止在饮用水水源一级保护区内从事下列活动：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动", "丢弃和掩埋动物尸体", "采石、采砂、取土", "集训、露营、野炊", "洗刷车辆、农机农具、衣物和其他器具", "法律、法规和本条例禁止的其他行为"]⟩
theorem rule_0d34ae0a35ec_17 (e : Evidence) (k : Nat) (s : String) (h : check_0d34ae0a35ec_17.items[k]? = some s) :
    (review check_0d34ae0a35ec_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d34ae0a35ec_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0d34ae0a35ec_17 e k s h, applicable check_0d34ae0a35ec_17 e k s h⟩
example : probes check_0d34ae0a35ec_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
