import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十四条（节选）　在中小学校、幼儿园周边，不得进行下列建设活动：（一）周边五十米范围内，新建废弃物分类、收集、转运场所；（二）校门两侧五十米范围内，摆设流动摊点；（三）周边二百米范围内，开设互联网上网营业场所、游艺娱乐场所、彩票销售等影响正常教学秩序和中小学生、学龄前儿童身心健康的经营性场所；（四）周边五百米范围内，规划建设畜禽养殖场所和高噪音企业；（五）其他可能影响中小学校、幼儿园教学秩序和安全的规划建设活动。
清单禁止适用
-/
def check_27540e950a77_24 : Rule := ⟨.prohibition, "在中小学校、幼儿园周边，不得进行下列建设活动：", ["周边五十米范围内，新建废弃物分类、收集、转运场所", "校门两侧五十米范围内，摆设流动摊点", "周边二百米范围内，开设互联网上网营业场所、游艺娱乐场所、彩票销售等影响正常教学秩序和中小学生、学龄前儿童身心健康的经营性场所", "周边五百米范围内，规划建设畜禽养殖场所和高噪音企业", "其他可能影响中小学校、幼儿园教学秩序和安全的规划建设活动"]⟩
theorem rule_27540e950a77_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_27540e950a77_24.items[k]? = some s) (a : eligible e s) :
    review check_27540e950a77_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_27540e950a77_24 e k s h a
example : tests check_27540e950a77_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十七条（节选）　公共停车场建设应当符合以下规定：（一）设置交通标志，施划泊位、停泊方向等交通标线；（二）设置停车场出入口，对进出通道、停车场地进行地面硬化和防滑处理，保持地面坚实、平整；（三）配建通讯、消防、监控、通风、照明、排水等设备，并保持其正常运转；（四）设置新能源汽车充电设施或者预留安装条件，新能源充电桩及新能源专用停车泊位比例按照规定执行；（五）在出入口方便合理的位置设置残疾人车辆停车专用泊位和明显标志，配备无障碍设施；（六）立体化停车设施应当符合相关法律、法规要求和技术标准，与城市风貌相协调；（七）法律、法规的其他规定。
清单义务适用
-/
def check_7ae6a03363fe_17 : Rule := ⟨.duty, "公共停车场建设应当符合以下规定：", ["设置交通标志，施划泊位、停泊方向等交通标线", "设置停车场出入口，对进出通道、停车场地进行地面硬化和防滑处理，保持地面坚实、平整", "配建通讯、消防、监控、通风、照明、排水等设备，并保持其正常运转", "设置新能源汽车充电设施或者预留安装条件，新能源充电桩及新能源专用停车泊位比例按照规定执行", "在出入口方便合理的位置设置残疾人车辆停车专用泊位和明显标志，配备无障碍设施", "立体化停车设施应当符合相关法律、法规要求和技术标准，与城市风貌相协调", "法律、法规的其他规定"]⟩
theorem rule_7ae6a03363fe_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7ae6a03363fe_17.items[k]? = some s) (a : eligible e s) :
    review check_7ae6a03363fe_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7ae6a03363fe_17 e k s h a
example : tests check_7ae6a03363fe_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十一条（节选）　编制马颊河保护规划应当遵循以下原则：（一）符合濮阳市国民经济和社会发展规划，并与国土空间规划相衔接；（二）妥善处理生态环境保护、建设与当地经济社会发展以及居民生产生活的关系；（三）遵循自然规律，传承保护历史文化，兼顾绿化、景观、休闲等功能。
清单义务适用
-/
def check_64efa20cae60_11 : Rule := ⟨.duty, "编制马颊河保护规划应当遵循以下原则：", ["符合濮阳市国民经济和社会发展规划，并与国土空间规划相衔接", "妥善处理生态环境保护、建设与当地经济社会发展以及居民生产生活的关系", "遵循自然规律，传承保护历史文化，兼顾绿化、景观、休闲等功能"]⟩
theorem rule_64efa20cae60_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_64efa20cae60_11.items[k]? = some s) (a : eligible e s) :
    review check_64efa20cae60_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64efa20cae60_11 e k s h a
example : tests check_64efa20cae60_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十二条（节选）　马颊河保护规划应当包括以下内容：（一）生态环境保护和污染防治的目标、任务以及保障措施等；（二）马颊河保护重点区域的具体范围；（三）水污染防治及水工程设施、道路交通设施、市政管理设施等规划；（四）城镇排水与污水处理规划，合理确定城镇排水与污水处理设施建设标准，统筹安排排水与污水处理设施改造，明确雨水、污水分流改造实施计划、推进步骤和完成期限等；（五）湿地保护和生态林建设规划。
清单义务适用
-/
def check_64efa20cae60_12 : Rule := ⟨.duty, "马颊河保护规划应当包括以下内容：", ["生态环境保护和污染防治的目标、任务以及保障措施等", "马颊河保护重点区域的具体范围", "水污染防治及水工程设施、道路交通设施、市政管理设施等规划", "城镇排水与污水处理规划，合理确定城镇排水与污水处理设施建设标准，统筹安排排水与污水处理设施改造，明确雨水、污水分流改造实施计划、推进步骤和完成期限等", "湿地保护和生态林建设规划"]⟩
theorem rule_64efa20cae60_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_64efa20cae60_12.items[k]? = some s) (a : eligible e s) :
    review check_64efa20cae60_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64efa20cae60_12 e k s h a
example : tests check_64efa20cae60_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
