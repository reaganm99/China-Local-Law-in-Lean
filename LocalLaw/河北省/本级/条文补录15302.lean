import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第二十一条（节选）　县级以上人民政府气象主管机构应当加强对雷电灾害防御工作的组织管理，提高雷电灾害监测、预报以及风险评估能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f4e48859405_21 : Rule :=
  ⟨"县级以上人民政府气象主管机构", "县级以上人民政府气象主管机构", "", "加强对雷电灾害防御工作的组织管理，提高雷电灾害监测、预报以及风险评估能力", .duty⟩
theorem rule_4f4e48859405_21 (e : Evidence) :
    review check_4f4e48859405_21 e = outcome check_4f4e48859405_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f4e48859405_21.context = .yes ∧ e.party check_4f4e48859405_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f4e48859405_21.action = .yes ∧ qualification check_4f4e48859405_21 e = .yes :=
  review_iff check_4f4e48859405_21 e
example : tests check_4f4e48859405_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三十三条（节选）　气象灾害监测、预警、信息播发等气象灾害防御专用设施受法律保护，任何单位和个人不得侵占、损毁或者擅自移动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f4e48859405_33 : Rule :=
  ⟨"气象灾害监测、预警、信息播发等气象灾害防御专用设施受法律保护", "任何单位和个人", "", "侵占、损毁或者擅自移动", .ban⟩
theorem rule_4f4e48859405_33 (e : Evidence) :
    review check_4f4e48859405_33 e = outcome check_4f4e48859405_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f4e48859405_33.context = .yes ∧ e.party check_4f4e48859405_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f4e48859405_33.action = .yes ∧ qualification check_4f4e48859405_33 e = .yes :=
  review_iff check_4f4e48859405_33 e
example : tests check_4f4e48859405_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第二十九条（节选）　已经形成的纳污坑塘，有明确责任主体的，当地县级以上人民政府应当监督其制定整治方案，限期治理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fc163dd2369_29 : Rule :=
  ⟨"已经形成的纳污坑塘，有明确责任主体的", "当地县级以上人民政府", "", "监督其制定整治方案，限期治理", .duty⟩
theorem rule_2fc163dd2369_29 (e : Evidence) :
    review check_2fc163dd2369_29 e = outcome check_2fc163dd2369_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fc163dd2369_29.context = .yes ∧ e.party check_2fc163dd2369_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fc163dd2369_29.action = .yes ∧ qualification check_2fc163dd2369_29 e = .yes :=
  review_iff check_2fc163dd2369_29 e
example : tests check_2fc163dd2369_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第七条（节选）　出海船舶应当向船舶所在地公安边防机关申请领取《出海船舶户口簿》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fe9abf6c46b_7 : Rule :=
  ⟨"出海船舶", "本分句依上下文确定的适用主体", "", "向船舶所在地公安边防机关申请领取《出海船舶户口簿》", .duty⟩
theorem rule_5fe9abf6c46b_7 (e : Evidence) :
    review check_5fe9abf6c46b_7 e = outcome check_5fe9abf6c46b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_7.context = .yes ∧ e.party check_5fe9abf6c46b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_7.action = .yes ∧ qualification check_5fe9abf6c46b_7 e = .yes :=
  review_iff check_5fe9abf6c46b_7 e
example : tests check_5fe9abf6c46b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十三条（节选）　各级公安边防机关和沿海县级以上人民政府有关部门及乡（镇）人民政府、街道办事处应当利用出海船舶在港时间，加强对出海生产作业人员进行法律法规、安全生产、消防和保密等方面的宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fe9abf6c46b_13 : Rule :=
  ⟨"各级公安边防机关和沿海县级以上人民政府有关部门及乡（镇）人民政府、街道办事处", "各级公安边防机关和沿海县级以上人民政府有关部门及乡（镇）人民政府、街道办事处", "", "利用出海船舶在港时间，加强对出海生产作业人员进行法律法规、安全生产、消防和保密等方面的宣传教育", .duty⟩
theorem rule_5fe9abf6c46b_13 (e : Evidence) :
    review check_5fe9abf6c46b_13 e = outcome check_5fe9abf6c46b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_13.context = .yes ∧ e.party check_5fe9abf6c46b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_13.action = .yes ∧ qualification check_5fe9abf6c46b_13 e = .yes :=
  review_iff check_5fe9abf6c46b_13 e
example : tests check_5fe9abf6c46b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十四条（节选）　出海船舶集中停泊区域所在地公安边防机关可以根据需要组织建立群众性船舶治安管理组织，协助维护边防治安秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fe9abf6c46b_14 : Rule :=
  ⟨"出海船舶集中停泊区域所在地公安边防机关", "出海船舶集中停泊区域所在地公安边防机关", "", "根据需要组织建立群众性船舶治安管理组织，协助维护边防治安秩序", .choice⟩
theorem rule_5fe9abf6c46b_14 (e : Evidence) :
    review check_5fe9abf6c46b_14 e = outcome check_5fe9abf6c46b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_14.context = .yes ∧ e.party check_5fe9abf6c46b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_14.action = .yes ∧ qualification check_5fe9abf6c46b_14 e = .yes :=
  review_iff check_5fe9abf6c46b_14 e
example : tests check_5fe9abf6c46b_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十条（节选）　审判机关、检察机关以及公安、司法行政等部门，律师协会等社会组织，应当加强与教育行政部门和学校对接，在法治实践教育资源、法治教育课程开发、法律专业人员等方面予以支持，与学校协同开展防范学生欺凌、性侵害、网络沉迷、电信诈骗等专项法治宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_413d8c4abd9b_30 : Rule :=
  ⟨"审判机关、检察机关以及公安、司法行政等部门，律师协会等社会组织，", "本分句依上下文确定的适用主体", "", "加强与教育行政部门和学校对接，在法治实践教育资源、法治教育课程开发、法律专业人员等方面予以支持，与学校协同开展防范学生欺凌、性侵害、网络沉迷、电信诈骗等专项法治宣传教育", .duty⟩
theorem rule_413d8c4abd9b_30 (e : Evidence) :
    review check_413d8c4abd9b_30 e = outcome check_413d8c4abd9b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_413d8c4abd9b_30.context = .yes ∧ e.party check_413d8c4abd9b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_413d8c4abd9b_30.action = .yes ∧ qualification check_413d8c4abd9b_30 e = .yes :=
  review_iff check_413d8c4abd9b_30 e
example : tests check_413d8c4abd9b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十二条（节选）　经营者不得以其内部机构或者有利害关系的第三方作出的鉴定意见，主张免除自己的责任。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e832468b6ebf_62 : Rule :=
  ⟨"经营者", "经营者", "", "以其内部机构或者有利害关系的第三方作出的鉴定意见，主张免除自己的责任", .ban⟩
theorem rule_e832468b6ebf_62 (e : Evidence) :
    review check_e832468b6ebf_62 e = outcome check_e832468b6ebf_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_e832468b6ebf_62.context = .yes ∧ e.party check_e832468b6ebf_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e832468b6ebf_62.action = .yes ∧ qualification check_e832468b6ebf_62 e = .yes :=
  review_iff check_e832468b6ebf_62 e
example : tests check_e832468b6ebf_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第二十一条（节选）　对无法追缴或者已经灭失、实物形态发生较大变化的涉案财物，可以根据价格认定协助书载明的价格认定基准日标的的基本情况和实物形态，比照同类实物形态的价格水平进行认定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ba1dbb9968_21 : Rule :=
  ⟨"对无法追缴或者已经灭失、实物形态发生较大变化的涉案财物，", "本分句依上下文确定的适用主体", "", "根据价格认定协助书载明的价格认定基准日标的的基本情况和实物形态，比照同类实物形态的价格水平进行认定", .choice⟩
theorem rule_a2ba1dbb9968_21 (e : Evidence) :
    review check_a2ba1dbb9968_21 e = outcome check_a2ba1dbb9968_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ba1dbb9968_21.context = .yes ∧ e.party check_a2ba1dbb9968_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ba1dbb9968_21.action = .yes ∧ qualification check_a2ba1dbb9968_21 e = .yes :=
  review_iff check_a2ba1dbb9968_21 e
example : tests check_a2ba1dbb9968_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第十六条（节选）　任何单位和个人不得向养殖水域排放污水或者倾倒生产、生活垃圾。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_02a90266dee8_16 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "向养殖水域排放污水或者倾倒生产、生活垃圾", .ban⟩
theorem rule_02a90266dee8_16 (e : Evidence) :
    review check_02a90266dee8_16 e = outcome check_02a90266dee8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_02a90266dee8_16.context = .yes ∧ e.party check_02a90266dee8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02a90266dee8_16.action = .yes ∧ qualification check_02a90266dee8_16 e = .yes :=
  review_iff check_02a90266dee8_16 e
example : tests check_02a90266dee8_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十三条（节选）　港口规划经批准后，未经规定程序，任何单位和个人不得擅自修改；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eec7fa385f1c_13 : Rule :=
  ⟨"港口规划经批准后，未经规定程序", "任何单位和个人", "", "擅自修改", .ban⟩
theorem rule_eec7fa385f1c_13 (e : Evidence) :
    review check_eec7fa385f1c_13 e = outcome check_eec7fa385f1c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec7fa385f1c_13.context = .yes ∧ e.party check_eec7fa385f1c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec7fa385f1c_13.action = .yes ∧ qualification check_eec7fa385f1c_13 e = .yes :=
  review_iff check_eec7fa385f1c_13 e
example : tests check_eec7fa385f1c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十三条（节选）　港口所在地县级以上人民政府及其生态环境、港口管理、住房城乡建设、城市管理等有关部门以及海事管理机构，应当按照各自的职责加强港口污染防治监督管理工作，落实船舶排放控制区要求，完善船舶污染物、废弃物的接收、转运、处理处置设施，支持研究船舶生物污垢处理技术，推动绿色港口建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eec7fa385f1c_33 : Rule :=
  ⟨"港口所在地县级以上人民政府及其生态环境、港口管理、住房城乡建设、城市管理等有关部门以及海事管理机构，", "本分句依上下文确定的适用主体", "", "按照各自的职责加强港口污染防治监督管理工作，落实船舶排放控制区要求，完善船舶污染物、废弃物的接收、转运、处理处置设施，支持研究船舶生物污垢处理技术，推动绿色港口建设", .duty⟩
theorem rule_eec7fa385f1c_33 (e : Evidence) :
    review check_eec7fa385f1c_33 e = outcome check_eec7fa385f1c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec7fa385f1c_33.context = .yes ∧ e.party check_eec7fa385f1c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec7fa385f1c_33.action = .yes ∧ qualification check_eec7fa385f1c_33 e = .yes :=
  review_iff check_eec7fa385f1c_33 e
example : tests check_eec7fa385f1c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十一条（节选）　船舶污染物接收单位应当将接收的船舶含油污水按照废水进行管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abfd3a490c9c_31 : Rule :=
  ⟨"船舶污染物接收单位", "船舶污染物接收单位", "", "将接收的船舶含油污水按照废水进行管理", .duty⟩
theorem rule_abfd3a490c9c_31 (e : Evidence) :
    review check_abfd3a490c9c_31 e = outcome check_abfd3a490c9c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_abfd3a490c9c_31.context = .yes ∧ e.party check_abfd3a490c9c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abfd3a490c9c_31.action = .yes ∧ qualification check_abfd3a490c9c_31 e = .yes :=
  review_iff check_abfd3a490c9c_31 e
example : tests check_abfd3a490c9c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十四条（节选）　易招致或者易孳生老鼠、苍蝇、蚊子、蟑螂等病媒生物的行业、场地和居（村）民生活区应当有完善的防制病媒生物的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b40629d06a8d_24 : Rule :=
  ⟨"易招致或者易孳生老鼠、苍蝇、蚊子、蟑螂等病媒生物的行业、场地和居（村）民生活区", "本分句依上下文确定的适用主体", "", "有完善的防制病媒生物的措施", .duty⟩
theorem rule_b40629d06a8d_24 (e : Evidence) :
    review check_b40629d06a8d_24 e = outcome check_b40629d06a8d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b40629d06a8d_24.context = .yes ∧ e.party check_b40629d06a8d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b40629d06a8d_24.action = .yes ∧ qualification check_b40629d06a8d_24 e = .yes :=
  review_iff check_b40629d06a8d_24 e
example : tests check_b40629d06a8d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十二条（节选）　医疗机构、血站应当发挥专业优势，普及献血和用血科学知识，宣传献血法律法规和献血者权利义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f605177db084_12 : Rule :=
  ⟨"医疗机构、血站", "本分句依上下文确定的适用主体", "", "发挥专业优势，普及献血和用血科学知识，宣传献血法律法规和献血者权利义务", .duty⟩
theorem rule_f605177db084_12 (e : Evidence) :
    review check_f605177db084_12 e = outcome check_f605177db084_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f605177db084_12.context = .yes ∧ e.party check_f605177db084_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f605177db084_12.action = .yes ∧ qualification check_f605177db084_12 e = .yes :=
  review_iff check_f605177db084_12 e
example : tests check_f605177db084_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第三十条（节选）　省人民政府及其发展改革、农业农村、商务、交通运输等有关部门应当推进国家骨干冷链物流基地建设，加强与国家物流枢纽衔接，完善冷链物流骨干网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6271251644c5_30 : Rule :=
  ⟨"省人民政府及其发展改革、农业农村、商务、交通运输等有关部门", "省人民政府及其发展改革、农业农村、商务、交通运输等有关部门", "", "推进国家骨干冷链物流基地建设，加强与国家物流枢纽衔接，完善冷链物流骨干网络", .duty⟩
theorem rule_6271251644c5_30 (e : Evidence) :
    review check_6271251644c5_30 e = outcome check_6271251644c5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6271251644c5_30.context = .yes ∧ e.party check_6271251644c5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6271251644c5_30.action = .yes ∧ qualification check_6271251644c5_30 e = .yes :=
  review_iff check_6271251644c5_30 e
example : tests check_6271251644c5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第二十五条（节选）　开发利用自然资源，应当合理开发，保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11bc839b1335_25 : Rule :=
  ⟨"开发利用自然资源，", "本分句依上下文确定的适用主体", "", "合理开发，保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施", .duty⟩
theorem rule_11bc839b1335_25 (e : Evidence) :
    review check_11bc839b1335_25 e = outcome check_11bc839b1335_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_11bc839b1335_25.context = .yes ∧ e.party check_11bc839b1335_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11bc839b1335_25.action = .yes ∧ qualification check_11bc839b1335_25 e = .yes :=
  review_iff check_11bc839b1335_25 e
example : tests check_11bc839b1335_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第四十五条（节选）　供电企业发现电力用户涉嫌窃电行为时，应当予以制止，并依法收集证据，报电力管理部门或者公安机关依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cba8fe9d43a_45 : Rule :=
  ⟨"供电企业发现电力用户涉嫌窃电行为时，", "本分句依上下文确定的适用主体", "", "予以制止，并依法收集证据，报电力管理部门或者公安机关依法处理", .duty⟩
theorem rule_7cba8fe9d43a_45 (e : Evidence) :
    review check_7cba8fe9d43a_45 e = outcome check_7cba8fe9d43a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cba8fe9d43a_45.context = .yes ∧ e.party check_7cba8fe9d43a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cba8fe9d43a_45.action = .yes ∧ qualification check_7cba8fe9d43a_45 e = .yes :=
  review_iff check_7cba8fe9d43a_45 e
example : tests check_7cba8fe9d43a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十二条（节选）　矿山企业和个体采矿户对能够利用的共生、伴生矿种，应当综合开采、利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5e7776a47e1_32 : Rule :=
  ⟨"矿山企业和个体采矿户对能够利用的共生、伴生矿种，", "本分句依上下文确定的适用主体", "", "综合开采、利用", .duty⟩
theorem rule_b5e7776a47e1_32 (e : Evidence) :
    review check_b5e7776a47e1_32 e = outcome check_b5e7776a47e1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5e7776a47e1_32.context = .yes ∧ e.party check_b5e7776a47e1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5e7776a47e1_32.action = .yes ∧ qualification check_b5e7776a47e1_32 e = .yes :=
  review_iff check_b5e7776a47e1_32 e
example : tests check_b5e7776a47e1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十四条（节选）　市场主体可以根据交易对象的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80fa973b298_34 : Rule :=
  ⟨"市场主体", "市场主体", "", "根据交易对象的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施", .choice⟩
theorem rule_c80fa973b298_34 (e : Evidence) :
    review check_c80fa973b298_34 e = outcome check_c80fa973b298_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80fa973b298_34.context = .yes ∧ e.party check_c80fa973b298_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80fa973b298_34.action = .yes ∧ qualification check_c80fa973b298_34 e = .yes :=
  review_iff check_c80fa973b298_34 e
example : tests check_c80fa973b298_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十条（节选）　县级以上人民政府应当引导科研机构、高等学校和种业企业等在品种测试、分子检测等方面开展社会化服务，培育专业化检测平台企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_072129e34398_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "引导科研机构、高等学校和种业企业等在品种测试、分子检测等方面开展社会化服务，培育专业化检测平台企业", .duty⟩
theorem rule_072129e34398_20 (e : Evidence) :
    review check_072129e34398_20 e = outcome check_072129e34398_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_20.context = .yes ∧ e.party check_072129e34398_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_20.action = .yes ∧ qualification check_072129e34398_20 e = .yes :=
  review_iff check_072129e34398_20 e
example : tests check_072129e34398_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十三条（节选）　申请者应当对种子标准样品的真实性负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_072129e34398_23 : Rule :=
  ⟨"申请者", "本分句依上下文确定的适用主体", "", "对种子标准样品的真实性负责", .duty⟩
theorem rule_072129e34398_23 (e : Evidence) :
    review check_072129e34398_23 e = outcome check_072129e34398_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_23.context = .yes ∧ e.party check_072129e34398_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_23.action = .yes ∧ qualification check_072129e34398_23 e = .yes :=
  review_iff check_072129e34398_23 e
example : tests check_072129e34398_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第三十一条（节选）　县级以上人民政府农业农村、林业草原、渔业、市场监督管理等部门应当为种业知识产权的创造、运用、保护、管理等提供指导和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_072129e34398_31 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原、渔业、市场监督管理等部门", "县级以上人民政府农业农村、林业草原、渔业、市场监督管理等部门", "", "为种业知识产权的创造、运用、保护、管理等提供指导和服务", .duty⟩
theorem rule_072129e34398_31 (e : Evidence) :
    review check_072129e34398_31 e = outcome check_072129e34398_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_31.context = .yes ∧ e.party check_072129e34398_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_31.action = .yes ∧ qualification check_072129e34398_31 e = .yes :=
  review_iff check_072129e34398_31 e
example : tests check_072129e34398_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第九条（节选）　科学技术研究开发与成果转化等活动应当遵守国家有关科学技术保密制度，保护涉及国家安全和利益的科学技术秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbd3cffa2f55_9 : Rule :=
  ⟨"科学技术研究开发与成果转化等活动", "科学技术研究开发与成果转化等活动", "", "遵守国家有关科学技术保密制度，保护涉及国家安全和利益的科学技术秘密", .duty⟩
theorem rule_cbd3cffa2f55_9 (e : Evidence) :
    review check_cbd3cffa2f55_9 e = outcome check_cbd3cffa2f55_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbd3cffa2f55_9.context = .yes ∧ e.party check_cbd3cffa2f55_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbd3cffa2f55_9.action = .yes ∧ qualification check_cbd3cffa2f55_9 e = .yes :=
  review_iff check_cbd3cffa2f55_9 e
example : tests check_cbd3cffa2f55_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当鼓励和推动跨行业、跨区域的创新资源整合与开放共享，支持科学技术研究开发机构、高等院校和企业建设科技创新平台，开展原始创新研究和关键核心技术研发。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbd3cffa2f55_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "鼓励和推动跨行业、跨区域的创新资源整合与开放共享，支持科学技术研究开发机构、高等院校和企业建设科技创新平台，开展原始创新研究和关键核心技术研发", .duty⟩
theorem rule_cbd3cffa2f55_28 (e : Evidence) :
    review check_cbd3cffa2f55_28 e = outcome check_cbd3cffa2f55_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbd3cffa2f55_28.context = .yes ∧ e.party check_cbd3cffa2f55_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbd3cffa2f55_28.action = .yes ∧ qualification check_cbd3cffa2f55_28 e = .yes :=
  review_iff check_cbd3cffa2f55_28 e
example : tests check_cbd3cffa2f55_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七十六条（节选）　科学技术人员公布突破性科技成果和重大科研进展应当经所在单位同意并遵守相关保密义务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbd3cffa2f55_76 : Rule :=
  ⟨"科学技术人员公布突破性科技成果和重大科研进展", "本分句依上下文确定的适用主体", "", "经所在单位同意并遵守相关保密义务", .duty⟩
theorem rule_cbd3cffa2f55_76 (e : Evidence) :
    review check_cbd3cffa2f55_76 e = outcome check_cbd3cffa2f55_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbd3cffa2f55_76.context = .yes ∧ e.party check_cbd3cffa2f55_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbd3cffa2f55_76.action = .yes ∧ qualification check_cbd3cffa2f55_76 e = .yes :=
  review_iff check_cbd3cffa2f55_76 e
example : tests check_cbd3cffa2f55_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十二条（节选）　受突发事件影响地区的人民政府应当尽快组织修复被损坏的交通、通信、供（排）水、发（供）电、供油、供气、供热和医疗卫生等公共设施，恢复当地的工作、生产、生活、学习和社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1479882e7e1d_42 : Rule :=
  ⟨"受突发事件影响地区的人民政府", "受突发事件影响地区的人民政府", "", "尽快组织修复被损坏的交通、通信、供（排）水、发（供）电、供油、供气、供热和医疗卫生等公共设施，恢复当地的工作、生产、生活、学习和社会秩序", .duty⟩
theorem rule_1479882e7e1d_42 (e : Evidence) :
    review check_1479882e7e1d_42 e = outcome check_1479882e7e1d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1479882e7e1d_42.context = .yes ∧ e.party check_1479882e7e1d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1479882e7e1d_42.action = .yes ∧ qualification check_1479882e7e1d_42 e = .yes :=
  review_iff check_1479882e7e1d_42 e
example : tests check_1479882e7e1d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十三条（节选）　网络信息服务提供者发现本平台存在网络虚假信息的，应当立即停止传输，依法采取删除、屏蔽、断开链接等处置措施，防止信息扩散，保存有关记录，并向网信、公安等部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_995bdd4c388d_13 : Rule :=
  ⟨"网络信息服务提供者发现本平台存在网络虚假信息的，", "本分句依上下文确定的适用主体", "立即", "停止传输，依法采取删除、屏蔽、断开链接等处置措施，防止信息扩散，保存有关记录，并向网信、公安等部门报告", .duty⟩
theorem rule_995bdd4c388d_13 (e : Evidence) :
    review check_995bdd4c388d_13 e = outcome check_995bdd4c388d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_995bdd4c388d_13.context = .yes ∧ e.party check_995bdd4c388d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_995bdd4c388d_13.action = .yes ∧ qualification check_995bdd4c388d_13 e = .yes :=
  review_iff check_995bdd4c388d_13 e
example : tests check_995bdd4c388d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三十八条（节选）　公安、市场监督、广播电视、通信管理、旅游、金融等部门和机构，应当对老年人开展防骗、维权等宣传教育，依法查处侵害老年人权益的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_278e2a2c3dd0_38 : Rule :=
  ⟨"公安、市场监督、广播电视、通信管理、旅游、金融等部门和机构，", "本分句依上下文确定的适用主体", "", "对老年人开展防骗、维权等宣传教育，依法查处侵害老年人权益的违法行为", .duty⟩
theorem rule_278e2a2c3dd0_38 (e : Evidence) :
    review check_278e2a2c3dd0_38 e = outcome check_278e2a2c3dd0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_278e2a2c3dd0_38.context = .yes ∧ e.party check_278e2a2c3dd0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_278e2a2c3dd0_38.action = .yes ∧ qualification check_278e2a2c3dd0_38 e = .yes :=
  review_iff check_278e2a2c3dd0_38 e
example : tests check_278e2a2c3dd0_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十五条（节选）　城镇园林、环卫部门和公共消防给水设施产权人，应当加强给水设施管理，防止跑水漏水或者取水作他用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_353a25516855_45 : Rule :=
  ⟨"城镇园林、环卫部门和公共消防给水设施产权人，", "本分句依上下文确定的适用主体", "", "加强给水设施管理，防止跑水漏水或者取水作他用", .duty⟩
theorem rule_353a25516855_45 (e : Evidence) :
    review check_353a25516855_45 e = outcome check_353a25516855_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_353a25516855_45.context = .yes ∧ e.party check_353a25516855_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_353a25516855_45.action = .yes ∧ qualification check_353a25516855_45 e = .yes :=
  review_iff check_353a25516855_45 e
example : tests check_353a25516855_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第三十四条（节选）　县级以上人民政府农业主管部门应当在农村推广太阳能、生物质能等清洁可再生能源，提高秸秆能源化利用率；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c37fd95da13_34 : Rule :=
  ⟨"县级以上人民政府农业主管部门", "县级以上人民政府农业主管部门", "", "在农村推广太阳能、生物质能等清洁可再生能源，提高秸秆能源化利用率", .duty⟩
theorem rule_4c37fd95da13_34 (e : Evidence) :
    review check_4c37fd95da13_34 e = outcome check_4c37fd95da13_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c37fd95da13_34.context = .yes ∧ e.party check_4c37fd95da13_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c37fd95da13_34.action = .yes ∧ qualification check_4c37fd95da13_34 e = .yes :=
  review_iff check_4c37fd95da13_34 e
example : tests check_4c37fd95da13_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十二条（节选）　为社会提供公证数据的产品质量检验机构、检测机构、社会公正计量机构和计量检定机构，在计量认证、考核证书的有效期内，必须符合原认证、考核的条件，并接受年度审核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e319d6a5d829_22 : Rule :=
  ⟨"为社会提供公证数据的产品质量检验机构、检测机构、社会公正计量机构和计量检定机构，在计量认证、考核证书的有效期内，", "本分句依上下文确定的适用主体", "", "符合原认证、考核的条件，并接受年度审核", .duty⟩
theorem rule_e319d6a5d829_22 (e : Evidence) :
    review check_e319d6a5d829_22 e = outcome check_e319d6a5d829_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e319d6a5d829_22.context = .yes ∧ e.party check_e319d6a5d829_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e319d6a5d829_22.action = .yes ∧ qualification check_e319d6a5d829_22 e = .yes :=
  review_iff check_e319d6a5d829_22 e
example : tests check_e319d6a5d829_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第六条（节选）　机构编制、财政、公安、人力资源社会保障、民政、教育、卫生健康、司法行政、农业农村、文化和旅游、医疗保障等有关部门和残联等群团组织，应当在各自职责范围内做好退役军人保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9542cafb405c_6 : Rule :=
  ⟨"机构编制、财政、公安、人力资源社会保障、民政、教育、卫生健康、司法行政、农业农村、文化和旅游、医疗保障等有关部门和残联等群团组织，", "本分句依上下文确定的适用主体", "", "在各自职责范围内做好退役军人保障工作", .duty⟩
theorem rule_9542cafb405c_6 (e : Evidence) :
    review check_9542cafb405c_6 e = outcome check_9542cafb405c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9542cafb405c_6.context = .yes ∧ e.party check_9542cafb405c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9542cafb405c_6.action = .yes ∧ qualification check_9542cafb405c_6 e = .yes :=
  review_iff check_9542cafb405c_6 e
example : tests check_9542cafb405c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十二条（节选）　安置地人民政府退役军人工作主管部门应当按照国家有关规定向退役军人发放退役军人优待证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9542cafb405c_12 : Rule :=
  ⟨"安置地人民政府退役军人工作主管部门", "安置地人民政府退役军人工作主管部门", "", "按照国家有关规定向退役军人发放退役军人优待证", .duty⟩
theorem rule_9542cafb405c_12 (e : Evidence) :
    review check_9542cafb405c_12 e = outcome check_9542cafb405c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9542cafb405c_12.context = .yes ∧ e.party check_9542cafb405c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9542cafb405c_12.action = .yes ∧ qualification check_9542cafb405c_12 e = .yes :=
  review_iff check_9542cafb405c_12 e
example : tests check_9542cafb405c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第三十九条（节选）　机关、群团组织、事业单位和国有企业在招录或者招聘人员时，对退役军人的年龄和学历条件可以适当放宽，同等条件下优先招录、招聘退役军人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9542cafb405c_39 : Rule :=
  ⟨"机关、群团组织、事业单位和国有企业在招录或者招聘人员时，对退役军人的年龄和学历条件", "本分句依上下文确定的适用主体", "", "适当放宽，同等条件下优先招录、招聘退役军人", .choice⟩
theorem rule_9542cafb405c_39 (e : Evidence) :
    review check_9542cafb405c_39 e = outcome check_9542cafb405c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9542cafb405c_39.context = .yes ∧ e.party check_9542cafb405c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9542cafb405c_39.action = .yes ∧ qualification check_9542cafb405c_39 e = .yes :=
  review_iff check_9542cafb405c_39 e
example : tests check_9542cafb405c_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五十三条（节选）　交通运输主管部门在执法检查过程中，发现使用拼装车辆、报废车辆、非法改装车辆和无车辆行驶证件或者使用伪造车辆行驶证件的，应当在依法查实后及时通报同级公安机关交通管理部门，并移交相关车辆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58bf283e4050_53 : Rule :=
  ⟨"交通运输主管部门在执法检查过程中，发现使用拼装车辆、报废车辆、非法改装车辆和无车辆行驶证件或者使用伪造车辆行驶证件的，", "本分句依上下文确定的适用主体", "", "在依法查实后及时通报同级公安机关交通管理部门，并移交相关车辆", .duty⟩
theorem rule_58bf283e4050_53 (e : Evidence) :
    review check_58bf283e4050_53 e = outcome check_58bf283e4050_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_58bf283e4050_53.context = .yes ∧ e.party check_58bf283e4050_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58bf283e4050_53.action = .yes ∧ qualification check_58bf283e4050_53 e = .yes :=
  review_iff check_58bf283e4050_53 e
example : tests check_58bf283e4050_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十五条（节选）　在防汛关键期内，灾害易发多发地区的人民政府应当将个人防护装备、通信装备、交通运输装备、工程机械装备和其他应急物资提前准备运送到位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_959df57371de_15 : Rule :=
  ⟨"在防汛关键期内", "灾害易发多发地区的人民政府", "", "将个人防护装备、通信装备、交通运输装备、工程机械装备和其他应急物资提前准备运送到位", .duty⟩
theorem rule_959df57371de_15 (e : Evidence) :
    review check_959df57371de_15 e = outcome check_959df57371de_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_959df57371de_15.context = .yes ∧ e.party check_959df57371de_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_959df57371de_15.action = .yes ∧ qualification check_959df57371de_15 e = .yes :=
  review_iff check_959df57371de_15 e
example : tests check_959df57371de_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十六条（节选）　县级以上人民政府地震工作主管部门应当根据干扰程度，要求其采取相应措施，并承担相关费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61f683a2d737_16 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "县级以上人民政府地震工作主管部门", "", "根据干扰程度，要求其采取相应措施，并承担相关费用", .duty⟩
theorem rule_61f683a2d737_16 (e : Evidence) :
    review check_61f683a2d737_16 e = outcome check_61f683a2d737_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f683a2d737_16.context = .yes ∧ e.party check_61f683a2d737_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f683a2d737_16.action = .yes ∧ qualification check_61f683a2d737_16 e = .yes :=
  review_iff check_61f683a2d737_16 e
example : tests check_61f683a2d737_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第二十九条（节选）　各级人民政府制定的本行政区域地震应急预案，应当报上一级人民政府地震工作主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61f683a2d737_29 : Rule :=
  ⟨"各级人民政府制定的本行政区域地震应急预案，", "本分句依上下文确定的适用主体", "", "报上一级人民政府地震工作主管部门备案", .duty⟩
theorem rule_61f683a2d737_29 (e : Evidence) :
    review check_61f683a2d737_29 e = outcome check_61f683a2d737_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f683a2d737_29.context = .yes ∧ e.party check_61f683a2d737_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f683a2d737_29.action = .yes ∧ qualification check_61f683a2d737_29 e = .yes :=
  review_iff check_61f683a2d737_29 e
example : tests check_61f683a2d737_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第四十条（节选）　实施过渡性安置应当尽量保护农用地，并避免对自然保护区、饮用水水源保护区以及生态脆弱区域造成破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61f683a2d737_40 : Rule :=
  ⟨"实施过渡性安置", "实施过渡性安置", "", "尽量保护农用地，并避免对自然保护区、饮用水水源保护区以及生态脆弱区域造成破坏", .duty⟩
theorem rule_61f683a2d737_40 (e : Evidence) :
    review check_61f683a2d737_40 e = outcome check_61f683a2d737_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f683a2d737_40.context = .yes ∧ e.party check_61f683a2d737_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f683a2d737_40.action = .yes ∧ qualification check_61f683a2d737_40 e = .yes :=
  review_iff check_61f683a2d737_40 e
example : tests check_61f683a2d737_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第七条（节选）　本省应当加强与北京市、天津市等周边省份预防未成年人犯罪工作的交流与协作，建立健全省内跨行政区域工作联动机制，加强信息共享、协同联动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7359f663cf3_7 : Rule :=
  ⟨"本省", "本分句依上下文确定的适用主体", "", "加强与北京市、天津市等周边省份预防未成年人犯罪工作的交流与协作，建立健全省内跨行政区域工作联动机制，加强信息共享、协同联动", .duty⟩
theorem rule_b7359f663cf3_7 (e : Evidence) :
    review check_b7359f663cf3_7 e = outcome check_b7359f663cf3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_7.context = .yes ∧ e.party check_b7359f663cf3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_7.action = .yes ∧ qualification check_b7359f663cf3_7 e = .yes :=
  review_iff check_b7359f663cf3_7 e
example : tests check_b7359f663cf3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第四十六条（节选）　教育、公安、民政、司法行政、人力资源和社会保障等有关部门以及共产主义青年团、妇女联合会等人民团体、有关社会组织应当与专门学校建立离校未成年学生帮教对接机制，对结束专门教育的未成年学生开展继续就学、困难帮扶、社会融入等帮教服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7359f663cf3_46 : Rule :=
  ⟨"教育、公安、民政、司法行政、人力资源和社会保障等有关部门以及共产主义青年团、妇女联合会等人民团体、有关社会组织", "教育、公安、民政、司法行政、人力资源和社会保障等有关部门以及共产主义青年团、妇女联合会等人民团体、有关社会组织", "", "与专门学校建立离校未成年学生帮教对接机制，对结束专门教育的未成年学生开展继续就学、困难帮扶、社会融入等帮教服务", .duty⟩
theorem rule_b7359f663cf3_46 (e : Evidence) :
    review check_b7359f663cf3_46 e = outcome check_b7359f663cf3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_46.context = .yes ∧ e.party check_b7359f663cf3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_46.action = .yes ∧ qualification check_b7359f663cf3_46 e = .yes :=
  review_iff check_b7359f663cf3_46 e
example : tests check_b7359f663cf3_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十九条（节选）　风景名胜区外围保护地带不得建设影响景观、污染环境的工业设施或者场所。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f177ee929501_19 : Rule :=
  ⟨"风景名胜区外围保护地带", "本分句依上下文确定的适用主体", "", "建设影响景观、污染环境的工业设施或者场所", .ban⟩
theorem rule_f177ee929501_19 (e : Evidence) :
    review check_f177ee929501_19 e = outcome check_f177ee929501_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f177ee929501_19.context = .yes ∧ e.party check_f177ee929501_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f177ee929501_19.action = .yes ∧ qualification check_f177ee929501_19 e = .yes :=
  review_iff check_f177ee929501_19 e
example : tests check_f177ee929501_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第九条（节选）　碘盐出厂前必须经过质量检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47ccbc2a936c_9 : Rule :=
  ⟨"碘盐出厂前", "本分句依上下文确定的适用主体", "", "经过质量检验", .duty⟩
theorem rule_47ccbc2a936c_9 (e : Evidence) :
    review check_47ccbc2a936c_9 e = outcome check_47ccbc2a936c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_47ccbc2a936c_9.context = .yes ∧ e.party check_47ccbc2a936c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47ccbc2a936c_9.action = .yes ∧ qualification check_47ccbc2a936c_9 e = .yes :=
  review_iff check_47ccbc2a936c_9 e
example : tests check_47ccbc2a936c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十八条（节选）　雄安新区应当建立健全城市安全发展管理体制，在城市安全运行、灾害预防、公共安全、综合应急等方面建立高效联动智能的新型城市安全和综合防灾减灾救灾体系，完善重大安全风险联防联控、监测预警和应急管控处置机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3cbbfd622d8_18 : Rule :=
  ⟨"雄安新区", "本分句依上下文确定的适用主体", "", "建立健全城市安全发展管理体制，在城市安全运行、灾害预防、公共安全、综合应急等方面建立高效联动智能的新型城市安全和综合防灾减灾救灾体系，完善重大安全风险联防联控、监测预警和应急管控处置机制", .duty⟩
theorem rule_c3cbbfd622d8_18 (e : Evidence) :
    review check_c3cbbfd622d8_18 e = outcome check_c3cbbfd622d8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_18.context = .yes ∧ e.party check_c3cbbfd622d8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_18.action = .yes ∧ qualification check_c3cbbfd622d8_18 e = .yes :=
  review_iff check_c3cbbfd622d8_18 e
example : tests check_c3cbbfd622d8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十九条（节选）　雄安新区应当构建有利于增强对优质北京非首都功能吸引力、符合高质量发展要求和未来发展方向的制度体系，在土地、住房、投融资、财税、金融、人才、医疗等方面先行先试，推动雄安新区实现更高质量、更有效率、更加公平、更可持续发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3cbbfd622d8_29 : Rule :=
  ⟨"雄安新区", "本分句依上下文确定的适用主体", "", "构建有利于增强对优质北京非首都功能吸引力、符合高质量发展要求和未来发展方向的制度体系，在土地、住房、投融资、财税、金融、人才、医疗等方面先行先试，推动雄安新区实现更高质量、更有效率、更加公平、更可持续发展", .duty⟩
theorem rule_c3cbbfd622d8_29 (e : Evidence) :
    review check_c3cbbfd622d8_29 e = outcome check_c3cbbfd622d8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_29.context = .yes ∧ e.party check_c3cbbfd622d8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_29.action = .yes ∧ qualification check_c3cbbfd622d8_29 e = .yes :=
  review_iff check_c3cbbfd622d8_29 e
example : tests check_c3cbbfd622d8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十二条（节选）　运营单位可以进入作业现场开展巡查、监测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c61d0d66c1f_12 : Rule :=
  ⟨"运营单位", "运营单位", "", "进入作业现场开展巡查、监测", .choice⟩
theorem rule_0c61d0d66c1f_12 (e : Evidence) :
    review check_0c61d0d66c1f_12 e = outcome check_0c61d0d66c1f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c61d0d66c1f_12.context = .yes ∧ e.party check_0c61d0d66c1f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c61d0d66c1f_12.action = .yes ∧ qualification check_0c61d0d66c1f_12 e = .yes :=
  review_iff check_0c61d0d66c1f_12 e
example : tests check_0c61d0d66c1f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十四条（节选）　使用轨道快线高架线路桥下空间的，应当由所在地县级人民政府在保障安全和风貌的前提下，按照统筹规划、公益优先、权责分明、属地为主的原则提出方案，并与运营单位等协商一致后实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c61d0d66c1f_14 : Rule :=
  ⟨"使用轨道快线高架线路桥下空间的，", "本分句依上下文确定的适用主体", "", "由所在地县级人民政府在保障安全和风貌的前提下，按照统筹规划、公益优先、权责分明、属地为主的原则提出方案，并与运营单位等协商一致后实施", .duty⟩
theorem rule_0c61d0d66c1f_14 (e : Evidence) :
    review check_0c61d0d66c1f_14 e = outcome check_0c61d0d66c1f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c61d0d66c1f_14.context = .yes ∧ e.party check_0c61d0d66c1f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c61d0d66c1f_14.action = .yes ∧ qualification check_0c61d0d66c1f_14 e = .yes :=
  review_iff check_0c61d0d66c1f_14 e
example : tests check_0c61d0d66c1f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十四条（节选）　入湖河道沿线保护区域农业生产应当严格控制农业面源污染，推广应用化肥减量增效、农药减量控害技术和可降解地膜，科学处置农用薄膜、农作物秸秆、畜禽粪便等农业废弃物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98953e5f8e97_44 : Rule :=
  ⟨"入湖河道沿线保护区域农业生产", "本分句依上下文确定的适用主体", "", "严格控制农业面源污染，推广应用化肥减量增效、农药减量控害技术和可降解地膜，科学处置农用薄膜、农作物秸秆、畜禽粪便等农业废弃物", .duty⟩
theorem rule_98953e5f8e97_44 (e : Evidence) :
    review check_98953e5f8e97_44 e = outcome check_98953e5f8e97_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_98953e5f8e97_44.context = .yes ∧ e.party check_98953e5f8e97_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98953e5f8e97_44.action = .yes ∧ qualification check_98953e5f8e97_44 e = .yes :=
  review_iff check_98953e5f8e97_44 e
example : tests check_98953e5f8e97_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
