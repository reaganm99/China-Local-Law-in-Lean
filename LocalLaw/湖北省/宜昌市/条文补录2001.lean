import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第十二条（节选）　业主大会会议筹备组应当做好下列工作：（一）确认业主身份、业主人数以及业主所有的专有部分面积；（二）确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则；（三）起草管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则草案；（四）提出首届业主委员会委员、候补委员候选人名单；（五）法律、法规规定的其他工作。
清单义务适用
-/
def check_e2d60c21cc54_12 : Rule := ⟨.duty, "业主大会会议筹备组应当做好下列工作：", ["确认业主身份、业主人数以及业主所有的专有部分面积", "确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则", "起草管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则草案", "提出首届业主委员会委员、候补委员候选人名单", "法律、法规规定的其他工作"]⟩
theorem rule_e2d60c21cc54_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2d60c21cc54_12.items[k]? = some s) (a : eligible e s) :
    review check_e2d60c21cc54_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e2d60c21cc54_12 e k s h a
example : tests check_e2d60c21cc54_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十三条（节选）　新建、改建、扩建建设项目应当落实下列海绵城市建设要求：（一）城市道路与广场建设应当改变雨水快排、直排方式，增强对雨水的消纳功能，提高透水铺装率；（二）公园和绿地建设应当采取低影响开发措施，消纳自身雨水，有条件的应当为滞蓄周边区域雨水提供空间；（三）建筑与小区建设应当因地制宜规划建设雨水系统，提高雨水积存、滞蓄和利用能力；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，增加水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力；（六）海绵城市建设的其他要求。
清单义务适用
-/
def check_1c53010df2f2_13 : Rule := ⟨.duty, "新建、改建、扩建建设项目应当落实下列海绵城市建设要求：", ["城市道路与广场建设应当改变雨水快排、直排方式，增强对雨水的消纳功能，提高透水铺装率", "公园和绿地建设应当采取低影响开发措施，消纳自身雨水，有条件的应当为滞蓄周边区域雨水提供空间", "建筑与小区建设应当因地制宜规划建设雨水系统，提高雨水积存、滞蓄和利用能力", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，增加水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力", "海绵城市建设的其他要求"]⟩
theorem rule_1c53010df2f2_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c53010df2f2_13.items[k]? = some s) (a : eligible e s) :
    review check_1c53010df2f2_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1c53010df2f2_13 e k s h a
example : tests check_1c53010df2f2_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十一条（节选）　对受众广泛、活态传承好的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行传承性保护：（一）培育或者扶持建设传承基地；（二）提供必要的传承场所；（三）记录、整理、出版有关技艺资料；（四）组织开展研讨、宣传、展示、展演、交流等活动。
清单义务适用
-/
def check_66c0ca4d7260_11 : Rule := ⟨.duty, "对受众广泛、活态传承好的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行传承性保护：", ["培育或者扶持建设传承基地", "提供必要的传承场所", "记录、整理、出版有关技艺资料", "组织开展研讨、宣传、展示、展演、交流等活动"]⟩
theorem rule_66c0ca4d7260_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_66c0ca4d7260_11.items[k]? = some s) (a : eligible e s) :
    review check_66c0ca4d7260_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66c0ca4d7260_11 e k s h a
example : tests check_66c0ca4d7260_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十三条（节选）　对濒临消失、传承困难的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行抢救性保护：（一）记录、整理和保存代表性传承人掌握的传统技艺；（二）收集、收藏和修缮非物质文化遗产实物、资料、场所；（三）推荐或者招募学艺人员。
清单义务适用
-/
def check_66c0ca4d7260_13 : Rule := ⟨.duty, "对濒临消失、传承困难的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行抢救性保护：", ["记录、整理和保存代表性传承人掌握的传统技艺", "收集、收藏和修缮非物质文化遗产实物、资料、场所", "推荐或者招募学艺人员"]⟩
theorem rule_66c0ca4d7260_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_66c0ca4d7260_13.items[k]? = some s) (a : eligible e s) :
    review check_66c0ca4d7260_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66c0ca4d7260_13 e k s h a
example : tests check_66c0ca4d7260_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十四条（节选）　对客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行记忆性保护：（一）建立记忆性保护名录；（二）组织开展调查，收集文字、图片、音频、视频等相关资料和实物；（三）建立档案库。
清单义务适用
-/
def check_66c0ca4d7260_14 : Rule := ⟨.duty, "对客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，县级以上人民政府应当采取下列措施实行记忆性保护：", ["建立记忆性保护名录", "组织开展调查，收集文字、图片、音频、视频等相关资料和实物", "建立档案库"]⟩
theorem rule_66c0ca4d7260_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_66c0ca4d7260_14.items[k]? = some s) (a : eligible e s) :
    review check_66c0ca4d7260_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66c0ca4d7260_14 e k s h a
example : tests check_66c0ca4d7260_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三十条（节选）　在核心区、控制区内，除本条例第二十九条规定外，还禁止从事下列活动：（一）建设畜禽养殖场；（二）建设化学选矿、化工项目；（三）改建、扩建项目增加水污染物排放量。
清单禁止适用
-/
def check_97c124674c42_30 : Rule := ⟨.prohibition, "在核心区、控制区内，除本条例第二十九条规定外，还禁止从事下列活动：", ["建设畜禽养殖场", "建设化学选矿、化工项目", "改建、扩建项目增加水污染物排放量"]⟩
theorem rule_97c124674c42_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_97c124674c42_30.items[k]? = some s) (a : eligible e s) :
    review check_97c124674c42_30 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_97c124674c42_30 e k s h a
example : tests check_97c124674c42_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三十一条（节选）　在核心区内，除本条例第二十九条、第三十条规定外，还禁止从事下列活动：（一）修建垃圾填埋场；（二）新建、扩建物理选矿项目；（三）开发建设水上旅游、水上娱乐、水上餐饮等项目；（四）在水库库区游泳、垂钓、野炊、水上旅游；（五）其他可能污染水体的活动。
清单禁止适用
-/
def check_97c124674c42_31 : Rule := ⟨.prohibition, "在核心区内，除本条例第二十九条、第三十条规定外，还禁止从事下列活动：", ["修建垃圾填埋场", "新建、扩建物理选矿项目", "开发建设水上旅游、水上娱乐、水上餐饮等项目", "在水库库区游泳、垂钓、野炊、水上旅游", "其他可能污染水体的活动"]⟩
theorem rule_97c124674c42_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_97c124674c42_31.items[k]? = some s) (a : eligible e s) :
    review check_97c124674c42_31 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_97c124674c42_31 e k s h a
example : tests check_97c124674c42_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
