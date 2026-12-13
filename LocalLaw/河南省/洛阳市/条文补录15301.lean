import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十二条（节选）　文物保护单位中的古建筑、历史纪念建筑物和附属建筑物，要保持原貌，不得随意拆迁和改建。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12c9344db151_12 : Rule :=
  ⟨"文物保护单位中的古建筑、历史纪念建筑物和附属建筑物，要保持原貌，", "本分句依上下文确定的适用主体", "", "随意拆迁和改建", .ban⟩
theorem rule_12c9344db151_12 (e : Evidence) :
    review check_12c9344db151_12 e = outcome check_12c9344db151_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_12c9344db151_12.context = .yes ∧ e.party check_12c9344db151_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12c9344db151_12.action = .yes ∧ qualification check_12c9344db151_12 e = .yes :=
  review_iff check_12c9344db151_12 e
example : tests check_12c9344db151_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十二条（节选）　在遗址保护范围内已经存在的影响文物安全或者与遗址历史风貌和周边环境不相协调的建筑物、构筑物，应当逐步治理或者依法拆迁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_025ef944d995_12 : Rule :=
  ⟨"在遗址保护范围内已经存在的影响文物安全或者与遗址历史风貌和周边环境不相协调的建筑物、构筑物，", "本分句依上下文确定的适用主体", "", "逐步治理或者依法拆迁", .duty⟩
theorem rule_025ef944d995_12 (e : Evidence) :
    review check_025ef944d995_12 e = outcome check_025ef944d995_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_025ef944d995_12.context = .yes ∧ e.party check_025ef944d995_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_025ef944d995_12.action = .yes ∧ qualification check_025ef944d995_12 e = .yes :=
  review_iff check_025ef944d995_12 e
example : tests check_025ef944d995_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十四条（节选）　伊洛河流域企业事业单位和其他生产经营者排放水污染物，不得超过水污染物排放标准、许可排放浓度和重点水污染物排放总量控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_935c4c01bb83_14 : Rule :=
  ⟨"伊洛河流域企业事业单位和其他生产经营者排放水污染物，", "本分句依上下文确定的适用主体", "", "超过水污染物排放标准、许可排放浓度和重点水污染物排放总量控制指标", .ban⟩
theorem rule_935c4c01bb83_14 (e : Evidence) :
    review check_935c4c01bb83_14 e = outcome check_935c4c01bb83_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_935c4c01bb83_14.context = .yes ∧ e.party check_935c4c01bb83_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_935c4c01bb83_14.action = .yes ∧ qualification check_935c4c01bb83_14 e = .yes :=
  review_iff check_935c4c01bb83_14 e
example : tests check_935c4c01bb83_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十九条（节选）　在不影响行人、车辆通行的情况下，城市管理部门应当会同公安机关交通管理部门在城市道路范围内科学施划停车泊位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baf0b35fe86c_19 : Rule :=
  ⟨"在不影响行人、车辆通行的情况下", "城市管理部门", "", "会同公安机关交通管理部门在城市道路范围内科学施划停车泊位", .duty⟩
theorem rule_baf0b35fe86c_19 (e : Evidence) :
    review check_baf0b35fe86c_19 e = outcome check_baf0b35fe86c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf0b35fe86c_19.context = .yes ∧ e.party check_baf0b35fe86c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf0b35fe86c_19.action = .yes ∧ qualification check_baf0b35fe86c_19 e = .yes :=
  review_iff check_baf0b35fe86c_19 e
example : tests check_baf0b35fe86c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第十四条（节选）　县、区公安机关对养犬人的申请依法进行审核，符合养犬条件的，应当予以登记，五个工作日内核发养犬登记证和犬牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b3fd1a20095_14 : Rule :=
  ⟨"县、区公安机关对养犬人的申请依法进行审核，符合养犬条件的，", "本分句依上下文确定的适用主体", "", "予以登记，五个工作日内核发养犬登记证和犬牌", .duty⟩
theorem rule_9b3fd1a20095_14 (e : Evidence) :
    review check_9b3fd1a20095_14 e = outcome check_9b3fd1a20095_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3fd1a20095_14.context = .yes ∧ e.party check_9b3fd1a20095_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3fd1a20095_14.action = .yes ∧ qualification check_9b3fd1a20095_14 e = .yes :=
  review_iff check_9b3fd1a20095_14 e
example : tests check_9b3fd1a20095_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十五条（节选）　历史城区，历史文化名镇、名村、街区，传统风貌区核心保护范围内，除必要的基础设施和公共服务设施建设外，不得从事新建、扩建活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1729a8f7a203_25 : Rule :=
  ⟨"历史城区，历史文化名镇、名村、街区，传统风貌区核心保护范围内，除必要的基础设施和公共服务设施建设外，", "本分句依上下文确定的适用主体", "", "从事新建、扩建活动", .ban⟩
theorem rule_1729a8f7a203_25 (e : Evidence) :
    review check_1729a8f7a203_25 e = outcome check_1729a8f7a203_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1729a8f7a203_25.context = .yes ∧ e.party check_1729a8f7a203_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1729a8f7a203_25.action = .yes ∧ qualification check_1729a8f7a203_25 e = .yes :=
  review_iff check_1729a8f7a203_25 e
example : tests check_1729a8f7a203_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十七条（节选）　在历史文化名镇、名村、街区，传统风貌区建设控制地带内，新建、改建、扩建建筑物、构筑物以及其他设施的，其高度、体量、形态、风格、色彩等，应当与传统格局和历史风貌保持一致，符合保护规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1729a8f7a203_27 : Rule :=
  ⟨"在历史文化名镇、名村、街区，传统风貌区建设控制地带内，新建、改建、扩建建筑物、构筑物以及其他设施的，其高度、体量、形态、风格、色彩等，", "本分句依上下文确定的适用主体", "", "与传统格局和历史风貌保持一致，符合保护规划", .duty⟩
theorem rule_1729a8f7a203_27 (e : Evidence) :
    review check_1729a8f7a203_27 e = outcome check_1729a8f7a203_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1729a8f7a203_27.context = .yes ∧ e.party check_1729a8f7a203_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1729a8f7a203_27.action = .yes ∧ qualification check_1729a8f7a203_27 e = .yes :=
  review_iff check_1729a8f7a203_27 e
example : tests check_1729a8f7a203_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第三十一条（节选）　交通行政主管部门违法行政，给管理相对人造成人身伤害和经济损失的，应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_488d2070ba75_31 : Rule :=
  ⟨"交通行政主管部门违法行政，给管理相对人造成人身伤害和经济损失的，", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_488d2070ba75_31 (e : Evidence) :
    review check_488d2070ba75_31 e = outcome check_488d2070ba75_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_488d2070ba75_31.context = .yes ∧ e.party check_488d2070ba75_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_488d2070ba75_31.action = .yes ∧ qualification check_488d2070ba75_31 e = .yes :=
  review_iff check_488d2070ba75_31 e
example : tests check_488d2070ba75_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十九条（节选）　古树名木的养护单位或者养护人应当做好松土、浇水等日常养护工作，并防止对古树名木的人为损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e841f9f58b3b_19 : Rule :=
  ⟨"古树名木的养护单位或者养护人", "本分句依上下文确定的适用主体", "", "做好松土、浇水等日常养护工作，并防止对古树名木的人为损害", .duty⟩
theorem rule_e841f9f58b3b_19 (e : Evidence) :
    review check_e841f9f58b3b_19 e = outcome check_e841f9f58b3b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e841f9f58b3b_19.context = .yes ∧ e.party check_e841f9f58b3b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e841f9f58b3b_19.action = .yes ∧ qualification check_e841f9f58b3b_19 e = .yes :=
  review_iff check_e841f9f58b3b_19 e
example : tests check_e841f9f58b3b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十六条（节选）　市、县（市）、吉利区人民政府在审批中小学校、幼儿园周边建设项目时，应当严格控制建设项目用途、建筑物高度及与中小学校、幼儿园的间距；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ad8c88dbd6b_16 : Rule :=
  ⟨"市、县（市）、吉利区人民政府在审批中小学校、幼儿园周边建设项目时，", "本分句依上下文确定的适用主体", "", "严格控制建设项目用途、建筑物高度及与中小学校、幼儿园的间距", .duty⟩
theorem rule_9ad8c88dbd6b_16 (e : Evidence) :
    review check_9ad8c88dbd6b_16 e = outcome check_9ad8c88dbd6b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad8c88dbd6b_16.context = .yes ∧ e.party check_9ad8c88dbd6b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad8c88dbd6b_16.action = .yes ∧ qualification check_9ad8c88dbd6b_16 e = .yes :=
  review_iff check_9ad8c88dbd6b_16 e
example : tests check_9ad8c88dbd6b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第三十四条（节选）　乘客携带重量超过十五公斤不足三十公斤，或者体积超过零点一立方米不足零点二五立方米，或者占地面积超过零点二五平方米不足零点三五平方米的物品，应当另行购买一人全票，并放置安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f26ccb379476_34 : Rule :=
  ⟨"乘客携带重量超过十五公斤不足三十公斤，或者体积超过零点一立方米不足零点二五立方米，或者占地面积超过零点二五平方米不足零点三五平方米的物品，", "本分句依上下文确定的适用主体", "", "另行购买一人全票，并放置安全", .duty⟩
theorem rule_f26ccb379476_34 (e : Evidence) :
    review check_f26ccb379476_34 e = outcome check_f26ccb379476_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f26ccb379476_34.context = .yes ∧ e.party check_f26ccb379476_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f26ccb379476_34.action = .yes ∧ qualification check_f26ccb379476_34 e = .yes :=
  review_iff check_f26ccb379476_34 e
example : tests check_f26ccb379476_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第二十九条（节选）　城市绿化行政主管部门应当加强监督和技术指导，并建立古树名木档案，设置标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c00ed16539d1_29 : Rule :=
  ⟨"城市绿化行政主管部门", "城市绿化行政主管部门", "", "加强监督和技术指导，并建立古树名木档案，设置标志", .duty⟩
theorem rule_c00ed16539d1_29 (e : Evidence) :
    review check_c00ed16539d1_29 e = outcome check_c00ed16539d1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c00ed16539d1_29.context = .yes ∧ e.party check_c00ed16539d1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c00ed16539d1_29.action = .yes ∧ qualification check_c00ed16539d1_29 e = .yes :=
  review_iff check_c00ed16539d1_29 e
example : tests check_c00ed16539d1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十八条（节选）　城市轨道交通建设使用地表、地上、地下空间，相邻的建筑物、构筑物、市政管线和土地的所有权人、使用权人应当提供必要的便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbeff2c52096_18 : Rule :=
  ⟨"城市轨道交通建设使用地表、地上、地下空间", "相邻的建筑物、构筑物、市政管线和土地的所有权人、使用权人", "", "提供必要的便利", .duty⟩
theorem rule_cbeff2c52096_18 (e : Evidence) :
    review check_cbeff2c52096_18 e = outcome check_cbeff2c52096_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbeff2c52096_18.context = .yes ∧ e.party check_cbeff2c52096_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbeff2c52096_18.action = .yes ∧ qualification check_cbeff2c52096_18 e = .yes :=
  review_iff check_cbeff2c52096_18 e
example : tests check_cbeff2c52096_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十四条（节选）　住房和城乡建设主管部门依法办理有关行政许可手续时，应当书面征求城市轨道交通经营单位意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbeff2c52096_24 : Rule :=
  ⟨"住房和城乡建设主管部门依法办理有关行政许可手续时，", "本分句依上下文确定的适用主体", "", "书面征求城市轨道交通经营单位意见", .duty⟩
theorem rule_cbeff2c52096_24 (e : Evidence) :
    review check_cbeff2c52096_24 e = outcome check_cbeff2c52096_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbeff2c52096_24.context = .yes ∧ e.party check_cbeff2c52096_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbeff2c52096_24.action = .yes ∧ qualification check_cbeff2c52096_24 e = .yes :=
  review_iff check_cbeff2c52096_24 e
example : tests check_cbeff2c52096_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第三十九条（节选）　城市轨道交通经营单位应当在车站醒目位置公示目录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbeff2c52096_39 : Rule :=
  ⟨"城市轨道交通经营单位", "城市轨道交通经营单位", "", "在车站醒目位置公示目录", .duty⟩
theorem rule_cbeff2c52096_39 (e : Evidence) :
    review check_cbeff2c52096_39 e = outcome check_cbeff2c52096_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbeff2c52096_39.context = .yes ∧ e.party check_cbeff2c52096_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbeff2c52096_39.action = .yes ∧ qualification check_cbeff2c52096_39 e = .yes :=
  review_iff check_cbeff2c52096_39 e
example : tests check_cbeff2c52096_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十六条（节选）　经法定种子检验机构检验达不到国家质量标准的种子，不得作为种子出售。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0fd3b75f2297_16 : Rule :=
  ⟨"经法定种子检验机构检验达不到国家质量标准的种子，", "本分句依上下文确定的适用主体", "", "作为种子出售", .ban⟩
theorem rule_0fd3b75f2297_16 (e : Evidence) :
    review check_0fd3b75f2297_16 e = outcome check_0fd3b75f2297_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fd3b75f2297_16.context = .yes ∧ e.party check_0fd3b75f2297_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fd3b75f2297_16.action = .yes ∧ qualification check_0fd3b75f2297_16 e = .yes :=
  review_iff check_0fd3b75f2297_16 e
example : tests check_0fd3b75f2297_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十三条（节选）　农业农村、林业等部门应当制定农药、化肥减量计划和措施，推广农业清洁生产技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93b9ec6be6c3_33 : Rule :=
  ⟨"农业农村、林业等部门", "农业农村、林业等部门", "", "制定农药、化肥减量计划和措施，推广农业清洁生产技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物", .duty⟩
theorem rule_93b9ec6be6c3_33 (e : Evidence) :
    review check_93b9ec6be6c3_33 e = outcome check_93b9ec6be6c3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9ec6be6c3_33.context = .yes ∧ e.party check_93b9ec6be6c3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9ec6be6c3_33.action = .yes ∧ qualification check_93b9ec6be6c3_33 e = .yes :=
  review_iff check_93b9ec6be6c3_33 e
example : tests check_93b9ec6be6c3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第二十五条（节选）　交通行政主管部门违法行政，给管理相对人造成人身伤害和经济损失的，应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51c67d151935_25 : Rule :=
  ⟨"交通行政主管部门违法行政，给管理相对人造成人身伤害和经济损失的，", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_51c67d151935_25 (e : Evidence) :
    review check_51c67d151935_25 e = outcome check_51c67d151935_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c67d151935_25.context = .yes ∧ e.party check_51c67d151935_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c67d151935_25.action = .yes ∧ qualification check_51c67d151935_25 e = .yes :=
  review_iff check_51c67d151935_25 e
example : tests check_51c67d151935_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十四条（节选）　填埋生活垃圾及危险废物应当有相应的防渗措施和渗出液的处理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9d4d3f23301_14 : Rule :=
  ⟨"填埋生活垃圾及危险废物", "本分句依上下文确定的适用主体", "", "有相应的防渗措施和渗出液的处理措施", .duty⟩
theorem rule_a9d4d3f23301_14 (e : Evidence) :
    review check_a9d4d3f23301_14 e = outcome check_a9d4d3f23301_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d4d3f23301_14.context = .yes ∧ e.party check_a9d4d3f23301_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d4d3f23301_14.action = .yes ∧ qualification check_a9d4d3f23301_14 e = .yes :=
  review_iff check_a9d4d3f23301_14 e
example : tests check_a9d4d3f23301_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十条（节选）　确需建设生产生活设施的，应当符合汉魏故城保护规划，依法履行报批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2788ff0531ad_10 : Rule :=
  ⟨"确需建设生产生活设施的，", "本分句依上下文确定的适用主体", "", "符合汉魏故城保护规划，依法履行报批手续", .duty⟩
theorem rule_2788ff0531ad_10 (e : Evidence) :
    review check_2788ff0531ad_10 e = outcome check_2788ff0531ad_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2788ff0531ad_10.context = .yes ∧ e.party check_2788ff0531ad_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2788ff0531ad_10.action = .yes ∧ qualification check_2788ff0531ad_10 e = .yes :=
  review_iff check_2788ff0531ad_10 e
example : tests check_2788ff0531ad_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十五条（节选）　地质矿产行政主管部门应当为举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a6081d19124_35 : Rule :=
  ⟨"地质矿产行政主管部门", "地质矿产行政主管部门", "", "为举报人保密", .duty⟩
theorem rule_5a6081d19124_35 (e : Evidence) :
    review check_5a6081d19124_35 e = outcome check_5a6081d19124_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a6081d19124_35.context = .yes ∧ e.party check_5a6081d19124_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a6081d19124_35.action = .yes ∧ qualification check_5a6081d19124_35 e = .yes :=
  review_iff check_5a6081d19124_35 e
example : tests check_5a6081d19124_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十三条（节选）　利用财政性资金设立的科学技术计划项目，应当按照国家有关规定择优确定项目承担单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bd25fc7e989_33 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目，", "本分句依上下文确定的适用主体", "", "按照国家有关规定择优确定项目承担单位", .duty⟩
theorem rule_9bd25fc7e989_33 (e : Evidence) :
    review check_9bd25fc7e989_33 e = outcome check_9bd25fc7e989_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bd25fc7e989_33.context = .yes ∧ e.party check_9bd25fc7e989_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bd25fc7e989_33.action = .yes ∧ qualification check_9bd25fc7e989_33 e = .yes :=
  review_iff check_9bd25fc7e989_33 e
example : tests check_9bd25fc7e989_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十五条（节选）　市、县（市）人民政府应当加强农业用水管理，调整农业产业结构和布局，加大农业灌溉设施建设资金投入，发展高效节水型农业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0e9044255aa_35 : Rule :=
  ⟨"市、县（市）人民政府", "市、县（市）人民政府", "", "加强农业用水管理，调整农业产业结构和布局，加大农业灌溉设施建设资金投入，发展高效节水型农业", .duty⟩
theorem rule_e0e9044255aa_35 (e : Evidence) :
    review check_e0e9044255aa_35 e = outcome check_e0e9044255aa_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0e9044255aa_35.context = .yes ∧ e.party check_e0e9044255aa_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0e9044255aa_35.action = .yes ∧ qualification check_e0e9044255aa_35 e = .yes :=
  review_iff check_e0e9044255aa_35 e
example : tests check_e0e9044255aa_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十九条（节选）　从事工程渣土、垃圾、煤炭等散装物品运输以及其他货运机动车，应当按照规定安装防护装置和粘贴车身反光标识，在车厢尾部、车辆顶部喷涂本车号牌放大二倍以上的牌号，并且保持清晰完整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a070ede4f66_19 : Rule :=
  ⟨"从事工程渣土、垃圾、煤炭等散装物品运输以及其他货运机动车，", "本分句依上下文确定的适用主体", "", "按照规定安装防护装置和粘贴车身反光标识，在车厢尾部、车辆顶部喷涂本车号牌放大二倍以上的牌号，并且保持清晰完整", .duty⟩
theorem rule_1a070ede4f66_19 (e : Evidence) :
    review check_1a070ede4f66_19 e = outcome check_1a070ede4f66_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a070ede4f66_19.context = .yes ∧ e.party check_1a070ede4f66_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a070ede4f66_19.action = .yes ∧ qualification check_1a070ede4f66_19 e = .yes :=
  review_iff check_1a070ede4f66_19 e
example : tests check_1a070ede4f66_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十四条（节选）　营运车辆发生交通事故的，经营者应当向公安机关交通管理部门报告，并且依照生产安全事故报告和调查处理的有关规定，向车辆登记地交通运输管理部门和公安机关交通管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a070ede4f66_34 : Rule :=
  ⟨"营运车辆发生交通事故的", "经营者", "", "向公安机关交通管理部门报告，并且依照生产安全事故报告和调查处理的有关规定，向车辆登记地交通运输管理部门和公安机关交通管理部门报告", .duty⟩
theorem rule_1a070ede4f66_34 (e : Evidence) :
    review check_1a070ede4f66_34 e = outcome check_1a070ede4f66_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a070ede4f66_34.context = .yes ∧ e.party check_1a070ede4f66_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a070ede4f66_34.action = .yes ∧ qualification check_1a070ede4f66_34 e = .yes :=
  review_iff check_1a070ede4f66_34 e
example : tests check_1a070ede4f66_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十七条（节选）　道路交通事故发生后，当事人无法及时将事故车辆、物品移至不妨碍交通的地方的，公安机关交通管理部门应当通知施救单位将车辆、物品移至不妨碍交通的地方。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a070ede4f66_37 : Rule :=
  ⟨"道路交通事故发生后，当事人无法及时将事故车辆、物品移至不妨碍交通的地方的", "公安机关交通管理部门", "", "通知施救单位将车辆、物品移至不妨碍交通的地方", .duty⟩
theorem rule_1a070ede4f66_37 (e : Evidence) :
    review check_1a070ede4f66_37 e = outcome check_1a070ede4f66_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a070ede4f66_37.context = .yes ∧ e.party check_1a070ede4f66_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a070ede4f66_37.action = .yes ∧ qualification check_1a070ede4f66_37 e = .yes :=
  review_iff check_1a070ede4f66_37 e
example : tests check_1a070ede4f66_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十九条（节选）　非因热用户原因导致室温不达标的，热经营企业应当及时采取措施，保证供热温度达标，并承担检测费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a591a385af0_29 : Rule :=
  ⟨"非因热用户原因导致室温不达标的", "热经营企业", "及时", "采取措施，保证供热温度达标，并承担检测费用", .duty⟩
theorem rule_1a591a385af0_29 (e : Evidence) :
    review check_1a591a385af0_29 e = outcome check_1a591a385af0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a591a385af0_29.context = .yes ∧ e.party check_1a591a385af0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a591a385af0_29.action = .yes ∧ qualification check_1a591a385af0_29 e = .yes :=
  review_iff check_1a591a385af0_29 e
example : tests check_1a591a385af0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十七条（节选）　热生产企业、热经营企业应当制定供热事故抢险抢修应急预案，组建应急抢修队伍，在供热期内二十四小时值班；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a591a385af0_37 : Rule :=
  ⟨"热生产企业、热经营企业", "热生产企业、热经营企业", "", "制定供热事故抢险抢修应急预案，组建应急抢修队伍，在供热期内二十四小时值班", .duty⟩
theorem rule_1a591a385af0_37 (e : Evidence) :
    review check_1a591a385af0_37 e = outcome check_1a591a385af0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a591a385af0_37.context = .yes ∧ e.party check_1a591a385af0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a591a385af0_37.action = .yes ∧ qualification check_1a591a385af0_37 e = .yes :=
  review_iff check_1a591a385af0_37 e
example : tests check_1a591a385af0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十六条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维护交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75a7336ad78d_16 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维护交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_75a7336ad78d_16 (e : Evidence) :
    review check_75a7336ad78d_16 e = outcome check_75a7336ad78d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a7336ad78d_16.context = .yes ∧ e.party check_75a7336ad78d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a7336ad78d_16.action = .yes ∧ qualification check_75a7336ad78d_16 e = .yes :=
  review_iff check_75a7336ad78d_16 e
example : tests check_75a7336ad78d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十三条（节选）　集会、游行、示威的负责人应当随时与人民警察现场负责人保持联系，并应指定十分之一以上的人员协助人民警察维持秩序，严格防止其他人员加入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75a7336ad78d_23 : Rule :=
  ⟨"集会、游行、示威的负责人", "集会、游行、示威的负责人", "", "随时与人民警察现场负责人保持联系，并应指定十分之一以上的人员协助人民警察维持秩序，严格防止其他人员加入", .duty⟩
theorem rule_75a7336ad78d_23 (e : Evidence) :
    review check_75a7336ad78d_23 e = outcome check_75a7336ad78d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a7336ad78d_23.context = .yes ∧ e.party check_75a7336ad78d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a7336ad78d_23.action = .yes ∧ qualification check_75a7336ad78d_23 e = .yes :=
  review_iff check_75a7336ad78d_23 e
example : tests check_75a7336ad78d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十六条（节选）　龙门管委会应当加强对龙门石窟保护技术的科学研究和应用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b80aebe99ad_16 : Rule :=
  ⟨"龙门管委会", "本分句依上下文确定的适用主体", "", "加强对龙门石窟保护技术的科学研究和应用", .duty⟩
theorem rule_6b80aebe99ad_16 (e : Evidence) :
    review check_6b80aebe99ad_16 e = outcome check_6b80aebe99ad_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b80aebe99ad_16.context = .yes ∧ e.party check_6b80aebe99ad_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b80aebe99ad_16.action = .yes ∧ qualification check_6b80aebe99ad_16 e = .yes :=
  review_iff check_6b80aebe99ad_16 e
example : tests check_6b80aebe99ad_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
