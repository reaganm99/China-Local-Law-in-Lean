import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十七条（节选）　对丧失代表性传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当及时采取下列措施实行记忆性保护：（一）建立非物质文化遗产记忆项目名录；（二）组织开展调查，收集相关资料和实物；（三）建立系统详实的文字、图片、音像等档案。
清单义务适用
-/
def check_06aadd6bd363_17 : Rule := ⟨.duty, "对丧失代表性传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当及时采取下列措施实行记忆性保护：", ["建立非物质文化遗产记忆项目名录", "组织开展调查，收集相关资料和实物", "建立系统详实的文字、图片、音像等档案"]⟩
theorem rule_06aadd6bd363_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_06aadd6bd363_17.items[k]? = some s) (a : eligible e s) :
    review check_06aadd6bd363_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06aadd6bd363_17 e k s h a
example : tests check_06aadd6bd363_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十八条（节选）　对濒临消失的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行抢救性保护：（一）建立非物质文化遗产濒危项目档案，制定抢救性保护方案；（二）协助开展授徒传艺，并对学徒给予资助；（三）修缮或者提供传承场所；（四）改善代表性传承人的工作和生活条件。
清单义务适用
-/
def check_06aadd6bd363_18 : Rule := ⟨.duty, "对濒临消失的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行抢救性保护：", ["建立非物质文化遗产濒危项目档案，制定抢救性保护方案", "协助开展授徒传艺，并对学徒给予资助", "修缮或者提供传承场所", "改善代表性传承人的工作和生活条件"]⟩
theorem rule_06aadd6bd363_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_06aadd6bd363_18.items[k]? = some s) (a : eligible e s) :
    review check_06aadd6bd363_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06aadd6bd363_18 e k s h a
example : tests check_06aadd6bd363_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十九条（节选）　对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行传承性保护：（一）提供必要的传承、传播场所；（二）支持开展授徒传艺、交流、表演等活动；（三）支持参与社会公益性活动。
清单义务适用
-/
def check_06aadd6bd363_19 : Rule := ⟨.duty, "对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行传承性保护：", ["提供必要的传承、传播场所", "支持开展授徒传艺、交流、表演等活动", "支持参与社会公益性活动"]⟩
theorem rule_06aadd6bd363_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_06aadd6bd363_19.items[k]? = some s) (a : eligible e s) :
    review check_06aadd6bd363_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_06aadd6bd363_19 e k s h a
example : tests check_06aadd6bd363_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第六条（节选）　屈家岭管理区管理委员会所属的屈家岭遗址保护管理机构，负责屈家岭遗址保护具体工作，履行以下职责：（一）承担与屈家岭遗址保护规划编制相关的工作并具体实施；（二）对涉及屈家岭遗址的建设项目提出意见；（三）协助做好考古调查、勘探、发掘等工作；（四）开展与屈家岭遗址相关的文物和资料的征集、整理等活动；（五）负责屈家岭考古遗址公园、屈家岭遗址博物馆的管理工作；（六）建立信息互通机制，及时向屈家岭遗址保护相关单位通报屈家岭遗址考古发掘、利用等信息；（七）其他与屈家岭遗址保护相关的工作。
清单职责适用
-/
def check_7f8ef39a9961_6 : Rule := ⟨.responsibility, "屈家岭管理区管理委员会所属的屈家岭遗址保护管理机构，负责屈家岭遗址保护具体工作，履行以下职责：", ["承担与屈家岭遗址保护规划编制相关的工作并具体实施", "对涉及屈家岭遗址的建设项目提出意见", "协助做好考古调查、勘探、发掘等工作", "开展与屈家岭遗址相关的文物和资料的征集、整理等活动", "负责屈家岭考古遗址公园、屈家岭遗址博物馆的管理工作", "建立信息互通机制，及时向屈家岭遗址保护相关单位通报屈家岭遗址考古发掘、利用等信息", "其他与屈家岭遗址保护相关的工作"]⟩
theorem rule_7f8ef39a9961_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f8ef39a9961_6.items[k]? = some s) (a : eligible e s) :
    review check_7f8ef39a9961_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_7f8ef39a9961_6 e k s h a
example : tests check_7f8ef39a9961_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十五条（节选）　禁止下列可能导致渗漏的住宅装饰装修活动：（一）将没有防水功能的房间或者阳台改为卫生间、厨房；（二）将卫生间改在下层住户的厨房上方；（三）将卫生间、厨房改在下层住户的客厅、卧室、书房的上方；（四）未采取防水处理措施，在阳台、过道等部位安装洗涤池、蓄水池；（五）其他可能导致渗漏的住宅装饰装修活动。
清单禁止适用
-/
def check_b688ea95188a_15 : Rule := ⟨.prohibition, "禁止下列可能导致渗漏的住宅装饰装修活动：", ["将没有防水功能的房间或者阳台改为卫生间、厨房", "将卫生间改在下层住户的厨房上方", "将卫生间、厨房改在下层住户的客厅、卧室、书房的上方", "未采取防水处理措施，在阳台、过道等部位安装洗涤池、蓄水池", "其他可能导致渗漏的住宅装饰装修活动"]⟩
theorem rule_b688ea95188a_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b688ea95188a_15.items[k]? = some s) (a : eligible e s) :
    review check_b688ea95188a_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b688ea95188a_15 e k s h a
example : tests check_b688ea95188a_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第六条（节选）　苏家垄遗址管理机构负责苏家垄遗址日常保护管理工作，履行以下职责：（一）协助编制并组织实施苏家垄遗址保护规划；（二）对涉及苏家垄遗址的相关规划、建设项目提出意见；（三）协助做好考古调查、勘探、发掘等工作；（四）组织实施苏家垄遗址本体展示、相关出土文物和资料的征集、整理、修复、收藏及陈列展示；（五）管理苏家垄考古遗址公园、苏家垄遗址博物院；（六）其他与苏家垄遗址保护有关的工作。
清单职责适用
-/
def check_4fc121543f21_6 : Rule := ⟨.responsibility, "苏家垄遗址管理机构负责苏家垄遗址日常保护管理工作，履行以下职责：", ["协助编制并组织实施苏家垄遗址保护规划", "对涉及苏家垄遗址的相关规划、建设项目提出意见", "协助做好考古调查、勘探、发掘等工作", "组织实施苏家垄遗址本体展示、相关出土文物和资料的征集、整理、修复、收藏及陈列展示", "管理苏家垄考古遗址公园、苏家垄遗址博物院", "其他与苏家垄遗址保护有关的工作"]⟩
theorem rule_4fc121543f21_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_4fc121543f21_6.items[k]? = some s) (a : eligible e s) :
    review check_4fc121543f21_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4fc121543f21_6 e k s h a
example : tests check_4fc121543f21_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
