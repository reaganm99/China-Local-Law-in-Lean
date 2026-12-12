import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十条（节选）　村容村貌应当符合以下要求：（一）公共空间和庭院环境卫生整洁，没有私搭乱建、乱堆乱放现象；（二）行政村临街、迎路建筑与周围景观环境相协调，建筑外立面应当相对统一，保持干净整洁，破损墙体及时维修；（三）集贸市场管理规范，垃圾收集容器设置合理,环境清洁；（四）施工现场封闭管理，安全围挡坚固美观；（五）新建村内道路保证雨水排放，同步建设各类管网和路灯等设施，或者预留空间；（六）有关提升村容村貌的其他要求。
清单义务适用
-/
def check_9ba7285563b9_30 : Rule := ⟨.duty, "村容村貌应当符合以下要求：", ["公共空间和庭院环境卫生整洁，没有私搭乱建、乱堆乱放现象", "行政村临街、迎路建筑与周围景观环境相协调，建筑外立面应当相对统一，保持干净整洁，破损墙体及时维修", "集贸市场管理规范，垃圾收集容器设置合理,环境清洁", "施工现场封闭管理，安全围挡坚固美观", "新建村内道路保证雨水排放，同步建设各类管网和路灯等设施，或者预留空间", "有关提升村容村貌的其他要求"]⟩
theorem rule_9ba7285563b9_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ba7285563b9_30.items[k]? = some s) (a : eligible e s) :
    review check_9ba7285563b9_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ba7285563b9_30 e k s h a
example : tests check_9ba7285563b9_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十条（节选）　责任区应当达到下列要求：（一）保持市容整洁，无擅自搭建、加工、经营、堆放、张贴、涂写、刻画、悬挂等行为；（二）保持环境卫生整洁，无垃圾、粪便、污水、污迹，并按照规定清除冰雪；（三）保持市政、公用、园林、环境卫生设施的整洁完好。
清单义务适用
-/
def check_aa906319a45d_10 : Rule := ⟨.duty, "责任区应当达到下列要求：", ["保持市容整洁，无擅自搭建、加工、经营、堆放、张贴、涂写、刻画、悬挂等行为", "保持环境卫生整洁，无垃圾、粪便、污水、污迹，并按照规定清除冰雪", "保持市政、公用、园林、环境卫生设施的整洁完好"]⟩
theorem rule_aa906319a45d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa906319a45d_10.items[k]? = some s) (a : eligible e s) :
    review check_aa906319a45d_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa906319a45d_10 e k s h a
example : tests check_aa906319a45d_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当完善下列公共服务设施：（一）道路、桥梁、公共交通工具、交通信号灯和标志标线、交通监控系统等交通设施；（二）过街天桥、地下通道、绿化照明、停车场、停车泊位等市政设施；（三）盲道、轮椅通道、缘石坡道、无障碍扶手、无障碍卫生间等无障碍设施；（四）图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、青少年活动中心、爱国主义教育基地、新时代文明实践中心等公共文化设施；（五）公园、广场等休闲娱乐设施，社区综合服务设施；（六）行政区划、自然地理、居住小区、应急避难场所、公共厕所、街道、楼宇、门牌等标志设施；（七）公益广告栏、宣传栏，文明行为提示牌等宣传设施；（八）其他公共服务设施。
清单义务适用
-/
def check_6158e2e1cca6_24 : Rule := ⟨.duty, "市、县（市、区）人民政府应当完善下列公共服务设施：", ["道路、桥梁、公共交通工具、交通信号灯和标志标线、交通监控系统等交通设施", "过街天桥、地下通道、绿化照明、停车场、停车泊位等市政设施", "盲道、轮椅通道、缘石坡道、无障碍扶手、无障碍卫生间等无障碍设施", "图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、青少年活动中心、爱国主义教育基地、新时代文明实践中心等公共文化设施", "公园、广场等休闲娱乐设施，社区综合服务设施", "行政区划、自然地理、居住小区、应急避难场所、公共厕所、街道、楼宇、门牌等标志设施", "公益广告栏、宣传栏，文明行为提示牌等宣传设施", "其他公共服务设施"]⟩
theorem rule_6158e2e1cca6_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_6158e2e1cca6_24.items[k]? = some s) (a : eligible e s) :
    review check_6158e2e1cca6_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6158e2e1cca6_24 e k s h a
example : tests check_6158e2e1cca6_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
