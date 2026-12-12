import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第九条（节选）　旅游信息平台应当提供以下信息和服务：（一）公布旅游法律、法规、规章和有关旅游市场秩序监督管理措施；（二）提供景区景点、餐饮、住宿、交通、购物、娱乐以及游客流量预警、安全医疗急救等信息查询以及咨询服务；（三）公布旅游产品和服务质量等级及其诚信指导价；（四）公布旅游经营违法行为举报投诉渠道、举报奖励措施，以及旅游经营违法失信和联合惩戒信息；（五）提供旅游电子行程单填报和查询服务；（六）其他旅游市场秩序监督管理信息。
清单义务适用
-/
def check_21f5f5333ce7_9 : Rule := ⟨.duty, "旅游信息平台应当提供以下信息和服务：", ["公布旅游法律、法规、规章和有关旅游市场秩序监督管理措施", "提供景区景点、餐饮、住宿、交通、购物、娱乐以及游客流量预警、安全医疗急救等信息查询以及咨询服务", "公布旅游产品和服务质量等级及其诚信指导价", "公布旅游经营违法行为举报投诉渠道、举报奖励措施，以及旅游经营违法失信和联合惩戒信息", "提供旅游电子行程单填报和查询服务", "其他旅游市场秩序监督管理信息"]⟩
theorem rule_21f5f5333ce7_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_21f5f5333ce7_9.items[k]? = some s) (a : eligible e s) :
    review check_21f5f5333ce7_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_21f5f5333ce7_9 e k s h a
example : tests check_21f5f5333ce7_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十一条（节选）　旅行社与旅游者签订安排购物活动或者增加另行付费旅游项目的书面合同应当载明以下事项：（一）购物场所或者另行付费旅游项目名称、地址、标准、价格、停留时间、消费风险提示和违约责任等事项；（二）旅行社办理退货并垫付退货货款或者退还另行付费旅游项目费用的期限、联系人姓名及其联系电话号码、投诉举报电话号码；（三）法律、法规规定的其他内容。
清单义务适用
-/
def check_21f5f5333ce7_21 : Rule := ⟨.duty, "旅行社与旅游者签订安排购物活动或者增加另行付费旅游项目的书面合同应当载明以下事项：", ["购物场所或者另行付费旅游项目名称、地址、标准、价格、停留时间、消费风险提示和违约责任等事项", "旅行社办理退货并垫付退货货款或者退还另行付费旅游项目费用的期限、联系人姓名及其联系电话号码、投诉举报电话号码", "法律、法规规定的其他内容"]⟩
theorem rule_21f5f5333ce7_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_21f5f5333ce7_21.items[k]? = some s) (a : eligible e s) :
    review check_21f5f5333ce7_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_21f5f5333ce7_21 e k s h a
example : tests check_21f5f5333ce7_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十三条（节选）　景区景点经营者不得实施下列影响旅游者游览体验的行为：（一）在景区景点出入口设置强迫或者变相强迫旅游者进入的购物场所或者另行付费旅游项目；（二）在景区景点内圈地占点妨碍旅游者自由观光、摄影；（三）以营利为目的擅自为游览过程中的旅游者拍摄照片。
清单禁止适用
-/
def check_21f5f5333ce7_23 : Rule := ⟨.prohibition, "景区景点经营者不得实施下列影响旅游者游览体验的行为：", ["在景区景点出入口设置强迫或者变相强迫旅游者进入的购物场所或者另行付费旅游项目", "在景区景点内圈地占点妨碍旅游者自由观光、摄影", "以营利为目的擅自为游览过程中的旅游者拍摄照片"]⟩
theorem rule_21f5f5333ce7_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_21f5f5333ce7_23.items[k]? = some s) (a : eligible e s) :
    review check_21f5f5333ce7_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_21f5f5333ce7_23 e k s h a
example : tests check_21f5f5333ce7_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十三条（节选）　机动车排放检测机构应当按照国家和自治区规定的排放检验方法、技术规范进行检验，提供真实、准确的检验报告，不得有以下行为：（一）用其他车辆代替报检车辆上线检测；（二）减少被测气体的摄入量，或者稀释被测气体的浓度；（三）篡改检测限值、检测数据、被检车辆参数、大气环境参数、检测结果；（四）故意造成远程监控设备失效；（五）以临时更换机动车污染控制装置等方式通过机动车排放检验；（六）出具虚假排放检验报告；（七）其他弄虚作假的行为。
清单禁止适用
-/
def check_8c644459e7ab_13 : Rule := ⟨.prohibition, "机动车排放检测机构应当按照国家和自治区规定的排放检验方法、技术规范进行检验，提供真实、准确的检验报告，不得有以下行为：", ["用其他车辆代替报检车辆上线检测", "减少被测气体的摄入量，或者稀释被测气体的浓度", "篡改检测限值、检测数据、被检车辆参数、大气环境参数、检测结果", "故意造成远程监控设备失效", "以临时更换机动车污染控制装置等方式通过机动车排放检验", "出具虚假排放检验报告", "其他弄虚作假的行为"]⟩
theorem rule_8c644459e7ab_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_8c644459e7ab_13.items[k]? = some s) (a : eligible e s) :
    review check_8c644459e7ab_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_8c644459e7ab_13 e k s h a
example : tests check_8c644459e7ab_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
