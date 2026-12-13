import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十一条（节选）　对企业实施行政处罚、行政许可，应当有法律、法规和规章依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_26ab622a738a_11 : Rule :=
  ⟨"对企业实施行政处罚、行政许可，", "本分句依上下文确定的适用主体", "", "有法律、法规和规章依据", .duty⟩
theorem rule_26ab622a738a_11 (e : Evidence) :
    review check_26ab622a738a_11 e = outcome check_26ab622a738a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_26ab622a738a_11.context = .yes ∧ e.party check_26ab622a738a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26ab622a738a_11.action = .yes ∧ qualification check_26ab622a738a_11 e = .yes :=
  review_iff check_26ab622a738a_11 e
example : tests check_26ab622a738a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第九条（节选）　分洪口门区域和洪水主流区内，禁止修建或设置有碍行洪的建（构）筑物、树障、渠堤等，已有的应清除。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65e679f0a48d_9 : Rule :=
  ⟨"分洪口门区域和洪水主流区内，", "本分句依上下文确定的适用主体", "", "修建或设置有碍行洪的建（构）筑物、树障、渠堤等，已有的应清除", .ban⟩
theorem rule_65e679f0a48d_9 (e : Evidence) :
    review check_65e679f0a48d_9 e = outcome check_65e679f0a48d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e679f0a48d_9.context = .yes ∧ e.party check_65e679f0a48d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e679f0a48d_9.action = .yes ∧ qualification check_65e679f0a48d_9 e = .yes :=
  review_iff check_65e679f0a48d_9 e
example : tests check_65e679f0a48d_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十二条（节选）　禁止在安全区挖塘、取土、烧砖。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65e679f0a48d_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在安全区挖塘、取土、烧砖", .ban⟩
theorem rule_65e679f0a48d_22 (e : Evidence) :
    review check_65e679f0a48d_22 e = outcome check_65e679f0a48d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e679f0a48d_22.context = .yes ∧ e.party check_65e679f0a48d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e679f0a48d_22.action = .yes ∧ qualification check_65e679f0a48d_22 e = .yes :=
  review_iff check_65e679f0a48d_22 e
example : tests check_65e679f0a48d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十七条（节选）　涉嫌犯罪的，公安机关应当依法处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a402c77fa88_37 : Rule :=
  ⟨"涉嫌犯罪的", "公安机关", "", "依法处理", .duty⟩
theorem rule_6a402c77fa88_37 (e : Evidence) :
    review check_6a402c77fa88_37 e = outcome check_6a402c77fa88_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_37.context = .yes ∧ e.party check_6a402c77fa88_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_37.action = .yes ∧ qualification check_6a402c77fa88_37 e = .yes :=
  review_iff check_6a402c77fa88_37 e
example : tests check_6a402c77fa88_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十五条（节选）　有关专门人民法院、省高级人民法院直属中级法院院长，省人民检察院分院检察长等应当到会作拟任职发言。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6d0701d9bc1f_35 : Rule :=
  ⟨"有关专门人民法院、省高级人民法院直属中级法院院长，省人民检察院分院检察长等", "本分句依上下文确定的适用主体", "", "到会作拟任职发言", .duty⟩
theorem rule_6d0701d9bc1f_35 (e : Evidence) :
    review check_6d0701d9bc1f_35 e = outcome check_6d0701d9bc1f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d0701d9bc1f_35.context = .yes ∧ e.party check_6d0701d9bc1f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d0701d9bc1f_35.action = .yes ∧ qualification check_6d0701d9bc1f_35 e = .yes :=
  review_iff check_6d0701d9bc1f_35 e
example : tests check_6d0701d9bc1f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第二十二条（节选）　造成重大损失或者恶劣影响的，相关国家机关主要负责人应当引咎辞职。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0944aa481ec4_22 : Rule :=
  ⟨"造成重大损失或者恶劣影响的", "相关国家机关主要负责人", "", "引咎辞职", .duty⟩
theorem rule_0944aa481ec4_22 (e : Evidence) :
    review check_0944aa481ec4_22 e = outcome check_0944aa481ec4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0944aa481ec4_22.context = .yes ∧ e.party check_0944aa481ec4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0944aa481ec4_22.action = .yes ∧ qualification check_0944aa481ec4_22 e = .yes :=
  review_iff check_0944aa481ec4_22 e
example : tests check_0944aa481ec4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第九条（节选）　地方金融组织的董事、监事、高级管理人员应当满足国家规定的任职条件，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f44de9d7fdf_9 : Rule :=
  ⟨"本条适用范围与共同条件", "地方金融组织的董事、监事、高级管理人员", "", "满足国家规定的任职条件", .duty⟩
theorem rule_4f44de9d7fdf_9 (e : Evidence) :
    review check_4f44de9d7fdf_9 e = outcome check_4f44de9d7fdf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f44de9d7fdf_9.context = .yes ∧ e.party check_4f44de9d7fdf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f44de9d7fdf_9.action = .yes ∧ qualification check_4f44de9d7fdf_9 e = .yes :=
  review_iff check_4f44de9d7fdf_9 e
example : tests check_4f44de9d7fdf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第二十三条（节选）　县级以上人民政府及其生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当加强与监察委员会、人民法院、人民检察院、公安机关的配合，建立大气污染案件行政执法和刑事司法衔接机制，健全联席会议、信息共享、案情通报和案件移送等制度。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5be3f7717b57_23 : Rule :=
  ⟨"县级以上人民政府及其生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", "本分句依上下文确定的适用主体", "", "加强与监察委员会、人民法院、人民检察院、公安机关的配合，建立大气污染案件行政执法和刑事司法衔接机制，健全联席会议、信息共享、案情通报和案件移送等制度", .duty⟩
theorem rule_5be3f7717b57_23 (e : Evidence) :
    review check_5be3f7717b57_23 e = outcome check_5be3f7717b57_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5be3f7717b57_23.context = .yes ∧ e.party check_5be3f7717b57_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5be3f7717b57_23.action = .yes ∧ qualification check_5be3f7717b57_23 e = .yes :=
  review_iff check_5be3f7717b57_23 e
example : tests check_5be3f7717b57_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十条（节选）　禁止在城市轨道交通车站站厅乘客疏散区、站台及疏散通道内从事经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aada10e7d458_40 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在城市轨道交通车站站厅乘客疏散区、站台及疏散通道内从事经营活动", .ban⟩
theorem rule_aada10e7d458_40 (e : Evidence) :
    review check_aada10e7d458_40 e = outcome check_aada10e7d458_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_aada10e7d458_40.context = .yes ∧ e.party check_aada10e7d458_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aada10e7d458_40.action = .yes ∧ qualification check_aada10e7d458_40 e = .yes :=
  review_iff check_aada10e7d458_40 e
example : tests check_aada10e7d458_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十六条（节选）　归侨、侨眷对其私有房屋，依法享有占有、使用、收益和处分的权利，任何组织或者个人都不得侵占或者非法拆迁。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_51376753f2ce_16 : Rule :=
  ⟨"归侨、侨眷对其私有房屋，依法享有占有、使用、收益和处分的权利，任何组织或者个人都", "本分句依上下文确定的适用主体", "", "侵占或者非法拆迁", .ban⟩
theorem rule_51376753f2ce_16 (e : Evidence) :
    review check_51376753f2ce_16 e = outcome check_51376753f2ce_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_51376753f2ce_16.context = .yes ∧ e.party check_51376753f2ce_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51376753f2ce_16.action = .yes ∧ qualification check_51376753f2ce_16 e = .yes :=
  review_iff check_51376753f2ce_16 e
example : tests check_51376753f2ce_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第九条（节选）　禁止任何人教唆、引诱、胁迫未成年人实施不良行为或者违法犯罪行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e363feb4d1f9_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何人教唆、引诱、胁迫未成年人实施不良行为或者违法犯罪行为", .ban⟩
theorem rule_e363feb4d1f9_9 (e : Evidence) :
    review check_e363feb4d1f9_9 e = outcome check_e363feb4d1f9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e363feb4d1f9_9.context = .yes ∧ e.party check_e363feb4d1f9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e363feb4d1f9_9.action = .yes ∧ qualification check_e363feb4d1f9_9 e = .yes :=
  review_iff check_e363feb4d1f9_9 e
example : tests check_e363feb4d1f9_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十三条（节选）　禁止在江河、湖泊、水库、渠道、涵闸、泵站枢纽内，弃置或者堆放阻碍行洪、排涝、航运和妨碍水工程正常运行的物体；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_516d8b90dda1_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在江河、湖泊、水库、渠道、涵闸、泵站枢纽内，弃置或者堆放阻碍行洪、排涝、航运和妨碍水工程正常运行的物体", .ban⟩
theorem rule_516d8b90dda1_23 (e : Evidence) :
    review check_516d8b90dda1_23 e = outcome check_516d8b90dda1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_516d8b90dda1_23.context = .yes ∧ e.party check_516d8b90dda1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_516d8b90dda1_23.action = .yes ∧ qualification check_516d8b90dda1_23 e = .yes :=
  review_iff check_516d8b90dda1_23 e
example : tests check_516d8b90dda1_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第十一条（节选）　钻井作业应严格按照钻井工程设计要求施工，钻开油（气）层前必须检查井控装备和防喷、防火、防硫等安全应急措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b9e4bea41df_11 : Rule :=
  ⟨"钻井作业应严格按照钻井工程设计要求施工，钻开油（气）层前", "本分句依上下文确定的适用主体", "", "检查井控装备和防喷、防火、防硫等安全应急措施", .duty⟩
theorem rule_1b9e4bea41df_11 (e : Evidence) :
    review check_1b9e4bea41df_11 e = outcome check_1b9e4bea41df_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b9e4bea41df_11.context = .yes ∧ e.party check_1b9e4bea41df_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b9e4bea41df_11.action = .yes ∧ qualification check_1b9e4bea41df_11 e = .yes :=
  review_iff check_1b9e4bea41df_11 e
example : tests check_1b9e4bea41df_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十八条（节选）　公共机构采购用能产品、设备，未优先采购列入节能产品、设备政府采购名录中的产品、设备的，由政府采购监督管理部门给予警告，可以并处罚款；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60eb3371f326_48 : Rule :=
  ⟨"公共机构采购用能产品、设备，未优先采购列入节能产品、设备政府采购名录中的产品、设备的，由政府采购监督管理部门给予警告，", "本分句依上下文确定的适用主体", "", "并处罚款", .choice⟩
theorem rule_60eb3371f326_48 (e : Evidence) :
    review check_60eb3371f326_48 e = outcome check_60eb3371f326_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_60eb3371f326_48.context = .yes ∧ e.party check_60eb3371f326_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60eb3371f326_48.action = .yes ∧ qualification check_60eb3371f326_48 e = .yes :=
  review_iff check_60eb3371f326_48 e
example : tests check_60eb3371f326_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十九条（节选）　用人单位应当保障工会劳动法律监督员履行职责需要的条件和时间，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72726385ed4a_29 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "保障工会劳动法律监督员履行职责需要的条件和时间", .duty⟩
theorem rule_72726385ed4a_29 (e : Evidence) :
    review check_72726385ed4a_29 e = outcome check_72726385ed4a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_72726385ed4a_29.context = .yes ∧ e.party check_72726385ed4a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72726385ed4a_29.action = .yes ∧ qualification check_72726385ed4a_29 e = .yes :=
  review_iff check_72726385ed4a_29 e
example : tests check_72726385ed4a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十二条（节选）　对本行政区域内普通高等学校，可以直接分配征兵任务；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_968c326561c4_12 : Rule :=
  ⟨"对本行政区域内普通高等学校，", "本分句依上下文确定的适用主体", "", "直接分配征兵任务", .choice⟩
theorem rule_968c326561c4_12 (e : Evidence) :
    review check_968c326561c4_12 e = outcome check_968c326561c4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_12.context = .yes ∧ e.party check_968c326561c4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_12.action = .yes ∧ qualification check_968c326561c4_12 e = .yes :=
  review_iff check_968c326561c4_12 e
example : tests check_968c326561c4_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十七条（节选）　开展募捐活动，应当尊重和维护募捐对象的合法权益，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43035e93b678_17 : Rule :=
  ⟨"开展募捐活动，", "本分句依上下文确定的适用主体", "", "尊重和维护募捐对象的合法权益", .duty⟩
theorem rule_43035e93b678_17 (e : Evidence) :
    review check_43035e93b678_17 e = outcome check_43035e93b678_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_43035e93b678_17.context = .yes ∧ e.party check_43035e93b678_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43035e93b678_17.action = .yes ∧ qualification check_43035e93b678_17 e = .yes :=
  review_iff check_43035e93b678_17 e
example : tests check_43035e93b678_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十二条（节选）　发布医疗广告的，不得夸大医疗效果，并在发布前申请医疗广告审查。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_95bd2cc527c3_32 : Rule :=
  ⟨"发布医疗广告的，", "本分句依上下文确定的适用主体", "", "夸大医疗效果，并在发布前申请医疗广告审查", .ban⟩
theorem rule_95bd2cc527c3_32 (e : Evidence) :
    review check_95bd2cc527c3_32 e = outcome check_95bd2cc527c3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_95bd2cc527c3_32.context = .yes ∧ e.party check_95bd2cc527c3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95bd2cc527c3_32.action = .yes ∧ qualification check_95bd2cc527c3_32 e = .yes :=
  review_iff check_95bd2cc527c3_32 e
example : tests check_95bd2cc527c3_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十七条（节选）　全体所有权人应当成立组织、确定专人或者委托物业服务企业，对共有部分的消防安全进行管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0292a1a33743_27 : Rule :=
  ⟨"本条适用范围与共同条件", "全体所有权人", "", "成立组织、确定专人或者委托物业服务企业，对共有部分的消防安全进行管理", .duty⟩
theorem rule_0292a1a33743_27 (e : Evidence) :
    review check_0292a1a33743_27 e = outcome check_0292a1a33743_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_27.context = .yes ∧ e.party check_0292a1a33743_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_27.action = .yes ∧ qualification check_0292a1a33743_27 e = .yes :=
  review_iff check_0292a1a33743_27 e
example : tests check_0292a1a33743_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十五条（节选）　物业区域内划定车位、停放车辆，不得占用、堵塞、封闭疏散通道、安全出口、消防通道，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_298c3d502484_55 : Rule :=
  ⟨"物业区域内划定车位、停放车辆，", "本分句依上下文确定的适用主体", "", "占用、堵塞、封闭疏散通道、安全出口、消防通道", .ban⟩
theorem rule_298c3d502484_55 (e : Evidence) :
    review check_298c3d502484_55 e = outcome check_298c3d502484_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_298c3d502484_55.context = .yes ∧ e.party check_298c3d502484_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298c3d502484_55.action = .yes ∧ qualification check_298c3d502484_55 e = .yes :=
  review_iff check_298c3d502484_55 e
example : tests check_298c3d502484_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十九条（节选）　对在知识产权促进和保护工作探索中出现失误或者偏差，但已履行勤勉尽责义务且未牟取非法利益的，可以依照国家和省有关规定予以减轻或者免除责任。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_770b46c47394_59 : Rule :=
  ⟨"对在知识产权促进和保护工作探索中出现失误或者偏差，但已履行勤勉尽责义务且未牟取非法利益的，", "本分句依上下文确定的适用主体", "", "依照国家和省有关规定予以减轻或者免除责任", .choice⟩
theorem rule_770b46c47394_59 (e : Evidence) :
    review check_770b46c47394_59 e = outcome check_770b46c47394_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_770b46c47394_59.context = .yes ∧ e.party check_770b46c47394_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_770b46c47394_59.action = .yes ∧ qualification check_770b46c47394_59 e = .yes :=
  review_iff check_770b46c47394_59 e
example : tests check_770b46c47394_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十八条（节选）　禁止在石家河遗址保护范围内从事取土、打井、挖建沟渠池塘、深翻土地、建坟、立碑等影响文物安全的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a11a0060db5d_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在石家河遗址保护范围内从事取土、打井、挖建沟渠池塘、深翻土地、建坟、立碑等影响文物安全的活动", .ban⟩
theorem rule_a11a0060db5d_18 (e : Evidence) :
    review check_a11a0060db5d_18 e = outcome check_a11a0060db5d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a11a0060db5d_18.context = .yes ∧ e.party check_a11a0060db5d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a11a0060db5d_18.action = .yes ∧ qualification check_a11a0060db5d_18 e = .yes :=
  review_iff check_a11a0060db5d_18 e
example : tests check_a11a0060db5d_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十八条（节选）　从事社会信用信息管理和服务的机构及其人员，不得非法提供、披露和使用信用信息，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b9207781be9_38 : Rule :=
  ⟨"从事社会信用信息管理和服务的机构及其人员，", "本分句依上下文确定的适用主体", "", "非法提供、披露和使用信用信息", .ban⟩
theorem rule_6b9207781be9_38 (e : Evidence) :
    review check_6b9207781be9_38 e = outcome check_6b9207781be9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b9207781be9_38.context = .yes ∧ e.party check_6b9207781be9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b9207781be9_38.action = .yes ∧ qualification check_6b9207781be9_38 e = .yes :=
  review_iff check_6b9207781be9_38 e
example : tests check_6b9207781be9_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十二条（节选）　食品、保健品等非药品的广告不得有涉及药品的宣传。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_85d358200c7f_32 : Rule :=
  ⟨"食品、保健品等非药品的广告", "本分句依上下文确定的适用主体", "", "有涉及药品的宣传", .ban⟩
theorem rule_85d358200c7f_32 (e : Evidence) :
    review check_85d358200c7f_32 e = outcome check_85d358200c7f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_85d358200c7f_32.context = .yes ∧ e.party check_85d358200c7f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85d358200c7f_32.action = .yes ∧ qualification check_85d358200c7f_32 e = .yes :=
  review_iff check_85d358200c7f_32 e
example : tests check_85d358200c7f_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十三条（节选）　行政执法机关应当依照法律、法规、规章实施行政许可、行政处罚和行政强制措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5c25e84629db_23 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法机关", "", "依照法律、法规、规章实施行政许可、行政处罚和行政强制措施", .duty⟩
theorem rule_5c25e84629db_23 (e : Evidence) :
    review check_5c25e84629db_23 e = outcome check_5c25e84629db_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c25e84629db_23.context = .yes ∧ e.party check_5c25e84629db_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c25e84629db_23.action = .yes ∧ qualification check_5c25e84629db_23 e = .yes :=
  review_iff check_5c25e84629db_23 e
example : tests check_5c25e84629db_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十八条（节选）　不得弄虚作假，伪造数据。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_419863ec2cee_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "弄虚作假，伪造数据", .ban⟩
theorem rule_419863ec2cee_18 (e : Evidence) :
    review check_419863ec2cee_18 e = outcome check_419863ec2cee_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_419863ec2cee_18.context = .yes ∧ e.party check_419863ec2cee_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_419863ec2cee_18.action = .yes ∧ qualification check_419863ec2cee_18 e = .yes :=
  review_iff check_419863ec2cee_18 e
example : tests check_419863ec2cee_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十六条（节选）　邮件、快件被非法扣留的，邮政管理部门、公安机关应当责令扣件人及时放行邮件、快件。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2c9507505cfe_36 : Rule :=
  ⟨"邮件、快件被非法扣留的", "邮政管理部门、公安机关", "", "责令扣件人及时放行邮件、快件", .duty⟩
theorem rule_2c9507505cfe_36 (e : Evidence) :
    review check_2c9507505cfe_36 e = outcome check_2c9507505cfe_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9507505cfe_36.context = .yes ∧ e.party check_2c9507505cfe_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9507505cfe_36.action = .yes ∧ qualification check_2c9507505cfe_36 e = .yes :=
  review_iff check_2c9507505cfe_36 e
example : tests check_2c9507505cfe_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
