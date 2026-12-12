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

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第五十七条　常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：
（一）汇总、整理常务委员会组成人员和有关专门委员会的审议意见；
（二）收集、整理社会各方面对地方性法规草案的意见；
（三）向有关专门委员会、常务委员会组成人员反馈意见、建议的采纳情况；
（四）起草法制委员会审议结果的报告和修改情况的汇报等材料草稿；
（五）向省人民代表大会常务委员会法制工作机构通报地方性法规案审议情况；
（六）其他审议服务工作。
分项义务 · 「常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：」
-/
def check_d623301e6458_57 := review .obligation 6
theorem rule_d623301e6458_57 (xs : List Item) :
    check_d623301e6458_57 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d623301e6458_57 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d623301e6458_57 (List.replicate 6 .yes) = .clear := by decide
example : check_d623301e6458_57 (List.replicate 6 .unknown) = .pending := by decide
example : check_d623301e6458_57 (List.replicate 5 .no) = .wrongCount := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第七十六条　适用地方性法规时，应当遵循下列原则：
（一）与上位法规定不一致的，适用上位法的规定；
（二）特别规定与一般规定不一致的，适用特别规定；
（三）新的规定与旧的规定不一致的，适用新的规定；
（四）不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
分项义务 · 「适用地方性法规时，应当遵循下列原则：」
-/
def check_d623301e6458_76 := review .obligation 4
theorem rule_d623301e6458_76 (xs : List Item) :
    check_d623301e6458_76 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d623301e6458_76 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d623301e6458_76 (List.replicate 4 .yes) = .clear := by decide
example : check_d623301e6458_76 (List.replicate 4 .unknown) = .pending := by decide
example : check_d623301e6458_76 (List.replicate 3 .no) = .wrongCount := by decide

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文
第六条　市、县（区）人民政府有关部门在倭肯河流域水环境保护工作中履行下列职责：
（一）生态环境主管部门负责倭肯河流域水环境保护的监督管理，并监督指导农业面源污染、畜禽养殖污染治理工作；
（二）水行政主管部门负责倭肯河流域水资源保护、开发利用和河道管理等工作；
（三）农业农村主管部门负责倭肯河流域农业投入品使用安全监督管理和畜禽养殖废弃物综合利用的技术指导服务；
（四）发展和改革、住房和城乡建设、城市管理、自然资源和规划、林业和草原等部门在各自职责范围内，做好倭肯河流域水环境保护工作。
分项义务 · 「市、县（区）人民政府有关部门在倭肯河流域水环境保护工作中履行下列职责：」
-/
def check_4f04aee2ba23_6 := review .obligation 4
theorem rule_4f04aee2ba23_6 (xs : List Item) :
    check_4f04aee2ba23_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4f04aee2ba23_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4f04aee2ba23_6 (List.replicate 4 .yes) = .clear := by decide
example : check_4f04aee2ba23_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_4f04aee2ba23_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文
第二条　本市行政区域内促进冰雪运动、冰雪旅游、冰雪文化、冰雪装备等冰雪产业发展的相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进冰雪运动、冰雪旅游、冰雪文化、冰雪装备等冰雪产业发展的相关活动，适用本条例。」
-/
def domain_eddd041e01e6_2 : Domain := ⟨"黑龙江省", "七台河市", "促进冰雪运动、冰雪旅游、冰雪文化、冰雪装备等冰雪产业发展的相关活动", false⟩
def check_eddd041e01e6_2 := route domain_eddd041e01e6_2
theorem rule_eddd041e01e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eddd041e01e6_2 p c fact other = .included ↔ territory domain_eddd041e01e6_2 p c ∧
    fact domain_eddd041e01e6_2.subject = .yes ∧ (domain_eddd041e01e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eddd041e01e6_2 p c fact other
example : check_eddd041e01e6_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_eddd041e01e6_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eddd041e01e6_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文
第二条　本市行政区域内医疗废物的收集、运输、贮存、处置以及监督管理等活动，适用本规定。
地域和事项 · 「本市行政区域内医疗废物的收集、运输、贮存、处置以及监督管理等活动，适用本规定。」
-/
def domain_a2e226b1d298_2 : Domain := ⟨"黑龙江省", "七台河市", "医疗废物的收集、运输、贮存、处置以及监督管理等活动", false⟩
def check_a2e226b1d298_2 := route domain_a2e226b1d298_2
theorem rule_a2e226b1d298_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2e226b1d298_2 p c fact other = .included ↔ territory domain_a2e226b1d298_2 p c ∧
    fact domain_a2e226b1d298_2.subject = .yes ∧ (domain_a2e226b1d298_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2e226b1d298_2 p c fact other
example : check_a2e226b1d298_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_a2e226b1d298_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2e226b1d298_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第三条　本条例适用于本市行政区域内城市公园的规划、建设、管理和保护。
地域和事项 · 「本条例适用于本市行政区域内城市公园的规划、建设、管理和保护。」
-/
def domain_8541475737e4_3 : Domain := ⟨"黑龙江省", "七台河市", "城市公园的规划、建设、管理和保护", false⟩
def check_8541475737e4_3 := route domain_8541475737e4_3
theorem rule_8541475737e4_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8541475737e4_3 p c fact other = .included ↔ territory domain_8541475737e4_3 p c ∧
    fact domain_8541475737e4_3.subject = .yes ∧ (domain_8541475737e4_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_8541475737e4_3 p c fact other
example : check_8541475737e4_3 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_8541475737e4_3 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8541475737e4_3 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第二十六条　公园内禁止下列行为：
（一）翻越栏杆、绿篱，随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖等；
（二）乱涂写、刻画，随意悬挂、张贴、散发广告品等；
（三）摆摊设点、行乞算命、兜售物品、乱搭棚架；
（四）在非指定区域游泳、滑冰、垂钓、营火、烧烤、宿营、露营；
（五）在非宗教场所进行宗教活动；
（六）防火期在园内吸烟或使用明火；
（七）携带易燃易爆和危险品入园，燃放烟花爆竹、孔明灯等危险活动；
（八）携带犬类（导盲犬除外）或其他具有攻击性的宠物以及可能对游人造成伤害、惊吓的动物入园；
（九）骑自行车、电动摩托车、玩轮滑和打陀螺、甩鞭子等可能损坏公共设施、危害他人人身安全、妨碍他人正常游园休闲的活动；
（十）损坏各类设施设备；
（十一）损毁花草树木；采石取土、毁林毁草开荒、种植瓜果蔬菜和未经批准的外来物种等其他占地行为；放生动物、放牧畜禽、捕捉伤害野生动物；
（十二）在公园内焚烧杂物及产生有毒有害气体的物质，向公园内倾倒、抛洒废弃物或排放污水、废水、废气、烟尘；
（十三）其他法律、法规禁止的行为。
分项禁止 · 「公园内禁止下列行为：」
-/
def check_8541475737e4_26 := review .prohibition 13
theorem rule_8541475737e4_26 (xs : List Item) :
    check_8541475737e4_26 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_8541475737e4_26 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_8541475737e4_26 (List.replicate 13 .no) = .clear := by decide
example : check_8541475737e4_26 (List.replicate 13 .unknown) = .pending := by decide
example : check_8541475737e4_26 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第二条　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。」
-/
def domain_3394170469fc_2 : Domain := ⟨"黑龙江省", "七台河市", "城市绿化的规划、建设、保护和管理", false⟩
def check_3394170469fc_2 := route domain_3394170469fc_2
theorem rule_3394170469fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3394170469fc_2 p c fact other = .included ↔ territory domain_3394170469fc_2 p c ∧
    fact domain_3394170469fc_2.subject = .yes ∧ (domain_3394170469fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3394170469fc_2 p c fact other
example : check_3394170469fc_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_3394170469fc_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3394170469fc_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第十八条　城市绿化工程建设单位应当按照规定期限承担养护责任。养护期满后，按照规定由城市绿化行政主管部门承担养护责任的，建设单位应当及时与城市绿化行政主管部门进行建管交接。
建管交接时，应当符合下列条件：
（一）按照设计文件完成全部项目建设；
（二）植物长势良好，成活率达到国家、行业标准和其他强制性规定；
（三）附属设施和建筑小品保持完好；
（四）竣工验收合格，竣工资料齐全，竣工决算已由有关部门审定。
其他城市绿化工程的建管交接条件参照前款规定执行。
分项义务 · 「建管交接时，应当符合下列条件：」
-/
def check_3394170469fc_18 := review .obligation 4
theorem rule_3394170469fc_18 (xs : List Item) :
    check_3394170469fc_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3394170469fc_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3394170469fc_18 (List.replicate 4 .yes) = .clear := by decide
example : check_3394170469fc_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_3394170469fc_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第二条　本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理。」
-/
def domain_0404b09ee550_2 : Domain := ⟨"黑龙江省", "七台河市", "建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理", false⟩
def check_0404b09ee550_2 := route domain_0404b09ee550_2
theorem rule_0404b09ee550_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0404b09ee550_2 p c fact other = .included ↔ territory domain_0404b09ee550_2 p c ∧
    fact domain_0404b09ee550_2.subject = .yes ∧ (domain_0404b09ee550_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0404b09ee550_2 p c fact other
example : check_0404b09ee550_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_0404b09ee550_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0404b09ee550_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第八条　市、县（区）人民政府有关部门应当履行下列职责：
（一）城市管理主管部门负责建筑垃圾的监督管理和资源化利用工作；
（二）住房和城乡建设主管部门负责建设工程施工现场建筑垃圾管理及减量化工作；
（三）发展和改革、交通运输、公安、生态环境、财政、自然资源和规划、市场监督管理等部门，在各自职责范围内负责建筑垃圾的相关管理工作。
分项义务 · 「市、县（区）人民政府有关部门应当履行下列职责：」
-/
def check_0404b09ee550_8 := review .obligation 3
theorem rule_0404b09ee550_8 (xs : List Item) :
    check_0404b09ee550_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0404b09ee550_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0404b09ee550_8 (List.replicate 3 .yes) = .clear := by decide
example : check_0404b09ee550_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_0404b09ee550_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第十五条　装饰装修垃圾产生单位和个人应当遵守下列规定：
（一）装饰装修前将装修时间、地点、规模等信息告知管理责任人；
（二）将装饰装修垃圾分类投放至装饰装修垃圾投放点，并按照规定及时清运；
（三）不得将装饰装修垃圾混入生活垃圾；
（四）法律、法规的其他规定。
城市管理主管部门、乡（镇）人民政府、街道办事处应当对装饰装修垃圾产生单位和个人投放、清运装饰装修垃圾给予指导、服务。
分项义务 · 「装饰装修垃圾产生单位和个人应当遵守下列规定：」
-/
def check_0404b09ee550_15 := review .obligation 4
theorem rule_0404b09ee550_15 (xs : List Item) :
    check_0404b09ee550_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0404b09ee550_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0404b09ee550_15 (List.replicate 4 .yes) = .clear := by decide
example : check_0404b09ee550_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_0404b09ee550_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第十六条　装饰装修垃圾管理责任人应当履行下列职责：
（一）督促装饰装修垃圾产生单位和个人履行本条例第十五条规定；
（二）劝阻、制止违规投放行为，对不听劝阻的，及时报告并配合城市管理主管部门依法处理；
（三）对装饰装修垃圾产生单位和个人不及时清运的，由管理责任人负责清运，费用由产生装饰装修垃圾的单位和个人承担。
住宅小区的管理责任人除上述管理责任外，还应当合理设置装饰装修垃圾投放点。投放点的设置规范由市城市管理主管部门另行规定。
分项义务 · 「装饰装修垃圾管理责任人应当履行下列职责：」
-/
def check_0404b09ee550_16 := review .obligation 3
theorem rule_0404b09ee550_16 (xs : List Item) :
    check_0404b09ee550_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0404b09ee550_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0404b09ee550_16 (List.replicate 3 .yes) = .clear := by decide
example : check_0404b09ee550_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_0404b09ee550_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第二十三条　建筑垃圾利用和处置单位应当遵守下列规定：
（一）按照建筑垃圾处置核准文件确定的种类和数量接收、处置建筑垃圾；
（二）采取扬尘污染、水污染防控措施，保持场区、出入口、通行道路、附属设施以及周边环境整洁；
（三）按照规定在出口设置车辆冲洗设施并确保正常使用；
（四）落实环境保护和安全生产主体责任；
（五）法律、法规的其他规定。
建筑垃圾利用和处置单位因达到设计容量或者其他原因导致无法继续从事利用和处置活动的，应当在拟停止利用和处置活动三十日前书面报告城市管理主管部门。
分项义务 · 「建筑垃圾利用和处置单位应当遵守下列规定：」
-/
def check_0404b09ee550_23 := review .obligation 5
theorem rule_0404b09ee550_23 (xs : List Item) :
    check_0404b09ee550_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0404b09ee550_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0404b09ee550_23 (List.replicate 5 .yes) = .clear := by decide
example : check_0404b09ee550_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_0404b09ee550_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文
第二条　本市行政区域内停车设施的规划与建设以及停车服务与管理，适用本条例。
地域和事项 · 「本市行政区域内停车设施的规划与建设以及停车服务与管理，适用本条例。」
-/
def domain_db33760e3529_2 : Domain := ⟨"黑龙江省", "七台河市", "停车设施的规划与建设以及停车服务与管理", false⟩
def check_db33760e3529_2 := route domain_db33760e3529_2
theorem rule_db33760e3529_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db33760e3529_2 p c fact other = .included ↔ territory domain_db33760e3529_2 p c ∧
    fact domain_db33760e3529_2.subject = .yes ∧ (domain_db33760e3529_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db33760e3529_2 p c fact other
example : check_db33760e3529_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_db33760e3529_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db33760e3529_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文
第二十二条　机动车驾驶人停放车辆应当遵守下列规定：
（一）按照规定的时段、泊位标线、方向、准停车型停放；
（二）大、中型车辆不得在小型车泊位、城市主干路道路停车泊位停放；
（三）不得占用医院、学校、商场等公众聚集场所或者城市主干路免费停车泊位持续停车超过四十八小时；
（四）不得占用消防通道、人行道、盲道、公共绿地停放车辆，依法施划的道路停车泊位除外；
（五）非残疾人不得占用残疾人无障碍停车位，不充电的汽车（包括新能源汽车）不得占用配备有充电设备的泊位停放；
（六）按照规定支付车辆停放服务费用；
（七）法律、法规的其他相关规定。
分项义务 · 「机动车驾驶人停放车辆应当遵守下列规定：」
-/
def check_db33760e3529_22 := review .obligation 7
theorem rule_db33760e3529_22 (xs : List Item) :
    check_db33760e3529_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_db33760e3529_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_db33760e3529_22 (List.replicate 7 .yes) = .clear := by decide
example : check_db33760e3529_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_db33760e3529_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文
第七条　市、县（区）人民政府有关部门应当履行下列职责：
（一）生态环境主管部门对本行政区域内煤矸石污染环境防治工作实施统一监督管理；
（二）发展改革主管部门负责本行政区域内煤矸石综合利用活动的统一监督、管理、协调和促进工作；
（三）自然资源、林业和草原、城市管理、煤炭管理等部门，在各自职责范围内负责煤矸石污染环境防治的监督管理和促进综合利用工作。
分项义务 · 「市、县（区）人民政府有关部门应当履行下列职责：」
-/
def check_2a112754cd8e_7 := review .obligation 3
theorem rule_2a112754cd8e_7 (xs : List Item) :
    check_2a112754cd8e_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2a112754cd8e_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2a112754cd8e_7 (List.replicate 3 .yes) = .clear := by decide
example : check_2a112754cd8e_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_2a112754cd8e_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第二条　本市行政区域内美丽乡村规划和建设、人居环境提升及其他相关活动，适用本条例。
地域和事项 · 「本市行政区域内美丽乡村规划和建设、人居环境提升及其他相关活动，适用本条例。」
-/
def domain_e0e6eb9a73f8_2 : Domain := ⟨"黑龙江省", "七台河市", "美丽乡村规划和建设、人居环境提升及其他相关活动", false⟩
def check_e0e6eb9a73f8_2 := route domain_e0e6eb9a73f8_2
theorem rule_e0e6eb9a73f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0e6eb9a73f8_2 p c fact other = .included ↔ territory domain_e0e6eb9a73f8_2 p c ∧
    fact domain_e0e6eb9a73f8_2.subject = .yes ∧ (domain_e0e6eb9a73f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0e6eb9a73f8_2 p c fact other
example : check_e0e6eb9a73f8_2 "黑龙江省" "七台河市" (fun _ => .yes) .no = .included := by decide
example : check_e0e6eb9a73f8_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0e6eb9a73f8_2 "黑龙江省" "七台河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第二十九条　任何单位和个人不得实施下列行为：
（一）擅自拆除、迁移、改建、停用、损坏生活垃圾收集处理、污水处理、公共厕所等公共基础设施、设备或者改变其用途；
（二）违规搭建生产生活用房和畜禽养殖棚圈；
（三）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（四）向水体倾倒垃圾、污水、粪污和其他废弃物；
（五）将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋；
（六）随处张贴、喷涂广告和乱刻乱画；
（七）随地吐痰、便溺，乱扔果皮、纸屑等废弃物；
（八）其他影响村容村貌和清洁卫生的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_e0e6eb9a73f8_29 := review .prohibition 8
theorem rule_e0e6eb9a73f8_29 (xs : List Item) :
    check_e0e6eb9a73f8_29 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_e0e6eb9a73f8_29 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_e0e6eb9a73f8_29 (List.replicate 8 .no) = .clear := by decide
example : check_e0e6eb9a73f8_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_e0e6eb9a73f8_29 (List.replicate 7 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
