import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十九条（节选）　学校、医院、机场、车站、大型商场、高速公路、旅游景区、文化体育场馆等公共场所及其他人员密集场所的经营、管理单位，在收到气象灾害预警信息后，应当利用电子显示装置、广播等方式及时传播。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_29 : Rule :=
  ⟨"学校、医院、机场、车站、大型商场、高速公路、旅游景区、文化体育场馆等公共场所及其他人员密集场所的经营、管理单位，在收到气象灾害预警信息后，", "本分句依上下文确定的适用主体", "", "利用电子显示装置、广播等方式及时传播", .duty⟩
theorem rule_be94c747ad50_29 (e : Evidence) :
    review check_be94c747ad50_29 e = outcome check_be94c747ad50_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_29.context = .yes ∧ e.party check_be94c747ad50_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_29.action = .yes ∧ qualification check_be94c747ad50_29 e = .yes :=
  review_iff check_be94c747ad50_29 e
example : tests check_be94c747ad50_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十二条（节选）　县级以上气象主管机构所属气象台站应当及时向本级人民政府及其有关部门报告灾害性天气预报和气象灾害预警信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_32 : Rule :=
  ⟨"县级以上气象主管机构所属气象台站", "本分句依上下文确定的适用主体", "及时", "向本级人民政府及其有关部门报告灾害性天气预报和气象灾害预警信息", .duty⟩
theorem rule_be94c747ad50_32 (e : Evidence) :
    review check_be94c747ad50_32 e = outcome check_be94c747ad50_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_32.context = .yes ∧ e.party check_be94c747ad50_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_32.action = .yes ∧ qualification check_be94c747ad50_32 e = .yes :=
  review_iff check_be94c747ad50_32 e
example : tests check_be94c747ad50_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十条（节选）　在发生洪水险情，需要采取紧急措施时，防汛抗洪指挥机构应当组织动员附近干部、群众、驻军及现场人员参加抗洪抢险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4345d7e6c99b_30 : Rule :=
  ⟨"在发生洪水险情，需要采取紧急措施时", "防汛抗洪指挥机构", "", "组织动员附近干部、群众、驻军及现场人员参加抗洪抢险", .duty⟩
theorem rule_4345d7e6c99b_30 (e : Evidence) :
    review check_4345d7e6c99b_30 e = outcome check_4345d7e6c99b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4345d7e6c99b_30.context = .yes ∧ e.party check_4345d7e6c99b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4345d7e6c99b_30.action = .yes ∧ qualification check_4345d7e6c99b_30 e = .yes :=
  review_iff check_4345d7e6c99b_30 e
example : tests check_4345d7e6c99b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十七条（节选）　出租人与承租人解除或者终止租赁关系的，应当自收回房屋之日起三日内，向房屋所在地公安派出所（警务室）或者受理机构报送承租人离开的信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4995dd07292_17 : Rule :=
  ⟨"出租人与承租人解除或者终止租赁关系的，", "本分句依上下文确定的适用主体", "", "自收回房屋之日起三日内，向房屋所在地公安派出所（警务室）或者受理机构报送承租人离开的信息", .duty⟩
theorem rule_d4995dd07292_17 (e : Evidence) :
    review check_d4995dd07292_17 e = outcome check_d4995dd07292_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_17.context = .yes ∧ e.party check_d4995dd07292_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_17.action = .yes ∧ qualification check_d4995dd07292_17 e = .yes :=
  review_iff check_d4995dd07292_17 e
example : tests check_d4995dd07292_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十三条（节选）　公安机关和受理机构办理居住登记和居住证等相关管理事项不得收取任何费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4995dd07292_23 : Rule :=
  ⟨"公安机关和受理机构办理居住登记和居住证等相关管理事项", "公安机关和受理机构办理居住登记和居住证等相关管理事项", "", "收取任何费用", .ban⟩
theorem rule_d4995dd07292_23 (e : Evidence) :
    review check_d4995dd07292_23 e = outcome check_d4995dd07292_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_23.context = .yes ∧ e.party check_d4995dd07292_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_23.action = .yes ∧ qualification check_d4995dd07292_23 e = .yes :=
  review_iff check_d4995dd07292_23 e
example : tests check_d4995dd07292_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十九条（节选）　卫生健康部门应当向育龄流动人口宣传人口和优化生育政策法规、生殖保健、优生优育知识，为育龄流动人口提供与常住人口同等待遇的生育服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4995dd07292_29 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "向育龄流动人口宣传人口和优化生育政策法规、生殖保健、优生优育知识，为育龄流动人口提供与常住人口同等待遇的生育服务", .duty⟩
theorem rule_d4995dd07292_29 (e : Evidence) :
    review check_d4995dd07292_29 e = outcome check_d4995dd07292_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_29.context = .yes ∧ e.party check_d4995dd07292_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_29.action = .yes ∧ qualification check_d4995dd07292_29 e = .yes :=
  review_iff check_d4995dd07292_29 e
example : tests check_d4995dd07292_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十一条（节选）　消防救援机构的工作人员进行消防监督检查，应当出示证件，自觉接受社会和公民的监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_11 : Rule :=
  ⟨"消防救援机构的工作人员进行消防监督检查，", "本分句依上下文确定的适用主体", "", "出示证件，自觉接受社会和公民的监督", .duty⟩
theorem rule_a2e0db76f97d_11 (e : Evidence) :
    review check_a2e0db76f97d_11 e = outcome check_a2e0db76f97d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_11.context = .yes ∧ e.party check_a2e0db76f97d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_11.action = .yes ∧ qualification check_a2e0db76f97d_11 e = .yes :=
  review_iff check_a2e0db76f97d_11 e
example : tests check_a2e0db76f97d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十六条（节选）　广播、电视、报刊、通信、互联网等媒体应当积极宣传消防法律法规和消防常识，适时发布消防公益广告、信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_16 : Rule :=
  ⟨"广播、电视、报刊、通信、互联网等媒体", "本分句依上下文确定的适用主体", "", "积极宣传消防法律法规和消防常识，适时发布消防公益广告、信息", .duty⟩
theorem rule_a2e0db76f97d_16 (e : Evidence) :
    review check_a2e0db76f97d_16 e = outcome check_a2e0db76f97d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_16.context = .yes ∧ e.party check_a2e0db76f97d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_16.action = .yes ∧ qualification check_a2e0db76f97d_16 e = .yes :=
  review_iff check_a2e0db76f97d_16 e
example : tests check_a2e0db76f97d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十八条（节选）　应急管理、公安、住房和城乡建设、市场监督等有关部门以及消防救援机构应当建立信用信息共享、联合惩戒等协作机制，加强消防监督检查、执法信息共享等工作的协作，运用大数据、云计算等现代信息技术，实施风险防控联动，提高监管效能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_18 : Rule :=
  ⟨"应急管理、公安、住房和城乡建设、市场监督等有关部门以及消防救援机构", "应急管理、公安、住房和城乡建设、市场监督等有关部门以及消防救援机构", "", "建立信用信息共享、联合惩戒等协作机制，加强消防监督检查、执法信息共享等工作的协作，运用大数据、云计算等现代信息技术，实施风险防控联动，提高监管效能", .duty⟩
theorem rule_a2e0db76f97d_18 (e : Evidence) :
    review check_a2e0db76f97d_18 e = outcome check_a2e0db76f97d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_18.context = .yes ∧ e.party check_a2e0db76f97d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_18.action = .yes ∧ qualification check_a2e0db76f97d_18 e = .yes :=
  review_iff check_a2e0db76f97d_18 e
example : tests check_a2e0db76f97d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十九条（节选）　机关、团体、企业、事业等单位及有固定生产经营场所的个体工商户应当加强消防安全管理，落实消防安全责任制，提高自身检查和整改火灾隐患、扑救初起火灾、组织引导人员疏散逃生及消防宣传教育培训的能力；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_19 : Rule :=
  ⟨"机关、团体、企业、事业等单位及有固定生产经营场所的个体工商户", "本分句依上下文确定的适用主体", "", "加强消防安全管理，落实消防安全责任制，提高自身检查和整改火灾隐患、扑救初起火灾、组织引导人员疏散逃生及消防宣传教育培训的能力", .duty⟩
theorem rule_a2e0db76f97d_19 (e : Evidence) :
    review check_a2e0db76f97d_19 e = outcome check_a2e0db76f97d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_19.context = .yes ∧ e.party check_a2e0db76f97d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_19.action = .yes ∧ qualification check_a2e0db76f97d_19 e = .yes :=
  review_iff check_a2e0db76f97d_19 e
example : tests check_a2e0db76f97d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十一条（节选）　物业服务企业对占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防登高场地的行为，应当予以劝阻、制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_21 : Rule :=
  ⟨"物业服务企业对占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防登高场地的行为，", "本分句依上下文确定的适用主体", "", "予以劝阻、制止", .duty⟩
theorem rule_a2e0db76f97d_21 (e : Evidence) :
    review check_a2e0db76f97d_21 e = outcome check_a2e0db76f97d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_21.context = .yes ∧ e.party check_a2e0db76f97d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_21.action = .yes ∧ qualification check_a2e0db76f97d_21 e = .yes :=
  review_iff check_a2e0db76f97d_21 e
example : tests check_a2e0db76f97d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十五条（节选）　按照国家工程建设消防技术标准需要进行消防设计的特殊建设工程，建设单位应当依法将消防设计文件报送住房和城乡建设部门审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_25 : Rule :=
  ⟨"按照国家工程建设消防技术标准需要进行消防设计的特殊建设工程", "建设单位", "依法", "将消防设计文件报送住房和城乡建设部门审查", .duty⟩
theorem rule_a2e0db76f97d_25 (e : Evidence) :
    review check_a2e0db76f97d_25 e = outcome check_a2e0db76f97d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_25.context = .yes ∧ e.party check_a2e0db76f97d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_25.action = .yes ∧ qualification check_a2e0db76f97d_25 e = .yes :=
  review_iff check_a2e0db76f97d_25 e
example : tests check_a2e0db76f97d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十七条（节选）　检验不合格的，不得投入使用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_27 : Rule :=
  ⟨"检验不合格的，", "本分句依上下文确定的适用主体", "", "投入使用", .ban⟩
theorem rule_a2e0db76f97d_27 (e : Evidence) :
    review check_a2e0db76f97d_27 e = outcome check_a2e0db76f97d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_27.context = .yes ∧ e.party check_a2e0db76f97d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_27.action = .yes ∧ qualification check_a2e0db76f97d_27 e = .yes :=
  review_iff check_a2e0db76f97d_27 e
example : tests check_a2e0db76f97d_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十四条（节选）　公共娱乐场所、商场、集贸市场在营业时间不得进行电焊、气焊、气割、砂轮切割和油漆等具有火灾危险的施工、维修作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_34 : Rule :=
  ⟨"公共娱乐场所、商场、集贸市场在营业时间", "本分句依上下文确定的适用主体", "", "进行电焊、气焊、气割、砂轮切割和油漆等具有火灾危险的施工、维修作业", .ban⟩
theorem rule_a2e0db76f97d_34 (e : Evidence) :
    review check_a2e0db76f97d_34 e = outcome check_a2e0db76f97d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_34.context = .yes ∧ e.party check_a2e0db76f97d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_34.action = .yes ∧ qualification check_a2e0db76f97d_34 e = .yes :=
  review_iff check_a2e0db76f97d_34 e
example : tests check_a2e0db76f97d_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十七条（节选）　乡（镇）、村应当落实消防安全布局要求，确保主要道路满足消防车通行，设置消防加水点，保证火灾扑救需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_37 : Rule :=
  ⟨"乡（镇）、村", "本分句依上下文确定的适用主体", "", "落实消防安全布局要求，确保主要道路满足消防车通行，设置消防加水点，保证火灾扑救需要", .duty⟩
theorem rule_a2e0db76f97d_37 (e : Evidence) :
    review check_a2e0db76f97d_37 e = outcome check_a2e0db76f97d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_37.context = .yes ∧ e.party check_a2e0db76f97d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_37.action = .yes ∧ qualification check_a2e0db76f97d_37 e = .yes :=
  review_iff check_a2e0db76f97d_37 e
example : tests check_a2e0db76f97d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十二条（节选）　建筑物的外墙装修装饰、建筑屋面使用以及广告牌的设置，不得影响防火、逃生和灭火救援。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_42 : Rule :=
  ⟨"建筑物的外墙装修装饰、建筑屋面使用以及广告牌的设置，", "本分句依上下文确定的适用主体", "", "影响防火、逃生和灭火救援", .ban⟩
theorem rule_a2e0db76f97d_42 (e : Evidence) :
    review check_a2e0db76f97d_42 e = outcome check_a2e0db76f97d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_42.context = .yes ∧ e.party check_a2e0db76f97d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_42.action = .yes ∧ qualification check_a2e0db76f97d_42 e = .yes :=
  review_iff check_a2e0db76f97d_42 e
example : tests check_a2e0db76f97d_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十三条（节选）　用于出租的房屋应当符合消防安全要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_43 : Rule :=
  ⟨"用于出租的房屋", "本分句依上下文确定的适用主体", "", "符合消防安全要求", .duty⟩
theorem rule_a2e0db76f97d_43 (e : Evidence) :
    review check_a2e0db76f97d_43 e = outcome check_a2e0db76f97d_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_43.context = .yes ∧ e.party check_a2e0db76f97d_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_43.action = .yes ∧ qualification check_a2e0db76f97d_43 e = .yes :=
  review_iff check_a2e0db76f97d_43 e
example : tests check_a2e0db76f97d_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十四条（节选）　供电企业应当定期对供电设施、电气线路进行检测，及时更换、改造老化供电设施和电气线路；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_44 : Rule :=
  ⟨"供电企业", "供电企业", "定期", "对供电设施、电气线路进行检测，及时更换、改造老化供电设施和电气线路", .duty⟩
theorem rule_a2e0db76f97d_44 (e : Evidence) :
    review check_a2e0db76f97d_44 e = outcome check_a2e0db76f97d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_44.context = .yes ∧ e.party check_a2e0db76f97d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_44.action = .yes ∧ qualification check_a2e0db76f97d_44 e = .yes :=
  review_iff check_a2e0db76f97d_44 e
example : tests check_a2e0db76f97d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十六条（节选）　人民政府接到报告后，应当及时向社会公布重大火灾隐患情况，对整改难度较大且严重影响本行政区域公共安全的重大火灾隐患予以挂牌督办，督促隐患单位限期整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_46 : Rule :=
  ⟨"人民政府接到报告后，", "本分句依上下文确定的适用主体", "及时", "向社会公布重大火灾隐患情况，对整改难度较大且严重影响本行政区域公共安全的重大火灾隐患予以挂牌督办，督促隐患单位限期整改", .duty⟩
theorem rule_a2e0db76f97d_46 (e : Evidence) :
    review check_a2e0db76f97d_46 e = outcome check_a2e0db76f97d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_46.context = .yes ∧ e.party check_a2e0db76f97d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_46.action = .yes ∧ qualification check_a2e0db76f97d_46 e = .yes :=
  review_iff check_a2e0db76f97d_46 e
example : tests check_a2e0db76f97d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十七条（节选）　修建道路、管道以及停电、停水、切断通信线路可能影响灭火救援的，有关单位应当在施工前三日内通知当地消防救援机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_47 : Rule :=
  ⟨"修建道路、管道以及停电、停水、切断通信线路可能影响灭火救援的", "有关单位", "", "在施工前三日内通知当地消防救援机构", .duty⟩
theorem rule_a2e0db76f97d_47 (e : Evidence) :
    review check_a2e0db76f97d_47 e = outcome check_a2e0db76f97d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_47.context = .yes ∧ e.party check_a2e0db76f97d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_47.action = .yes ∧ qualification check_a2e0db76f97d_47 e = .yes :=
  review_iff check_a2e0db76f97d_47 e
example : tests check_a2e0db76f97d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十一条（节选）　州、市（地）人民政府（行政公署）应当建立特勤消防站；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_51 : Rule :=
  ⟨"州、市（地）人民政府（行政公署）", "本分句依上下文确定的适用主体", "", "建立特勤消防站", .duty⟩
theorem rule_a2e0db76f97d_51 (e : Evidence) :
    review check_a2e0db76f97d_51 e = outcome check_a2e0db76f97d_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_51.context = .yes ∧ e.party check_a2e0db76f97d_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_51.action = .yes ∧ qualification check_a2e0db76f97d_51 e = .yes :=
  review_iff check_a2e0db76f97d_51 e
example : tests check_a2e0db76f97d_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十二条（节选）　专职消防队应当按照国家标准建设固定营房，配备消防人员、消防装备，并报当地消防救援机构验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_52 : Rule :=
  ⟨"专职消防队", "本分句依上下文确定的适用主体", "", "按照国家标准建设固定营房，配备消防人员、消防装备，并报当地消防救援机构验收", .duty⟩
theorem rule_a2e0db76f97d_52 (e : Evidence) :
    review check_a2e0db76f97d_52 e = outcome check_a2e0db76f97d_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_52.context = .yes ∧ e.party check_a2e0db76f97d_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_52.action = .yes ∧ qualification check_a2e0db76f97d_52 e = .yes :=
  review_iff check_a2e0db76f97d_52 e
example : tests check_a2e0db76f97d_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十四条（节选）　国家综合性消防救援队、专职消防队、微型消防站应当建立健全联勤联训协作机制，定期开展联合执勤、训练和灭火演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_54 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队、微型消防站", "本分句依上下文确定的适用主体", "", "建立健全联勤联训协作机制，定期开展联合执勤、训练和灭火演练", .duty⟩
theorem rule_a2e0db76f97d_54 (e : Evidence) :
    review check_a2e0db76f97d_54 e = outcome check_a2e0db76f97d_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_54.context = .yes ∧ e.party check_a2e0db76f97d_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_54.action = .yes ∧ qualification check_a2e0db76f97d_54 e = .yes :=
  review_iff check_a2e0db76f97d_54 e
example : tests check_a2e0db76f97d_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十五条（节选）　志愿消防队应当定期组织灭火技能培训，增强火灾扑救能力，每年至少进行一次灭火救援演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_55 : Rule :=
  ⟨"志愿消防队", "本分句依上下文确定的适用主体", "定期", "组织灭火技能培训，增强火灾扑救能力，每年至少进行一次灭火救援演练", .duty⟩
theorem rule_a2e0db76f97d_55 (e : Evidence) :
    review check_a2e0db76f97d_55 e = outcome check_a2e0db76f97d_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_55.context = .yes ∧ e.party check_a2e0db76f97d_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_55.action = .yes ∧ qualification check_a2e0db76f97d_55 e = .yes :=
  review_iff check_a2e0db76f97d_55 e
example : tests check_a2e0db76f97d_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十六条（节选）　专职消防队、微型消防站、志愿消防队应当接受消防救援机构的业务指导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_56 : Rule :=
  ⟨"专职消防队、微型消防站、志愿消防队", "本分句依上下文确定的适用主体", "", "接受消防救援机构的业务指导", .duty⟩
theorem rule_a2e0db76f97d_56 (e : Evidence) :
    review check_a2e0db76f97d_56 e = outcome check_a2e0db76f97d_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_56.context = .yes ∧ e.party check_a2e0db76f97d_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_56.action = .yes ∧ qualification check_a2e0db76f97d_56 e = .yes :=
  review_iff check_a2e0db76f97d_56 e
example : tests check_a2e0db76f97d_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十九条（节选）　县级以上人民政府应当组织有关部门定期开展本行政区域重大危险源火灾风险评估，并根据评估报告，调整消防站建设发展规划，完善消防站和配套设施建设，配备执勤消防车辆和各类救援装备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_59 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织有关部门定期开展本行政区域重大危险源火灾风险评估，并根据评估报告，调整消防站建设发展规划，完善消防站和配套设施建设，配备执勤消防车辆和各类救援装备", .duty⟩
theorem rule_a2e0db76f97d_59 (e : Evidence) :
    review check_a2e0db76f97d_59 e = outcome check_a2e0db76f97d_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_59.context = .yes ∧ e.party check_a2e0db76f97d_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_59.action = .yes ∧ qualification check_a2e0db76f97d_59 e = .yes :=
  review_iff check_a2e0db76f97d_59 e
example : tests check_a2e0db76f97d_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十条（节选）　任何人发现火灾都应当立即报警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_60 : Rule :=
  ⟨"任何人发现火灾都", "本分句依上下文确定的适用主体", "", "立即报警", .duty⟩
theorem rule_a2e0db76f97d_60 (e : Evidence) :
    review check_a2e0db76f97d_60 e = outcome check_a2e0db76f97d_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_60.context = .yes ∧ e.party check_a2e0db76f97d_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_60.action = .yes ∧ qualification check_a2e0db76f97d_60 e = .yes :=
  review_iff check_a2e0db76f97d_60 e
example : tests check_a2e0db76f97d_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十一条（节选）　国家综合性消防救援队、专职消防队接到火警后，应当立即赶赴火灾现场，救助遇险人员，排查险情，扑灭火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_61 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队接到火警后，", "本分句依上下文确定的适用主体", "立即", "赶赴火灾现场，救助遇险人员，排查险情，扑灭火灾", .duty⟩
theorem rule_a2e0db76f97d_61 (e : Evidence) :
    review check_a2e0db76f97d_61 e = outcome check_a2e0db76f97d_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_61.context = .yes ∧ e.party check_a2e0db76f97d_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_61.action = .yes ∧ qualification check_a2e0db76f97d_61 e = .yes :=
  review_iff check_a2e0db76f97d_61 e
example : tests check_a2e0db76f97d_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十六条（节选）　住房和城乡建设部门在消防验收中发现不合格消防产品的，应当告知消防救援机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2e0db76f97d_76 : Rule :=
  ⟨"住房和城乡建设部门在消防验收中发现不合格消防产品的，", "本分句依上下文确定的适用主体", "", "告知消防救援机构", .duty⟩
theorem rule_a2e0db76f97d_76 (e : Evidence) :
    review check_a2e0db76f97d_76 e = outcome check_a2e0db76f97d_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_76.context = .yes ∧ e.party check_a2e0db76f97d_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_76.action = .yes ∧ qualification check_a2e0db76f97d_76 e = .yes :=
  review_iff check_a2e0db76f97d_76 e
example : tests check_a2e0db76f97d_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十条（节选）　经批准引进后，应当加强跟踪监测和风险处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8a0ffc29d56_20 : Rule :=
  ⟨"经批准引进后，", "本分句依上下文确定的适用主体", "", "加强跟踪监测和风险处置", .duty⟩
theorem rule_a8a0ffc29d56_20 (e : Evidence) :
    review check_a8a0ffc29d56_20 e = outcome check_a8a0ffc29d56_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a0ffc29d56_20.context = .yes ∧ e.party check_a8a0ffc29d56_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a0ffc29d56_20.action = .yes ∧ qualification check_a8a0ffc29d56_20 e = .yes :=
  review_iff check_a8a0ffc29d56_20 e
example : tests check_a8a0ffc29d56_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十一条（节选）　在重要水生生物产卵场、索饵场、越冬场和洄游通道等重要栖息地应当实施保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8a0ffc29d56_21 : Rule :=
  ⟨"在重要水生生物产卵场、索饵场、越冬场和洄游通道等重要栖息地", "本分句依上下文确定的适用主体", "", "实施保护措施", .duty⟩
theorem rule_a8a0ffc29d56_21 (e : Evidence) :
    review check_a8a0ffc29d56_21 e = outcome check_a8a0ffc29d56_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a0ffc29d56_21.context = .yes ∧ e.party check_a8a0ffc29d56_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a0ffc29d56_21.action = .yes ∧ qualification check_a8a0ffc29d56_21 e = .yes :=
  review_iff check_a8a0ffc29d56_21 e
example : tests check_a8a0ffc29d56_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十三条（节选）　学校应当按照国家有关要求开设健康教育课程、开展健康教育活动，配备专（兼）职心理健康教育教师和心理辅导室（咨询室），培养学生健康的生活方式和行为习惯，科学指导学生有效防控近视、肥胖、龋齿、脊柱侧弯等疾病，全面提高学生健康素养。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a50b22545b23_23 : Rule :=
  ⟨"学校", "学校", "", "按照国家有关要求开设健康教育课程、开展健康教育活动，配备专（兼）职心理健康教育教师和心理辅导室（咨询室），培养学生健康的生活方式和行为习惯，科学指导学生有效防控近视、肥胖、龋齿、脊柱侧弯等疾病，全面提高学生健康素养", .duty⟩
theorem rule_a50b22545b23_23 (e : Evidence) :
    review check_a50b22545b23_23 e = outcome check_a50b22545b23_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_23.context = .yes ∧ e.party check_a50b22545b23_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_23.action = .yes ∧ qualification check_a50b22545b23_23 e = .yes :=
  review_iff check_a50b22545b23_23 e
example : tests check_a50b22545b23_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十条（节选）　村民委员会、居民委员会应当组织开展环境卫生整治、病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a50b22545b23_30 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "", "组织开展环境卫生整治、病媒生物预防控制工作", .duty⟩
theorem rule_a50b22545b23_30 (e : Evidence) :
    review check_a50b22545b23_30 e = outcome check_a50b22545b23_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_30.context = .yes ∧ e.party check_a50b22545b23_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_30.action = .yes ∧ qualification check_a50b22545b23_30 e = .yes :=
  review_iff check_a50b22545b23_30 e
example : tests check_a50b22545b23_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十二条（节选）　疾病预防控制机构应当组织开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，开展风险评估、控制效果评价，承担病媒生物预防控制的技术指导和专业培训工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a50b22545b23_32 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制机构", "", "组织开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，开展风险评估、控制效果评价，承担病媒生物预防控制的技术指导和专业培训工作", .duty⟩
theorem rule_a50b22545b23_32 (e : Evidence) :
    review check_a50b22545b23_32 e = outcome check_a50b22545b23_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_32.context = .yes ∧ e.party check_a50b22545b23_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_32.action = .yes ∧ qualification check_a50b22545b23_32 e = .yes :=
  review_iff check_a50b22545b23_32 e
example : tests check_a50b22545b23_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十三条（节选）　学校、商场（店）、医疗卫生机构、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营单位、农（集）贸市场、建筑工地、废品收购站、公共厕所、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物的场所，应当设置病媒生物防范、消杀设施，指定专人开展病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a50b22545b23_33 : Rule :=
  ⟨"学校、商场（店）、医疗卫生机构、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营单位、农（集）贸市场、建筑工地、废品收购站、公共厕所、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物的场所，", "本分句依上下文确定的适用主体", "", "设置病媒生物防范、消杀设施，指定专人开展病媒生物预防控制工作", .duty⟩
theorem rule_a50b22545b23_33 (e : Evidence) :
    review check_a50b22545b23_33 e = outcome check_a50b22545b23_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_33.context = .yes ∧ e.party check_a50b22545b23_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_33.action = .yes ∧ qualification check_a50b22545b23_33 e = .yes :=
  review_iff check_a50b22545b23_33 e
example : tests check_a50b22545b23_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十二条（节选）　业主、物业使用人对侵害自己合法权益的行为，可以通过调解、诉讼等方式解决；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ff48313a194_62 : Rule :=
  ⟨"业主、物业使用人对侵害自己合法权益的行为，", "本分句依上下文确定的适用主体", "", "通过调解、诉讼等方式解决", .choice⟩
theorem rule_4ff48313a194_62 (e : Evidence) :
    review check_4ff48313a194_62 e = outcome check_4ff48313a194_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_62.context = .yes ∧ e.party check_4ff48313a194_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_62.action = .yes ∧ qualification check_4ff48313a194_62 e = .yes :=
  review_iff check_4ff48313a194_62 e
example : tests check_4ff48313a194_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十一条（节选）　鼓励具备条件的老旧住宅区，结合改造整治，依法建设经营性用房，车库、车位，电动自行车、电动汽车等集中停放充电场所，其经营取得的公共收益可以弥补改造资金的不足，或者纳入住宅专项维修资金管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ff48313a194_81 : Rule :=
  ⟨"鼓励具备条件的老旧住宅区，结合改造整治，依法建设经营性用房，车库、车位，电动自行车、电动汽车等集中停放充电场所，其经营取得的公共收益", "本分句依上下文确定的适用主体", "", "弥补改造资金的不足，或者纳入住宅专项维修资金管理", .choice⟩
theorem rule_4ff48313a194_81 (e : Evidence) :
    review check_4ff48313a194_81 e = outcome check_4ff48313a194_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_81.context = .yes ∧ e.party check_4ff48313a194_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_81.action = .yes ∧ qualification check_4ff48313a194_81 e = .yes :=
  review_iff check_4ff48313a194_81 e
example : tests check_4ff48313a194_81 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六条（节选）　县级以上人民政府加强对本行政区域环境保护工作的领导,对本级有关行政职能部门和下一级人民政府的环境保护职责和目标完成情况进行督察，并将环境保护目标和任务完成情况作为对本级有关行政职能部门及其负责人和下一级人民政府及其负责人考核内容，督察情况和考核结果应当向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_6 : Rule :=
  ⟨"县级以上人民政府加强对本行政区域环境保护工作的领导,对本级有关行政职能部门和下一级人民政府的环境保护职责和目标完成情况进行督察，并将环境保护目标和任务完成情况作为对本级有关行政职能部门及其负责人和下一级人民政府及其负责人考核内容", "督察情况和考核结果", "", "向社会公布", .duty⟩
theorem rule_b58c4cce1097_6 (e : Evidence) :
    review check_b58c4cce1097_6 e = outcome check_b58c4cce1097_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_6.context = .yes ∧ e.party check_b58c4cce1097_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_6.action = .yes ∧ qualification check_b58c4cce1097_6 e = .yes :=
  review_iff check_b58c4cce1097_6 e
example : tests check_b58c4cce1097_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十三条（节选）　区域、流域内的各级人民政府、各部门之间应当加强协调配合、定期会商、联合执法、应急联动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_23 : Rule :=
  ⟨"区域、流域内的各级人民政府、各部门之间", "本分句依上下文确定的适用主体", "", "加强协调配合、定期会商、联合执法、应急联动", .duty⟩
theorem rule_b58c4cce1097_23 (e : Evidence) :
    review check_b58c4cce1097_23 e = outcome check_b58c4cce1097_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_23.context = .yes ∧ e.party check_b58c4cce1097_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_23.action = .yes ∧ qualification check_b58c4cce1097_23 e = .yes :=
  review_iff check_b58c4cce1097_23 e
example : tests check_b58c4cce1097_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十七条（节选）　县级以上人民政府环境保护主管部门应当会同气象主管机构等有关部门，建立重污染天气监测预警体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_27 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门", "县级以上人民政府环境保护主管部门", "", "会同气象主管机构等有关部门，建立重污染天气监测预警体系", .duty⟩
theorem rule_b58c4cce1097_27 (e : Evidence) :
    review check_b58c4cce1097_27 e = outcome check_b58c4cce1097_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_27.context = .yes ∧ e.party check_b58c4cce1097_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_27.action = .yes ∧ qualification check_b58c4cce1097_27 e = .yes :=
  review_iff check_b58c4cce1097_27 e
example : tests check_b58c4cce1097_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十三条（节选）　各级人民政府应当加强农业污染源的监测预警，促进农业环境保护新技术的使用，推广沼气、秸秆固化等清洁能源，推行生物防治、无公害防治措施，合理使用化肥农药，发展生态农业，科学处置农业废弃物，及时回收利用废旧农田地膜，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_33 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强农业污染源的监测预警，促进农业环境保护新技术的使用，推广沼气、秸秆固化等清洁能源，推行生物防治、无公害防治措施，合理使用化肥农药，发展生态农业，科学处置农业废弃物，及时回收利用废旧农田地膜，防止农业面源污染", .duty⟩
theorem rule_b58c4cce1097_33 (e : Evidence) :
    review check_b58c4cce1097_33 e = outcome check_b58c4cce1097_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_33.context = .yes ∧ e.party check_b58c4cce1097_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_33.action = .yes ∧ qualification check_b58c4cce1097_33 e = .yes :=
  review_iff check_b58c4cce1097_33 e
example : tests check_b58c4cce1097_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十五条（节选）　畜禽养殖场、养殖小区应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水贮存、污水处理和畜禽尸体处理等综合利用和无害化处理设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_35 : Rule :=
  ⟨"畜禽养殖场、养殖小区", "本分句依上下文确定的适用主体", "", "根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水贮存、污水处理和畜禽尸体处理等综合利用和无害化处理设施", .duty⟩
theorem rule_b58c4cce1097_35 (e : Evidence) :
    review check_b58c4cce1097_35 e = outcome check_b58c4cce1097_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_35.context = .yes ∧ e.party check_b58c4cce1097_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_35.action = .yes ∧ qualification check_b58c4cce1097_35 e = .yes :=
  review_iff check_b58c4cce1097_35 e
example : tests check_b58c4cce1097_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十四条（节选）　其他生产经营者应当明确有关人员的环境保护责任，并按照环境保护法律法规和技术规范的要求从事生产经营活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_44 : Rule :=
  ⟨"其他生产经营者", "其他生产经营者", "", "明确有关人员的环境保护责任，并按照环境保护法律法规和技术规范的要求从事生产经营活动", .duty⟩
theorem rule_b58c4cce1097_44 (e : Evidence) :
    review check_b58c4cce1097_44 e = outcome check_b58c4cce1097_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_44.context = .yes ∧ e.party check_b58c4cce1097_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_44.action = .yes ∧ qualification check_b58c4cce1097_44 e = .yes :=
  review_iff check_b58c4cce1097_44 e
example : tests check_b58c4cce1097_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十八条（节选）　电磁辐射建设项目或者电磁辐射设备与周围建筑物之间的防护距离和电磁辐射强度，应当符合国家规定的标准和经批准或备案的环境影响评价文件的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b58c4cce1097_48 : Rule :=
  ⟨"电磁辐射建设项目或者电磁辐射设备与周围建筑物之间的防护距离和电磁辐射强度，", "本分句依上下文确定的适用主体", "", "符合国家规定的标准和经批准或备案的环境影响评价文件的要求", .duty⟩
theorem rule_b58c4cce1097_48 (e : Evidence) :
    review check_b58c4cce1097_48 e = outcome check_b58c4cce1097_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_48.context = .yes ∧ e.party check_b58c4cce1097_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_48.action = .yes ∧ qualification check_b58c4cce1097_48 e = .yes :=
  review_iff check_b58c4cce1097_48 e
example : tests check_b58c4cce1097_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十七条（节选）　记录和凭证保存期限不得少于二年。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1568400a61_17 : Rule :=
  ⟨"记录和凭证保存期限", "本分句依上下文确定的适用主体", "", "少于二年", .ban⟩
theorem rule_fa1568400a61_17 (e : Evidence) :
    review check_fa1568400a61_17 e = outcome check_fa1568400a61_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_17.context = .yes ∧ e.party check_fa1568400a61_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_17.action = .yes ∧ qualification check_fa1568400a61_17 e = .yes :=
  review_iff check_fa1568400a61_17 e
example : tests check_fa1568400a61_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十三条（节选）　记录和凭证保存期限不得少于二年。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1568400a61_23 : Rule :=
  ⟨"记录和凭证保存期限", "本分句依上下文确定的适用主体", "", "少于二年", .ban⟩
theorem rule_fa1568400a61_23 (e : Evidence) :
    review check_fa1568400a61_23 e = outcome check_fa1568400a61_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_23.context = .yes ∧ e.party check_fa1568400a61_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_23.action = .yes ∧ qualification check_fa1568400a61_23 e = .yes :=
  review_iff check_fa1568400a61_23 e
example : tests check_fa1568400a61_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十四条（节选）　公安机关在侦办案件过程中，农业农村主管部门应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1568400a61_34 : Rule :=
  ⟨"公安机关在侦办案件过程中", "农业农村主管部门", "", "予以协助", .duty⟩
theorem rule_fa1568400a61_34 (e : Evidence) :
    review check_fa1568400a61_34 e = outcome check_fa1568400a61_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_34.context = .yes ∧ e.party check_fa1568400a61_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_34.action = .yes ∧ qualification check_fa1568400a61_34 e = .yes :=
  review_iff check_fa1568400a61_34 e
example : tests check_fa1568400a61_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第四条（节选）　探矿权人应当自取得矿产资源勘查许可证之日起，按照矿产资源勘查实施方案中确定的勘查投入、工作方法及工作量开展勘查工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55eebc574f1b_4 : Rule :=
  ⟨"探矿权人", "本分句依上下文确定的适用主体", "", "自取得矿产资源勘查许可证之日起，按照矿产资源勘查实施方案中确定的勘查投入、工作方法及工作量开展勘查工作", .duty⟩
theorem rule_55eebc574f1b_4 (e : Evidence) :
    review check_55eebc574f1b_4 e = outcome check_55eebc574f1b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_55eebc574f1b_4.context = .yes ∧ e.party check_55eebc574f1b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55eebc574f1b_4.action = .yes ∧ qualification check_55eebc574f1b_4 e = .yes :=
  review_iff check_55eebc574f1b_4 e
example : tests check_55eebc574f1b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十四条（节选）　申请探矿权应当具有与勘查项目相适应的资质，或者有与具有相应资质的勘查单位签订的勘查合同，并须符合国家和自治区规定的其他条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_262cd64c1084_14 : Rule :=
  ⟨"申请探矿权", "本分句依上下文确定的适用主体", "", "具有与勘查项目相适应的资质，或者有与具有相应资质的勘查单位签订的勘查合同，并须符合国家和自治区规定的其他条件", .duty⟩
theorem rule_262cd64c1084_14 (e : Evidence) :
    review check_262cd64c1084_14 e = outcome check_262cd64c1084_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_14.context = .yes ∧ e.party check_262cd64c1084_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_14.action = .yes ∧ qualification check_262cd64c1084_14 e = .yes :=
  review_iff check_262cd64c1084_14 e
example : tests check_262cd64c1084_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第九条（节选）　各级人民政府和有关部门应当保护举报人的人身安全，对举报人的身份信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2931ddd6b3a4_9 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "保护举报人的人身安全，对举报人的身份信息予以保密", .duty⟩
theorem rule_2931ddd6b3a4_9 (e : Evidence) :
    review check_2931ddd6b3a4_9 e = outcome check_2931ddd6b3a4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_9.context = .yes ∧ e.party check_2931ddd6b3a4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_9.action = .yes ∧ qualification check_2931ddd6b3a4_9 e = .yes :=
  review_iff check_2931ddd6b3a4_9 e
example : tests check_2931ddd6b3a4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十条（节选）　药品零售者，药品生产、批发企业和医疗机构发现有本条第一款、第二款、第三款规定情形的，应当及时向所在地主管部门和公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2931ddd6b3a4_20 : Rule :=
  ⟨"药品零售者，药品生产、批发企业和医疗机构发现有本条第一款、第二款、第三款规定情形的，", "本分句依上下文确定的适用主体", "及时", "向所在地主管部门和公安机关报告", .duty⟩
theorem rule_2931ddd6b3a4_20 (e : Evidence) :
    review check_2931ddd6b3a4_20 e = outcome check_2931ddd6b3a4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_20.context = .yes ∧ e.party check_2931ddd6b3a4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_20.action = .yes ∧ qualification check_2931ddd6b3a4_20 e = .yes :=
  review_iff check_2931ddd6b3a4_20 e
example : tests check_2931ddd6b3a4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十一条（节选）　高等院校、科研院所、制药企业等核磁共振波谱仪持有单位，应当落实实名登记、图谱报备、一机一人管理制度，及时向所在地县级人民政府公安机关备案检测委托人信息和检测结果，发现违法使用行为和外接检测的异常情况，立即向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2931ddd6b3a4_21 : Rule :=
  ⟨"高等院校、科研院所、制药企业等核磁共振波谱仪持有单位，", "本分句依上下文确定的适用主体", "", "落实实名登记、图谱报备、一机一人管理制度，及时向所在地县级人民政府公安机关备案检测委托人信息和检测结果，发现违法使用行为和外接检测的异常情况，立即向公安机关报告", .duty⟩
theorem rule_2931ddd6b3a4_21 (e : Evidence) :
    review check_2931ddd6b3a4_21 e = outcome check_2931ddd6b3a4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_21.context = .yes ∧ e.party check_2931ddd6b3a4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_21.action = .yes ∧ qualification check_2931ddd6b3a4_21 e = .yes :=
  review_iff check_2931ddd6b3a4_21 e
example : tests check_2931ddd6b3a4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十二条（节选）　科协应当通过项目引领、评先创优、人才评价、院士推荐等方式和渠道，举荐、宣传优秀科学技术工作者，提高科学技术工作者的思想道德素质和专业、学术水平，培养高层次领军人才，注重民间科技人才和青年科技人才的选拔培养，助力科技人才队伍培育和建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea2f880d44ee_12 : Rule :=
  ⟨"科协", "本分句依上下文确定的适用主体", "", "通过项目引领、评先创优、人才评价、院士推荐等方式和渠道，举荐、宣传优秀科学技术工作者，提高科学技术工作者的思想道德素质和专业、学术水平，培养高层次领军人才，注重民间科技人才和青年科技人才的选拔培养，助力科技人才队伍培育和建设", .duty⟩
theorem rule_ea2f880d44ee_12 (e : Evidence) :
    review check_ea2f880d44ee_12 e = outcome check_ea2f880d44ee_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_12.context = .yes ∧ e.party check_ea2f880d44ee_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_12.action = .yes ∧ qualification check_ea2f880d44ee_12 e = .yes :=
  review_iff check_ea2f880d44ee_12 e
example : tests check_ea2f880d44ee_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十六条（节选）　科协及所属学会、协会、研究会应当发挥科学技术普及工作主要社会力量作用，建立健全社会化科学技术普及联动机制和应急科学技术普及体系，建设互联互通的科学技术普及网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea2f880d44ee_16 : Rule :=
  ⟨"科协及所属学会、协会、研究会", "本分句依上下文确定的适用主体", "", "发挥科学技术普及工作主要社会力量作用，建立健全社会化科学技术普及联动机制和应急科学技术普及体系，建设互联互通的科学技术普及网络", .duty⟩
theorem rule_ea2f880d44ee_16 (e : Evidence) :
    review check_ea2f880d44ee_16 e = outcome check_ea2f880d44ee_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_16.context = .yes ∧ e.party check_ea2f880d44ee_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_16.action = .yes ∧ qualification check_ea2f880d44ee_16 e = .yes :=
  review_iff check_ea2f880d44ee_16 e
example : tests check_ea2f880d44ee_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十一条（节选）　科学技术协会、社会科学界联合会是科普工作的主要社会力量，应当发挥各自优势，组织开展社会性、群众性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动，支持科技人员进行科普研究、科普创作，协助政府制定科普工作规划和年度计划，为政府科普工作决策提供建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48693efb5448_11 : Rule :=
  ⟨"科学技术协会、社会科学界联合会是科普工作的主要社会力量，", "本分句依上下文确定的适用主体", "", "发挥各自优势，组织开展社会性、群众性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动，支持科技人员进行科普研究、科普创作，协助政府制定科普工作规划和年度计划，为政府科普工作决策提供建议", .duty⟩
theorem rule_48693efb5448_11 (e : Evidence) :
    review check_48693efb5448_11 e = outcome check_48693efb5448_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_11.context = .yes ∧ e.party check_48693efb5448_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_11.action = .yes ∧ qualification check_48693efb5448_11 e = .yes :=
  review_iff check_48693efb5448_11 e
example : tests check_48693efb5448_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十条（节选）　产业园区应当向公众集中展示高新技术产品和成果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48693efb5448_20 : Rule :=
  ⟨"产业园区", "本分句依上下文确定的适用主体", "", "向公众集中展示高新技术产品和成果", .duty⟩
theorem rule_48693efb5448_20 (e : Evidence) :
    review check_48693efb5448_20 e = outcome check_48693efb5448_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_20.context = .yes ∧ e.party check_48693efb5448_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_20.action = .yes ∧ qualification check_48693efb5448_20 e = .yes :=
  review_iff check_48693efb5448_20 e
example : tests check_48693efb5448_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十二条（节选）　科学技术研究开发机构、高等学校等事业单位绩效工资分配应当向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技人才倾斜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983a44f3999_42 : Rule :=
  ⟨"科学技术研究开发机构、高等学校等事业单位绩效工资分配", "本分句依上下文确定的适用主体", "", "向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技人才倾斜", .duty⟩
theorem rule_a983a44f3999_42 (e : Evidence) :
    review check_a983a44f3999_42 e = outcome check_a983a44f3999_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983a44f3999_42.context = .yes ∧ e.party check_a983a44f3999_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983a44f3999_42.action = .yes ∧ qualification check_a983a44f3999_42 e = .yes :=
  review_iff check_a983a44f3999_42 e
example : tests check_a983a44f3999_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十四条（节选）　各级人民政府及有关单位、科学技术人员应当严格落实科学技术保密制度，依法保护涉及国家安全和利益的科学技术秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983a44f3999_64 : Rule :=
  ⟨"各级人民政府及有关单位、科学技术人员", "各级人民政府及有关单位、科学技术人员", "", "严格落实科学技术保密制度，依法保护涉及国家安全和利益的科学技术秘密", .duty⟩
theorem rule_a983a44f3999_64 (e : Evidence) :
    review check_a983a44f3999_64 e = outcome check_a983a44f3999_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983a44f3999_64.context = .yes ∧ e.party check_a983a44f3999_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983a44f3999_64.action = .yes ∧ qualification check_a983a44f3999_64 e = .yes :=
  review_iff check_a983a44f3999_64 e
example : tests check_a983a44f3999_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全粮食储备制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66cf3fe83bc4_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全粮食储备制度", .duty⟩
theorem rule_66cf3fe83bc4_21 (e : Evidence) :
    review check_66cf3fe83bc4_21 e = outcome check_66cf3fe83bc4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_21.context = .yes ∧ e.party check_66cf3fe83bc4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_21.action = .yes ∧ qualification check_66cf3fe83bc4_21 e = .yes :=
  review_iff check_66cf3fe83bc4_21 e
example : tests check_66cf3fe83bc4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十八条（节选）　县级以上人民政府有关部门应当按照职责分工，及时增加市场供给，平抑粮价，保证粮食供应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66cf3fe83bc4_48 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "按照职责分工，及时增加市场供给，平抑粮价，保证粮食供应", .duty⟩
theorem rule_66cf3fe83bc4_48 (e : Evidence) :
    review check_66cf3fe83bc4_48 e = outcome check_66cf3fe83bc4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_48.context = .yes ∧ e.party check_66cf3fe83bc4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_48.action = .yes ∧ qualification check_66cf3fe83bc4_48 e = .yes :=
  review_iff check_66cf3fe83bc4_48 e
example : tests check_66cf3fe83bc4_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十九条（节选）　粮食应急状态消除后，下达粮食应急任务的人民政府应当及时停止应急措施，恢复应对粮食应急状态的能力，并对承担粮食应急任务遭受损失的单位和个人依法给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66cf3fe83bc4_49 : Rule :=
  ⟨"粮食应急状态消除后", "下达粮食应急任务的人民政府", "及时", "停止应急措施，恢复应对粮食应急状态的能力，并对承担粮食应急任务遭受损失的单位和个人依法给予补偿", .duty⟩
theorem rule_66cf3fe83bc4_49 (e : Evidence) :
    review check_66cf3fe83bc4_49 e = outcome check_66cf3fe83bc4_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_49.context = .yes ∧ e.party check_66cf3fe83bc4_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_49.action = .yes ∧ qualification check_66cf3fe83bc4_49 e = .yes :=
  review_iff check_66cf3fe83bc4_49 e
example : tests check_66cf3fe83bc4_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第四条（节选）　县级以上人民政府应当支持红十字会建立遗体和人体器官捐献者纪念园，免除遗体和人体器官捐献者的基本殡葬服务费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1d3c94569c8_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持红十字会建立遗体和人体器官捐献者纪念园，免除遗体和人体器官捐献者的基本殡葬服务费", .duty⟩
theorem rule_e1d3c94569c8_4 (e : Evidence) :
    review check_e1d3c94569c8_4 e = outcome check_e1d3c94569c8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d3c94569c8_4.context = .yes ∧ e.party check_e1d3c94569c8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d3c94569c8_4.action = .yes ∧ qualification check_e1d3c94569c8_4 e = .yes :=
  review_iff check_e1d3c94569c8_4 e
example : tests check_e1d3c94569c8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第十一条（节选）　县级以上红十字会可以兴办医疗、康复、养老、救护培训等与其宗旨相符的社会公益事业，并依照法律法规和有关规定享受土地、税收等优惠政策。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1d3c94569c8_11 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "兴办医疗、康复、养老、救护培训等与其宗旨相符的社会公益事业，并依照法律法规和有关规定享受土地、税收等优惠政策", .choice⟩
theorem rule_e1d3c94569c8_11 (e : Evidence) :
    review check_e1d3c94569c8_11 e = outcome check_e1d3c94569c8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d3c94569c8_11.context = .yes ∧ e.party check_e1d3c94569c8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d3c94569c8_11.action = .yes ∧ qualification check_e1d3c94569c8_11 e = .yes :=
  review_iff check_e1d3c94569c8_11 e
example : tests check_e1d3c94569c8_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十五条（节选）　公安机关应当及时受理涉及老年人权益的报警、控告、检举，依法查处针对老年人的诈骗、传销、非法集资等违法行为，保障老年人人身和财产安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5483536fd485_35 : Rule :=
  ⟨"公安机关", "公安机关", "及时", "受理涉及老年人权益的报警、控告、检举，依法查处针对老年人的诈骗、传销、非法集资等违法行为，保障老年人人身和财产安全", .duty⟩
theorem rule_5483536fd485_35 (e : Evidence) :
    review check_5483536fd485_35 e = outcome check_5483536fd485_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_35.context = .yes ∧ e.party check_5483536fd485_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_35.action = .yes ∧ qualification check_5483536fd485_35 e = .yes :=
  review_iff check_5483536fd485_35 e
example : tests check_5483536fd485_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十条（节选）　直接从事艾滋病防治工作的人员以及其他从事容易发生艾滋病职业暴露相关工作的人员应当享受岗位补贴，具体办法由自治区人民政府制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_10 : Rule :=
  ⟨"直接从事艾滋病防治工作的人员以及其他从事容易发生艾滋病职业暴露相关工作的人员", "直接从事艾滋病防治工作的人员以及其他从事容易发生艾滋病职业暴露相关工作的人员", "", "享受岗位补贴，具体办法由自治区人民政府制定", .duty⟩
theorem rule_ff72401dd178_10 (e : Evidence) :
    review check_ff72401dd178_10 e = outcome check_ff72401dd178_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_10.context = .yes ∧ e.party check_ff72401dd178_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_10.action = .yes ∧ qualification check_ff72401dd178_10 e = .yes :=
  review_iff check_ff72401dd178_10 e
example : tests check_ff72401dd178_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十四条（节选）　教育行政部门应当将预防艾滋病教育及性健康教育等内容纳入相关学科教师培训和学校健康教育课程，并督促各类学校落实教学计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_14 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "将预防艾滋病教育及性健康教育等内容纳入相关学科教师培训和学校健康教育课程，并督促各类学校落实教学计划", .duty⟩
theorem rule_ff72401dd178_14 (e : Evidence) :
    review check_ff72401dd178_14 e = outcome check_ff72401dd178_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_14.context = .yes ∧ e.party check_ff72401dd178_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_14.action = .yes ∧ qualification check_ff72401dd178_14 e = .yes :=
  review_iff check_ff72401dd178_14 e
example : tests check_ff72401dd178_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十六条（节选）　公安、市场监督管理、商务、文化和旅游等部门，应当配合卫生健康行政部门对提供住宿、洗浴、休闲娱乐、美容美发服务的营业性公共场所的经营者及其从业人员进行艾滋病防治知识的教育培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_16 : Rule :=
  ⟨"公安、市场监督管理、商务、文化和旅游等部门，", "本分句依上下文确定的适用主体", "", "配合卫生健康行政部门对提供住宿、洗浴、休闲娱乐、美容美发服务的营业性公共场所的经营者及其从业人员进行艾滋病防治知识的教育培训", .duty⟩
theorem rule_ff72401dd178_16 (e : Evidence) :
    review check_ff72401dd178_16 e = outcome check_ff72401dd178_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_16.context = .yes ∧ e.party check_ff72401dd178_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_16.action = .yes ∧ qualification check_ff72401dd178_16 e = .yes :=
  review_iff check_ff72401dd178_16 e
example : tests check_ff72401dd178_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十条（节选）　县级以上人民政府应当建立艾滋病监测、检测和信息报告的网络系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立艾滋病监测、检测和信息报告的网络系统", .duty⟩
theorem rule_ff72401dd178_20 (e : Evidence) :
    review check_ff72401dd178_20 e = outcome check_ff72401dd178_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_20.context = .yes ∧ e.party check_ff72401dd178_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_20.action = .yes ∧ qualification check_ff72401dd178_20 e = .yes :=
  review_iff check_ff72401dd178_20 e
example : tests check_ff72401dd178_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十一条（节选）　自治区卫生健康行政部门应当制定自治区艾滋病监测计划和工作方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_21 : Rule :=
  ⟨"自治区卫生健康行政部门", "自治区卫生健康行政部门", "", "制定自治区艾滋病监测计划和工作方案", .duty⟩
theorem rule_ff72401dd178_21 (e : Evidence) :
    review check_ff72401dd178_21 e = outcome check_ff72401dd178_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_21.context = .yes ∧ e.party check_ff72401dd178_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_21.action = .yes ∧ qualification check_ff72401dd178_21 e = .yes :=
  review_iff check_ff72401dd178_21 e
example : tests check_ff72401dd178_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十四条（节选）　艾滋病流行严重地区的公民婚前应当进行艾滋病免费筛查检测，接受医学咨询服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_24 : Rule :=
  ⟨"艾滋病流行严重地区的公民婚前", "本分句依上下文确定的适用主体", "", "进行艾滋病免费筛查检测，接受医学咨询服务", .duty⟩
theorem rule_ff72401dd178_24 (e : Evidence) :
    review check_ff72401dd178_24 e = outcome check_ff72401dd178_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_24.context = .yes ∧ e.party check_ff72401dd178_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_24.action = .yes ∧ qualification check_ff72401dd178_24 e = .yes :=
  review_iff check_ff72401dd178_24 e
example : tests check_ff72401dd178_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十五条（节选）　医疗机构、妇幼健康和计划生育技术服务机构应当向孕产妇提供艾滋病免费筛查检测，并提供医学指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_25 : Rule :=
  ⟨"医疗机构、妇幼健康和计划生育技术服务机构", "医疗机构、妇幼健康和计划生育技术服务机构", "", "向孕产妇提供艾滋病免费筛查检测，并提供医学指导", .duty⟩
theorem rule_ff72401dd178_25 (e : Evidence) :
    review check_ff72401dd178_25 e = outcome check_ff72401dd178_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_25.context = .yes ∧ e.party check_ff72401dd178_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_25.action = .yes ∧ qualification check_ff72401dd178_25 e = .yes :=
  review_iff check_ff72401dd178_25 e
example : tests check_ff72401dd178_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十七条（节选）　医疗机构、疾病预防控制机构、妇幼保健和计划生育技术服务机构应当指定专人将艾滋病检测结果告知本人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_27 : Rule :=
  ⟨"医疗机构、疾病预防控制机构、妇幼保健和计划生育技术服务机构", "医疗机构、疾病预防控制机构、妇幼保健和计划生育技术服务机构", "", "指定专人将艾滋病检测结果告知本人", .duty⟩
theorem rule_ff72401dd178_27 (e : Evidence) :
    review check_ff72401dd178_27 e = outcome check_ff72401dd178_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_27.context = .yes ∧ e.party check_ff72401dd178_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_27.action = .yes ∧ qualification check_ff72401dd178_27 e = .yes :=
  review_iff check_ff72401dd178_27 e
example : tests check_ff72401dd178_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十二条（节选）　公安、司法行政、卫生健康等部门应当建立健全监管场所艾滋病防治工作协调机制和工作责任制，并按照国家和自治区有关规定，对监管场所艾滋病防治进行管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_42 : Rule :=
  ⟨"公安、司法行政、卫生健康等部门", "公安、司法行政、卫生健康等部门", "", "建立健全监管场所艾滋病防治工作协调机制和工作责任制，并按照国家和自治区有关规定，对监管场所艾滋病防治进行管理", .duty⟩
theorem rule_ff72401dd178_42 (e : Evidence) :
    review check_ff72401dd178_42 e = outcome check_ff72401dd178_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_42.context = .yes ∧ e.party check_ff72401dd178_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_42.action = .yes ∧ qualification check_ff72401dd178_42 e = .yes :=
  review_iff check_ff72401dd178_42 e
example : tests check_ff72401dd178_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十四条（节选）　自治区医疗保障部门应当按照国家有关规定，将符合规定的治疗艾滋病的药品、诊疗项目纳入基本医疗保险支付范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff72401dd178_44 : Rule :=
  ⟨"自治区医疗保障部门", "自治区医疗保障部门", "", "按照国家有关规定，将符合规定的治疗艾滋病的药品、诊疗项目纳入基本医疗保险支付范围", .duty⟩
theorem rule_ff72401dd178_44 (e : Evidence) :
    review check_ff72401dd178_44 e = outcome check_ff72401dd178_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_44.context = .yes ∧ e.party check_ff72401dd178_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_44.action = .yes ∧ qualification check_ff72401dd178_44 e = .yes :=
  review_iff check_ff72401dd178_44 e
example : tests check_ff72401dd178_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第七条（节选）　辅警协助人民警察依法履行职责的行为受法律保护，公民、法人或者其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_7 : Rule :=
  ⟨"辅警协助人民警察依法履行职责的行为受法律保护", "公民、法人或者其他组织", "", "支持和配合", .duty⟩
theorem rule_9287342dd5f6_7 (e : Evidence) :
    review check_9287342dd5f6_7 e = outcome check_9287342dd5f6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_7.context = .yes ∧ e.party check_9287342dd5f6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_7.action = .yes ∧ qualification check_9287342dd5f6_7 e = .yes :=
  review_iff check_9287342dd5f6_7 e
example : tests check_9287342dd5f6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十条（节选）　公安机关各警种、单位和基层所队不得自行组织辅警招聘工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_10 : Rule :=
  ⟨"公安机关各警种、单位和基层所队", "本分句依上下文确定的适用主体", "", "自行组织辅警招聘工作", .ban⟩
theorem rule_9287342dd5f6_10 (e : Evidence) :
    review check_9287342dd5f6_10 e = outcome check_9287342dd5f6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_10.context = .yes ∧ e.party check_9287342dd5f6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_10.action = .yes ∧ qualification check_9287342dd5f6_10 e = .yes :=
  review_iff check_9287342dd5f6_10 e
example : tests check_9287342dd5f6_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十一条（节选）　辅警招聘应当遵循公开、平等、竞争、择优的原则，统一招聘标准和程序，明确招聘岗位，严格选拔聘用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_11 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "遵循公开、平等、竞争、择优的原则，统一招聘标准和程序，明确招聘岗位，严格选拔聘用", .duty⟩
theorem rule_9287342dd5f6_11 (e : Evidence) :
    review check_9287342dd5f6_11 e = outcome check_9287342dd5f6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_11.context = .yes ∧ e.party check_9287342dd5f6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_11.action = .yes ∧ qualification check_9287342dd5f6_11 e = .yes :=
  review_iff check_9287342dd5f6_11 e
example : tests check_9287342dd5f6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十九条（节选）　辅警应当在公安机关及其人民警察的指挥、带领和监督下，按照本条例和国家有关规定协助开展警务工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_19 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "在公安机关及其人民警察的指挥、带领和监督下，按照本条例和国家有关规定协助开展警务工作", .duty⟩
theorem rule_9287342dd5f6_19 (e : Evidence) :
    review check_9287342dd5f6_19 e = outcome check_9287342dd5f6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_19.context = .yes ∧ e.party check_9287342dd5f6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_19.action = .yes ∧ qualification check_9287342dd5f6_19 e = .yes :=
  review_iff check_9287342dd5f6_19 e
example : tests check_9287342dd5f6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十四条（节选）　辅警层级应当与薪酬待遇衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_34 : Rule :=
  ⟨"辅警层级", "本分句依上下文确定的适用主体", "", "与薪酬待遇衔接", .duty⟩
theorem rule_9287342dd5f6_34 (e : Evidence) :
    review check_9287342dd5f6_34 e = outcome check_9287342dd5f6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_34.context = .yes ∧ e.party check_9287342dd5f6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_34.action = .yes ∧ qualification check_9287342dd5f6_34 e = .yes :=
  review_iff check_9287342dd5f6_34 e
example : tests check_9287342dd5f6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十六条（节选）　县级以上人民政府公安机关应当对辅警的政治素养、履职能力、工作实绩、纪律作风、廉洁自律等情况进行考核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_36 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "对辅警的政治素养、履职能力、工作实绩、纪律作风、廉洁自律等情况进行考核", .duty⟩
theorem rule_9287342dd5f6_36 (e : Evidence) :
    review check_9287342dd5f6_36 e = outcome check_9287342dd5f6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_36.context = .yes ∧ e.party check_9287342dd5f6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_36.action = .yes ∧ qualification check_9287342dd5f6_36 e = .yes :=
  review_iff check_9287342dd5f6_36 e
example : tests check_9287342dd5f6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十八条（节选）　勤务辅警履行职责期间，可以驾驶警用车辆、船艇等交通工具。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_38 : Rule :=
  ⟨"勤务辅警履行职责期间，", "本分句依上下文确定的适用主体", "", "驾驶警用车辆、船艇等交通工具", .choice⟩
theorem rule_9287342dd5f6_38 (e : Evidence) :
    review check_9287342dd5f6_38 e = outcome check_9287342dd5f6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_38.context = .yes ∧ e.party check_9287342dd5f6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_38.action = .yes ∧ qualification check_9287342dd5f6_38 e = .yes :=
  review_iff check_9287342dd5f6_38 e
example : tests check_9287342dd5f6_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十九条（节选）　辅警协助履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9287342dd5f6_39 : Rule :=
  ⟨"辅警协助履行职责过程中，遇有可能影响其公正履职的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_9287342dd5f6_39 (e : Evidence) :
    review check_9287342dd5f6_39 e = outcome check_9287342dd5f6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9287342dd5f6_39.context = .yes ∧ e.party check_9287342dd5f6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9287342dd5f6_39.action = .yes ∧ qualification check_9287342dd5f6_39 e = .yes :=
  review_iff check_9287342dd5f6_39 e
example : tests check_9287342dd5f6_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十三条（节选）　边境管理机构根据边境管理需要，可以在边境地区或者进出边境地区交通要道设立临时执勤点（卡），依法实施边境检查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a83d2f297a4a_23 : Rule :=
  ⟨"边境管理机构根据边境管理需要，", "本分句依上下文确定的适用主体", "", "在边境地区或者进出边境地区交通要道设立临时执勤点（卡），依法实施边境检查", .choice⟩
theorem rule_a83d2f297a4a_23 (e : Evidence) :
    review check_a83d2f297a4a_23 e = outcome check_a83d2f297a4a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_23.context = .yes ∧ e.party check_a83d2f297a4a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_23.action = .yes ∧ qualification check_a83d2f297a4a_23 e = .yes :=
  review_iff check_a83d2f297a4a_23 e
example : tests check_a83d2f297a4a_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十五条（节选）　按季节停产或者复工的单位，每次停产后或者复工前，应当在二十四小时内将停产或者复工的时间期限、从业人员信息等情况报所在地边境派出所备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a83d2f297a4a_25 : Rule :=
  ⟨"按季节停产或者复工的单位，每次停产后或者复工前，", "本分句依上下文确定的适用主体", "", "在二十四小时内将停产或者复工的时间期限、从业人员信息等情况报所在地边境派出所备案", .duty⟩
theorem rule_a83d2f297a4a_25 (e : Evidence) :
    review check_a83d2f297a4a_25 e = outcome check_a83d2f297a4a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_25.context = .yes ∧ e.party check_a83d2f297a4a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_25.action = .yes ∧ qualification check_a83d2f297a4a_25 e = .yes :=
  review_iff check_a83d2f297a4a_25 e
example : tests check_a83d2f297a4a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十六条（节选）　在边境地带从事测绘、摄影、科学考察、烧荒等活动，应当事先向所在地边境管理机构、解放军边防部队报告，并在指定的范围内进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a83d2f297a4a_26 : Rule :=
  ⟨"在边境地带从事测绘、摄影、科学考察、烧荒等活动，", "本分句依上下文确定的适用主体", "事先", "向所在地边境管理机构、解放军边防部队报告，并在指定的范围内进行", .duty⟩
theorem rule_a83d2f297a4a_26 (e : Evidence) :
    review check_a83d2f297a4a_26 e = outcome check_a83d2f297a4a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_26.context = .yes ∧ e.party check_a83d2f297a4a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_26.action = .yes ∧ qualification check_a83d2f297a4a_26 e = .yes :=
  review_iff check_a83d2f297a4a_26 e
example : tests check_a83d2f297a4a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十八条（节选）　在边境地带开设、扩建边境通道或者旅游景区（点）的，有关审批部门应当征求自治区边境管理机构、外事部门以及新疆军区的意见，并按照国家有关规定办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a83d2f297a4a_28 : Rule :=
  ⟨"在边境地带开设、扩建边境通道或者旅游景区（点）的", "有关审批部门", "", "征求自治区边境管理机构、外事部门以及新疆军区的意见，并按照国家有关规定办理相关手续", .duty⟩
theorem rule_a83d2f297a4a_28 (e : Evidence) :
    review check_a83d2f297a4a_28 e = outcome check_a83d2f297a4a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_28.context = .yes ∧ e.party check_a83d2f297a4a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_28.action = .yes ∧ qualification check_a83d2f297a4a_28 e = .yes :=
  review_iff check_a83d2f297a4a_28 e
example : tests check_a83d2f297a4a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十九条（节选）　任何单位和个人发现非法越境、非法进入边境管理区人员或者其他可疑人员，应当及时报告所在地边境管理机构或者解放军边防部队。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a83d2f297a4a_29 : Rule :=
  ⟨"任何单位和个人发现非法越境、非法进入边境管理区人员或者其他可疑人员，", "本分句依上下文确定的适用主体", "及时", "报告所在地边境管理机构或者解放军边防部队", .duty⟩
theorem rule_a83d2f297a4a_29 (e : Evidence) :
    review check_a83d2f297a4a_29 e = outcome check_a83d2f297a4a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_29.context = .yes ∧ e.party check_a83d2f297a4a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_29.action = .yes ∧ qualification check_a83d2f297a4a_29 e = .yes :=
  review_iff check_a83d2f297a4a_29 e
example : tests check_a83d2f297a4a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十六条（节选）　在民用建筑物附挂通信线路或者设置小型天线、移动通信基站等通信设施的，应当事先与建筑物所有权人或者使用人进行协商解决，按照协商支付使用费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3afcb192b6e7_16 : Rule :=
  ⟨"在民用建筑物附挂通信线路或者设置小型天线、移动通信基站等通信设施的，", "本分句依上下文确定的适用主体", "", "事先与建筑物所有权人或者使用人进行协商解决，按照协商支付使用费", .duty⟩
theorem rule_3afcb192b6e7_16 (e : Evidence) :
    review check_3afcb192b6e7_16 e = outcome check_3afcb192b6e7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3afcb192b6e7_16.context = .yes ∧ e.party check_3afcb192b6e7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3afcb192b6e7_16.action = .yes ∧ qualification check_3afcb192b6e7_16 e = .yes :=
  review_iff check_3afcb192b6e7_16 e
example : tests check_3afcb192b6e7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二条（节选）　在自治区行政区域内从事道路运输经营、道路运输相关业务及其管理活动的，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_2 : Rule :=
  ⟨"在自治区行政区域内从事道路运输经营、道路运输相关业务及其管理活动的，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_cf90d061170f_2 (e : Evidence) :
    review check_cf90d061170f_2 e = outcome check_cf90d061170f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_2.context = .yes ∧ e.party check_cf90d061170f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_2.action = .yes ∧ qualification check_cf90d061170f_2 e = .yes :=
  review_iff check_cf90d061170f_2 e
example : tests check_cf90d061170f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十一条（节选）　县级以上人民政府应当保障道路运输站（场）建设用地需求，并给予政策和资金支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "保障道路运输站（场）建设用地需求，并给予政策和资金支持", .duty⟩
theorem rule_cf90d061170f_21 (e : Evidence) :
    review check_cf90d061170f_21 e = outcome check_cf90d061170f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_21.context = .yes ∧ e.party check_cf90d061170f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_21.action = .yes ∧ qualification check_cf90d061170f_21 e = .yes :=
  review_iff check_cf90d061170f_21 e
example : tests check_cf90d061170f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十三条（节选）　车主可以选择经交通运输、公安、生态环境等部门依法认定的机动车检测机构进行检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_23 : Rule :=
  ⟨"车主", "本分句依上下文确定的适用主体", "", "选择经交通运输、公安、生态环境等部门依法认定的机动车检测机构进行检测", .choice⟩
theorem rule_cf90d061170f_23 (e : Evidence) :
    review check_cf90d061170f_23 e = outcome check_cf90d061170f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_23.context = .yes ∧ e.party check_cf90d061170f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_23.action = .yes ∧ qualification check_cf90d061170f_23 e = .yes :=
  review_iff check_cf90d061170f_23 e
example : tests check_cf90d061170f_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十七条（节选）　从事道路运输经营的驾驶员和机动车驾驶培训教练员，需要向有关单位提供安全驾驶经历的，公安机关交通管理部门应当为其出具证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_37 : Rule :=
  ⟨"从事道路运输经营的驾驶员和机动车驾驶培训教练员，需要向有关单位提供安全驾驶经历的", "公安机关交通管理部门", "", "为其出具证明", .duty⟩
theorem rule_cf90d061170f_37 (e : Evidence) :
    review check_cf90d061170f_37 e = outcome check_cf90d061170f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_37.context = .yes ∧ e.party check_cf90d061170f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_37.action = .yes ∧ qualification check_cf90d061170f_37 e = .yes :=
  review_iff check_cf90d061170f_37 e
example : tests check_cf90d061170f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十条（节选）　道路运输监督检查专用车辆，应当配备专用的标识和示警灯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_40 : Rule :=
  ⟨"道路运输监督检查专用车辆，", "本分句依上下文确定的适用主体", "", "配备专用的标识和示警灯", .duty⟩
theorem rule_cf90d061170f_40 (e : Evidence) :
    review check_cf90d061170f_40 e = outcome check_cf90d061170f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_40.context = .yes ∧ e.party check_cf90d061170f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_40.action = .yes ∧ qualification check_cf90d061170f_40 e = .yes :=
  review_iff check_cf90d061170f_40 e
example : tests check_cf90d061170f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十七条（节选）　从事非经营性危险货物运输的，应当遵守本条例有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf90d061170f_47 : Rule :=
  ⟨"从事非经营性危险货物运输的，", "本分句依上下文确定的适用主体", "", "遵守本条例有关规定", .duty⟩
theorem rule_cf90d061170f_47 (e : Evidence) :
    review check_cf90d061170f_47 e = outcome check_cf90d061170f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_47.context = .yes ∧ e.party check_cf90d061170f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_47.action = .yes ∧ qualification check_cf90d061170f_47 e = .yes :=
  review_iff check_cf90d061170f_47 e
example : tests check_cf90d061170f_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十五条（节选）　经县级以上人民政府公安机关交通管理部门同意，带有邮政专用标志的邮政专用车辆运递邮件时，在确保安全的前提下，可以在禁行路段、禁停地点行驶和临时停靠。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a37d639f7de_25 : Rule :=
  ⟨"经县级以上人民政府公安机关交通管理部门同意，带有邮政专用标志的邮政专用车辆运递邮件时，在确保安全的前提下，", "本分句依上下文确定的适用主体", "", "在禁行路段、禁停地点行驶和临时停靠", .choice⟩
theorem rule_2a37d639f7de_25 (e : Evidence) :
    review check_2a37d639f7de_25 e = outcome check_2a37d639f7de_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_25.context = .yes ∧ e.party check_2a37d639f7de_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_25.action = .yes ∧ qualification check_2a37d639f7de_25 e = .yes :=
  review_iff check_2a37d639f7de_25 e
example : tests check_2a37d639f7de_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十八条（节选）　邮政管理、公安、国家安全、海关、网信等部门应当相互配合，建立健全安全保障机制，加强对邮政通信、快递服务与信息安全以及寄递渠道安全的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a37d639f7de_38 : Rule :=
  ⟨"邮政管理、公安、国家安全、海关、网信等部门", "邮政管理、公安、国家安全、海关、网信等部门", "", "相互配合，建立健全安全保障机制，加强对邮政通信、快递服务与信息安全以及寄递渠道安全的监督管理", .duty⟩
theorem rule_2a37d639f7de_38 (e : Evidence) :
    review check_2a37d639f7de_38 e = outcome check_2a37d639f7de_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_38.context = .yes ∧ e.party check_2a37d639f7de_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_38.action = .yes ∧ qualification check_2a37d639f7de_38 e = .yes :=
  review_iff check_2a37d639f7de_38 e
example : tests check_2a37d639f7de_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十八条（节选）　州、市（地）野生植物行政主管部门核发采集证，应当报自治区野生植物行政主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2f21b789202_18 : Rule :=
  ⟨"州、市（地）野生植物行政主管部门核发采集证，", "本分句依上下文确定的适用主体", "", "报自治区野生植物行政主管部门备案", .duty⟩
theorem rule_e2f21b789202_18 (e : Evidence) :
    review check_e2f21b789202_18 e = outcome check_e2f21b789202_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f21b789202_18.context = .yes ∧ e.party check_e2f21b789202_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f21b789202_18.action = .yes ∧ qualification check_e2f21b789202_18 e = .yes :=
  review_iff check_e2f21b789202_18 e
example : tests check_e2f21b789202_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十四条（节选）　公安机关应当组织开展铁路突出治安问题专项治理，依法查处破坏铁路设备设施等违法犯罪活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4dbc59060259_14 : Rule :=
  ⟨"公安机关", "公安机关", "", "组织开展铁路突出治安问题专项治理，依法查处破坏铁路设备设施等违法犯罪活动", .duty⟩
theorem rule_4dbc59060259_14 (e : Evidence) :
    review check_4dbc59060259_14 e = outcome check_4dbc59060259_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_14.context = .yes ∧ e.party check_4dbc59060259_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_14.action = .yes ∧ qualification check_4dbc59060259_14 e = .yes :=
  review_iff check_4dbc59060259_14 e
example : tests check_4dbc59060259_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十二条（节选）　托运人托运危险物品的，应当按照有关规定妥善包装，做出危险物品标志和标签，并将有关危险物品的名称、性质和防范措施的书面材料提交铁路运输企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4dbc59060259_32 : Rule :=
  ⟨"托运人托运危险物品的，", "本分句依上下文确定的适用主体", "", "按照有关规定妥善包装，做出危险物品标志和标签，并将有关危险物品的名称、性质和防范措施的书面材料提交铁路运输企业", .duty⟩
theorem rule_4dbc59060259_32 (e : Evidence) :
    review check_4dbc59060259_32 e = outcome check_4dbc59060259_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_32.context = .yes ∧ e.party check_4dbc59060259_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_32.action = .yes ∧ qualification check_4dbc59060259_32 e = .yes :=
  review_iff check_4dbc59060259_32 e
example : tests check_4dbc59060259_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第六条（节选）　任何单位和个人都有协助、配合有关部门防范和惩治网络传播虚假信息的义务，发现网络传播虚假信息的，应当及时向网信、通信、公安等部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f36dea8153e_6 : Rule :=
  ⟨"任何单位和个人都有协助、配合有关部门防范和惩治网络传播虚假信息的义务，发现网络传播虚假信息的，", "本分句依上下文确定的适用主体", "及时", "向网信、通信、公安等部门报告", .duty⟩
theorem rule_9f36dea8153e_6 (e : Evidence) :
    review check_9f36dea8153e_6 e = outcome check_9f36dea8153e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_6.context = .yes ∧ e.party check_9f36dea8153e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_6.action = .yes ∧ qualification check_9f36dea8153e_6 e = .yes :=
  review_iff check_9f36dea8153e_6 e
example : tests check_9f36dea8153e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
