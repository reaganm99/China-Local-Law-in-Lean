import Std

/- 《天津市公共消防设施管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-11-09
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
-/

namespace LocalLaw.«天津市».«本级».«天津市公共消防设施管理条例»

/- 原文
第一条　为了加强公共消防设施管理，提高城乡抗御火灾和其他灾害事故的能力，保护人身、财产安全，维护公共安全，服务韧性安全城市建设，保障经济社会高质量发展，根据《中华人民共和国消防法》和《天津市消防条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：保护人身财产安全、维护公共安全、服务韧性安全城市建设。 -/
def article1Rule : String → Bool
  | "保护人身财产安全" => true
  | "维护公共安全" => true
  | "服务韧性安全城市建设" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "服务韧性安全城市建设" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide

/- 原文
第二条　本市行政区域内下列公共消防设施的规划、建设、使用和维护适用本条例：
（一）消防站、消防指挥中心；
（二）消防通信指挥系统、火警信号传输线路、消防指挥调度通信线路等消防通信设施；
（三）市政消火栓、消防水池、消防取水平台（码头）、消防供水管网等消防供水设施；
（四）消防车通道；
（五）其他公共消防设施。
-/

/- 规划建设使用维护适用本条例。同时满足以下条件，按参数顺序：本市行政区域、公共消防设施、规划建设使用或维护。 -/
def article2Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article2Boundary : article2Rule false true true = false := by decide
example : article2Rule true true true = true := by decide
example : article2Rule false true true ≠ true := by decide

/- 原文
第七条　乡镇人民政府、街道办事处应当将保护公共消防设施纳入消防安全网格化管理内容，对本辖区内公共消防设施实施定期排查和日常巡查，及时发现埋压、圈占、遮挡消火栓或者占用、堵塞、封闭消防车通道等消防安全隐患，对检查发现或者群众举报、投诉的消防安全隐患进行核查处理。
-/

/- 启动安全隐患核查处理。任一情形触发以下条件，按参数顺序：检查发现、群众举报、群众投诉。 -/
def article7Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 || condition2 || condition3
theorem article7Boundary : article7Rule false false false = false := by decide
example : article7Rule true false false = true := by decide
example : article7Rule false false false ≠ true := by decide

/- 原文
第八条　本市加强智慧消防建设，鼓励将物联网、云计算、大数据以及人工智能等现代信息技术运用于公共消防设施的建设和管理，支持智能消防装备的研发和使用，提升火灾预防、火灾扑救和应急救援数字化管理水平。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：物联网、云计算、大数据、人工智能。 -/
def article8Rule : String → Bool
  | "物联网" => true
  | "云计算" => true
  | "大数据" => true
  | "人工智能" => true
  | _ => false
theorem article8Boundary : article8Rule "其他未列事项" = false := by decide
example : article8Rule "人工智能" = true := by decide
example : article8Rule "其他未列事项" ≠ true := by decide

/- 原文
第十条　本市建立健全区域公共消防设施协同工作机制，协同推进京津冀城乡公共消防设施信息互通、资源共享，加强一体化消防救援，推动京津冀消防工作协同发展。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：信息互通、资源共享、一体化消防救援。 -/
def article10Rule : String → Bool
  | "信息互通" => true
  | "资源共享" => true
  | "一体化消防救援" => true
  | _ => false
theorem article10Boundary : article10Rule "其他未列事项" = false := by decide
example : article10Rule "一体化消防救援" = true := by decide
example : article10Rule "其他未列事项" ≠ true := by decide

/- 原文
第三十条　公安、城市管理、交通运输等部门应当将公路和城市道路等限高限宽设施的位置权属信息与消防救援机构数据交换和共享，对违规设置的限高限宽设施依法处置。
区交通运输主管部门或者乡镇人民政府应当将其批准的乡道、村道上的限高限宽设施信息通报当地消防救援机构。
公路和城乡道路限高限宽等设施的设置单位或者道路管理单位应当制定并落实保障灾害发生后消防车能够顺畅通过的应急措施。
-/

/- 向当地消防救援机构通报设施信息。同时满足以下条件，按参数顺序：乡道或村道、区交通主管部门或乡镇政府批准。 -/
def article30Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article30Boundary : article30Rule false true = false := by decide
example : article30Rule true true = true := by decide
example : article30Rule false true ≠ true := by decide

/- 原文
第三十一条　工业园区、物流园区、大型商业综合体以及重大建设项目等，应当配套规划建设相关的公共消防设施。
建设工程的建设单位应当按照相关规定保障消防站、消防供水、消防车通道等公共消防设施的配套建设。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：工业园区、物流园区、大型商业综合体、重大建设项目。 -/
def article31Rule : String → Bool
  | "工业园区" => true
  | "物流园区" => true
  | "大型商业综合体" => true
  | "重大建设项目" => true
  | _ => false
theorem article31Boundary : article31Rule "其他未列事项" = false := by decide
example : article31Rule "重大建设项目" = true := by decide
example : article31Rule "其他未列事项" ≠ true := by decide

/- 原文
第三十三条　隧道、设有危险化学品运输车辆和大型客货运输车辆专用停车区的高速公路服务区，应当配置与灭火救援相适应的消防装备和消防器材。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：隧道、设条文所指专用停车区的高速服务区。 -/
def article33Rule : String → Bool
  | "隧道" => true
  | "设条文所指专用停车区的高速服务区" => true
  | _ => false
theorem article33Boundary : article33Rule "其他未列事项" = false := by decide
example : article33Rule "设条文所指专用停车区的高速服务区" = true := by decide
example : article33Rule "其他未列事项" ≠ true := by decide

/- 原文
第三十七条　各级人民政府及其有关部门和消防救援机构未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员，依法给予处分。
-/

/- 依法处分责任人员。同时满足以下条件，按参数顺序：未履行职责、情节严重、当事人负有责任。 -/
def article37Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article37Boundary : article37Rule false true true = false := by decide
example : article37Rule true true true = true := by decide
example : article37Rule false true true ≠ true := by decide

/- 原文
第三十八条　违反本条例规定，未能保持公共消防设施完好有效的，由相关部门按照各自职责依法处理。
-/

/- 相关部门按职责依法处理。同时满足以下条件，按参数顺序：公共消防设施、未保持完好有效。 -/
def article38Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article38Boundary : article38Rule false true = false := by decide
example : article38Rule true true = true := by decide
example : article38Rule false true ≠ true := by decide

/- 原文
第四十一条　违反本条例受到行政处罚的，由有关行政管理部门按照规定将处罚信息推送至信用信息共享平台，依法实施失信惩戒。
-/

/- 按规定向信用信息共享平台推送处罚信息。同时满足以下条件，按参数顺序：违反本条例、受到行政处罚。 -/
def article41Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article41Boundary : article41Rule false true = false := by decide
example : article41Rule true true = true := by decide
example : article41Rule false true ≠ true := by decide

end LocalLaw.«天津市».«本级».«天津市公共消防设施管理条例»
