import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第九条　生态环境行政主管部门可以委托永乐群岛、七连屿、永兴管理委员会在产卵场海岛履行下列职责：
（一）管理、维护海龟产卵保护区域内的有关设施、标识；
（二）监视、记录海龟产卵、孵化情况；
（三）组织人员对产卵场进行巡查；
（四）对海龟保护违法行为进行制止，并向生态环境行政主管部门和其他有关行政主管部门报告；
（五）生态环境行政主管部门委托的其他职责。
分项义务 · 「生态环境行政主管部门可以委托永乐群岛、七连屿、永兴管理委员会在产卵场海岛履行下列职责：」
-/
def check_3158c292a873_9 := review .obligation 5
theorem rule_3158c292a873_9 (xs : List Item) :
    check_3158c292a873_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3158c292a873_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3158c292a873_9 (List.replicate 5 .yes) = .clear := by decide
example : check_3158c292a873_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_3158c292a873_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文
第十条　有下列情形之一的，生态环境行政主管部门应当进行收容救护：
（一）有关部门、组织和个人移送的海龟；
（二）在野外发现受伤、患病、受困等需要救护的海龟，经现场处理后还无法回归野外环境的；
（三）产卵巢穴受海水淹没威胁，需要转移保护的；
（四）需要收容救护的其他情形。
生态环境行政主管部门应当按照相关规定和技术规范，对恢复野外生存能力的海龟进行野外放归；对死亡后经检疫合格并具有科学研究、公益展览等利用价值的海龟，应当依法处理；对死亡后检疫不合格的海龟，应当进行无害化处理。
列举情形之一 · 「有下列情形之一的，生态环境行政主管部门应当进行收容救护：」
-/
def check_3158c292a873_10 := review .alternative 4
theorem rule_3158c292a873_10 (xs : List Item) :
    check_3158c292a873_10 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3158c292a873_10 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3158c292a873_10 (List.replicate 4 .no) = .clear := by decide
example : check_3158c292a873_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_3158c292a873_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文
第八条　市爱卫会履行下列职责：
（一）贯彻实施有关爱国卫生工作的相关法律、法规、规章和政策；
（二）制定爱国卫生工作规划、计划、规范和标准；
（三）规划、部署、协调爱国卫生工作；
（四）组织实施爱国卫生监督，开展爱国卫生检查；
（五）普及爱国卫生知识、动员群众参与爱国卫生运动；
（六）开展爱国卫生工作的交流、合作及相关科学研究；
（七）加强爱国卫生信息化建设，推进爱国卫生数据信息共享；
（八）建立健全爱国卫生举报、投诉处理制度；
（九）承办市人民政府和上级部门交办的其他有关爱国卫生工作。
分项义务 · 「市爱卫会履行下列职责：」
-/
def check_42d0ff8b8187_8 := review .obligation 9
theorem rule_42d0ff8b8187_8 (xs : List Item) :
    check_42d0ff8b8187_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_42d0ff8b8187_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_42d0ff8b8187_8 (List.replicate 9 .yes) = .clear := by decide
example : check_42d0ff8b8187_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_42d0ff8b8187_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文
第二十二条　处置单位应当遵守下列规定：
（一）按照规定的分类标准接收和分类处置生活垃圾；
（二）制定安全生产管理制度和安全应急预案，配备合格的管理人员、操作人员和必要的安全设施；
（三）严格按照技术规范、操作规程和污染控制标准处置生活垃圾，及时处理处置过程中产生的废水、废气、废渣等；
（四）建立处理台账，记录每日生活垃圾的运输单位、种类、数量，并定期向属地管委会报送数据；
（五）建立健全环境信息公开制度，定期向社会公开生活垃圾处置设施主要污染物排放数据、环境检测等信息；
（六）制定应对设施故障、事故等突发事件的应急预案，报属地管委会备案；
（七）国家、省和本市有关生活垃圾处置的其他规定。
分项义务 · 「处置单位应当遵守下列规定：」
-/
def check_1ce80707bce2_22 := review .obligation 7
theorem rule_1ce80707bce2_22 (xs : List Item) :
    check_1ce80707bce2_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1ce80707bce2_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1ce80707bce2_22 (List.replicate 7 .yes) = .clear := by decide
example : check_1ce80707bce2_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_1ce80707bce2_22 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
