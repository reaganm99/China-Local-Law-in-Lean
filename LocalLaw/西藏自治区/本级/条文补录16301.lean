import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十三条（节选）　专项工作评议会议的程序：（一）被评议单位作专项工作报告；（二）常务委员会会议评议；
按引导语核对前两项的归属
-/
def check_015693da6be6_13 : Rule :=
  ⟨"专项工作评议会议的程序", .member, "被评议单位作专项工作报告", "常务委员会会议评议"⟩
theorem rule_015693da6be6_13 (e : Evidence) (i : Position) :
    review check_015693da6be6_13 e i = .listed ↔
    e.applies check_015693da6be6_13 i (words check_015693da6be6_13 i) = .yes ∧
    e.fact check_015693da6be6_13 i (words check_015693da6be6_13 i) = .yes :=
  positive_iff check_015693da6be6_13 e i
example : tests check_015693da6be6_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十八条（节选）　被评议单位有下列之一的，由自治区人民代表大会常务委员会主任会议责成被评议单位向常务委员会作出书面说明，也可以依法提出对其主要负责人的询问、质询和撤职案：（一）不按要求参加专项工作评议活动的；（二）不采取整改措施或不按时报告整改情况的；
按引导语核对前两项的归属
-/
def check_015693da6be6_18 : Rule :=
  ⟨"被评议单位有下列之一的，由自治区人民代表大会常务委员会主任会议责成被评议单位向常务委员会作出书面说明，也可以依法提出对其主要负责人的询问、质询和撤职案", .member, "不按要求参加专项工作评议活动的", "不采取整改措施或不按时报告整改情况的"⟩
theorem rule_015693da6be6_18 (e : Evidence) (i : Position) :
    review check_015693da6be6_18 e i = .listed ↔
    e.applies check_015693da6be6_18 i (words check_015693da6be6_18 i) = .yes ∧
    e.fact check_015693da6be6_18 i (words check_015693da6be6_18 i) = .yes :=
  positive_iff check_015693da6be6_18 e i
example : tests check_015693da6be6_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第五条（节选）　自治区人大常委会根据主任会议的提名，推选或者决定下列代理人选：（一）自治区人大常委会主任因健康状况不能工作或者缺位的时候，从自治区人大常委会副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止。（二）自治区主席因故不能担任职务的时候，从自治区副主席中决定代理主席的人选，直到主席恢复工作或者自治区人民代表大会选出新的主席为止。
按引导语核对前两项的归属
-/
def check_6075cdd2f89f_5 : Rule :=
  ⟨"自治区人大常委会根据主任会议的提名，推选或者决定下列代理人选", .member, "自治区人大常委会主任因健康状况不能工作或者缺位的时候，从自治区人大常委会副主任中推选一人代理主任的职务，直到主任恢复健康或者自治区人民代表大会选出新的主任为止", "自治区主席因故不能担任职务的时候，从自治区副主席中决定代理主席的人选，直到主席恢复工作或者自治区人民代表大会选出新的主席为止"⟩
theorem rule_6075cdd2f89f_5 (e : Evidence) (i : Position) :
    review check_6075cdd2f89f_5 e i = .listed ↔
    e.applies check_6075cdd2f89f_5 i (words check_6075cdd2f89f_5 i) = .yes ∧
    e.fact check_6075cdd2f89f_5 i (words check_6075cdd2f89f_5 i) = .yes :=
  positive_iff check_6075cdd2f89f_5 e i
example : tests check_6075cdd2f89f_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第八条（节选）　提出重大事项的议案和报告的程序：（一）自治区人民代表大会常务委员会主任会议提出的关于重大事项的议案，由自治区人民代表大会常务委员会主任会议提请自治区人民代表大会常务委员会审议。（二）自治区人民政府、自治区高级人民法院、自治区人民检察院、自治区人民代表大会各专门委员会提出的关于重大事项的议案或者报告，由自治区人民代表大会常务委员会主任会议决定提请自治区人民代表大会常务委员会审议，或者先交由自治区人民代表大会有关专门委员会审查，提出报告，再由自治区人民代表大会常务委员会主任会议决定提请自治区人民代表大会常务委员会审议。
按引导语核对前两项的归属
-/
def check_b64dcdc4c1c4_8 : Rule :=
  ⟨"提出重大事项的议案和报告的程序", .member, "自治区人民代表大会常务委员会主任会议提出的关于重大事项的议案，由自治区人民代表大会常务委员会主任会议提请自治区人民代表大会常务委员会审议", "自治区人民政府、自治区高级人民法院、自治区人民检察院、自治区人民代表大会各专门委员会提出的关于重大事项的议案或者报告，由自治区人民代表大会常务委员会主任会议决定提请自治区人民代表大会常务委员会审议，或者先交由自治区人民代表大会有关专门委员会审查，提出报告，再由自治区人民代表大会常务委员会主任会议决定提请自治区人民代表大会常务委员会审议"⟩
theorem rule_b64dcdc4c1c4_8 (e : Evidence) (i : Position) :
    review check_b64dcdc4c1c4_8 e i = .listed ↔
    e.applies check_b64dcdc4c1c4_8 i (words check_b64dcdc4c1c4_8 i) = .yes ∧
    e.fact check_b64dcdc4c1c4_8 i (words check_b64dcdc4c1c4_8 i) = .yes :=
  positive_iff check_b64dcdc4c1c4_8 e i
example : tests check_b64dcdc4c1c4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十九条（节选）　公路、公路用地、公路两侧建筑控制区内从事下列行为的，应当征得交通主管部门或公路管理机构同意：（一）修建铁路、机场、电站、通信设施、水利工程和其他建设工程需要占用、挖掘公路或者使公路改线的;（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的;
按引导语核对前两项的归属
-/
def check_e82a8b2dd0b1_49 : Rule :=
  ⟨"公路、公路用地、公路两侧建筑控制区内从事下列行为的，应当征得交通主管部门或公路管理机构同意", .member, "修建铁路、机场、电站、通信设施、水利工程和其他建设工程需要占用、挖掘公路或者使公路改线的", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施的"⟩
theorem rule_e82a8b2dd0b1_49 (e : Evidence) (i : Position) :
    review check_e82a8b2dd0b1_49 e i = .listed ↔
    e.applies check_e82a8b2dd0b1_49 i (words check_e82a8b2dd0b1_49 i) = .yes ∧
    e.fact check_e82a8b2dd0b1_49 i (words check_e82a8b2dd0b1_49 i) = .yes :=
  positive_iff check_e82a8b2dd0b1_49 e i
example : tests check_e82a8b2dd0b1_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第三条（节选）　因下列原因之一，代表资格自行终止而出缺的，可以补选：(一)代表死亡的；(二)代表调离或迁出本行政区域的；
按引导语核对前两项的归属
-/
def check_41dd7a62095c_3 : Rule :=
  ⟨"因下列原因之一，代表资格自行终止而出缺的，可以补选", .member, "代表死亡的", "代表调离或迁出本行政区域的"⟩
theorem rule_41dd7a62095c_3 (e : Evidence) (i : Position) :
    review check_41dd7a62095c_3 e i = .listed ↔
    e.applies check_41dd7a62095c_3 i (words check_41dd7a62095c_3 i) = .yes ∧
    e.fact check_41dd7a62095c_3 i (words check_41dd7a62095c_3 i) = .yes :=
  positive_iff check_41dd7a62095c_3 e i
example : tests check_41dd7a62095c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第六条（节选）　自治区各级人民代表大会常务委员会从以下方面对本级人民政府、人民法院、人民检察院的工作进行监督：(一)宪法、法律、行政法规、地方性法规的遵守和执行情况；(二)本级和上级人大及其常委会的决议、决定的执行情况；
按引导语核对前两项的归属
-/
def check_89497bbd3ef3_6 : Rule :=
  ⟨"自治区各级人民代表大会常务委员会从以下方面对本级人民政府、人民法院、人民检察院的工作进行监督", .member, "宪法、法律、行政法规、地方性法规的遵守和执行情况", "本级和上级人大及其常委会的决议、决定的执行情况"⟩
theorem rule_89497bbd3ef3_6 (e : Evidence) (i : Position) :
    review check_89497bbd3ef3_6 e i = .listed ↔
    e.applies check_89497bbd3ef3_6 i (words check_89497bbd3ef3_6 i) = .yes ∧
    e.fact check_89497bbd3ef3_6 i (words check_89497bbd3ef3_6 i) = .yes :=
  positive_iff check_89497bbd3ef3_6 e i
example : tests check_89497bbd3ef3_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第二十条（节选）　自治区各级人民代表大会常务委员会对本条例第十九条所列行为可区别不同情况，对有关国家机关和工作人员作如下处理：(一)撤销或责成有关机关自行纠正不适当的规章、规定、决议、决定、命令、通告、通令以及错误的批复、解释；(二)责成作出检查；
按引导语核对前两项的归属
-/
def check_89497bbd3ef3_20 : Rule :=
  ⟨"自治区各级人民代表大会常务委员会对本条例第十九条所列行为可区别不同情况，对有关国家机关和工作人员作如下处理", .member, "撤销或责成有关机关自行纠正不适当的规章、规定、决议、决定、命令、通告、通令以及错误的批复、解释", "责成作出检查"⟩
theorem rule_89497bbd3ef3_20 (e : Evidence) (i : Position) :
    review check_89497bbd3ef3_20 e i = .listed ↔
    e.applies check_89497bbd3ef3_20 i (words check_89497bbd3ef3_20 i) = .yes ∧
    e.fact check_89497bbd3ef3_20 i (words check_89497bbd3ef3_20 i) = .yes :=
  positive_iff check_89497bbd3ef3_20 e i
example : tests check_89497bbd3ef3_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十五条（节选）　生产经营单位应当具备下列安全生产条件：（一）依法取得相应证照；（二）生产经营场所和设施设备符合有关安全生产法律、法规的规定和国家标准或者行业标准；
按引导语核对前两项义务
-/
def check_c565314c7ae0_15 : Rule :=
  ⟨"生产经营单位应当具备下列安全生产条件", .must, "依法取得相应证照", "生产经营场所和设施设备符合有关安全生产法律、法规的规定和国家标准或者行业标准"⟩
theorem rule_c565314c7ae0_15 (e : Evidence) (i : Position) :
    review check_c565314c7ae0_15 e i = .fulfilled ↔
    e.applies check_c565314c7ae0_15 i (words check_c565314c7ae0_15 i) = .yes ∧
    e.fact check_c565314c7ae0_15 i (words check_c565314c7ae0_15 i) = .yes :=
  positive_iff check_c565314c7ae0_15 e i
example : tests check_c565314c7ae0_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十一条（节选）　县级以上人民政府或者其教育行政部门有下列情形之一的，由上级人民政府或者其上级教育行政部门责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人依法给予行政处分：(一)改变或者变相改变公办学校性质的；（二）将学校分为重点学校和非重点学校的；
按引导语核对前两项的归属
-/
def check_b7c3d480147a_51 : Rule :=
  ⟨"县级以上人民政府或者其教育行政部门有下列情形之一的，由上级人民政府或者其上级教育行政部门责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人依法给予行政处分", .member, "改变或者变相改变公办学校性质的", "将学校分为重点学校和非重点学校的"⟩
theorem rule_b7c3d480147a_51 (e : Evidence) (i : Position) :
    review check_b7c3d480147a_51 e i = .listed ↔
    e.applies check_b7c3d480147a_51 i (words check_b7c3d480147a_51 i) = .yes ∧
    e.fact check_b7c3d480147a_51 i (words check_b7c3d480147a_51 i) = .yes :=
  positive_iff check_b7c3d480147a_51 e i
example : tests check_b7c3d480147a_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十八条（节选）　因下列原因之一，代表资格自行终止而出缺的，应当补选：（一）调离或者迁出本行政区域的；（二）被依法罢免的；
按引导语核对前两项的归属
-/
def check_758e72528b0c_58 : Rule :=
  ⟨"因下列原因之一，代表资格自行终止而出缺的，应当补选", .member, "调离或者迁出本行政区域的", "被依法罢免的"⟩
theorem rule_758e72528b0c_58 (e : Evidence) (i : Position) :
    review check_758e72528b0c_58 e i = .listed ↔
    e.applies check_758e72528b0c_58 i (words check_758e72528b0c_58 i) = .yes ∧
    e.fact check_758e72528b0c_58 i (words check_758e72528b0c_58 i) = .yes :=
  positive_iff check_758e72528b0c_58 e i
example : tests check_758e72528b0c_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十条（节选）　公民和组织不得从事下列危害国家安全的活动：（一）散布、传播危害国家安全的言论，制作、散布、传播危害国家安全的书籍、图片、标识、音像制品等；（二）组织、策划、指挥、实施、煽动、参与破坏国家统一、民族团结和社会稳定的活动；
按引导语核对前两项禁止事项
-/
def check_c64de994d8bc_10 : Rule :=
  ⟨"公民和组织不得从事下列危害国家安全的活动", .ban, "散布、传播危害国家安全的言论，制作、散布、传播危害国家安全的书籍、图片、标识、音像制品等", "组织、策划、指挥、实施、煽动、参与破坏国家统一、民族团结和社会稳定的活动"⟩
theorem rule_c64de994d8bc_10 (e : Evidence) (i : Position) :
    review check_c64de994d8bc_10 e i = .prohibited ↔
    e.applies check_c64de994d8bc_10 i (words check_c64de994d8bc_10 i) = .yes ∧
    e.fact check_c64de994d8bc_10 i (words check_c64de994d8bc_10 i) = .yes :=
  positive_iff check_c64de994d8bc_10 e i
example : tests check_c64de994d8bc_10 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十三条（节选）　国土空间总体规划确需修改的，应当符合下列情形之一：（一）国家战略、重大政策调整；（二）行政区划调整；
按引导语核对前两项的归属
-/
def check_b0e19c782bc7_13 : Rule :=
  ⟨"国土空间总体规划确需修改的，应当符合下列情形之一", .member, "国家战略、重大政策调整", "行政区划调整"⟩
theorem rule_b0e19c782bc7_13 (e : Evidence) (i : Position) :
    review check_b0e19c782bc7_13 e i = .listed ↔
    e.applies check_b0e19c782bc7_13 i (words check_b0e19c782bc7_13 i) = .yes ∧
    e.fact check_b0e19c782bc7_13 i (words check_b0e19c782bc7_13 i) = .yes :=
  positive_iff check_b0e19c782bc7_13 e i
example : tests check_b0e19c782bc7_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第四条（节选）　居民委员会的任务：(一)宣传宪法、法律、法规和党的路线、方针、政策，维护居民的合法权益，教育居民遵纪守法、增强民族团结、维护祖国统一、爱护公共财产、履行依法应尽的义务；(二)组织和监督居民公约的制定和执行，开展创建“文明居民”、“文明院”、“五好家庭”等多种形式的社会主义精神文明建设活动；
按引导语核对前两项的归属
-/
def check_67c994c5df06_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和党的路线、方针、政策，维护居民的合法权益，教育居民遵纪守法、增强民族团结、维护祖国统一、爱护公共财产、履行依法应尽的义务", "组织和监督居民公约的制定和执行，开展创建“文明居民”、“文明院”、“五好家庭”等多种形式的社会主义精神文明建设活动"⟩
theorem rule_67c994c5df06_4 (e : Evidence) (i : Position) :
    review check_67c994c5df06_4 e i = .listed ↔
    e.applies check_67c994c5df06_4 i (words check_67c994c5df06_4 i) = .yes ∧
    e.fact check_67c994c5df06_4 i (words check_67c994c5df06_4 i) = .yes :=
  positive_iff check_67c994c5df06_4 e i
example : tests check_67c994c5df06_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十六条（节选）　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情况的，工会组织应当代表职工与企业、事业单位、社会组织交涉，要求采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会组织作出答复；企业、事业单位、社会组织拒不改正的，工会组织可以请求当地人民政府依法作出处理：（一）克扣、拖欠职工工资，或者未按照当地最低工资标准支付职工工资的；（二）不按照规定或者约定提供劳动安全卫生条件的；
按引导语核对前两项的归属
-/
def check_6b3e1c481ee2_26 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情况的，工会组织应当代表职工与企业、事业单位、社会组织交涉，要求采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会组织作出答复；企业、事业单位、社会组织拒不改正的，工会组织可以请求当地人民政府依法作出处理", .member, "克扣、拖欠职工工资，或者未按照当地最低工资标准支付职工工资的", "不按照规定或者约定提供劳动安全卫生条件的"⟩
theorem rule_6b3e1c481ee2_26 (e : Evidence) (i : Position) :
    review check_6b3e1c481ee2_26 e i = .listed ↔
    e.applies check_6b3e1c481ee2_26 i (words check_6b3e1c481ee2_26 i) = .yes ∧
    e.fact check_6b3e1c481ee2_26 i (words check_6b3e1c481ee2_26 i) = .yes :=
  positive_iff check_6b3e1c481ee2_26 e i
example : tests check_6b3e1c481ee2_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十二条（节选）　工会经费的来源：（一）工会会员缴纳的会费；（二）建立工会组织的用人单位按每月全部职工工资总额的百分之二向工会拨缴的经费；
按引导语核对前两项的归属
-/
def check_6b3e1c481ee2_32 : Rule :=
  ⟨"工会经费的来源", .member, "工会会员缴纳的会费", "建立工会组织的用人单位按每月全部职工工资总额的百分之二向工会拨缴的经费"⟩
theorem rule_6b3e1c481ee2_32 (e : Evidence) (i : Position) :
    review check_6b3e1c481ee2_32 e i = .listed ↔
    e.applies check_6b3e1c481ee2_32 i (words check_6b3e1c481ee2_32 i) = .yes ∧
    e.fact check_6b3e1c481ee2_32 i (words check_6b3e1c481ee2_32 i) = .yes :=
  positive_iff check_6b3e1c481ee2_32 e i
example : tests check_6b3e1c481ee2_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第五十条（节选）　违反本办法规定有下列行为之一的，由县级以上人民政府档案行政部门责令限期改正；情节严重的，对其直接负责的主管人员或者其他直接责任人员依法给予处分：（一）不按照规定归档或者不按期移交档案的；（二）不按规定开放档案的；
按引导语核对前两项的归属
-/
def check_2baa97a9bbce_50 : Rule :=
  ⟨"违反本办法规定有下列行为之一的，由县级以上人民政府档案行政部门责令限期改正；情节严重的，对其直接负责的主管人员或者其他直接责任人员依法给予处分", .member, "不按照规定归档或者不按期移交档案的", "不按规定开放档案的"⟩
theorem rule_2baa97a9bbce_50 (e : Evidence) (i : Position) :
    review check_2baa97a9bbce_50 e i = .listed ↔
    e.applies check_2baa97a9bbce_50 i (words check_2baa97a9bbce_50 i) = .yes ∧
    e.fact check_2baa97a9bbce_50 i (words check_2baa97a9bbce_50 i) = .yes :=
  positive_iff check_2baa97a9bbce_50 e i
example : tests check_2baa97a9bbce_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第六十四条（节选）　经营者违反本办法规定，有下列行为之一的，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由工商行政管理部门责令限期改正，可以根据情节单处或者并处警告、没收违法所得，并按照下列规定予以罚款；情节严重的，责令停业整顿：（一）未按照规定保存进货时的原始发票、单据等能够证明进货来源的文件资料的，处以2000元以上5000元以下的罚款；（二）强迫消费者购买商品或者接受服务的，处以违法所得三倍罚款；
按引导语核对前两项的归属
-/
def check_eb986fca3ed3_64 : Rule :=
  ⟨"经营者违反本办法规定，有下列行为之一的，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由工商行政管理部门责令限期改正，可以根据情节单处或者并处警告、没收违法所得，并按照下列规定予以罚款；情节严重的，责令停业整顿", .member, "未按照规定保存进货时的原始发票、单据等能够证明进货来源的文件资料的，处以2000元以上5000元以下的罚款", "强迫消费者购买商品或者接受服务的，处以违法所得三倍罚款"⟩
theorem rule_eb986fca3ed3_64 (e : Evidence) (i : Position) :
    review check_eb986fca3ed3_64 e i = .listed ↔
    e.applies check_eb986fca3ed3_64 i (words check_eb986fca3ed3_64 i) = .yes ∧
    e.fact check_eb986fca3ed3_64 i (words check_eb986fca3ed3_64 i) = .yes :=
  positive_iff check_eb986fca3ed3_64 e i
example : tests check_eb986fca3ed3_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十三条（节选）　有下列情形之一的，没收渔获物、违法所得和渔具，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，可以没收渔船：（一）违反禁渔区、禁渔期的规定从事捕捞活动；（二）使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞；
按引导语核对前两项的归属
-/
def check_aa2f8c3a4e9c_33 : Rule :=
  ⟨"有下列情形之一的，没收渔获物、违法所得和渔具，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，可以没收渔船", .member, "违反禁渔区、禁渔期的规定从事捕捞活动", "使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具进行捕捞"⟩
theorem rule_aa2f8c3a4e9c_33 (e : Evidence) (i : Position) :
    review check_aa2f8c3a4e9c_33 e i = .listed ↔
    e.applies check_aa2f8c3a4e9c_33 i (words check_aa2f8c3a4e9c_33 i) = .yes ∧
    e.fact check_aa2f8c3a4e9c_33 i (words check_aa2f8c3a4e9c_33 i) = .yes :=
  positive_iff check_aa2f8c3a4e9c_33 e i
example : tests check_aa2f8c3a4e9c_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第七条（节选）　为了保证矿山安全，地质勘探报告必须为矿山设计提供以下技术资料：（一）较大断层、破碎带、滑破、泥石流、山洪、地震的性质和规模；（二）含水层（包括溶洞）和滴水层的岩性、层厚、产状、各含水层之间、地表水和地下水之间的水力联系，地下水的潜水位、水质、水量和流向，地面水流系统、当地降水量和最高洪水位；
按引导语核对前两项义务
-/
def check_6dd67b2d6b66_7 : Rule :=
  ⟨"为了保证矿山安全，地质勘探报告必须为矿山设计提供以下技术资料", .must, "较大断层、破碎带、滑破、泥石流、山洪、地震的性质和规模", "含水层（包括溶洞）和滴水层的岩性、层厚、产状、各含水层之间、地表水和地下水之间的水力联系，地下水的潜水位、水质、水量和流向，地面水流系统、当地降水量和最高洪水位"⟩
theorem rule_6dd67b2d6b66_7 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_7 e i = .fulfilled ↔
    e.applies check_6dd67b2d6b66_7 i (words check_6dd67b2d6b66_7 i) = .yes ∧
    e.fact check_6dd67b2d6b66_7 i (words check_6dd67b2d6b66_7 i) = .yes :=
  positive_iff check_6dd67b2d6b66_7 e i
example : tests check_6dd67b2d6b66_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十八条（节选）　按以下要求定期检测：（一）粉尘作业点，每月至少检测2次；（二）三硝基甲苯作业点，每月至少检测1次；
按引导语核对前两项的归属
-/
def check_6dd67b2d6b66_18 : Rule :=
  ⟨"按以下要求定期检测", .member, "粉尘作业点，每月至少检测2次", "三硝基甲苯作业点，每月至少检测1次"⟩
theorem rule_6dd67b2d6b66_18 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_18 e i = .listed ↔
    e.applies check_6dd67b2d6b66_18 i (words check_6dd67b2d6b66_18 i) = .yes ∧
    e.fact check_6dd67b2d6b66_18 i (words check_6dd67b2d6b66_18 i) = .yes :=
  positive_iff check_6dd67b2d6b66_18 e i
example : tests check_6dd67b2d6b66_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十五条（节选）　矿长对企业的安全生产工作负有下列责任：（一）认真贯彻执行《矿山安全法》、《实施条例》和本办法以及其他法律、法规中有关矿山安全生产的规定；（二）制定本企业安全生产管理制度；
按引导语核对前两项的归属
-/
def check_6dd67b2d6b66_25 : Rule :=
  ⟨"矿长对企业的安全生产工作负有下列责任", .member, "认真贯彻执行《矿山安全法》、《实施条例》和本办法以及其他法律、法规中有关矿山安全生产的规定", "制定本企业安全生产管理制度"⟩
theorem rule_6dd67b2d6b66_25 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_25 e i = .listed ↔
    e.applies check_6dd67b2d6b66_25 i (words check_6dd67b2d6b66_25 i) = .yes ∧
    e.fact check_6dd67b2d6b66_25 i (words check_6dd67b2d6b66_25 i) = .yes :=
  positive_iff check_6dd67b2d6b66_25 e i
example : tests check_6dd67b2d6b66_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十六条（节选）　矿山企业职工对矿山安全卫生监督与管理有以下权利和义务：（一）遵守《矿山安全法》，监督本办法的执行；（二）遵守劳动纪律，执行安全规程和企业规章制度；
按引导语核对前两项的归属
-/
def check_6dd67b2d6b66_26 : Rule :=
  ⟨"矿山企业职工对矿山安全卫生监督与管理有以下权利和义务", .member, "遵守《矿山安全法》，监督本办法的执行", "遵守劳动纪律，执行安全规程和企业规章制度"⟩
theorem rule_6dd67b2d6b66_26 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_26 e i = .listed ↔
    e.applies check_6dd67b2d6b66_26 i (words check_6dd67b2d6b66_26 i) = .yes ∧
    e.fact check_6dd67b2d6b66_26 i (words check_6dd67b2d6b66_26 i) = .yes :=
  positive_iff check_6dd67b2d6b66_26 e i
example : tests check_6dd67b2d6b66_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十七条（节选）　各地（市）以上劳动行政主管部门的劳动安全监察机构对矿山安全工作行使下列监督职责：（一）宣传安全生产方针和矿山安全法律、法规，检查矿山企业和矿山企业主管部门贯彻执行矿山安全法律、法规情况；（二）检查矿山企业职工安全教育、培训情况；
按引导语核对前两项义务
-/
def check_6dd67b2d6b66_37 : Rule :=
  ⟨"各地（市）以上劳动行政主管部门的劳动安全监察机构对矿山安全工作行使下列监督职责", .must, "宣传安全生产方针和矿山安全法律、法规，检查矿山企业和矿山企业主管部门贯彻执行矿山安全法律、法规情况", "检查矿山企业职工安全教育、培训情况"⟩
theorem rule_6dd67b2d6b66_37 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_37 e i = .fulfilled ↔
    e.applies check_6dd67b2d6b66_37 i (words check_6dd67b2d6b66_37 i) = .yes ∧
    e.fact check_6dd67b2d6b66_37 i (words check_6dd67b2d6b66_37 i) = .yes :=
  positive_iff check_6dd67b2d6b66_37 e i
example : tests check_6dd67b2d6b66_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六十条（节选）　矿山企业作业人员有下列行为之一造成矿山事故的，由企业给予行政处分；构成犯罪的，依法追究刑事责任：（一）不服从管理的；（二）违章作业的；
按引导语核对前两项的归属
-/
def check_6dd67b2d6b66_60 : Rule :=
  ⟨"矿山企业作业人员有下列行为之一造成矿山事故的，由企业给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不服从管理的", "违章作业的"⟩
theorem rule_6dd67b2d6b66_60 (e : Evidence) (i : Position) :
    review check_6dd67b2d6b66_60 e i = .listed ↔
    e.applies check_6dd67b2d6b66_60 i (words check_6dd67b2d6b66_60 i) = .yes ∧
    e.fact check_6dd67b2d6b66_60 i (words check_6dd67b2d6b66_60 i) = .yes :=
  positive_iff check_6dd67b2d6b66_60 e i
example : tests check_6dd67b2d6b66_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第五条（节选）　县级以上人民政府农业农村、林业和草原主管部门分别负责农作物、林木、草种子工作，主要职责是：（一）贯彻执行农作物、林木、草种子相关的法律、法规和规章；（二）实施种业发展规划；
按引导语核对前两项义务
-/
def check_ff32757226c4_5 : Rule :=
  ⟨"县级以上人民政府农业农村、林业和草原主管部门分别负责农作物、林木、草种子工作，主要职责是", .must, "贯彻执行农作物、林木、草种子相关的法律、法规和规章", "实施种业发展规划"⟩
theorem rule_ff32757226c4_5 (e : Evidence) (i : Position) :
    review check_ff32757226c4_5 e i = .fulfilled ↔
    e.applies check_ff32757226c4_5 i (words check_ff32757226c4_5 i) = .yes ∧
    e.fact check_ff32757226c4_5 i (words check_ff32757226c4_5 i) = .yes :=
  positive_iff check_ff32757226c4_5 e i
example : tests check_ff32757226c4_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十四条（节选）　统计调查中获得的以下能够识别或者推断单个统计调查对象身份的统计资料，任何单位和个人不得对外提供、泄露，不得作为考核、评比、排序以及处罚等的依据：（一）直接标明单个统计调查对象身份的资料；（二）通过地址、编码、有关公开资料等相关信息可以识别或者推断出单个统计调查对象身份的资料；
按引导语核对前两项的归属
-/
def check_e43192586c54_34 : Rule :=
  ⟨"统计调查中获得的以下能够识别或者推断单个统计调查对象身份的统计资料，任何单位和个人不得对外提供、泄露，不得作为考核、评比、排序以及处罚等的依据", .member, "直接标明单个统计调查对象身份的资料", "通过地址、编码、有关公开资料等相关信息可以识别或者推断出单个统计调查对象身份的资料"⟩
theorem rule_e43192586c54_34 (e : Evidence) (i : Position) :
    review check_e43192586c54_34 e i = .listed ↔
    e.applies check_e43192586c54_34 i (words check_e43192586c54_34 i) = .yes ∧
    e.fact check_e43192586c54_34 i (words check_e43192586c54_34 i) = .yes :=
  positive_iff check_e43192586c54_34 e i
example : tests check_e43192586c54_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四十六条（节选）　县级以上人民政府统计机构或者有关部门在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分：（一）未经批准擅自组织实施统计调查的；（二）未经批准擅自变更统计调查制度内容的；
按引导语核对前两项的归属
-/
def check_e43192586c54_46 : Rule :=
  ⟨"县级以上人民政府统计机构或者有关部门在组织实施统计调查活动中有下列行为之一的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分", .member, "未经批准擅自组织实施统计调查的", "未经批准擅自变更统计调查制度内容的"⟩
theorem rule_e43192586c54_46 (e : Evidence) (i : Position) :
    review check_e43192586c54_46 e i = .listed ↔
    e.applies check_e43192586c54_46 i (words check_e43192586c54_46 i) = .yes ∧
    e.fact check_e43192586c54_46 i (words check_e43192586c54_46 i) = .yes :=
  positive_iff check_e43192586c54_46 e i
example : tests check_e43192586c54_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十二条（节选）　保护范围内禁止下列行为：（一）在文物保护标志上刻划、涂画、张贴；（二）攀登、翻越文物和保护设施；
按引导语核对前两项禁止事项
-/
def check_bc75d3aab00d_12 : Rule :=
  ⟨"保护范围内禁止下列行为", .ban, "在文物保护标志上刻划、涂画、张贴", "攀登、翻越文物和保护设施"⟩
theorem rule_bc75d3aab00d_12 (e : Evidence) (i : Position) :
    review check_bc75d3aab00d_12 e i = .prohibited ↔
    e.applies check_bc75d3aab00d_12 i (words check_bc75d3aab00d_12 i) = .yes ∧
    e.fact check_bc75d3aab00d_12 i (words check_bc75d3aab00d_12 i) = .yes :=
  positive_iff check_bc75d3aab00d_12 e i
example : tests check_bc75d3aab00d_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十七条（节选）　教育督导机构对学校实施教育督导，包括下列事项：（一）依法依规办学情况；（二）党建及党建带团建队建情况；
按引导语核对前两项的归属
-/
def check_23ef6a56e9fa_17 : Rule :=
  ⟨"教育督导机构对学校实施教育督导，包括下列事项", .member, "依法依规办学情况", "党建及党建带团建队建情况"⟩
theorem rule_23ef6a56e9fa_17 (e : Evidence) (i : Position) :
    review check_23ef6a56e9fa_17 e i = .listed ↔
    e.applies check_23ef6a56e9fa_17 i (words check_23ef6a56e9fa_17 i) = .yes ∧
    e.fact check_23ef6a56e9fa_17 i (words check_23ef6a56e9fa_17 i) = .yes :=
  positive_iff check_23ef6a56e9fa_17 e i
example : tests check_23ef6a56e9fa_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十三条（节选）　实施专项督导或者综合督导，应当制定督导方案，按照下列程序进行：（一）教育督导机构实施专项督导应当提前十五日向被督导单位发出书面督导通知，实施综合督导应当提前六十日向被督导单位发出书面督导通知；（二）教育督导机构要求被督导单位组织自评的，被督导单位应当在规定期限内报送自评报告和相关材料，督导小组应当对自评报告进行审核；
按引导语核对前两项的归属
-/
def check_23ef6a56e9fa_23 : Rule :=
  ⟨"实施专项督导或者综合督导，应当制定督导方案，按照下列程序进行", .member, "教育督导机构实施专项督导应当提前十五日向被督导单位发出书面督导通知，实施综合督导应当提前六十日向被督导单位发出书面督导通知", "教育督导机构要求被督导单位组织自评的，被督导单位应当在规定期限内报送自评报告和相关材料，督导小组应当对自评报告进行审核"⟩
theorem rule_23ef6a56e9fa_23 (e : Evidence) (i : Position) :
    review check_23ef6a56e9fa_23 e i = .listed ↔
    e.applies check_23ef6a56e9fa_23 i (words check_23ef6a56e9fa_23 i) = .yes ∧
    e.fact check_23ef6a56e9fa_23 i (words check_23ef6a56e9fa_23 i) = .yes :=
  positive_iff check_23ef6a56e9fa_23 e i
example : tests check_23ef6a56e9fa_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十二条（节选）　从事文化经营活动的单位或者个人在经营活动中不得有下列内容：（一）违反宪法确定的基本原则；（二）危害国家主权、统一和领土完整；
按引导语核对前两项禁止事项
-/
def check_b62d991f8e76_22 : Rule :=
  ⟨"从事文化经营活动的单位或者个人在经营活动中不得有下列内容", .ban, "违反宪法确定的基本原则", "危害国家主权、统一和领土完整"⟩
theorem rule_b62d991f8e76_22 (e : Evidence) (i : Position) :
    review check_b62d991f8e76_22 e i = .prohibited ↔
    e.applies check_b62d991f8e76_22 i (words check_b62d991f8e76_22 i) = .yes ∧
    e.fact check_b62d991f8e76_22 i (words check_b62d991f8e76_22 i) = .yes :=
  positive_iff check_b62d991f8e76_22 e i
example : tests check_b62d991f8e76_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十二条（节选）　禁止在机场内从事下列扰乱或者妨碍公共秩序的行为：（一）强行闯入明令禁止的区域；（二）强行登、占航空器；
按引导语核对前两项禁止事项
-/
def check_655d09f74285_62 : Rule :=
  ⟨"禁止在机场内从事下列扰乱或者妨碍公共秩序的行为", .ban, "强行闯入明令禁止的区域", "强行登、占航空器"⟩
theorem rule_655d09f74285_62 (e : Evidence) (i : Position) :
    review check_655d09f74285_62 e i = .prohibited ↔
    e.applies check_655d09f74285_62 i (words check_655d09f74285_62 i) = .yes ∧
    e.fact check_655d09f74285_62 i (words check_655d09f74285_62 i) = .yes :=
  positive_iff check_655d09f74285_62 e i
example : tests check_655d09f74285_62 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第六条（节选）　法治宣传教育的基本任务：（一）宣传习近平法治思想和新时代党的治藏方略；（二）宣传以宪法为核心的中国特色社会主义法律体系，普及宪法、法律法规；
按引导语核对前两项的归属
-/
def check_ea614c42eb4b_6 : Rule :=
  ⟨"法治宣传教育的基本任务", .member, "宣传习近平法治思想和新时代党的治藏方略", "宣传以宪法为核心的中国特色社会主义法律体系，普及宪法、法律法规"⟩
theorem rule_ea614c42eb4b_6 (e : Evidence) (i : Position) :
    review check_ea614c42eb4b_6 e i = .listed ↔
    e.applies check_ea614c42eb4b_6 i (words check_ea614c42eb4b_6 i) = .yes ∧
    e.fact check_ea614c42eb4b_6 i (words check_ea614c42eb4b_6 i) = .yes :=
  positive_iff check_ea614c42eb4b_6 e i
example : tests check_ea614c42eb4b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十五条（节选）　国家机关及其工作人员有下列行为之一的，由主管部门或者所在单位对负责的主管人员和其他直接责任人员给予行政处分；涉嫌犯罪的，移交司法机关处理：(一)对流动人口依法申办的服务管理事项，不予办理的;(二)对侵害流动人口合法权益的行为不依法处理的;
按引导语核对前两项的归属
-/
def check_485bb695aa8b_45 : Rule :=
  ⟨"国家机关及其工作人员有下列行为之一的，由主管部门或者所在单位对负责的主管人员和其他直接责任人员给予行政处分；涉嫌犯罪的，移交司法机关处理", .member, "对流动人口依法申办的服务管理事项，不予办理的", "对侵害流动人口合法权益的行为不依法处理的"⟩
theorem rule_485bb695aa8b_45 (e : Evidence) (i : Position) :
    review check_485bb695aa8b_45 e i = .listed ↔
    e.applies check_485bb695aa8b_45 i (words check_485bb695aa8b_45 i) = .yes ∧
    e.fact check_485bb695aa8b_45 i (words check_485bb695aa8b_45 i) = .yes :=
  positive_iff check_485bb695aa8b_45 e i
example : tests check_485bb695aa8b_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当履行下列消防工作职责：（一）指导、支持、帮助村（居）民委员会开展群众性的消防工作，做好消防宣传教育工作；（二）组织、开展消防安全知识宣传教育和火灾扑救演练；
按引导语核对前两项义务
-/
def check_a62c00e7ea04_14 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当履行下列消防工作职责", .must, "指导、支持、帮助村（居）民委员会开展群众性的消防工作，做好消防宣传教育工作", "组织、开展消防安全知识宣传教育和火灾扑救演练"⟩
theorem rule_a62c00e7ea04_14 (e : Evidence) (i : Position) :
    review check_a62c00e7ea04_14 e i = .fulfilled ↔
    e.applies check_a62c00e7ea04_14 i (words check_a62c00e7ea04_14 i) = .yes ∧
    e.fact check_a62c00e7ea04_14 i (words check_a62c00e7ea04_14 i) = .yes :=
  positive_iff check_a62c00e7ea04_14 e i
example : tests check_a62c00e7ea04_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十一条（节选）　公民应当履行下列消防安全义务：（一）遵守消防法律法规和有关消防安全规定；（二）安全用火、用电、用油、用气；
按引导语核对前两项义务
-/
def check_a62c00e7ea04_21 : Rule :=
  ⟨"公民应当履行下列消防安全义务", .must, "遵守消防法律法规和有关消防安全规定", "安全用火、用电、用油、用气"⟩
theorem rule_a62c00e7ea04_21 (e : Evidence) (i : Position) :
    review check_a62c00e7ea04_21 e i = .fulfilled ↔
    e.applies check_a62c00e7ea04_21 i (words check_a62c00e7ea04_21 i) = .yes ∧
    e.fact check_a62c00e7ea04_21 i (words check_a62c00e7ea04_21 i) = .yes :=
  positive_iff check_a62c00e7ea04_21 e i
example : tests check_a62c00e7ea04_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十九条（节选）　县级以上人民政府消防救援机构应当将下列单位确定为本行政区域内消防安全重点单位，并由应急管理部门报本级人民政府备案：（一）国家机关；（二）新闻出版、广播电视、电力、邮电通信等单位；
按引导语核对前两项的归属
-/
def check_a62c00e7ea04_39 : Rule :=
  ⟨"县级以上人民政府消防救援机构应当将下列单位确定为本行政区域内消防安全重点单位，并由应急管理部门报本级人民政府备案", .member, "国家机关", "新闻出版、广播电视、电力、邮电通信等单位"⟩
theorem rule_a62c00e7ea04_39 (e : Evidence) (i : Position) :
    review check_a62c00e7ea04_39 e i = .listed ↔
    e.applies check_a62c00e7ea04_39 i (words check_a62c00e7ea04_39 i) = .yes ∧
    e.fact check_a62c00e7ea04_39 i (words check_a62c00e7ea04_39 i) = .yes :=
  positive_iff check_a62c00e7ea04_39 e i
example : tests check_a62c00e7ea04_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十七条（节选）　登山活动应当遵守下列规定：（一）攀登中外边界山峰时，不得进行有损中国主权和影响与邻国关系的活动；（二）使用山峰的名称、海拔高度，以国务院自然资源主管部门公布的为准；
按引导语核对前两项的归属
-/
def check_f134837770a5_17 : Rule :=
  ⟨"登山活动应当遵守下列规定", .member, "攀登中外边界山峰时，不得进行有损中国主权和影响与邻国关系的活动", "使用山峰的名称、海拔高度，以国务院自然资源主管部门公布的为准"⟩
theorem rule_f134837770a5_17 (e : Evidence) (i : Position) :
    review check_f134837770a5_17 e i = .listed ↔
    e.applies check_f134837770a5_17 i (words check_f134837770a5_17 i) = .yes ∧
    e.fact check_f134837770a5_17 i (words check_f134837770a5_17 i) = .yes :=
  positive_iff check_f134837770a5_17 e i
example : tests check_f134837770a5_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十一条（节选）　任何公民、法人和其他组织不得利用网络制作、复制、发布、下载、传播、转发下列信息：（一）反对宪法所确定的基本原则的；（二）危害国家安全，泄露国家秘密，颠覆国家政权，反对社会主义制度，分裂国家、破坏国家统一的；
按引导语核对前两项禁止事项
-/
def check_40f5add89353_11 : Rule :=
  ⟨"任何公民、法人和其他组织不得利用网络制作、复制、发布、下载、传播、转发下列信息", .ban, "反对宪法所确定的基本原则的", "危害国家安全，泄露国家秘密，颠覆国家政权，反对社会主义制度，分裂国家、破坏国家统一的"⟩
theorem rule_40f5add89353_11 (e : Evidence) (i : Position) :
    review check_40f5add89353_11 e i = .prohibited ↔
    e.applies check_40f5add89353_11 i (words check_40f5add89353_11 i) = .yes ∧
    e.fact check_40f5add89353_11 i (words check_40f5add89353_11 i) = .yes :=
  positive_iff check_40f5add89353_11 e i
example : tests check_40f5add89353_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十五条（节选）　职工代表的义务：（一）学习和遵守国家法律、法规、政策及单位的各项规章制度，做好本职工作，反对分裂，维护祖国统一和民族团结；（二）密切联系职工群众，维护职工的合法权益，如实反映职工群众的意见和要求，维护和谐稳定的劳动关系；
按引导语核对前两项的归属
-/
def check_573444d651a1_15 : Rule :=
  ⟨"职工代表的义务", .member, "学习和遵守国家法律、法规、政策及单位的各项规章制度，做好本职工作，反对分裂，维护祖国统一和民族团结", "密切联系职工群众，维护职工的合法权益，如实反映职工群众的意见和要求，维护和谐稳定的劳动关系"⟩
theorem rule_573444d651a1_15 (e : Evidence) (i : Position) :
    review check_573444d651a1_15 e i = .listed ↔
    e.applies check_573444d651a1_15 i (words check_573444d651a1_15 i) = .yes ∧
    e.fact check_573444d651a1_15 i (words check_573444d651a1_15 i) = .yes :=
  positive_iff check_573444d651a1_15 e i
example : tests check_573444d651a1_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十八条（节选）　社会治安综合治理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，移送司法机关处理：（一）在见义勇为行为申报、调查、确认工作中未按照规定程序办理或者弄虚作假的；（二）未履行保密职责，致使见义勇为人员及其近亲属人身伤害、财产损失的；
按引导语核对前两项的归属
-/
def check_9964549933cd_38 : Rule :=
  ⟨"社会治安综合治理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，移送司法机关处理", .member, "在见义勇为行为申报、调查、确认工作中未按照规定程序办理或者弄虚作假的", "未履行保密职责，致使见义勇为人员及其近亲属人身伤害、财产损失的"⟩
theorem rule_9964549933cd_38 (e : Evidence) (i : Position) :
    review check_9964549933cd_38 e i = .listed ↔
    e.applies check_9964549933cd_38 i (words check_9964549933cd_38 i) = .yes ∧
    e.fact check_9964549933cd_38 i (words check_9964549933cd_38 i) = .yes :=
  positive_iff check_9964549933cd_38 e i
example : tests check_9964549933cd_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十三条（节选）　新建、改建、扩建下列建设项目，应当同步规划建设通信设施：（一）国家机关、事业单位和具有公共服务职能的企业等公共机构的办公场所；（二）公园、广场、旅游景区，以及文化体育、应急避难等公共场所；
按引导语核对前两项的归属
-/
def check_6c815ebee569_13 : Rule :=
  ⟨"新建、改建、扩建下列建设项目，应当同步规划建设通信设施", .member, "国家机关、事业单位和具有公共服务职能的企业等公共机构的办公场所", "公园、广场、旅游景区，以及文化体育、应急避难等公共场所"⟩
theorem rule_6c815ebee569_13 (e : Evidence) (i : Position) :
    review check_6c815ebee569_13 e i = .listed ↔
    e.applies check_6c815ebee569_13 i (words check_6c815ebee569_13 i) = .yes ∧
    e.fact check_6c815ebee569_13 i (words check_6c815ebee569_13 i) = .yes :=
  positive_iff check_6c815ebee569_13 e i
example : tests check_6c815ebee569_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十二条（节选）　机动车不得在下列区域内停车：（一）弯道、陡坡、桥梁、隧道；（二）人行横道或者设有人行横道护栏（绿篱）的路段；
按引导语核对前两项的归属
-/
def check_cd73cbb174f5_42 : Rule :=
  ⟨"机动车不得在下列区域内停车", .member, "弯道、陡坡、桥梁、隧道", "人行横道或者设有人行横道护栏（绿篱）的路段"⟩
theorem rule_cd73cbb174f5_42 (e : Evidence) (i : Position) :
    review check_cd73cbb174f5_42 e i = .listed ↔
    e.applies check_cd73cbb174f5_42 i (words check_cd73cbb174f5_42 i) = .yes ∧
    e.fact check_cd73cbb174f5_42 i (words check_cd73cbb174f5_42 i) = .yes :=
  positive_iff check_cd73cbb174f5_42 e i
example : tests check_cd73cbb174f5_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五十九条（节选）　交通警察对以下轻微交通违法行为应当进行教育后放行，不得处罚：（一）机动车违反停放和临时停车规定，经交通警察警告后立即驶离的；（二）外地车辆因对路况不熟悉，驶入禁行区，能够听从劝阻的；
按引导语核对前两项的归属
-/
def check_cd73cbb174f5_59 : Rule :=
  ⟨"交通警察对以下轻微交通违法行为应当进行教育后放行，不得处罚", .member, "机动车违反停放和临时停车规定，经交通警察警告后立即驶离的", "外地车辆因对路况不熟悉，驶入禁行区，能够听从劝阻的"⟩
theorem rule_cd73cbb174f5_59 (e : Evidence) (i : Position) :
    review check_cd73cbb174f5_59 e i = .listed ↔
    e.applies check_cd73cbb174f5_59 i (words check_cd73cbb174f5_59 i) = .yes ∧
    e.fact check_cd73cbb174f5_59 i (words check_cd73cbb174f5_59 i) = .yes :=
  positive_iff check_cd73cbb174f5_59 e i
example : tests check_cd73cbb174f5_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十二条（节选）　下列邮电通信业务，由邮电部门统一经营，除国家另有规定外，任何单位、组织和个人不得经营：(一)信件和具有信件性质的物品寄递；(二)邮票发行；
按引导语核对前两项的归属
-/
def check_c351da1cef2c_22 : Rule :=
  ⟨"下列邮电通信业务，由邮电部门统一经营，除国家另有规定外，任何单位、组织和个人不得经营", .member, "信件和具有信件性质的物品寄递", "邮票发行"⟩
theorem rule_c351da1cef2c_22 (e : Evidence) (i : Position) :
    review check_c351da1cef2c_22 e i = .listed ↔
    e.applies check_c351da1cef2c_22 i (words check_c351da1cef2c_22 i) = .yes ∧
    e.fact check_c351da1cef2c_22 i (words check_c351da1cef2c_22 i) = .yes :=
  positive_iff check_c351da1cef2c_22 e i
example : tests check_c351da1cef2c_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
