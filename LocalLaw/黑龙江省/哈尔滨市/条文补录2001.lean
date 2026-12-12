import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十七条（节选）　历史建筑保护规划应当明确下列保护内容：（一）历史建筑的保护范围，包括历史建筑核心保护范围和建设控制地带；（二）历史建筑的风貌特色及其相关环境要素；（三）历史建筑的保护和利用要求。
清单义务适用
-/
def check_826390397154_27 : Rule := ⟨.duty, "历史建筑保护规划应当明确下列保护内容：", ["历史建筑的保护范围，包括历史建筑核心保护范围和建设控制地带", "历史建筑的风貌特色及其相关环境要素", "历史建筑的保护和利用要求"]⟩
theorem rule_826390397154_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_826390397154_27.items[k]? = some s) (a : eligible e s) :
    review check_826390397154_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_826390397154_27 e k s h a
example : tests check_826390397154_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十五条（节选）　市、区县（市）人民政府应当完善下列公共服务设施：（一）道路、桥梁、公共交通工具、交通信号灯和标志标线、交通监控系统等交通设施；（二）过街天桥、地下通道、绿化照明、停车场、停车泊位等市政设施；（三）盲道、轮椅通道、缘石坡道、无障碍扶手等无障碍设施；（四）图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、青少年活动中心、爱国主义教育基地、新时代文明实践中心等公共文化设施；（五）公园、广场等休闲娱乐设施，社区综合服务设施；（六）行政区划、自然地理、居住小区、应急避难场所、公共厕所、街道、楼宇、门牌等标志设施；（七）公益广告栏、宣传栏，文明行为提示牌等宣传设施；（八）其他公共服务设施。
清单义务适用
-/
def check_0f638236db51_25 : Rule := ⟨.duty, "市、区县（市）人民政府应当完善下列公共服务设施：", ["道路、桥梁、公共交通工具、交通信号灯和标志标线、交通监控系统等交通设施", "过街天桥、地下通道、绿化照明、停车场、停车泊位等市政设施", "盲道、轮椅通道、缘石坡道、无障碍扶手等无障碍设施", "图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、青少年活动中心、爱国主义教育基地、新时代文明实践中心等公共文化设施", "公园、广场等休闲娱乐设施，社区综合服务设施", "行政区划、自然地理、居住小区、应急避难场所、公共厕所、街道、楼宇、门牌等标志设施", "公益广告栏、宣传栏，文明行为提示牌等宣传设施", "其他公共服务设施"]⟩
theorem rule_0f638236db51_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_0f638236db51_25.items[k]? = some s) (a : eligible e s) :
    review check_0f638236db51_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0f638236db51_25 e k s h a
example : tests check_0f638236db51_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十五条（节选）　任何组织和个人不得实施下列扰乱院前医疗急救秩序的行为：（一）冒用院前医疗急救机构或者“120”的名称；（二）恶意拨打急救呼叫号码或者占用急救呼叫线路；（三）阻碍执行急救任务的院前医疗急救救护车通行；（四）侮辱、殴打急救人员，或者以其他方式阻碍急救人员实施救治；（五）扰乱院前医疗急救秩序的其他行为。
清单禁止适用
-/
def check_f83d7fcb1036_25 : Rule := ⟨.prohibition, "任何组织和个人不得实施下列扰乱院前医疗急救秩序的行为：", ["冒用院前医疗急救机构或者“120”的名称", "恶意拨打急救呼叫号码或者占用急救呼叫线路", "阻碍执行急救任务的院前医疗急救救护车通行", "侮辱、殴打急救人员，或者以其他方式阻碍急救人员实施救治", "扰乱院前医疗急救秩序的其他行为"]⟩
theorem rule_f83d7fcb1036_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f83d7fcb1036_25.items[k]? = some s) (a : eligible e s) :
    review check_f83d7fcb1036_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f83d7fcb1036_25 e k s h a
example : tests check_f83d7fcb1036_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
