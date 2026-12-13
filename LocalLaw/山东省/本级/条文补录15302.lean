import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十七条（节选）　对在无线电管理工作中做出突出成绩的单位和专兼职管理人员，应当予以表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_27 : Rule :=
  ⟨"对在无线电管理工作中做出突出成绩的单位和专兼职管理人员，", "本分句依上下文确定的适用主体", "", "予以表彰和奖励", .duty⟩
theorem rule_64bbfdf49564_27 (e : Evidence) :
    review check_64bbfdf49564_27 e = outcome check_64bbfdf49564_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_27.context = .yes ∧ e.party check_64bbfdf49564_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_27.action = .yes ∧ qualification check_64bbfdf49564_27 e = .yes :=
  review_iff check_64bbfdf49564_27 e
example : tests check_64bbfdf49564_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十六条（节选）　产生无线电波辐射的工业、科学、医疗设备以及电气化运输系统、高压电力线、机动车（船）点火装置等非无线电设备，对合法无线电台（站）产生有害干扰的，设备所有者或者使用者应当采取增加防护设施、维修更新设备等措施予以消除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_36 : Rule :=
  ⟨"产生无线电波辐射的工业、科学、医疗设备以及电气化运输系统、高压电力线、机动车（船）点火装置等非无线电设备，对合法无线电台（站）产生有害干扰的", "设备所有者或者使用者", "", "采取增加防护设施、维修更新设备等措施予以消除", .duty⟩
theorem rule_64bbfdf49564_36 (e : Evidence) :
    review check_64bbfdf49564_36 e = outcome check_64bbfdf49564_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_36.context = .yes ∧ e.party check_64bbfdf49564_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_36.action = .yes ∧ qualification check_64bbfdf49564_36 e = .yes :=
  review_iff check_64bbfdf49564_36 e
example : tests check_64bbfdf49564_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十八条（节选）　对危害国家安全、破坏社会稳定、侵犯公民人身财产安全的无线电发射行为，无线电管理机构应当会同公安、国家安全等部门依法予以查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_38 : Rule :=
  ⟨"对危害国家安全、破坏社会稳定、侵犯公民人身财产安全的无线电发射行为", "无线电管理机构", "", "会同公安、国家安全等部门依法予以查处", .duty⟩
theorem rule_64bbfdf49564_38 (e : Evidence) :
    review check_64bbfdf49564_38 e = outcome check_64bbfdf49564_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_38.context = .yes ∧ e.party check_64bbfdf49564_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_38.action = .yes ∧ qualification check_64bbfdf49564_38 e = .yes :=
  review_iff check_64bbfdf49564_38 e
example : tests check_64bbfdf49564_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十条（节选）　无线电管理机构应当依法对无线电频率使用、无线电台（站）设置和使用以及无线电发射设备生产、销售和维修等活动实施监督管理，并加强对无线电发射设备的检查、检测，保障无线电台（站）正常使用，维护正常电波秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_40 : Rule :=
  ⟨"无线电管理机构", "无线电管理机构", "依法", "对无线电频率使用、无线电台（站）设置和使用以及无线电发射设备生产、销售和维修等活动实施监督管理，并加强对无线电发射设备的检查、检测，保障无线电台（站）正常使用，维护正常电波秩序", .duty⟩
theorem rule_64bbfdf49564_40 (e : Evidence) :
    review check_64bbfdf49564_40 e = outcome check_64bbfdf49564_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_40.context = .yes ∧ e.party check_64bbfdf49564_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_40.action = .yes ∧ qualification check_64bbfdf49564_40 e = .yes :=
  review_iff check_64bbfdf49564_40 e
example : tests check_64bbfdf49564_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十五条（节选）　经营者应当在入口处显著位置设置未成年人禁入、限入标志，注明举报电话；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb709dcc5de3_35 : Rule :=
  ⟨"经营者", "经营者", "", "在入口处显著位置设置未成年人禁入、限入标志，注明举报电话", .duty⟩
theorem rule_bb709dcc5de3_35 (e : Evidence) :
    review check_bb709dcc5de3_35 e = outcome check_bb709dcc5de3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb709dcc5de3_35.context = .yes ∧ e.party check_bb709dcc5de3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb709dcc5de3_35.action = .yes ∧ qualification check_bb709dcc5de3_35 e = .yes :=
  review_iff check_bb709dcc5de3_35 e
example : tests check_bb709dcc5de3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十八条（节选）　政府、社会、学校和家庭应当培养和提高未成年人网络素养，帮助未成年人掌握网络基本知识技能，引导未成年人养成良好用网习惯，抵制网络不文明行为，增强网络信息识别和自我保护能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb709dcc5de3_38 : Rule :=
  ⟨"政府、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "培养和提高未成年人网络素养，帮助未成年人掌握网络基本知识技能，引导未成年人养成良好用网习惯，抵制网络不文明行为，增强网络信息识别和自我保护能力", .duty⟩
theorem rule_bb709dcc5de3_38 (e : Evidence) :
    review check_bb709dcc5de3_38 e = outcome check_bb709dcc5de3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb709dcc5de3_38.context = .yes ∧ e.party check_bb709dcc5de3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb709dcc5de3_38.action = .yes ∧ qualification check_bb709dcc5de3_38 e = .yes :=
  review_iff check_bb709dcc5de3_38 e
example : tests check_bb709dcc5de3_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十八条（节选）　对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民检察院、人民法院等部门和单位应当根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb709dcc5de3_68 : Rule :=
  ⟨"对存在监护缺失或者监护不当情形的家庭", "民政部门、公安机关、人民检察院、人民法院等部门和单位", "", "根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估", .duty⟩
theorem rule_bb709dcc5de3_68 (e : Evidence) :
    review check_bb709dcc5de3_68 e = outcome check_bb709dcc5de3_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb709dcc5de3_68.context = .yes ∧ e.party check_bb709dcc5de3_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb709dcc5de3_68.action = .yes ∧ qualification check_bb709dcc5de3_68 e = .yes :=
  review_iff check_bb709dcc5de3_68 e
example : tests check_bb709dcc5de3_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十七条（节选）　经同级档案馆行政管理部门审查统一，专业性较强或者需要保密的档案，可以延长移交期限；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_053f8eff7652_17 : Rule :=
  ⟨"经同级档案馆行政管理部门审查统一，专业性较强或者需要保密的档案，", "本分句依上下文确定的适用主体", "", "延长移交期限", .choice⟩
theorem rule_053f8eff7652_17 (e : Evidence) :
    review check_053f8eff7652_17 e = outcome check_053f8eff7652_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_053f8eff7652_17.context = .yes ∧ e.party check_053f8eff7652_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_053f8eff7652_17.action = .yes ∧ qualification check_053f8eff7652_17 e = .yes :=
  review_iff check_053f8eff7652_17 e
example : tests check_053f8eff7652_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十条（节选）　保密档案的管理和利用，密级的变更和解密，必须按照国家有关保密的法律、法规的规定办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_053f8eff7652_20 : Rule :=
  ⟨"保密档案的管理和利用，密级的变更和解密，", "本分句依上下文确定的适用主体", "", "按照国家有关保密的法律、法规的规定办理", .duty⟩
theorem rule_053f8eff7652_20 (e : Evidence) :
    review check_053f8eff7652_20 e = outcome check_053f8eff7652_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_053f8eff7652_20.context = .yes ∧ e.party check_053f8eff7652_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_053f8eff7652_20.action = .yes ∧ qualification check_053f8eff7652_20 e = .yes :=
  review_iff check_053f8eff7652_20 e
example : tests check_053f8eff7652_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第四十五条（节选）　县级以上人民政府教育、卫生健康部门和残疾人联合会应当对居家康复的适龄重度残疾儿童、孤独症儿童上门服务，按照国家和省有关规定提供教育、医疗康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fb46c567450_45 : Rule :=
  ⟨"县级以上人民政府教育、卫生健康部门和残疾人联合会", "本分句依上下文确定的适用主体", "", "对居家康复的适龄重度残疾儿童、孤独症儿童上门服务，按照国家和省有关规定提供教育、医疗康复服务", .duty⟩
theorem rule_3fb46c567450_45 (e : Evidence) :
    review check_3fb46c567450_45 e = outcome check_3fb46c567450_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fb46c567450_45.context = .yes ∧ e.party check_3fb46c567450_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fb46c567450_45.action = .yes ∧ qualification check_3fb46c567450_45 e = .yes :=
  review_iff check_3fb46c567450_45 e
example : tests check_3fb46c567450_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四十一条（节选）　国家机关办公建筑和大型公共建筑的所有权人、使用权人，应当保证节能监测系统正常运行，并与住房城乡建设主管部门的节能监测系统联网，实时上传分项能耗数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0962f592862f_41 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人、使用权人，", "本分句依上下文确定的适用主体", "", "保证节能监测系统正常运行，并与住房城乡建设主管部门的节能监测系统联网，实时上传分项能耗数据", .duty⟩
theorem rule_0962f592862f_41 (e : Evidence) :
    review check_0962f592862f_41 e = outcome check_0962f592862f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0962f592862f_41.context = .yes ∧ e.party check_0962f592862f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0962f592862f_41.action = .yes ∧ qualification check_0962f592862f_41 e = .yes :=
  review_iff check_0962f592862f_41 e
example : tests check_0962f592862f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十七条（节选）　台风、大风预警信号生效期间，建筑物、构筑物、户外广告牌的所有人、管理人或者使用人，应当采取措施避免搁置物、悬挂物脱落、坠落；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be091daf549b_17 : Rule :=
  ⟨"台风、大风预警信号生效期间，建筑物、构筑物、户外广告牌的所有人、管理人或者使用人，", "本分句依上下文确定的适用主体", "", "采取措施避免搁置物、悬挂物脱落、坠落", .duty⟩
theorem rule_be091daf549b_17 (e : Evidence) :
    review check_be091daf549b_17 e = outcome check_be091daf549b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_be091daf549b_17.context = .yes ∧ e.party check_be091daf549b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be091daf549b_17.action = .yes ∧ qualification check_be091daf549b_17 e = .yes :=
  review_iff check_be091daf549b_17 e
example : tests check_be091daf549b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二十二条（节选）　新建、改建、扩建建设工程项目的雷电灾害防护装置，应当与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be091daf549b_22 : Rule :=
  ⟨"新建、改建、扩建建设工程项目的雷电灾害防护装置，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_be091daf549b_22 (e : Evidence) :
    review check_be091daf549b_22 e = outcome check_be091daf549b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_be091daf549b_22.context = .yes ∧ e.party check_be091daf549b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be091daf549b_22.action = .yes ∧ qualification check_be091daf549b_22 e = .yes :=
  review_iff check_be091daf549b_22 e
example : tests check_be091daf549b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第十七条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸、湖泊和水库的周边，土地所有权人、使用权人或者有关管理单位应当营造植物保护带；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30cb59a90895_17 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸、湖泊和水库的周边", "土地所有权人、使用权人或者有关管理单位", "", "营造植物保护带", .duty⟩
theorem rule_30cb59a90895_17 (e : Evidence) :
    review check_30cb59a90895_17 e = outcome check_30cb59a90895_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_30cb59a90895_17.context = .yes ∧ e.party check_30cb59a90895_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30cb59a90895_17.action = .yes ∧ qualification check_30cb59a90895_17 e = .yes :=
  review_iff check_30cb59a90895_17 e
example : tests check_30cb59a90895_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十条（节选）　在五度以上坡地植树造林、抚育幼林、种植中药材等，应当采取水平阶、鱼鳞坑、坡面水系整治等水土保持措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30cb59a90895_20 : Rule :=
  ⟨"在五度以上坡地植树造林、抚育幼林、种植中药材等，", "本分句依上下文确定的适用主体", "", "采取水平阶、鱼鳞坑、坡面水系整治等水土保持措施", .duty⟩
theorem rule_30cb59a90895_20 (e : Evidence) :
    review check_30cb59a90895_20 e = outcome check_30cb59a90895_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_30cb59a90895_20.context = .yes ∧ e.party check_30cb59a90895_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30cb59a90895_20.action = .yes ∧ qualification check_30cb59a90895_20 e = .yes :=
  review_iff check_30cb59a90895_20 e
example : tests check_30cb59a90895_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十九条（节选）　在饮用水水源保护区，各级人民政府以及有关部门应当组织单位和个人，采取预防保护、自然修复和综合治理措施，配套建设湿地和植物过滤带，积极推广沼气，开展生态清洁小流域建设，推广使用生物肥，严格控制化肥和农药使用，防止面源污染，保护饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30cb59a90895_39 : Rule :=
  ⟨"在饮用水水源保护区", "各级人民政府以及有关部门", "", "组织单位和个人，采取预防保护、自然修复和综合治理措施，配套建设湿地和植物过滤带，积极推广沼气，开展生态清洁小流域建设，推广使用生物肥，严格控制化肥和农药使用，防止面源污染，保护饮用水水源", .duty⟩
theorem rule_30cb59a90895_39 (e : Evidence) :
    review check_30cb59a90895_39 e = outcome check_30cb59a90895_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_30cb59a90895_39.context = .yes ∧ e.party check_30cb59a90895_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30cb59a90895_39.action = .yes ∧ qualification check_30cb59a90895_39 e = .yes :=
  review_iff check_30cb59a90895_39 e
example : tests check_30cb59a90895_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十六条（节选）　县（市、区）人民政府和乡镇人民政府、街道办事处，应当统筹规划农村环境基础设施建设，推进农村垃圾统一收集处理，将农村社区和城镇周边村庄纳入城镇污水集中处理体系，在未纳入城镇污水管网的区域规划建设污水处理站或者其他适宜的处理设施，并保证建设及运行资金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8979e7549857_46 : Rule :=
  ⟨"县（市、区）人民政府和乡镇人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "统筹规划农村环境基础设施建设，推进农村垃圾统一收集处理，将农村社区和城镇周边村庄纳入城镇污水集中处理体系，在未纳入城镇污水管网的区域规划建设污水处理站或者其他适宜的处理设施，并保证建设及运行资金", .duty⟩
theorem rule_8979e7549857_46 (e : Evidence) :
    review check_8979e7549857_46 e = outcome check_8979e7549857_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_8979e7549857_46.context = .yes ∧ e.party check_8979e7549857_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8979e7549857_46.action = .yes ∧ qualification check_8979e7549857_46 e = .yes :=
  review_iff check_8979e7549857_46 e
example : tests check_8979e7549857_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十三条（节选）　违法超限超载运输可解体物品的，当事人应当自行卸载、分装；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_766ff4c17d8e_33 : Rule :=
  ⟨"违法超限超载运输可解体物品的", "当事人", "", "自行卸载、分装", .duty⟩
theorem rule_766ff4c17d8e_33 (e : Evidence) :
    review check_766ff4c17d8e_33 e = outcome check_766ff4c17d8e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_766ff4c17d8e_33.context = .yes ∧ e.party check_766ff4c17d8e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_766ff4c17d8e_33.action = .yes ∧ qualification check_766ff4c17d8e_33 e = .yes :=
  review_iff check_766ff4c17d8e_33 e
example : tests check_766ff4c17d8e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十六条（节选）　超限检测设备应当依法定期进行检定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_766ff4c17d8e_36 : Rule :=
  ⟨"超限检测设备", "本分句依上下文确定的适用主体", "依法", "定期进行检定", .duty⟩
theorem rule_766ff4c17d8e_36 (e : Evidence) :
    review check_766ff4c17d8e_36 e = outcome check_766ff4c17d8e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_766ff4c17d8e_36.context = .yes ∧ e.party check_766ff4c17d8e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_766ff4c17d8e_36.action = .yes ∧ qualification check_766ff4c17d8e_36 e = .yes :=
  review_iff check_766ff4c17d8e_36 e
example : tests check_766ff4c17d8e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第六条（节选）　省以及沿海地区设区的市、县（市、区）人民政府应当对公安边防机关海上执法给予经费支持，保障开展日常执法执勤工作，并逐步提高海上执法船舶装备水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3551adf0959_6 : Rule :=
  ⟨"省以及沿海地区设区的市、县（市、区）人民政府", "省以及沿海地区设区的市、县（市、区）人民政府", "", "对公安边防机关海上执法给予经费支持，保障开展日常执法执勤工作，并逐步提高海上执法船舶装备水平", .duty⟩
theorem rule_a3551adf0959_6 (e : Evidence) :
    review check_a3551adf0959_6 e = outcome check_a3551adf0959_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3551adf0959_6.context = .yes ∧ e.party check_a3551adf0959_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3551adf0959_6.action = .yes ∧ qualification check_a3551adf0959_6 e = .yes :=
  review_iff check_a3551adf0959_6 e
example : tests check_a3551adf0959_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十二条（节选）　在出海船舶集中停泊的地点，可以根据需要建立船舶治安管理群众组织，配备协管人员，并在当地公安边防机关指导下开展服务与管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3551adf0959_12 : Rule :=
  ⟨"在出海船舶集中停泊的地点，", "本分句依上下文确定的适用主体", "", "根据需要建立船舶治安管理群众组织，配备协管人员，并在当地公安边防机关指导下开展服务与管理工作", .choice⟩
theorem rule_a3551adf0959_12 (e : Evidence) :
    review check_a3551adf0959_12 e = outcome check_a3551adf0959_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3551adf0959_12.context = .yes ∧ e.party check_a3551adf0959_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3551adf0959_12.action = .yes ∧ qualification check_a3551adf0959_12 e = .yes :=
  review_iff check_a3551adf0959_12 e
example : tests check_a3551adf0959_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十九条（节选）　县级以上人民政府发展改革、经济和信息化、环境保护、地方税务、工商行政管理、质量技术监督、安全生产监督管理、食品药品监督管理等部门和国有资产监督管理机构、地方金融监管机构，应当运用多种传播媒介宣传相关法律知识，并根据职责分工，结合行政执法活动对生产经营者进行法治宣传教育，增强其依法决策、守法经营、规范管理、诚实守信的意识和能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a81bc7ce7e2_19 : Rule :=
  ⟨"县级以上人民政府发展改革、经济和信息化、环境保护、地方税务、工商行政管理、质量技术监督、安全生产监督管理、食品药品监督管理等部门和国有资产监督管理机构、地方金融监管机构，", "本分句依上下文确定的适用主体", "", "运用多种传播媒介宣传相关法律知识，并根据职责分工，结合行政执法活动对生产经营者进行法治宣传教育，增强其依法决策、守法经营、规范管理、诚实守信的意识和能力", .duty⟩
theorem rule_4a81bc7ce7e2_19 (e : Evidence) :
    review check_4a81bc7ce7e2_19 e = outcome check_4a81bc7ce7e2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a81bc7ce7e2_19.context = .yes ∧ e.party check_4a81bc7ce7e2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a81bc7ce7e2_19.action = .yes ∧ qualification check_4a81bc7ce7e2_19 e = .yes :=
  review_iff check_4a81bc7ce7e2_19 e
example : tests check_4a81bc7ce7e2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第三十二条（节选）　法治宣传教育应当纳入精神文明建设和社会治安综合治理考核内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a81bc7ce7e2_32 : Rule :=
  ⟨"法治宣传教育", "本分句依上下文确定的适用主体", "", "纳入精神文明建设和社会治安综合治理考核内容", .duty⟩
theorem rule_4a81bc7ce7e2_32 (e : Evidence) :
    review check_4a81bc7ce7e2_32 e = outcome check_4a81bc7ce7e2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a81bc7ce7e2_32.context = .yes ∧ e.party check_4a81bc7ce7e2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a81bc7ce7e2_32.action = .yes ∧ qualification check_4a81bc7ce7e2_32 e = .yes :=
  review_iff check_4a81bc7ce7e2_32 e
example : tests check_4a81bc7ce7e2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第十二条（节选）　省自然资源主管部门和青岛市人民政府应当做好国家水准原点的有关宣传、保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c01ec17fe3ce_12 : Rule :=
  ⟨"省自然资源主管部门和青岛市人民政府", "省自然资源主管部门和青岛市人民政府", "", "做好国家水准原点的有关宣传、保护工作", .duty⟩
theorem rule_c01ec17fe3ce_12 (e : Evidence) :
    review check_c01ec17fe3ce_12 e = outcome check_c01ec17fe3ce_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c01ec17fe3ce_12.context = .yes ∧ e.party check_c01ec17fe3ce_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c01ec17fe3ce_12.action = .yes ∧ qualification check_c01ec17fe3ce_12 e = .yes :=
  review_iff check_c01ec17fe3ce_12 e
example : tests check_c01ec17fe3ce_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五条（节选）　海上搜寻救助工作应当坚持生命至上、安全第一、科学施救，遵循政府领导、统一指挥、社会参与、分级负责、属地为主的原则，实行预防与救助相结合、专业搜寻救助与社会搜寻救助相结合、自救与他救相结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b778c354ebb3_5 : Rule :=
  ⟨"海上搜寻救助工作", "海上搜寻救助工作", "", "坚持生命至上、安全第一、科学施救，遵循政府领导、统一指挥、社会参与、分级负责、属地为主的原则，实行预防与救助相结合、专业搜寻救助与社会搜寻救助相结合、自救与他救相结合", .duty⟩
theorem rule_b778c354ebb3_5 (e : Evidence) :
    review check_b778c354ebb3_5 e = outcome check_b778c354ebb3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b778c354ebb3_5.context = .yes ∧ e.party check_b778c354ebb3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b778c354ebb3_5.action = .yes ∧ qualification check_b778c354ebb3_5 e = .yes :=
  review_iff check_b778c354ebb3_5 e
example : tests check_b778c354ebb3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十四条（节选）　海上搜救中心应当建立健全海上搜寻救助专家咨询制度，聘请应急管理、海事、救助打捞、航空、消防、医疗卫生、海洋、气象、环境保护、石油化工、航运等行业的专家或者专业技术人员，为海上搜寻救助工作提供技术咨询。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b778c354ebb3_14 : Rule :=
  ⟨"海上搜救中心", "本分句依上下文确定的适用主体", "", "建立健全海上搜寻救助专家咨询制度，聘请应急管理、海事、救助打捞、航空、消防、医疗卫生、海洋、气象、环境保护、石油化工、航运等行业的专家或者专业技术人员，为海上搜寻救助工作提供技术咨询", .duty⟩
theorem rule_b778c354ebb3_14 (e : Evidence) :
    review check_b778c354ebb3_14 e = outcome check_b778c354ebb3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b778c354ebb3_14.context = .yes ∧ e.party check_b778c354ebb3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b778c354ebb3_14.action = .yes ∧ qualification check_b778c354ebb3_14 e = .yes :=
  review_iff check_b778c354ebb3_14 e
example : tests check_b778c354ebb3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十一条（节选）　海上牧场经营者应当按照国家有关规定投保安全生产责任保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76ff1c197754_11 : Rule :=
  ⟨"海上牧场经营者", "海上牧场经营者", "", "按照国家有关规定投保安全生产责任保险", .duty⟩
theorem rule_76ff1c197754_11 (e : Evidence) :
    review check_76ff1c197754_11 e = outcome check_76ff1c197754_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_76ff1c197754_11.context = .yes ∧ e.party check_76ff1c197754_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76ff1c197754_11.action = .yes ∧ qualification check_76ff1c197754_11 e = .yes :=
  review_iff check_76ff1c197754_11 e
example : tests check_76ff1c197754_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十七条（节选）　患者或者其代理人查阅、复印或者复制门诊病历、住院记录、医嘱单等国务院卫生和计划生育主管部门规定的病历资料的，医疗机构应当提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ff885f9e29d_37 : Rule :=
  ⟨"患者或者其代理人查阅、复印或者复制门诊病历、住院记录、医嘱单等国务院卫生和计划生育主管部门规定的病历资料的", "医疗机构", "", "提供", .duty⟩
theorem rule_4ff885f9e29d_37 (e : Evidence) :
    review check_4ff885f9e29d_37 e = outcome check_4ff885f9e29d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff885f9e29d_37.context = .yes ∧ e.party check_4ff885f9e29d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff885f9e29d_37.action = .yes ∧ qualification check_4ff885f9e29d_37 e = .yes :=
  review_iff check_4ff885f9e29d_37 e
example : tests check_4ff885f9e29d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十条（节选）　县级以上人民政府工商行政管理或者市场监督管理以及质量技术监督、食品药品监督管理、价格、商务、农业、卫生和计划生育、住房城乡建设、旅游发展、金融监管、文化、广播电视新闻出版、民政、教育、人力资源社会保障、交通运输、通信、邮政管理等有关部门，应当在各自的职责范围内，依法加强对商品和服务的监督检查，处理消费者投诉举报，查处损害消费者合法权益的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ff885f9e29d_60 : Rule :=
  ⟨"县级以上人民政府工商行政管理或者市场监督管理以及质量技术监督、食品药品监督管理、价格、商务、农业、卫生和计划生育、住房城乡建设、旅游发展、金融监管、文化、广播电视新闻出版、民政、教育、人力资源社会保障、交通运输、通信、邮政管理等有关部门，", "本分句依上下文确定的适用主体", "", "在各自的职责范围内，依法加强对商品和服务的监督检查，处理消费者投诉举报，查处损害消费者合法权益的行为", .duty⟩
theorem rule_4ff885f9e29d_60 (e : Evidence) :
    review check_4ff885f9e29d_60 e = outcome check_4ff885f9e29d_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff885f9e29d_60.context = .yes ∧ e.party check_4ff885f9e29d_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff885f9e29d_60.action = .yes ∧ qualification check_4ff885f9e29d_60 e = .yes :=
  review_iff check_4ff885f9e29d_60 e
example : tests check_4ff885f9e29d_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十五条（节选）　实行承包、租赁或者委托经营管理的建筑物，应当符合消防安全要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9dd422bfcd_35 : Rule :=
  ⟨"实行承包、租赁或者委托经营管理的建筑物，", "本分句依上下文确定的适用主体", "", "符合消防安全要求", .duty⟩
theorem rule_ca9dd422bfcd_35 (e : Evidence) :
    review check_ca9dd422bfcd_35 e = outcome check_ca9dd422bfcd_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_35.context = .yes ∧ e.party check_ca9dd422bfcd_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_35.action = .yes ∧ qualification check_ca9dd422bfcd_35 e = .yes :=
  review_iff check_ca9dd422bfcd_35 e
example : tests check_ca9dd422bfcd_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十五条（节选）　单位、村民委员会、居民委员会应当组织所属人员、村民、居民每年定期开展有针对性的消防演练，熟练使用灭火器、消防栓、自救呼吸器、逃生缓降器、逃生梯等器材和装置，熟悉逃生疏散路线，提高自救互救能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9dd422bfcd_45 : Rule :=
  ⟨"单位、村民委员会、居民委员会", "单位、村民委员会、居民委员会", "", "组织所属人员、村民、居民每年定期开展有针对性的消防演练，熟练使用灭火器、消防栓、自救呼吸器、逃生缓降器、逃生梯等器材和装置，熟悉逃生疏散路线，提高自救互救能力", .duty⟩
theorem rule_ca9dd422bfcd_45 (e : Evidence) :
    review check_ca9dd422bfcd_45 e = outcome check_ca9dd422bfcd_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_45.context = .yes ∧ e.party check_ca9dd422bfcd_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_45.action = .yes ∧ qualification check_ca9dd422bfcd_45 e = .yes :=
  review_iff check_ca9dd422bfcd_45 e
example : tests check_ca9dd422bfcd_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十七条（节选）　国家综合性消防救援队应当按照国家标准配备消防和救援装备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca9dd422bfcd_47 : Rule :=
  ⟨"国家综合性消防救援队", "本分句依上下文确定的适用主体", "", "按照国家标准配备消防和救援装备", .duty⟩
theorem rule_ca9dd422bfcd_47 (e : Evidence) :
    review check_ca9dd422bfcd_47 e = outcome check_ca9dd422bfcd_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_47.context = .yes ∧ e.party check_ca9dd422bfcd_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_47.action = .yes ∧ qualification check_ca9dd422bfcd_47 e = .yes :=
  review_iff check_ca9dd422bfcd_47 e
example : tests check_ca9dd422bfcd_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十七条（节选）　港口岸线使用人应当自被批准使用港口岸线之日起二年内开工建设港口等设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d5da570eeed_17 : Rule :=
  ⟨"港口岸线使用人", "本分句依上下文确定的适用主体", "", "自被批准使用港口岸线之日起二年内开工建设港口等设施", .duty⟩
theorem rule_4d5da570eeed_17 (e : Evidence) :
    review check_4d5da570eeed_17 e = outcome check_4d5da570eeed_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_17.context = .yes ∧ e.party check_4d5da570eeed_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_17.action = .yes ∧ qualification check_4d5da570eeed_17 e = .yes :=
  review_iff check_4d5da570eeed_17 e
example : tests check_4d5da570eeed_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十四条（节选）　从事危险货物港口作业的港口经营人，应当按规定取得设区的市人民政府交通港口管理部门核发的危险货物港口作业认可证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d5da570eeed_44 : Rule :=
  ⟨"从事危险货物港口作业的港口经营人，", "本分句依上下文确定的适用主体", "", "按规定取得设区的市人民政府交通港口管理部门核发的危险货物港口作业认可证", .duty⟩
theorem rule_4d5da570eeed_44 (e : Evidence) :
    review check_4d5da570eeed_44 e = outcome check_4d5da570eeed_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_44.context = .yes ∧ e.party check_4d5da570eeed_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_44.action = .yes ∧ qualification check_4d5da570eeed_44 e = .yes :=
  review_iff check_4d5da570eeed_44 e
example : tests check_4d5da570eeed_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四条（节选）　发展改革、工业和信息化、公安、自然资源、交通运输、农业农村、商务、应急管理、市场监督管理等部门以及消防救援机构，应当按照职责做好燃气管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed4cfe40233d_4 : Rule :=
  ⟨"发展改革、工业和信息化、公安、自然资源、交通运输、农业农村、商务、应急管理、市场监督管理等部门以及消防救援机构，", "本分句依上下文确定的适用主体", "", "按照职责做好燃气管理的相关工作", .duty⟩
theorem rule_ed4cfe40233d_4 (e : Evidence) :
    review check_ed4cfe40233d_4 e = outcome check_ed4cfe40233d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed4cfe40233d_4.context = .yes ∧ e.party check_ed4cfe40233d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed4cfe40233d_4.action = .yes ∧ qualification check_ed4cfe40233d_4 e = .yes :=
  review_iff check_ed4cfe40233d_4 e
example : tests check_ed4cfe40233d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十六条（节选）　有关部门、单位在物业服务区域内开展文化教育、医疗卫生、体育健身等社区服务活动以及突发事件应对知识的宣传普及和应急演练活动，业主、业主委员会、物业服务人和专业经营单位应当给予协助、配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a45af942e52_76 : Rule :=
  ⟨"有关部门、单位在物业服务区域内开展文化教育、医疗卫生、体育健身等社区服务活动以及突发事件应对知识的宣传普及和应急演练活动", "业主、业主委员会、物业服务人和专业经营单位", "", "给予协助、配合", .duty⟩
theorem rule_4a45af942e52_76 (e : Evidence) :
    review check_4a45af942e52_76 e = outcome check_4a45af942e52_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a45af942e52_76.context = .yes ∧ e.party check_4a45af942e52_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a45af942e52_76.action = .yes ∧ qualification check_4a45af942e52_76 e = .yes :=
  review_iff check_4a45af942e52_76 e
example : tests check_4a45af942e52_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第三条（节选）　生物多样性保护应当遵循保护优先、因地制宜、持续利用、惠益分享、公众参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94236d90bf1d_3 : Rule :=
  ⟨"生物多样性保护", "生物多样性保护", "", "遵循保护优先、因地制宜、持续利用、惠益分享、公众参与的原则", .duty⟩
theorem rule_94236d90bf1d_3 (e : Evidence) :
    review check_94236d90bf1d_3 e = outcome check_94236d90bf1d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_3.context = .yes ∧ e.party check_94236d90bf1d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_3.action = .yes ∧ qualification check_94236d90bf1d_3 e = .yes :=
  review_iff check_94236d90bf1d_3 e
example : tests check_94236d90bf1d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第八条（节选）　县级以上人民政府生态环境、自然资源、农业农村、海洋、林业等有关部门，应当按照职责分工依法公开生物多样性保护有关信息，完善公众参与程序，为公民、法人和其他组织参与、监督生物多样性保护提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94236d90bf1d_8 : Rule :=
  ⟨"县级以上人民政府生态环境、自然资源、农业农村、海洋、林业等有关部门，", "本分句依上下文确定的适用主体", "", "按照职责分工依法公开生物多样性保护有关信息，完善公众参与程序，为公民、法人和其他组织参与、监督生物多样性保护提供便利", .duty⟩
theorem rule_94236d90bf1d_8 (e : Evidence) :
    review check_94236d90bf1d_8 e = outcome check_94236d90bf1d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_8.context = .yes ∧ e.party check_94236d90bf1d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_8.action = .yes ∧ qualification check_94236d90bf1d_8 e = .yes :=
  review_iff check_94236d90bf1d_8 e
example : tests check_94236d90bf1d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第十三条（节选）　省人民政府生态环境主管部门应当会同自然资源、农业农村、住房城乡建设、卫生健康等部门，根据资源普查和调查的结果，整理和分析数据信息，建立健全生物多样性保护信息联合共享机制，实现数据共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94236d90bf1d_13 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "", "会同自然资源、农业农村、住房城乡建设、卫生健康等部门，根据资源普查和调查的结果，整理和分析数据信息，建立健全生物多样性保护信息联合共享机制，实现数据共享", .duty⟩
theorem rule_94236d90bf1d_13 (e : Evidence) :
    review check_94236d90bf1d_13 e = outcome check_94236d90bf1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_13.context = .yes ∧ e.party check_94236d90bf1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_13.action = .yes ∧ qualification check_94236d90bf1d_13 e = .yes :=
  review_iff check_94236d90bf1d_13 e
example : tests check_94236d90bf1d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二十三条（节选）　县级以上人民政府生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门，应当按照职责分工加强野生生物物种的保护，对珍稀濒危物种、极小种群物种实施抢救性保护，对本行政区域内特有物种实施重点保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94236d90bf1d_23 : Rule :=
  ⟨"县级以上人民政府生态环境、自然资源、农业农村、卫生健康、海洋、林业等部门，", "本分句依上下文确定的适用主体", "", "按照职责分工加强野生生物物种的保护，对珍稀濒危物种、极小种群物种实施抢救性保护，对本行政区域内特有物种实施重点保护", .duty⟩
theorem rule_94236d90bf1d_23 (e : Evidence) :
    review check_94236d90bf1d_23 e = outcome check_94236d90bf1d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_23.context = .yes ∧ e.party check_94236d90bf1d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_23.action = .yes ∧ qualification check_94236d90bf1d_23 e = .yes :=
  review_iff check_94236d90bf1d_23 e
example : tests check_94236d90bf1d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十三条（节选）　在电力线路设施附近从事无人驾驶航空器飞行以及相关活动，应当遵守无人驾驶航空器飞行管理相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb386d22c9e8_13 : Rule :=
  ⟨"在电力线路设施附近从事无人驾驶航空器飞行以及相关活动，", "本分句依上下文确定的适用主体", "", "遵守无人驾驶航空器飞行管理相关规定", .duty⟩
theorem rule_eb386d22c9e8_13 (e : Evidence) :
    review check_eb386d22c9e8_13 e = outcome check_eb386d22c9e8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb386d22c9e8_13.context = .yes ∧ e.party check_eb386d22c9e8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb386d22c9e8_13.action = .yes ∧ qualification check_eb386d22c9e8_13 e = .yes :=
  review_iff check_eb386d22c9e8_13 e
example : tests check_eb386d22c9e8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第七条（节选）　新闻媒体应当开展管道保护法律、法规和管道保护知识的公益宣传，提高公众保护管道的法律意识，并对危害管道的行为进行舆论监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8adb0b432aa_7 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "开展管道保护法律、法规和管道保护知识的公益宣传，提高公众保护管道的法律意识，并对危害管道的行为进行舆论监督", .duty⟩
theorem rule_f8adb0b432aa_7 (e : Evidence) :
    review check_f8adb0b432aa_7 e = outcome check_f8adb0b432aa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8adb0b432aa_7.context = .yes ∧ e.party check_f8adb0b432aa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8adb0b432aa_7.action = .yes ∧ qualification check_f8adb0b432aa_7 e = .yes :=
  review_iff check_f8adb0b432aa_7 e
example : tests check_f8adb0b432aa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十二条（节选）　人民检察院在对社区矫正工作实行全过程法律监督中，发现在委托和实施调查评估，决定社区矫正，交付和接收社区矫正对象，对社区矫正对象实施监督管理、教育帮扶，以及解除社区矫正、社区矫正终止等环节有违法情形的，应当依法向相关的人民法院、公安机关、司法行政部门以及监狱管理机关、监狱、看守所等单位提出纠正意见或者检察建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510e976a94a3_42 : Rule :=
  ⟨"人民检察院在对社区矫正工作实行全过程法律监督中，发现在委托和实施调查评估，决定社区矫正，交付和接收社区矫正对象，对社区矫正对象实施监督管理、教育帮扶，以及解除社区矫正、社区矫正终止等环节有违法情形的，", "本分句依上下文确定的适用主体", "依法", "向相关的人民法院、公安机关、司法行政部门以及监狱管理机关、监狱、看守所等单位提出纠正意见或者检察建议", .duty⟩
theorem rule_510e976a94a3_42 (e : Evidence) :
    review check_510e976a94a3_42 e = outcome check_510e976a94a3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_510e976a94a3_42.context = .yes ∧ e.party check_510e976a94a3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510e976a94a3_42.action = .yes ∧ qualification check_510e976a94a3_42 e = .yes :=
  review_iff check_510e976a94a3_42 e
example : tests check_510e976a94a3_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第三条（节选）　县级以上人民政府人口和计划生育、卫生、食品药品监督管理等行政部门，应当按照各自职责加强对本行政区域内的胎儿性别鉴定、终止妊娠手术和终止妊娠药品的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dbd15b1fc65_3 : Rule :=
  ⟨"县级以上人民政府人口和计划生育、卫生、食品药品监督管理等行政部门，", "本分句依上下文确定的适用主体", "", "按照各自职责加强对本行政区域内的胎儿性别鉴定、终止妊娠手术和终止妊娠药品的监督管理", .duty⟩
theorem rule_5dbd15b1fc65_3 (e : Evidence) :
    review check_5dbd15b1fc65_3 e = outcome check_5dbd15b1fc65_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dbd15b1fc65_3.context = .yes ∧ e.party check_5dbd15b1fc65_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dbd15b1fc65_3.action = .yes ∧ qualification check_5dbd15b1fc65_3 e = .yes :=
  review_iff check_5dbd15b1fc65_3 e
example : tests check_5dbd15b1fc65_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第十八条（节选）　国家确定的主要农作物品种和主要林木品种在推广前应当通过国家级或者省级审定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9e5e12fe0d8_18 : Rule :=
  ⟨"国家确定的主要农作物品种和主要林木品种在推广前", "本分句依上下文确定的适用主体", "", "通过国家级或者省级审定", .duty⟩
theorem rule_d9e5e12fe0d8_18 (e : Evidence) :
    review check_d9e5e12fe0d8_18 e = outcome check_d9e5e12fe0d8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9e5e12fe0d8_18.context = .yes ∧ e.party check_d9e5e12fe0d8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9e5e12fe0d8_18.action = .yes ∧ qualification check_d9e5e12fe0d8_18 e = .yes :=
  review_iff check_d9e5e12fe0d8_18 e
example : tests check_d9e5e12fe0d8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十四条（节选）　引种者应当对品种的真实性、安全性和适应性负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9e5e12fe0d8_24 : Rule :=
  ⟨"引种者", "本分句依上下文确定的适用主体", "", "对品种的真实性、安全性和适应性负责", .duty⟩
theorem rule_d9e5e12fe0d8_24 (e : Evidence) :
    review check_d9e5e12fe0d8_24 e = outcome check_d9e5e12fe0d8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9e5e12fe0d8_24.context = .yes ∧ e.party check_d9e5e12fe0d8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9e5e12fe0d8_24.action = .yes ∧ qualification check_d9e5e12fe0d8_24 e = .yes :=
  review_iff check_d9e5e12fe0d8_24 e
example : tests check_d9e5e12fe0d8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第十一条（节选）　县级以上人民政府在组织编制国土空间规划时，应当系统分析、评估影响本行政区域长远发展的重大灾害风险类型，明确防灾减灾目标、设防标准、防灾分区，统筹考虑各类防灾基础设施和应急服务设施布局，提高抗灾应急能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3e14f148fa0_11 : Rule :=
  ⟨"县级以上人民政府在组织编制国土空间规划时，", "本分句依上下文确定的适用主体", "", "系统分析、评估影响本行政区域长远发展的重大灾害风险类型，明确防灾减灾目标、设防标准、防灾分区，统筹考虑各类防灾基础设施和应急服务设施布局，提高抗灾应急能力", .duty⟩
theorem rule_b3e14f148fa0_11 (e : Evidence) :
    review check_b3e14f148fa0_11 e = outcome check_b3e14f148fa0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_11.context = .yes ∧ e.party check_b3e14f148fa0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_11.action = .yes ∧ qualification check_b3e14f148fa0_11 e = .yes :=
  review_iff check_b3e14f148fa0_11 e
example : tests check_b3e14f148fa0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十九条（节选）　精神障碍患者有本条第一款第一项情形，经其监护人同意，医疗机构应当对患者实施住院治疗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ea357cf28ea_39 : Rule :=
  ⟨"精神障碍患者有本条第一款第一项情形，经其监护人同意", "医疗机构", "", "对患者实施住院治疗", .duty⟩
theorem rule_2ea357cf28ea_39 (e : Evidence) :
    review check_2ea357cf28ea_39 e = outcome check_2ea357cf28ea_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ea357cf28ea_39.context = .yes ∧ e.party check_2ea357cf28ea_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ea357cf28ea_39.action = .yes ∧ qualification check_2ea357cf28ea_39 e = .yes :=
  review_iff check_2ea357cf28ea_39 e
example : tests check_2ea357cf28ea_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十二条（节选）　各级红十字会接受境内外援助或者捐赠用于救助和公益事业的物资、设备，公安、海关、税务、铁路、民航、邮政等部门、单位应当按照国家规定优先办理有关手续，并减免其相关税费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a2b9f1a077d_32 : Rule :=
  ⟨"各级红十字会接受境内外援助或者捐赠用于救助和公益事业的物资、设备", "公安、海关、税务、铁路、民航、邮政等部门、单位", "", "按照国家规定优先办理有关手续，并减免其相关税费", .duty⟩
theorem rule_4a2b9f1a077d_32 (e : Evidence) :
    review check_4a2b9f1a077d_32 e = outcome check_4a2b9f1a077d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2b9f1a077d_32.context = .yes ∧ e.party check_4a2b9f1a077d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2b9f1a077d_32.action = .yes ∧ qualification check_4a2b9f1a077d_32 e = .yes :=
  review_iff check_4a2b9f1a077d_32 e
example : tests check_4a2b9f1a077d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当坚持陆海统筹的原则，大力发展现代海洋特色产业集群，加快推动海洋渔业、海洋化工、船舶制造等传统产业转型升级，培育壮大海洋工程装备、海洋生物医药、海洋新材料新能源等新兴产业，前瞻布局深远海等海洋未来产业，推进智慧绿色港口建设，发展临港经济，打造世界级海洋港口群，打造现代海洋经济发展高地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74e2876335f4_18 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "坚持陆海统筹的原则，大力发展现代海洋特色产业集群，加快推动海洋渔业、海洋化工、船舶制造等传统产业转型升级，培育壮大海洋工程装备、海洋生物医药、海洋新材料新能源等新兴产业，前瞻布局深远海等海洋未来产业，推进智慧绿色港口建设，发展临港经济，打造世界级海洋港口群，打造现代海洋经济发展高地", .duty⟩
theorem rule_74e2876335f4_18 (e : Evidence) :
    review check_74e2876335f4_18 e = outcome check_74e2876335f4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_74e2876335f4_18.context = .yes ∧ e.party check_74e2876335f4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74e2876335f4_18.action = .yes ∧ qualification check_74e2876335f4_18 e = .yes :=
  review_iff check_74e2876335f4_18 e
example : tests check_74e2876335f4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第三十五条（节选）　政府投资兴办的养老机构应当对无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养、扶养能力的老年人无偿提供供养和护理服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3e16226b9ab_35 : Rule :=
  ⟨"政府投资兴办的养老机构", "政府投资兴办的养老机构", "", "对无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养、扶养能力的老年人无偿提供供养和护理服务", .duty⟩
theorem rule_e3e16226b9ab_35 (e : Evidence) :
    review check_e3e16226b9ab_35 e = outcome check_e3e16226b9ab_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3e16226b9ab_35.context = .yes ∧ e.party check_e3e16226b9ab_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3e16226b9ab_35.action = .yes ∧ qualification check_e3e16226b9ab_35 e = .yes :=
  review_iff check_e3e16226b9ab_35 e
example : tests check_e3e16226b9ab_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十六条（节选）　炮制中药饮片必须符合国家和省规定的炮制规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5fa8420741b_16 : Rule :=
  ⟨"炮制中药饮片", "本分句依上下文确定的适用主体", "", "符合国家和省规定的炮制规范", .duty⟩
theorem rule_e5fa8420741b_16 (e : Evidence) :
    review check_e5fa8420741b_16 e = outcome check_e5fa8420741b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_16.context = .yes ∧ e.party check_e5fa8420741b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_16.action = .yes ∧ qualification check_e5fa8420741b_16 e = .yes :=
  review_iff check_e5fa8420741b_16 e
example : tests check_e5fa8420741b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十七条（节选）　调配药品或者炮制中药饮片，应当在独立设置的专用场所进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5fa8420741b_17 : Rule :=
  ⟨"调配药品或者炮制中药饮片，", "本分句依上下文确定的适用主体", "", "在独立设置的专用场所进行", .duty⟩
theorem rule_e5fa8420741b_17 (e : Evidence) :
    review check_e5fa8420741b_17 e = outcome check_e5fa8420741b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_17.context = .yes ∧ e.party check_e5fa8420741b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_17.action = .yes ∧ qualification check_e5fa8420741b_17 e = .yes :=
  review_iff check_e5fa8420741b_17 e
example : tests check_e5fa8420741b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十五条（节选）　医疗事故鉴定机构对该申请应当受理，并依照《医疗事故处理条例》规定的程序进行鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5fa8420741b_25 : Rule :=
  ⟨"医疗事故鉴定机构对该申请", "医疗事故鉴定机构对该申请", "", "受理，并依照《医疗事故处理条例》规定的程序进行鉴定", .duty⟩
theorem rule_e5fa8420741b_25 (e : Evidence) :
    review check_e5fa8420741b_25 e = outcome check_e5fa8420741b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_25.context = .yes ∧ e.party check_e5fa8420741b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_25.action = .yes ∧ qualification check_e5fa8420741b_25 e = .yes :=
  review_iff check_e5fa8420741b_25 e
example : tests check_e5fa8420741b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十七条（节选）　省人民政府药品监督管理、卫生健康部门应当建立药品不良反应监测哨点，开展上市后药品不良反应主动监测、研究和评价，发掘、验证药品安全风险信号，组织专家参与药品安全风险评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5fa8420741b_27 : Rule :=
  ⟨"省人民政府药品监督管理、卫生健康部门", "省人民政府药品监督管理、卫生健康部门", "", "建立药品不良反应监测哨点，开展上市后药品不良反应主动监测、研究和评价，发掘、验证药品安全风险信号，组织专家参与药品安全风险评估", .duty⟩
theorem rule_e5fa8420741b_27 (e : Evidence) :
    review check_e5fa8420741b_27 e = outcome check_e5fa8420741b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5fa8420741b_27.context = .yes ∧ e.party check_e5fa8420741b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5fa8420741b_27.action = .yes ∧ qualification check_e5fa8420741b_27 e = .yes :=
  review_iff check_e5fa8420741b_27 e
example : tests check_e5fa8420741b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十二条（节选）　见义勇为行为发生地公安机关、民政部门的证明材料，可以作为确认见义勇为的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e08a8f891a9_12 : Rule :=
  ⟨"见义勇为行为发生地公安机关、民政部门的证明材料，", "本分句依上下文确定的适用主体", "", "作为确认见义勇为的依据", .choice⟩
theorem rule_0e08a8f891a9_12 (e : Evidence) :
    review check_0e08a8f891a9_12 e = outcome check_0e08a8f891a9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e08a8f891a9_12.context = .yes ∧ e.party check_0e08a8f891a9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e08a8f891a9_12.action = .yes ∧ qualification check_0e08a8f891a9_12 e = .yes :=
  review_iff check_0e08a8f891a9_12 e
example : tests check_0e08a8f891a9_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十条（节选）　表彰、奖励见义勇为人员应当公开进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e08a8f891a9_20 : Rule :=
  ⟨"表彰、奖励见义勇为人员", "表彰、奖励见义勇为人员", "", "公开进行", .duty⟩
theorem rule_0e08a8f891a9_20 (e : Evidence) :
    review check_0e08a8f891a9_20 e = outcome check_0e08a8f891a9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e08a8f891a9_20.context = .yes ∧ e.party check_0e08a8f891a9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e08a8f891a9_20.action = .yes ∧ qualification check_0e08a8f891a9_20 e = .yes :=
  review_iff check_0e08a8f891a9_20 e
example : tests check_0e08a8f891a9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十二条（节选）　公安机关对人身、财产安全需要保护的见义勇为人员及其近亲属，应当依法采取措施予以保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e08a8f891a9_22 : Rule :=
  ⟨"公安机关对人身、财产安全需要保护的见义勇为人员及其近亲属，", "本分句依上下文确定的适用主体", "依法", "采取措施予以保护", .duty⟩
theorem rule_0e08a8f891a9_22 (e : Evidence) :
    review check_0e08a8f891a9_22 e = outcome check_0e08a8f891a9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e08a8f891a9_22.context = .yes ∧ e.party check_0e08a8f891a9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e08a8f891a9_22.action = .yes ∧ qualification check_0e08a8f891a9_22 e = .yes :=
  review_iff check_0e08a8f891a9_22 e
example : tests check_0e08a8f891a9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三条（节选）　全社会应当尊重、关爱退役军人，支持退役军人保障工作，把退役军人接收安置好、服务保障好、教育管理好、作用发挥好、权益维护好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_3 : Rule :=
  ⟨"全社会", "本分句依上下文确定的适用主体", "", "尊重、关爱退役军人，支持退役军人保障工作，把退役军人接收安置好、服务保障好、教育管理好、作用发挥好、权益维护好", .duty⟩
theorem rule_264d51e8f2ad_3 (e : Evidence) :
    review check_264d51e8f2ad_3 e = outcome check_264d51e8f2ad_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_3.context = .yes ∧ e.party check_264d51e8f2ad_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_3.action = .yes ∧ qualification check_264d51e8f2ad_3 e = .yes :=
  review_iff check_264d51e8f2ad_3 e
example : tests check_264d51e8f2ad_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第四条（节选）　退役军人保障应当执行国家有关规定，与经济社会发展水平相适应，与其服现役期间的贡献相匹配。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_4 : Rule :=
  ⟨"退役军人保障", "本分句依上下文确定的适用主体", "", "执行国家有关规定，与经济社会发展水平相适应，与其服现役期间的贡献相匹配", .duty⟩
theorem rule_264d51e8f2ad_4 (e : Evidence) :
    review check_264d51e8f2ad_4 e = outcome check_264d51e8f2ad_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_4.context = .yes ∧ e.party check_264d51e8f2ad_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_4.action = .yes ∧ qualification check_264d51e8f2ad_4 e = .yes :=
  review_iff check_264d51e8f2ad_4 e
example : tests check_264d51e8f2ad_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十四条（节选）　设区的市、县（市、区）人民政府退役军人工作主管部门应当会同相关部门建立退役军人报到办理事项清单，优化工作流程，加强集成服务，为退役军人办理户口登记、社会保险关系和相应资金转移接续等事项提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_14 : Rule :=
  ⟨"设区的市、县（市、区）人民政府退役军人工作主管部门", "设区的市、县（市、区）人民政府退役军人工作主管部门", "", "会同相关部门建立退役军人报到办理事项清单，优化工作流程，加强集成服务，为退役军人办理户口登记、社会保险关系和相应资金转移接续等事项提供便利", .duty⟩
theorem rule_264d51e8f2ad_14 (e : Evidence) :
    review check_264d51e8f2ad_14 e = outcome check_264d51e8f2ad_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_14.context = .yes ∧ e.party check_264d51e8f2ad_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_14.action = .yes ∧ qualification check_264d51e8f2ad_14 e = .yes :=
  review_iff check_264d51e8f2ad_14 e
example : tests check_264d51e8f2ad_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十八条（节选）　对以转业和安排工作方式安置的残疾退役军人，接收安置单位应当安排与其身体健康状况相适应的岗位，保障其享受有关待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_18 : Rule :=
  ⟨"对以转业和安排工作方式安置的残疾退役军人", "接收安置单位", "", "安排与其身体健康状况相适应的岗位，保障其享受有关待遇", .duty⟩
theorem rule_264d51e8f2ad_18 (e : Evidence) :
    review check_264d51e8f2ad_18 e = outcome check_264d51e8f2ad_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_18.context = .yes ∧ e.party check_264d51e8f2ad_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_18.action = .yes ∧ qualification check_264d51e8f2ad_18 e = .yes :=
  review_iff check_264d51e8f2ad_18 e
example : tests check_264d51e8f2ad_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第二十条（节选）　转业军官、安排工作的退役军士和义务兵应当按照规定选择接收安置单位，并在规定时间内到接收安置单位报到。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_20 : Rule :=
  ⟨"转业军官、安排工作的退役军士和义务兵", "本分句依上下文确定的适用主体", "", "按照规定选择接收安置单位，并在规定时间内到接收安置单位报到", .duty⟩
theorem rule_264d51e8f2ad_20 (e : Evidence) :
    review check_264d51e8f2ad_20 e = outcome check_264d51e8f2ad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_20.context = .yes ∧ e.party check_264d51e8f2ad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_20.action = .yes ∧ qualification check_264d51e8f2ad_20 e = .yes :=
  review_iff check_264d51e8f2ad_20 e
example : tests check_264d51e8f2ad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十二条（节选）　机关、群团组织、事业单位和国有企业在招录或者招聘人员时，可以适当放宽退役军人的年龄、学历条件，在同等条件下优先招录、聘用退役军人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_32 : Rule :=
  ⟨"机关、群团组织、事业单位和国有企业在招录或者招聘人员时，", "本分句依上下文确定的适用主体", "", "适当放宽退役军人的年龄、学历条件，在同等条件下优先招录、聘用退役军人", .choice⟩
theorem rule_264d51e8f2ad_32 (e : Evidence) :
    review check_264d51e8f2ad_32 e = outcome check_264d51e8f2ad_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_32.context = .yes ∧ e.party check_264d51e8f2ad_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_32.action = .yes ∧ qualification check_264d51e8f2ad_32 e = .yes :=
  review_iff check_264d51e8f2ad_32 e
example : tests check_264d51e8f2ad_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十六条（节选）　各级人民政府和退役军人工作主管部门以及其他有关部门、单位及其工作人员履行退役军人保障职责，应当自觉接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_264d51e8f2ad_56 : Rule :=
  ⟨"各级人民政府和退役军人工作主管部门以及其他有关部门、单位及其工作人员履行退役军人保障职责，", "本分句依上下文确定的适用主体", "", "自觉接受社会监督", .duty⟩
theorem rule_264d51e8f2ad_56 (e : Evidence) :
    review check_264d51e8f2ad_56 e = outcome check_264d51e8f2ad_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_264d51e8f2ad_56.context = .yes ∧ e.party check_264d51e8f2ad_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_264d51e8f2ad_56.action = .yes ∧ qualification check_264d51e8f2ad_56 e = .yes :=
  review_iff check_264d51e8f2ad_56 e
example : tests check_264d51e8f2ad_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十七条（节选）　国家机关、事业单位、国有企业、医院、学校、科研院所、大型场馆、旅游景点、道路、桥梁、隧道等公共场所以及铁路、公路、机场、地铁等交通枢纽，应当向通信基础设施建设开放并提供便利；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4df7a8190f50_17 : Rule :=
  ⟨"国家机关、事业单位、国有企业、医院、学校、科研院所、大型场馆、旅游景点、道路、桥梁、隧道等公共场所以及铁路、公路、机场、地铁等交通枢纽，", "本分句依上下文确定的适用主体", "", "向通信基础设施建设开放并提供便利", .duty⟩
theorem rule_4df7a8190f50_17 (e : Evidence) :
    review check_4df7a8190f50_17 e = outcome check_4df7a8190f50_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4df7a8190f50_17.context = .yes ∧ e.party check_4df7a8190f50_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4df7a8190f50_17.action = .yes ∧ qualification check_4df7a8190f50_17 e = .yes :=
  review_iff check_4df7a8190f50_17 e
example : tests check_4df7a8190f50_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第九条（节选）　机港口以及较大的车站、医院、大专院校和宾馆内，应当设有办理邮政业务的场所，并为邮件装卸、转运、投递作业和邮政车辆出入等提供方便。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6384622f691_9 : Rule :=
  ⟨"机港口以及较大的车站、医院、大专院校和宾馆内，", "本分句依上下文确定的适用主体", "", "设有办理邮政业务的场所，并为邮件装卸、转运、投递作业和邮政车辆出入等提供方便", .duty⟩
theorem rule_e6384622f691_9 (e : Evidence) :
    review check_e6384622f691_9 e = outcome check_e6384622f691_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_9.context = .yes ∧ e.party check_e6384622f691_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_9.action = .yes ∧ qualification check_e6384622f691_9 e = .yes :=
  review_iff check_e6384622f691_9 e
example : tests check_e6384622f691_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十六条（节选）　各单位的信报收发人员或者邮政代办人员对接发的邮件应当迅速传递并予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6384622f691_16 : Rule :=
  ⟨"各单位的信报收发人员或者邮政代办人员对接发的邮件", "本分句依上下文确定的适用主体", "", "迅速传递并予以保密", .duty⟩
theorem rule_e6384622f691_16 (e : Evidence) :
    review check_e6384622f691_16 e = outcome check_e6384622f691_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_16.context = .yes ∧ e.party check_e6384622f691_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_16.action = .yes ∧ qualification check_e6384622f691_16 e = .yes :=
  review_iff check_e6384622f691_16 e
example : tests check_e6384622f691_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十六条（节选）　铁路危险货物托运人应当加强对相关工作人员、装卸人员、押运人员的专业技术培训，提高其安全意识和操作技能；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_643007594580_46 : Rule :=
  ⟨"铁路危险货物托运人", "本分句依上下文确定的适用主体", "", "加强对相关工作人员、装卸人员、押运人员的专业技术培训，提高其安全意识和操作技能", .duty⟩
theorem rule_643007594580_46 (e : Evidence) :
    review check_643007594580_46 e = outcome check_643007594580_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_643007594580_46.context = .yes ∧ e.party check_643007594580_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_643007594580_46.action = .yes ∧ qualification check_643007594580_46 e = .yes :=
  review_iff check_643007594580_46 e
example : tests check_643007594580_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十三条（节选）　在具有重要科研价值的候鸟生存区域和斑海豹、蛇等珍稀濒危生物的天然集中分布区域，以及重要自然景观区域，应当依法划定各类自然保护地，实行自然资源确权登记，制定保护措施，确保生态系统安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14f0b1457cd0_13 : Rule :=
  ⟨"在具有重要科研价值的候鸟生存区域和斑海豹、蛇等珍稀濒危生物的天然集中分布区域，以及重要自然景观区域，", "本分句依上下文确定的适用主体", "依法", "划定各类自然保护地，实行自然资源确权登记，制定保护措施，确保生态系统安全", .duty⟩
theorem rule_14f0b1457cd0_13 (e : Evidence) :
    review check_14f0b1457cd0_13 e = outcome check_14f0b1457cd0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f0b1457cd0_13.context = .yes ∧ e.party check_14f0b1457cd0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f0b1457cd0_13.action = .yes ∧ qualification check_14f0b1457cd0_13 e = .yes :=
  review_iff check_14f0b1457cd0_13 e
example : tests check_14f0b1457cd0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十五条（节选）　发生地震谣传、误传事件时，县级以上人民政府地震工作主管部门应当立即采取有效措施予以澄清。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9015641e74c_25 : Rule :=
  ⟨"发生地震谣传、误传事件时", "县级以上人民政府地震工作主管部门", "立即", "采取有效措施予以澄清", .duty⟩
theorem rule_b9015641e74c_25 (e : Evidence) :
    review check_b9015641e74c_25 e = outcome check_b9015641e74c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9015641e74c_25.context = .yes ∧ e.party check_b9015641e74c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9015641e74c_25.action = .yes ∧ qualification check_b9015641e74c_25 e = .yes :=
  review_iff check_b9015641e74c_25 e
example : tests check_b9015641e74c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十条（节选）　恢复重建应当遵循政府主导、社会参与和市场运作相结合的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9015641e74c_50 : Rule :=
  ⟨"恢复重建", "本分句依上下文确定的适用主体", "", "遵循政府主导、社会参与和市场运作相结合的原则", .duty⟩
theorem rule_b9015641e74c_50 (e : Evidence) :
    review check_b9015641e74c_50 e = outcome check_b9015641e74c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9015641e74c_50.context = .yes ∧ e.party check_b9015641e74c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9015641e74c_50.action = .yes ∧ qualification check_b9015641e74c_50 e = .yes :=
  review_iff check_b9015641e74c_50 e
example : tests check_b9015641e74c_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十六条（节选）　企业诚信等级评定应当遵循公平、公开、公正的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39e54b726faf_36 : Rule :=
  ⟨"企业诚信等级评定", "本分句依上下文确定的适用主体", "", "遵循公平、公开、公正的原则", .duty⟩
theorem rule_39e54b726faf_36 (e : Evidence) :
    review check_39e54b726faf_36 e = outcome check_39e54b726faf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_39e54b726faf_36.context = .yes ∧ e.party check_39e54b726faf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39e54b726faf_36.action = .yes ∧ qualification check_39e54b726faf_36 e = .yes :=
  review_iff check_39e54b726faf_36 e
example : tests check_39e54b726faf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十七条（节选）　西海岸新区应当对区域内的山体实施植被修复、水源涵养和环境保护，维护生物多样性，推进森林公园建设，构建城乡一体化绿化生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6408202c07ad_37 : Rule :=
  ⟨"西海岸新区", "本分句依上下文确定的适用主体", "", "对区域内的山体实施植被修复、水源涵养和环境保护，维护生物多样性，推进森林公园建设，构建城乡一体化绿化生态系统", .duty⟩
theorem rule_6408202c07ad_37 (e : Evidence) :
    review check_6408202c07ad_37 e = outcome check_6408202c07ad_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6408202c07ad_37.context = .yes ∧ e.party check_6408202c07ad_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6408202c07ad_37.action = .yes ∧ qualification check_6408202c07ad_37 e = .yes :=
  review_iff check_6408202c07ad_37 e
example : tests check_6408202c07ad_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十八条（节选）　西海岸新区实现的土地出让收入和海域使用金，除上缴中央的有关费用和政策性资金以外，应当按照规定用于西海岸新区建设发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6408202c07ad_48 : Rule :=
  ⟨"西海岸新区实现的土地出让收入和海域使用金，除上缴中央的有关费用和政策性资金以外，", "本分句依上下文确定的适用主体", "", "按照规定用于西海岸新区建设发展", .duty⟩
theorem rule_6408202c07ad_48 (e : Evidence) :
    review check_6408202c07ad_48 e = outcome check_6408202c07ad_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_6408202c07ad_48.context = .yes ∧ e.party check_6408202c07ad_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6408202c07ad_48.action = .yes ∧ qualification check_6408202c07ad_48 e = .yes :=
  review_iff check_6408202c07ad_48 e
example : tests check_6408202c07ad_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十九条（节选）　西海岸新区应当加大对科技研究与开发的资金投入，完善科技创新服务体系，支持信用、法律、保险、知识产权、信息咨询、人力资源服务、资产评估、审计、会计、国际标准认证等服务组织在西海岸新区建立机构和开展业务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6408202c07ad_49 : Rule :=
  ⟨"西海岸新区", "本分句依上下文确定的适用主体", "", "加大对科技研究与开发的资金投入，完善科技创新服务体系，支持信用、法律、保险、知识产权、信息咨询、人力资源服务、资产评估、审计、会计、国际标准认证等服务组织在西海岸新区建立机构和开展业务", .duty⟩
theorem rule_6408202c07ad_49 (e : Evidence) :
    review check_6408202c07ad_49 e = outcome check_6408202c07ad_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6408202c07ad_49.context = .yes ∧ e.party check_6408202c07ad_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6408202c07ad_49.action = .yes ∧ qualification check_6408202c07ad_49 e = .yes :=
  review_iff check_6408202c07ad_49 e
example : tests check_6408202c07ad_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四条（节选）　保护非物质文化遗产，应当注重其真实性、整体性、传承性，贯彻保护为主、抢救第一、合理利用、传承发展的方针，遵循政府主导、社会参与、长远规划、稳步实施的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_362e5db5185c_4 : Rule :=
  ⟨"保护非物质文化遗产，", "本分句依上下文确定的适用主体", "", "注重其真实性、整体性、传承性，贯彻保护为主、抢救第一、合理利用、传承发展的方针，遵循政府主导、社会参与、长远规划、稳步实施的原则", .duty⟩
theorem rule_362e5db5185c_4 (e : Evidence) :
    review check_362e5db5185c_4 e = outcome check_362e5db5185c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_362e5db5185c_4.context = .yes ∧ e.party check_362e5db5185c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_362e5db5185c_4.action = .yes ∧ qualification check_362e5db5185c_4 e = .yes :=
  review_iff check_362e5db5185c_4 e
example : tests check_362e5db5185c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十三条（节选）　对濒临消失的非物质文化遗产，县级以上人民政府文化主管部门应当采取抢救性措施，予以优先保护、保存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_362e5db5185c_13 : Rule :=
  ⟨"对濒临消失的非物质文化遗产", "县级以上人民政府文化主管部门", "", "采取抢救性措施，予以优先保护、保存", .duty⟩
theorem rule_362e5db5185c_13 (e : Evidence) :
    review check_362e5db5185c_13 e = outcome check_362e5db5185c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_362e5db5185c_13.context = .yes ∧ e.party check_362e5db5185c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_362e5db5185c_13.action = .yes ∧ qualification check_362e5db5185c_13 e = .yes :=
  review_iff check_362e5db5185c_13 e
example : tests check_362e5db5185c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十五条（节选）　司法行政部门应当发挥戒治康复场所作用，依法面向滥用尚未列入国家规定管制、具有成瘾性、对人身有严重危害性物质的未成年人，提供戒断治疗和康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0384efc776c0_25 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "", "发挥戒治康复场所作用，依法面向滥用尚未列入国家规定管制、具有成瘾性、对人身有严重危害性物质的未成年人，提供戒断治疗和康复服务", .duty⟩
theorem rule_0384efc776c0_25 (e : Evidence) :
    review check_0384efc776c0_25 e = outcome check_0384efc776c0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0384efc776c0_25.context = .yes ∧ e.party check_0384efc776c0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0384efc776c0_25.action = .yes ∧ qualification check_0384efc776c0_25 e = .yes :=
  review_iff check_0384efc776c0_25 e
example : tests check_0384efc776c0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十条（节选）　对滥用尚未列入国家规定管制、具有成瘾性、对人身有严重危害性物质的未成年人，县级以上人民政府相关部门以及未成年人的父母或者其他监护人应当对其进行危害教育，必要时规劝引导其接受心理矫治或者戒断治疗和康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0384efc776c0_40 : Rule :=
  ⟨"对滥用尚未列入国家规定管制、具有成瘾性、对人身有严重危害性物质的未成年人，县级以上人民政府相关部门以及未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "对其进行危害教育，必要时规劝引导其接受心理矫治或者戒断治疗和康复服务", .duty⟩
theorem rule_0384efc776c0_40 (e : Evidence) :
    review check_0384efc776c0_40 e = outcome check_0384efc776c0_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0384efc776c0_40.context = .yes ∧ e.party check_0384efc776c0_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0384efc776c0_40.action = .yes ∧ qualification check_0384efc776c0_40 e = .yes :=
  review_iff check_0384efc776c0_40 e
example : tests check_0384efc776c0_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十二条（节选）　公安机关、人民检察院、人民法院可以将社会调查和心理测评报告作为办理案件和教育未成年人的参考，全面客观地评估未成年人的社会危险性和再犯可能性；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0384efc776c0_52 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "将社会调查和心理测评报告作为办理案件和教育未成年人的参考，全面客观地评估未成年人的社会危险性和再犯可能性", .choice⟩
theorem rule_0384efc776c0_52 (e : Evidence) :
    review check_0384efc776c0_52 e = outcome check_0384efc776c0_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_0384efc776c0_52.context = .yes ∧ e.party check_0384efc776c0_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0384efc776c0_52.action = .yes ∧ qualification check_0384efc776c0_52 e = .yes :=
  review_iff check_0384efc776c0_52 e
example : tests check_0384efc776c0_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十六条（节选）　县（市、区）人民政府食品药品监督管理部门应当按照规定对食品小作坊、小餐饮和食品摊点生产经营的食品进行抽样检验，并向社会公布检验结果；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ca261700e48_36 : Rule :=
  ⟨"县（市、区）人民政府食品药品监督管理部门", "县（市、区）人民政府食品药品监督管理部门", "", "按照规定对食品小作坊、小餐饮和食品摊点生产经营的食品进行抽样检验，并向社会公布检验结果", .duty⟩
theorem rule_9ca261700e48_36 (e : Evidence) :
    review check_9ca261700e48_36 e = outcome check_9ca261700e48_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ca261700e48_36.context = .yes ∧ e.party check_9ca261700e48_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ca261700e48_36.action = .yes ∧ qualification check_9ca261700e48_36 e = .yes :=
  review_iff check_9ca261700e48_36 e
example : tests check_9ca261700e48_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第四十九条（节选）　被吊销登记证的食品小作坊、小餐饮自登记证吊销之日起二年内，因违法行为被注销信息公示卡的食品摊点自信息公示卡注销之日起一年内，不得从事食品生产经营活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ca261700e48_49 : Rule :=
  ⟨"被吊销登记证的食品小作坊、小餐饮自登记证吊销之日起二年内，因违法行为被注销信息公示卡的食品摊点自信息公示卡注销之日起一年内，", "本分句依上下文确定的适用主体", "", "从事食品生产经营活动", .ban⟩
theorem rule_9ca261700e48_49 (e : Evidence) :
    review check_9ca261700e48_49 e = outcome check_9ca261700e48_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ca261700e48_49.context = .yes ∧ e.party check_9ca261700e48_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ca261700e48_49.action = .yes ∧ qualification check_9ca261700e48_49 e = .yes :=
  review_iff check_9ca261700e48_49 e
example : tests check_9ca261700e48_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十四条（节选）　高速公路路政管理职责，由省政府交通主管部门行使，除本条例第二十九条第二款的规定外，可以决定由公路管理机构行使。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c97ebb36e0_24 : Rule :=
  ⟨"高速公路路政管理职责，由省政府交通主管部门行使，除本条例第二十九条第二款的规定外，", "本分句依上下文确定的适用主体", "", "决定由公路管理机构行使", .choice⟩
theorem rule_f7c97ebb36e0_24 (e : Evidence) :
    review check_f7c97ebb36e0_24 e = outcome check_f7c97ebb36e0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_24.context = .yes ∧ e.party check_f7c97ebb36e0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_24.action = .yes ∧ qualification check_f7c97ebb36e0_24 e = .yes :=
  review_iff check_f7c97ebb36e0_24 e
example : tests check_f7c97ebb36e0_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十五条（节选）　在高速公路上发生故障需临时检修的车辆，必须停靠紧急停车带，并开启车上危险信号灯，在车后一百米处放置警告标志，夜间还须同时开启示宽灯和尾灯；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c97ebb36e0_35 : Rule :=
  ⟨"在高速公路上发生故障需临时检修的车辆，", "本分句依上下文确定的适用主体", "", "停靠紧急停车带，并开启车上危险信号灯，在车后一百米处放置警告标志，夜间还须同时开启示宽灯和尾灯", .duty⟩
theorem rule_f7c97ebb36e0_35 (e : Evidence) :
    review check_f7c97ebb36e0_35 e = outcome check_f7c97ebb36e0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_35.context = .yes ∧ e.party check_f7c97ebb36e0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_35.action = .yes ∧ qualification check_f7c97ebb36e0_35 e = .yes :=
  review_iff check_f7c97ebb36e0_35 e
example : tests check_f7c97ebb36e0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十六条（节选）　车辆在高速公路上发生交通事故，有关人员应当立即向公安交通管理机关和公路管理机构报告，开启危险信号灯，设置警告标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c97ebb36e0_36 : Rule :=
  ⟨"车辆在高速公路上发生交通事故", "有关人员", "立即", "向公安交通管理机关和公路管理机构报告，开启危险信号灯，设置警告标志", .duty⟩
theorem rule_f7c97ebb36e0_36 (e : Evidence) :
    review check_f7c97ebb36e0_36 e = outcome check_f7c97ebb36e0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_36.context = .yes ∧ e.party check_f7c97ebb36e0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_36.action = .yes ∧ qualification check_f7c97ebb36e0_36 e = .yes :=
  review_iff check_f7c97ebb36e0_36 e
example : tests check_f7c97ebb36e0_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第三十四条（节选）　从事河道整治或者建设跨河、穿河、穿堤、临河的桥梁、码头、渡口、道路、管道、缆线、取水、排水、排污、海岸防护整治工程等各类建筑物、构筑物，应当依法办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5922f2417db_34 : Rule :=
  ⟨"从事河道整治或者建设跨河、穿河、穿堤、临河的桥梁、码头、渡口、道路、管道、缆线、取水、排水、排污、海岸防护整治工程等各类建筑物、构筑物，", "本分句依上下文确定的适用主体", "依法", "办理相关手续", .duty⟩
theorem rule_f5922f2417db_34 (e : Evidence) :
    review check_f5922f2417db_34 e = outcome check_f5922f2417db_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5922f2417db_34.context = .yes ∧ e.party check_f5922f2417db_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5922f2417db_34.action = .yes ∧ qualification check_f5922f2417db_34 e = .yes :=
  review_iff check_f5922f2417db_34 e
example : tests check_f5922f2417db_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第四十二条（节选）　农业生产经营者应当科学合理施用农药、化肥、兽药等农业投入品，依法处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆，加强畜禽、水产养殖污染防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5922f2417db_42 : Rule :=
  ⟨"农业生产经营者", "农业生产经营者", "", "科学合理施用农药、化肥、兽药等农业投入品，依法处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆，加强畜禽、水产养殖污染防治", .duty⟩
theorem rule_f5922f2417db_42 (e : Evidence) :
    review check_f5922f2417db_42 e = outcome check_f5922f2417db_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5922f2417db_42.context = .yes ∧ e.party check_f5922f2417db_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5922f2417db_42.action = .yes ∧ qualification check_f5922f2417db_42 e = .yes :=
  review_iff check_f5922f2417db_42 e
example : tests check_f5922f2417db_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第七条（节选）　省人民政府应当组织有关部门、高等学校、科研机构加强黄河流域生态保护与修复、水资源节约集约利用、泥沙综合利用、河流动力与河床演变、盐碱地改良、黄河入海流路保护、风沙治理、生物多样性保护、污染防治等方面的重大科技问题研究，加强协同创新，推动关键性技术研究，推广应用先进适用技术，提升科技创新支撑能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74cfe4940d55_7 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "组织有关部门、高等学校、科研机构加强黄河流域生态保护与修复、水资源节约集约利用、泥沙综合利用、河流动力与河床演变、盐碱地改良、黄河入海流路保护、风沙治理、生物多样性保护、污染防治等方面的重大科技问题研究，加强协同创新，推动关键性技术研究，推广应用先进适用技术，提升科技创新支撑能力", .duty⟩
theorem rule_74cfe4940d55_7 (e : Evidence) :
    review check_74cfe4940d55_7 e = outcome check_74cfe4940d55_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_74cfe4940d55_7.context = .yes ∧ e.party check_74cfe4940d55_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74cfe4940d55_7.action = .yes ∧ qualification check_74cfe4940d55_7 e = .yes :=
  review_iff check_74cfe4940d55_7 e
example : tests check_74cfe4940d55_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第十四条（节选）　有迁移安置救护任务的县级以上人民政府，应当建立由发展改革、公安、自然资源、交通运输、水行政、卫生健康、应急管理、粮食和储备、黄河河务等部门以及有关乡镇人民政府、街道办事处参加的滩区、蓄滞洪区群众迁移安置救护组织，制定迁移安置救护方案，落实迁移安置救护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf0311615987_14 : Rule :=
  ⟨"有迁移安置救护任务的县级以上人民政府，", "本分句依上下文确定的适用主体", "", "建立由发展改革、公安、自然资源、交通运输、水行政、卫生健康、应急管理、粮食和储备、黄河河务等部门以及有关乡镇人民政府、街道办事处参加的滩区、蓄滞洪区群众迁移安置救护组织，制定迁移安置救护方案，落实迁移安置救护措施", .duty⟩
theorem rule_cf0311615987_14 (e : Evidence) :
    review check_cf0311615987_14 e = outcome check_cf0311615987_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf0311615987_14.context = .yes ∧ e.party check_cf0311615987_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf0311615987_14.action = .yes ∧ qualification check_cf0311615987_14 e = .yes :=
  review_iff check_cf0311615987_14 e
example : tests check_cf0311615987_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十条（节选）　防汛抢险期间，公安机关应当做好治安管理和安全保卫工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf0311615987_30 : Rule :=
  ⟨"防汛抢险期间", "公安机关", "", "做好治安管理和安全保卫工作", .duty⟩
theorem rule_cf0311615987_30 (e : Evidence) :
    review check_cf0311615987_30 e = outcome check_cf0311615987_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf0311615987_30.context = .yes ∧ e.party check_cf0311615987_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf0311615987_30.action = .yes ∧ qualification check_cf0311615987_30 e = .yes :=
  review_iff check_cf0311615987_30 e
example : tests check_cf0311615987_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十九条（节选）　灾区的群众自治组织和有关基层单位，应当组织受灾群众开展自救互救、恢复生产等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf0311615987_39 : Rule :=
  ⟨"灾区的群众自治组织和有关基层单位，", "本分句依上下文确定的适用主体", "", "组织受灾群众开展自救互救、恢复生产等工作", .duty⟩
theorem rule_cf0311615987_39 (e : Evidence) :
    review check_cf0311615987_39 e = outcome check_cf0311615987_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf0311615987_39.context = .yes ∧ e.party check_cf0311615987_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf0311615987_39.action = .yes ∧ qualification check_cf0311615987_39 e = .yes :=
  review_iff check_cf0311615987_39 e
example : tests check_cf0311615987_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
