import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十六条（节选）　矿山开采企业应当采取下列防尘措施：（一）废石、废渣、泥土应当堆放到专门存放地，并按规定进行密闭、围挡，设置防尘网或防尘布等；（二）矿区施工道路应当进行硬化；（三）采石、取土作业时应当采取湿法喷淋等抑尘措施；（四）场地内设置车辆清洗设施以及配套的排水、泥浆沉淀设施，运输车辆应当在除泥、冲洗干净后，方可驶出作业场所；（五）矿山开采应当做到边开采、边治理，及时修复生态环境。
逐项履行核对
-/
def check_d442be7e0010_46 : Rule := ⟨.duty, "矿山开采企业应当采取下列防尘措施：", ["废石、废渣、泥土应当堆放到专门存放地，并按规定进行密闭、围挡，设置防尘网或防尘布等", "矿区施工道路应当进行硬化", "采石、取土作业时应当采取湿法喷淋等抑尘措施", "场地内设置车辆清洗设施以及配套的排水、泥浆沉淀设施，运输车辆应当在除泥、冲洗干净后，方可驶出作业场所", "矿山开采应当做到边开采、边治理，及时修复生态环境"]⟩
theorem rule_d442be7e0010_46 (e : Evidence) (k : Nat) (s : String) (h : check_d442be7e0010_46.items[k]? = some s) :
    (review check_d442be7e0010_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d442be7e0010_46 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d442be7e0010_46 e k s h, applicable check_d442be7e0010_46 e k s h⟩
example : probes check_d442be7e0010_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十一条（节选）　公民应当自觉遵守下列公共场所文明行为规范：（一）衣着整洁得体，言行举止文明；（二）有序参加公共活动，自觉依次排队；（三）不在禁止吸烟的场所吸烟；（四）不从建（构）筑物内向外抛洒物品；（五）从事商业经营或者组织娱乐、健身、促销、庆典、祭祀等活动时，避免妨碍他人；（六）法律、法规规定的其他公共场所文明行为规范。
逐项履行核对
-/
def check_f2d790909ac1_11 : Rule := ⟨.duty, "公民应当自觉遵守下列公共场所文明行为规范：", ["衣着整洁得体，言行举止文明", "有序参加公共活动，自觉依次排队", "不在禁止吸烟的场所吸烟", "不从建（构）筑物内向外抛洒物品", "从事商业经营或者组织娱乐、健身、促销、庆典、祭祀等活动时，避免妨碍他人", "法律、法规规定的其他公共场所文明行为规范"]⟩
theorem rule_f2d790909ac1_11 (e : Evidence) (k : Nat) (s : String) (h : check_f2d790909ac1_11.items[k]? = some s) :
    (review check_f2d790909ac1_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2d790909ac1_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2d790909ac1_11 e k s h, applicable check_f2d790909ac1_11 e k s h⟩
example : probes check_f2d790909ac1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十三条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）驾驶、乘坐机动车辆时应当遵守交通法规，系好安全带，不向车外抛洒物品，驾驶人应当规范使用灯光，礼让行人，不抢行加塞，不疲劳驾驶，不以手持方式使用电话；（二）驾驶、乘坐摩托车、电动自行车时应当按规定佩戴安全头盔，驾驶人应当按规定的道路行驶，不抢行逆行，不违规搭载乘客；（三）乘坐公共交通工具，应当遵守规则，自觉排队，主动为行动不便的乘客让座，不携带宠物，不食用或者携带散发异味的物品，不做出影响安全驾驶的行为；（四）行人应当在人行道内行走，没有人行道的靠右侧行走，通过路口或者横过道路，应当走人行横道或者过街设施，不闯红灯，不跨越道路隔离设施；（五）停放车辆时应当按方向标有序停放，不得妨碍其他车辆、行人通行，不占用公交车站、盲道等；（六）文明使用、规范停放互联网共享交通工具，不丢弃、不故意损坏；（七）机动车、非机动车驾驶人和行人应当避让执行紧急任务的警车、消防车、救护车、工程抢险车等车辆；（八）法律、法规规定的其他交通文明行为规范。
逐项履行核对
-/
def check_f2d790909ac1_13 : Rule := ⟨.duty, "公民应当自觉遵守下列交通文明行为规范：", ["驾驶、乘坐机动车辆时应当遵守交通法规，系好安全带，不向车外抛洒物品，驾驶人应当规范使用灯光，礼让行人，不抢行加塞，不疲劳驾驶，不以手持方式使用电话", "驾驶、乘坐摩托车、电动自行车时应当按规定佩戴安全头盔，驾驶人应当按规定的道路行驶，不抢行逆行，不违规搭载乘客", "乘坐公共交通工具，应当遵守规则，自觉排队，主动为行动不便的乘客让座，不携带宠物，不食用或者携带散发异味的物品，不做出影响安全驾驶的行为", "行人应当在人行道内行走，没有人行道的靠右侧行走，通过路口或者横过道路，应当走人行横道或者过街设施，不闯红灯，不跨越道路隔离设施", "停放车辆时应当按方向标有序停放，不得妨碍其他车辆、行人通行，不占用公交车站、盲道等", "文明使用、规范停放互联网共享交通工具，不丢弃、不故意损坏", "机动车、非机动车驾驶人和行人应当避让执行紧急任务的警车、消防车、救护车、工程抢险车等车辆", "法律、法规规定的其他交通文明行为规范"]⟩
theorem rule_f2d790909ac1_13 (e : Evidence) (k : Nat) (s : String) (h : check_f2d790909ac1_13.items[k]? = some s) :
    (review check_f2d790909ac1_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2d790909ac1_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2d790909ac1_13 e k s h, applicable check_f2d790909ac1_13 e k s h⟩
example : probes check_f2d790909ac1_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十五条（节选）　公民应当自觉遵守下列乡村文明行为规范：（一）遵守村规民约，树立文明乡风；（二）保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物，不随意倾倒污水；（三）取暖做饭使用清洁能源，不在禁煤区内使用燃煤；（四）圈养家禽家畜，保持圈舍卫生；（五）不在公路上打场晒粮；（六）法律、法规规定的其他乡村文明行为规范。
逐项履行核对
-/
def check_f2d790909ac1_15 : Rule := ⟨.duty, "公民应当自觉遵守下列乡村文明行为规范：", ["遵守村规民约，树立文明乡风", "保持房前屋后卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物，不随意倾倒污水", "取暖做饭使用清洁能源，不在禁煤区内使用燃煤", "圈养家禽家畜，保持圈舍卫生", "不在公路上打场晒粮", "法律、法规规定的其他乡村文明行为规范"]⟩
theorem rule_f2d790909ac1_15 (e : Evidence) (k : Nat) (s : String) (h : check_f2d790909ac1_15.items[k]? = some s) :
    (review check_f2d790909ac1_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2d790909ac1_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f2d790909ac1_15 e k s h, applicable check_f2d790909ac1_15 e k s h⟩
example : probes check_f2d790909ac1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第九条（节选）　市、县(市、区)人民政府文化主管部门履行下列职责：（一）宣传贯彻非物质文化遗产保护的法律、法规，督促相关单位、个人依法履行非物质文化遗产保护义务；（二）制定并组织实施非物质文化遗产保护规划;（三）组织开展非物质文化遗产宣传展示、交流活动；（四）监督检查非物质文化遗产代表性项目的保护、保存、管理和利用情况；（五）建立非物质文化遗产专家库，为本级非物质文化遗产的保护、保存工作提供专业咨询和评审论证；（六）管理非物质文化遗产保护专项资金，并监督使用；（七）开展与非物质文化遗产保护、保存有关的其他工作。
逐项分工核对
-/
def check_b15b918371c3_9 : Rule := ⟨.responsibility, "市、县(市、区)人民政府文化主管部门履行下列职责：", ["宣传贯彻非物质文化遗产保护的法律、法规，督促相关单位、个人依法履行非物质文化遗产保护义务", "制定并组织实施非物质文化遗产保护规划", "组织开展非物质文化遗产宣传展示、交流活动", "监督检查非物质文化遗产代表性项目的保护、保存、管理和利用情况", "建立非物质文化遗产专家库，为本级非物质文化遗产的保护、保存工作提供专业咨询和评审论证", "管理非物质文化遗产保护专项资金，并监督使用", "开展与非物质文化遗产保护、保存有关的其他工作"]⟩
theorem rule_b15b918371c3_9 (e : Evidence) (k : Nat) (s : String) (h : check_b15b918371c3_9.items[k]? = some s) :
    (review check_b15b918371c3_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b15b918371c3_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_b15b918371c3_9 e k s h, applicable check_b15b918371c3_9 e k s h⟩
example : probes check_b15b918371c3_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十条（节选）　禁止在饮用水水源一级保护区内从事下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）堆置和存放工业废渣、城乡垃圾、粪便或者其他废弃物；（三）网箱养殖、旅游、游泳、垂钓；（四）本条例第十九条禁止的行为和其他可能污染饮用水水源水体的行为。
逐项禁令核对
-/
def check_95c4083e6d74_20 : Rule := ⟨.prohibition, "禁止在饮用水水源一级保护区内从事下列活动：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "堆置和存放工业废渣、城乡垃圾、粪便或者其他废弃物", "网箱养殖、旅游、游泳、垂钓", "本条例第十九条禁止的行为和其他可能污染饮用水水源水体的行为"]⟩
theorem rule_95c4083e6d74_20 (e : Evidence) (k : Nat) (s : String) (h : check_95c4083e6d74_20.items[k]? = some s) :
    (review check_95c4083e6d74_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95c4083e6d74_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_95c4083e6d74_20 e k s h, applicable check_95c4083e6d74_20 e k s h⟩
example : probes check_95c4083e6d74_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
