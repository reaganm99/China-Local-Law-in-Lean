import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）查询停止供水原因、恢复供水时间；（五）对供水服务有异议的，可以向供水单位或者城市供水行政主管部门投诉；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_08883c70dd4b_40 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "查询停止供水原因、恢复供水时间", "对供水服务有异议的，可以向供水单位或者城市供水行政主管部门投诉", "法律、法规规定的其他权利"]⟩
theorem rule_08883c70dd4b_40 (e : Evidence) (k : Nat) (s : String) (h : check_08883c70dd4b_40.items[k]? = some s) :
    (review check_08883c70dd4b_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_08883c70dd4b_40 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_08883c70dd4b_40 e k s h, applicable check_08883c70dd4b_40 e k s h⟩
example : probes check_08883c70dd4b_40 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十条（节选）　公民应当维护公共场所秩序，爱护公共设施，自觉遵守下列文明行为规范：（一）着装整洁得体，言行举止文明，不大声喧哗，不使用低俗语言，不争吵谩骂，不在公共座椅上躺卧；（二）等候服务依次排队，有序礼让；（三）乘坐电梯先下后上，上下楼梯靠右侧通行；（四）开展娱乐、健身、宣传、经营等活动，合理选择场地、时间，合理使用设施、设备，控制音量，避免干扰他人；（五）观看赛事、演出等活动，爱护场馆设施，遵守场馆秩序，服从现场管理，保持现场整洁；（六）操控无人机等智能设备遵守相关规定，不危害公共安全，不损害他人合法权益；（七）遇到突发事件时，服从现场管理人员指挥和安排，配合应急处置措施；（八）其他维护公共场所秩序的文明行为规范。
逐项履行核对
-/
def check_a072fd6734b9_10 : Rule := ⟨.duty, "公民应当维护公共场所秩序，爱护公共设施，自觉遵守下列文明行为规范：", ["着装整洁得体，言行举止文明，不大声喧哗，不使用低俗语言，不争吵谩骂，不在公共座椅上躺卧", "等候服务依次排队，有序礼让", "乘坐电梯先下后上，上下楼梯靠右侧通行", "开展娱乐、健身、宣传、经营等活动，合理选择场地、时间，合理使用设施、设备，控制音量，避免干扰他人", "观看赛事、演出等活动，爱护场馆设施，遵守场馆秩序，服从现场管理，保持现场整洁", "操控无人机等智能设备遵守相关规定，不危害公共安全，不损害他人合法权益", "遇到突发事件时，服从现场管理人员指挥和安排，配合应急处置措施", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_a072fd6734b9_10 (e : Evidence) (k : Nat) (s : String) (h : check_a072fd6734b9_10.items[k]? = some s) :
    (review check_a072fd6734b9_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a072fd6734b9_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a072fd6734b9_10 e k s h, applicable check_a072fd6734b9_10 e k s h⟩
example : probes check_a072fd6734b9_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十五条（节选）　公民应当践行家庭美德，培育、传承和弘扬良好家风，营造和谐家庭氛围，自觉遵守下列文明行为规范：（一）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（二）夫妻和睦，平等相待；（三）关爱未成年人健康成长，培养文明行为习惯；（四）家庭成员互相关爱、互相扶持，不虐待、遗弃；（五）其他家庭文明行为规范。
逐项履行核对
-/
def check_a072fd6734b9_15 : Rule := ⟨.duty, "公民应当践行家庭美德，培育、传承和弘扬良好家风，营造和谐家庭氛围，自觉遵守下列文明行为规范：", ["尊敬长辈，关心照料老年人，给予老年人精神慰藉", "夫妻和睦，平等相待", "关爱未成年人健康成长，培养文明行为习惯", "家庭成员互相关爱、互相扶持，不虐待、遗弃", "其他家庭文明行为规范"]⟩
theorem rule_a072fd6734b9_15 (e : Evidence) (k : Nat) (s : String) (h : check_a072fd6734b9_15.items[k]? = some s) :
    (review check_a072fd6734b9_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a072fd6734b9_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a072fd6734b9_15 e k s h, applicable check_a072fd6734b9_15 e k s h⟩
example : probes check_a072fd6734b9_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十六条（节选）　公民应当文明旅游，自觉遵守下列文明行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）尊敬历史人物，崇尚、学习、捍卫英雄烈士，不从事有损纪念英雄烈士环境和氛围的活动，不破坏、污损英雄烈士纪念设施；（三）爱护文物古迹、风景名胜等文化旅游资源；（四）服从景区景点管理，爱护景区景点公共设施；（五）其他文明旅游的行为规范。
逐项履行核对
-/
def check_a072fd6734b9_16 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列文明行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "尊敬历史人物，崇尚、学习、捍卫英雄烈士，不从事有损纪念英雄烈士环境和氛围的活动，不破坏、污损英雄烈士纪念设施", "爱护文物古迹、风景名胜等文化旅游资源", "服从景区景点管理，爱护景区景点公共设施", "其他文明旅游的行为规范"]⟩
theorem rule_a072fd6734b9_16 (e : Evidence) (k : Nat) (s : String) (h : check_a072fd6734b9_16.items[k]? = some s) :
    (review check_a072fd6734b9_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a072fd6734b9_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a072fd6734b9_16 e k s h, applicable check_a072fd6734b9_16 e k s h⟩
example : probes check_a072fd6734b9_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十七条（节选）　公民应当文明使用网络，自觉遵守下列文明行为规范：（一）文明互动，理性表达，不编造、发布、传播虚假信息或者其他未经证实的信息；（二）自觉抵制恐怖、暴力、色情、低俗等有害身心健康的不良信息；（三）尊重他人权利，拒绝网络暴力；（四）其他维护网络文明的行为规范。
逐项履行核对
-/
def check_a072fd6734b9_17 : Rule := ⟨.duty, "公民应当文明使用网络，自觉遵守下列文明行为规范：", ["文明互动，理性表达，不编造、发布、传播虚假信息或者其他未经证实的信息", "自觉抵制恐怖、暴力、色情、低俗等有害身心健康的不良信息", "尊重他人权利，拒绝网络暴力", "其他维护网络文明的行为规范"]⟩
theorem rule_a072fd6734b9_17 (e : Evidence) (k : Nat) (s : String) (h : check_a072fd6734b9_17.items[k]? = some s) :
    (review check_a072fd6734b9_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a072fd6734b9_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a072fd6734b9_17 e k s h, applicable check_a072fd6734b9_17 e k s h⟩
example : probes check_a072fd6734b9_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十七条（节选）　建设单位应当在现场查验二十日前向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备清单及其安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业服务用房相关资料；（五）业主名册；（六）承接查验所必需的其他资料。
逐项履行核对
-/
def check_56d1cfab6dd6_37 : Rule := ⟨.duty, "建设单位应当在现场查验二十日前向物业服务人移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备清单及其安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业服务用房相关资料", "业主名册", "承接查验所必需的其他资料"]⟩
theorem rule_56d1cfab6dd6_37 (e : Evidence) (k : Nat) (s : String) (h : check_56d1cfab6dd6_37.items[k]? = some s) :
    (review check_56d1cfab6dd6_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_56d1cfab6dd6_37 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_56d1cfab6dd6_37 e k s h, applicable check_56d1cfab6dd6_37 e k s h⟩
example : probes check_56d1cfab6dd6_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
