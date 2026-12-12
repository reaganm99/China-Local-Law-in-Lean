import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）拟设定行政许可、行政强制或者补充设定行政处罚的，还应当包括设定的必要性、可能产生的影响以及听取和采纳意见的情况；（五）其他应当说明的事项。
清单义务适用
-/
def check_ad4a4313dbf9_20 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "拟设定行政许可、行政强制或者补充设定行政处罚的，还应当包括设定的必要性、可能产生的影响以及听取和采纳意见的情况", "其他应当说明的事项"]⟩
theorem rule_ad4a4313dbf9_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad4a4313dbf9_20.items[k]? = some s) (a : eligible e s) :
    review check_ad4a4313dbf9_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad4a4313dbf9_20 e k s h a
example : tests check_ad4a4313dbf9_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十九条（节选）　城市道路及其附属设施的容貌应当符合下列规定：（一）路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；（二）隔离墩、隔离栏、防护墙、隔音板、栏杆、排水等设施整洁、完好、有效；（三）窨井盖、雨箅应当保持完好、不堵塞。
清单义务适用
-/
def check_758078a36296_19 : Rule := ⟨.duty, "城市道路及其附属设施的容貌应当符合下列规定：", ["路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好", "隔离墩、隔离栏、防护墙、隔音板、栏杆、排水等设施整洁、完好、有效", "窨井盖、雨箅应当保持完好、不堵塞"]⟩
theorem rule_758078a36296_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_758078a36296_19.items[k]? = some s) (a : eligible e s) :
    review check_758078a36296_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_758078a36296_19 e k s h a
example : tests check_758078a36296_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第八条（节选）　公民应当遵守下列公共场所文明行为规范：（一）不利于民族团结的话不讲，不利于民族团结的事不做，人人都做民族团结的守护者；（二）衣着整洁得体，言行举止文明，不大声喧哗，不争吵谩骂，不使用粗言秽语，不在火车站、长途客运站等场所喊站揽客；（三）等候服务时自觉依次排队，乘坐电梯先下后上，乘坐自动扶梯依次有序，上下楼梯靠右侧通行；（四）开展广场舞、文艺表演、体育锻炼以及其他群众性活动时，遵守活动规定，服从现场管理，控制好相关活动设施音量，不影响他人正常生活、学习和工作；（五）爱护公共设施，不攀爬、跨越围栏、栅栏等设施，合理使用公共座椅和其他设施；（六）遇突发事件时，服从现场指挥，配合应急处置，不盲目聚集、围观，不散布不实信息；（七）法律法规规定的其他公共场所文明行为规范。
清单义务适用
-/
def check_ab5c970de08e_8 : Rule := ⟨.duty, "公民应当遵守下列公共场所文明行为规范：", ["不利于民族团结的话不讲，不利于民族团结的事不做，人人都做民族团结的守护者", "衣着整洁得体，言行举止文明，不大声喧哗，不争吵谩骂，不使用粗言秽语，不在火车站、长途客运站等场所喊站揽客", "等候服务时自觉依次排队，乘坐电梯先下后上，乘坐自动扶梯依次有序，上下楼梯靠右侧通行", "开展广场舞、文艺表演、体育锻炼以及其他群众性活动时，遵守活动规定，服从现场管理，控制好相关活动设施音量，不影响他人正常生活、学习和工作", "爱护公共设施，不攀爬、跨越围栏、栅栏等设施，合理使用公共座椅和其他设施", "遇突发事件时，服从现场指挥，配合应急处置，不盲目聚集、围观，不散布不实信息", "法律法规规定的其他公共场所文明行为规范"]⟩
theorem rule_ab5c970de08e_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab5c970de08e_8.items[k]? = some s) (a : eligible e s) :
    review check_ab5c970de08e_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab5c970de08e_8 e k s h a
example : tests check_ab5c970de08e_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十二条（节选）　公民应当遵守下列文明旅游行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）尊重英雄人物，保护英雄烈士纪念设施，在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观，遵守相关制度和礼仪规范，自觉维护庄严肃穆的氛围；（三）爱护文物古迹，不攀爬、触摸文物，不乱涂乱划，拍照摄像时，遵守有关规定；（四）在景区景点内服从引导和管理，不从事危及人身财产安全的活动；（五）不采摘、采挖景区景点野生植物，不追逐、捕捉、投打、乱喂野生动物；（六）法律法规规定的其他文明旅游行为规范。
清单义务适用
-/
def check_ab5c970de08e_12 : Rule := ⟨.duty, "公民应当遵守下列文明旅游行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "尊重英雄人物，保护英雄烈士纪念设施，在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观，遵守相关制度和礼仪规范，自觉维护庄严肃穆的氛围", "爱护文物古迹，不攀爬、触摸文物，不乱涂乱划，拍照摄像时，遵守有关规定", "在景区景点内服从引导和管理，不从事危及人身财产安全的活动", "不采摘、采挖景区景点野生植物，不追逐、捕捉、投打、乱喂野生动物", "法律法规规定的其他文明旅游行为规范"]⟩
theorem rule_ab5c970de08e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab5c970de08e_12.items[k]? = some s) (a : eligible e s) :
    review check_ab5c970de08e_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab5c970de08e_12 e k s h a
example : tests check_ab5c970de08e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十三条（节选）　公民应当遵守下列文明就医行为规范：（一）尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静；（二）尊重他人隐私，保持就诊距离，不影响医务人员为他人诊疗；（三）遵守各项诊疗服务制度，尊重和配合医护人员工作，通过合法途径解决医疗纠纷；（四）法律法规规定的其他文明就医行为规范。
清单义务适用
-/
def check_ab5c970de08e_13 : Rule := ⟨.duty, "公民应当遵守下列文明就医行为规范：", ["尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静", "尊重他人隐私，保持就诊距离，不影响医务人员为他人诊疗", "遵守各项诊疗服务制度，尊重和配合医护人员工作，通过合法途径解决医疗纠纷", "法律法规规定的其他文明就医行为规范"]⟩
theorem rule_ab5c970de08e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab5c970de08e_13.items[k]? = some s) (a : eligible e s) :
    review check_ab5c970de08e_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab5c970de08e_13 e k s h a
example : tests check_ab5c970de08e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十四条（节选）　公民应当遵守下列拥军优属行为规范：（一）弘扬拥军优属优良传统，关爱烈士遗属、因公牺牲军人遗属、残疾军人和退伍军人；（二）尊重、宣扬军人、退伍军人、功臣模范；（三）尊重、关爱军人及其家属；（四）为军人（军属）以及退伍军人依法优先提供支持；（五）法律法规规定的其他拥军优属行为规范。
清单义务适用
-/
def check_ab5c970de08e_14 : Rule := ⟨.duty, "公民应当遵守下列拥军优属行为规范：", ["弘扬拥军优属优良传统，关爱烈士遗属、因公牺牲军人遗属、残疾军人和退伍军人", "尊重、宣扬军人、退伍军人、功臣模范", "尊重、关爱军人及其家属", "为军人（军属）以及退伍军人依法优先提供支持", "法律法规规定的其他拥军优属行为规范"]⟩
theorem rule_ab5c970de08e_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab5c970de08e_14.items[k]? = some s) (a : eligible e s) :
    review check_ab5c970de08e_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab5c970de08e_14 e k s h a
example : tests check_ab5c970de08e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十五条（节选）　公民应当遵守下列社区文明行为规范：（一）不从建（构）筑物中向外抛掷物品，不违法搭建，不侵占公共场地、疏散通道、安全出口、消防通道、无障碍设施等；（二）不在住宅小区、院落、楼道等公共区域堆放物品，不占用公共绿地，不在公共区域或者禁养区域饲养家禽或者家畜；（三）进行装修装饰、聚会聚餐、健身歌舞等活动时，采取有效措施避免影响他人正常生活；（四）遵守电动车辆管理有关规定，电动车辆不进入电梯，不在建筑内的共用走道、楼梯间、安全出口处等公共区域停放，不私拉乱接电线为电动车充电；（五）法律法规规定的其他社区行为规范。
清单义务适用
-/
def check_ab5c970de08e_15 : Rule := ⟨.duty, "公民应当遵守下列社区文明行为规范：", ["不从建（构）筑物中向外抛掷物品，不违法搭建，不侵占公共场地、疏散通道、安全出口、消防通道、无障碍设施等", "不在住宅小区、院落、楼道等公共区域堆放物品，不占用公共绿地，不在公共区域或者禁养区域饲养家禽或者家畜", "进行装修装饰、聚会聚餐、健身歌舞等活动时，采取有效措施避免影响他人正常生活", "遵守电动车辆管理有关规定，电动车辆不进入电梯，不在建筑内的共用走道、楼梯间、安全出口处等公共区域停放，不私拉乱接电线为电动车充电", "法律法规规定的其他社区行为规范"]⟩
theorem rule_ab5c970de08e_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ab5c970de08e_15.items[k]? = some s) (a : eligible e s) :
    review check_ab5c970de08e_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ab5c970de08e_15 e k s h a
example : tests check_ab5c970de08e_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
