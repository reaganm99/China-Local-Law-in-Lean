import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十八条（节选）　供水单位应当依法取得取水许可证，并履行下列义务：（一）保障供水水量、水质、水压符合国家规定标准，安全稳定供水；（二）开展水质检测，并向水行政主管部门、疾病防控部门报告检测结果；（三）建立规范的供水档案和运营管理制度；（四）制定供水安全应急预案，报水行政主管部门备案；（五）公开供水水质、水价标准、服务指南等信息；（六）设立并公布供水事故抢修和服务电话；（七）建立供水服务质量投诉处理机制，及时妥善处理用水户反映的供水服务质量等问题，并向用水户反馈处理结果；（八）法律法规规定的其他义务。
清单义务适用
-/
def check_0f646405c291_18 : Rule := ⟨.duty, "供水单位应当依法取得取水许可证，并履行下列义务：", ["保障供水水量、水质、水压符合国家规定标准，安全稳定供水", "开展水质检测，并向水行政主管部门、疾病防控部门报告检测结果", "建立规范的供水档案和运营管理制度", "制定供水安全应急预案，报水行政主管部门备案", "公开供水水质、水价标准、服务指南等信息", "设立并公布供水事故抢修和服务电话", "建立供水服务质量投诉处理机制，及时妥善处理用水户反映的供水服务质量等问题，并向用水户反馈处理结果", "法律法规规定的其他义务"]⟩
theorem rule_0f646405c291_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f646405c291_18.items[k]? = some s) (a : eligible e s) :
    review check_0f646405c291_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f646405c291_18 e k s h a
example : tests check_0f646405c291_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第六条（节选）　安塞腰鼓项目保护单位应当履行以下职责：（一）制定并实施安塞腰鼓保护传承发展计划，定期向文化和旅游主管部门报告实施情况并接受监督；（二）挖掘、收集、整理安塞腰鼓相关的流派、代表性表演动作、鼓点节奏等资料，并建立数据库；（三）推荐代表性传承人；（四）为安塞腰鼓保护传承发展以及相关活动提供必要条件；（五）保护与安塞腰鼓有关的实物和场所；（六）开展安塞腰鼓的传承、传播、研究、展示、交流和利用活动；（七）其他依法应当履行的职责。
清单义务适用
-/
def check_dc808ef86621_6 : Rule := ⟨.duty, "安塞腰鼓项目保护单位应当履行以下职责：", ["制定并实施安塞腰鼓保护传承发展计划，定期向文化和旅游主管部门报告实施情况并接受监督", "挖掘、收集、整理安塞腰鼓相关的流派、代表性表演动作、鼓点节奏等资料，并建立数据库", "推荐代表性传承人", "为安塞腰鼓保护传承发展以及相关活动提供必要条件", "保护与安塞腰鼓有关的实物和场所", "开展安塞腰鼓的传承、传播、研究、展示、交流和利用活动", "其他依法应当履行的职责"]⟩
theorem rule_dc808ef86621_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_dc808ef86621_6.items[k]? = some s) (a : eligible e s) :
    review check_dc808ef86621_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dc808ef86621_6 e k s h a
example : tests check_dc808ef86621_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门应当公布以下延河流域水污染防治信息：（一）延河流域水污染防治规划；（二）延河水质和水污染分段监测数据；（三）重点排污单位的水污染物排放监测数据；（四）县（区）水污染物排放总量控制指标完成情况；（五）问询情况；（六）其他应当依法公开的信息。
清单义务适用
-/
def check_58458c5574c3_22 : Rule := ⟨.duty, "市、县（区）人民政府及其有关部门应当公布以下延河流域水污染防治信息：", ["延河流域水污染防治规划", "延河水质和水污染分段监测数据", "重点排污单位的水污染物排放监测数据", "县（区）水污染物排放总量控制指标完成情况", "问询情况", "其他应当依法公开的信息"]⟩
theorem rule_58458c5574c3_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_58458c5574c3_22.items[k]? = some s) (a : eligible e s) :
    review check_58458c5574c3_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_58458c5574c3_22 e k s h a
example : tests check_58458c5574c3_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十五条（节选）　禁止从事下列危害魏长城的活动：（一）取土、取沙、取石或者种植、采挖、放牧；（二）刻划、涂污，攀爬；（三）架设、安装与保护无关的设施设备，搭建临时建筑；（四）驾驶或者利用交通工具等跨越、碾压长城；（五）展示可能损坏长城的器具；（六）有组织地在未辟为参观游览区的长城段落举行活动；（七）挖掘沟渠、窑洞，修建坟墓；（八）在保护范围内倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；（九）法律法规禁止的其他活动。
清单禁止适用
-/
def check_e7cd2e14b1ae_15 : Rule := ⟨.prohibition, "禁止从事下列危害魏长城的活动：", ["取土、取沙、取石或者种植、采挖、放牧", "刻划、涂污，攀爬", "架设、安装与保护无关的设施设备，搭建临时建筑", "驾驶或者利用交通工具等跨越、碾压长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城段落举行活动", "挖掘沟渠、窑洞，修建坟墓", "在保护范围内倾倒垃圾、排放污水、丢弃危害长城安全的废弃物", "法律法规禁止的其他活动"]⟩
theorem rule_e7cd2e14b1ae_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7cd2e14b1ae_15.items[k]? = some s) (a : eligible e s) :
    review check_e7cd2e14b1ae_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e7cd2e14b1ae_15 e k s h a
example : tests check_e7cd2e14b1ae_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
