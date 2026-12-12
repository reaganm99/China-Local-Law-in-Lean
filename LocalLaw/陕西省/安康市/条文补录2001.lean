import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第九条（节选）　保护责任人应当履行以下责任：（一）保护历史文化街区的传统格局历史风貌、空间尺度和历史要素的完整性和原真性；（二）开展日常保护性管理和安全巡查，发现安全风险隐患、危害保护对象行为的，应当及时妥善处置并向相关主管部门报告；（三）做好消防安全、防洪排涝、日照通风、防腐、防虫害等工作；（四）法律、法规规定的其他责任。
清单义务适用
-/
def check_32044757cabb_9 : Rule := ⟨.duty, "保护责任人应当履行以下责任：", ["保护历史文化街区的传统格局历史风貌、空间尺度和历史要素的完整性和原真性", "开展日常保护性管理和安全巡查，发现安全风险隐患、危害保护对象行为的，应当及时妥善处置并向相关主管部门报告", "做好消防安全、防洪排涝、日照通风、防腐、防虫害等工作", "法律、法规规定的其他责任"]⟩
theorem rule_32044757cabb_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_32044757cabb_9.items[k]? = some s) (a : eligible e s) :
    review check_32044757cabb_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_32044757cabb_9 e k s h a
example : tests check_32044757cabb_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十四条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_3ecba978946f_54 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_3ecba978946f_54 (e : Evidence) (k : Nat) (s : String)
    (h : check_3ecba978946f_54.items[k]? = some s) (a : eligible e s) :
    review check_3ecba978946f_54 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3ecba978946f_54 e k s h a
example : tests check_3ecba978946f_54 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十五条（节选）　城市排水与污水处理设施维护运营单位应当履行以下职责：（一）按照有关行业技术标准和规范编制本单位排水与污水处理设施维护运营手册和应急预案，建立健全安全生产管理制度，加强对排水与污水处理设施的日常巡查、维修和养护，保障设施安全运行；（二）在汛前和汛期加强对城市广场、立交桥、隧道、涵洞、低洼地等易涝区域公共排水设施的巡查，及时排除隐患；（三）排水与污水处理设施发生设备、管道故障的，应当及时采取安全防护措施，同时报告住房和城乡建设主管部门；（四）定期清查废弃公共排水管线，及时处置存在安全隐患的废弃公共排水管线；（五）法律法规规定的其他职责。
清单义务适用
-/
def check_9aef9bf942a0_35 : Rule := ⟨.duty, "城市排水与污水处理设施维护运营单位应当履行以下职责：", ["按照有关行业技术标准和规范编制本单位排水与污水处理设施维护运营手册和应急预案，建立健全安全生产管理制度，加强对排水与污水处理设施的日常巡查、维修和养护，保障设施安全运行", "在汛前和汛期加强对城市广场、立交桥、隧道、涵洞、低洼地等易涝区域公共排水设施的巡查，及时排除隐患", "排水与污水处理设施发生设备、管道故障的，应当及时采取安全防护措施，同时报告住房和城乡建设主管部门", "定期清查废弃公共排水管线，及时处置存在安全隐患的废弃公共排水管线", "法律法规规定的其他职责"]⟩
theorem rule_9aef9bf942a0_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_9aef9bf942a0_35.items[k]? = some s) (a : eligible e s) :
    review check_9aef9bf942a0_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9aef9bf942a0_35 e k s h a
example : tests check_9aef9bf942a0_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十一条（节选）　申请设置大型户外广告设施的单位和个人，应当向县（市、区）城市管理行政主管部门提交下列材料：（一）设置申请书（含设置的区域、位置、形式、期限、现状图、设计图、效果图等）；（二）营业执照或者其他证明主体资格合法有效的文件；（三）载体使用权证明或与载体产权人签订的租赁使用合同；（四）设施制作说明、安全维护措施及安全责任承诺；（五）法律、法规规定的其他资料。
清单义务适用
-/
def check_551502af1f56_11 : Rule := ⟨.duty, "申请设置大型户外广告设施的单位和个人，应当向县（市、区）城市管理行政主管部门提交下列材料：", ["设置申请书（含设置的区域、位置、形式、期限、现状图、设计图、效果图等）", "营业执照或者其他证明主体资格合法有效的文件", "载体使用权证明或与载体产权人签订的租赁使用合同", "设施制作说明、安全维护措施及安全责任承诺", "法律、法规规定的其他资料"]⟩
theorem rule_551502af1f56_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_551502af1f56_11.items[k]? = some s) (a : eligible e s) :
    review check_551502af1f56_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_551502af1f56_11 e k s h a
example : tests check_551502af1f56_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
