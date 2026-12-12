import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十六条（节选）　饮用水水源一级保护区内除禁止第二十四条、第二十五条规定的行为外，还禁止下列行为和活动：（一）新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目；（二）捕捞、垂钓、游泳、洗衣、洗车及其他可能污染饮用水水源的活动；（三）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_2abe3c5e78cf_26 : Rule := ⟨.prohibition, "饮用水水源一级保护区内除禁止第二十四条、第二十五条规定的行为外，还禁止下列行为和活动：", ["新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目", "捕捞、垂钓、游泳、洗衣、洗车及其他可能污染饮用水水源的活动", "法律、法规禁止的其他行为"]⟩
theorem rule_2abe3c5e78cf_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_2abe3c5e78cf_26.items[k]? = some s) (a : eligible e s) :
    review check_2abe3c5e78cf_26 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_2abe3c5e78cf_26 e k s h a
example : tests check_2abe3c5e78cf_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十四条（节选）　建设项目应当落实下列海绵城市建设要求：（一）城市道路、广场和停车场建设应当提高透水铺装率，利用人行道、绿化带以及相邻绿地等对雨水进行下渗、净化和利用；（二）建筑与小区建设应当科学控制硬质铺装面积，因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高雨水的积存、滞蓄和利用能力；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间；（四）城市坑塘、河流、湿地等水体整治应当注重恢复和保护水系的自然连通，增加水体流动性和自然修复功能，提高雨水径流的调蓄调配能力；（五）城市排水防涝设施建设应当改造和消除城市易涝点，因地制宜实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和污水溢流污染；（六）海绵城市建设的其他要求。
清单义务适用
-/
def check_bc82e1c760da_14 : Rule := ⟨.duty, "建设项目应当落实下列海绵城市建设要求：", ["城市道路、广场和停车场建设应当提高透水铺装率，利用人行道、绿化带以及相邻绿地等对雨水进行下渗、净化和利用", "建筑与小区建设应当科学控制硬质铺装面积，因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高雨水的积存、滞蓄和利用能力", "公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间", "城市坑塘、河流、湿地等水体整治应当注重恢复和保护水系的自然连通，增加水体流动性和自然修复功能，提高雨水径流的调蓄调配能力", "城市排水防涝设施建设应当改造和消除城市易涝点，因地制宜实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和污水溢流污染", "海绵城市建设的其他要求"]⟩
theorem rule_bc82e1c760da_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc82e1c760da_14.items[k]? = some s) (a : eligible e s) :
    review check_bc82e1c760da_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc82e1c760da_14 e k s h a
example : tests check_bc82e1c760da_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第六条（节选）　市人民政府应当明确具体承担长渠遗产日常管护工作的管理单位（以下简称长渠遗产管理单位），承担下列职责：（一）贯彻执行有关长渠遗产保护的法律、法规和政策；（二）参与编制和组织实施长渠遗产保护相关规划和制度；（三）负责长渠干渠及其附属工程设施的日常运行、维护、管理、安全监测等工作；（四）执行长渠灌溉供水计划和防汛抗旱调度指令；（五）统筹开展长渠遗产的调查、研究、监测和建档工作；（六）组织开展长渠遗产的文化传承、展示利用等活动；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_43be02072cd9_6 : Rule := ⟨.duty, "市人民政府应当明确具体承担长渠遗产日常管护工作的管理单位（以下简称长渠遗产管理单位），承担下列职责：", ["贯彻执行有关长渠遗产保护的法律、法规和政策", "参与编制和组织实施长渠遗产保护相关规划和制度", "负责长渠干渠及其附属工程设施的日常运行、维护、管理、安全监测等工作", "执行长渠灌溉供水计划和防汛抗旱调度指令", "统筹开展长渠遗产的调查、研究、监测和建档工作", "组织开展长渠遗产的文化传承、展示利用等活动", "法律、法规规定的其他职责"]⟩
theorem rule_43be02072cd9_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_43be02072cd9_6.items[k]? = some s) (a : eligible e s) :
    review check_43be02072cd9_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_43be02072cd9_6 e k s h a
example : tests check_43be02072cd9_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
