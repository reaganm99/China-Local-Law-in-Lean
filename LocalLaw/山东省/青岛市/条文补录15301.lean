import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十一条（节选）　中小学校的校址，应当选择在地质安全、阳光充足、环境适宜、交通便利、公用设施比较完善的地段，避开高层建筑阴影区和自然灾害易发地带，远离污染源、危险源以及不利于学生身心健康的其他场所、设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac34d7313b31_11 : Rule :=
  ⟨"中小学校的校址，", "本分句依上下文确定的适用主体", "", "选择在地质安全、阳光充足、环境适宜、交通便利、公用设施比较完善的地段，避开高层建筑阴影区和自然灾害易发地带，远离污染源、危险源以及不利于学生身心健康的其他场所、设施", .duty⟩
theorem rule_ac34d7313b31_11 (e : Evidence) :
    review check_ac34d7313b31_11 e = outcome check_ac34d7313b31_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac34d7313b31_11.context = .yes ∧ e.party check_ac34d7313b31_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac34d7313b31_11.action = .yes ∧ qualification check_ac34d7313b31_11 e = .yes :=
  review_iff check_ac34d7313b31_11 e
example : tests check_ac34d7313b31_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第四十三条（节选）　事后，应当按照规定到有关部门补办手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ebeece0cf03_43 : Rule :=
  ⟨"事后，", "本分句依上下文确定的适用主体", "", "按照规定到有关部门补办手续", .duty⟩
theorem rule_9ebeece0cf03_43 (e : Evidence) :
    review check_9ebeece0cf03_43 e = outcome check_9ebeece0cf03_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ebeece0cf03_43.context = .yes ∧ e.party check_9ebeece0cf03_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ebeece0cf03_43.action = .yes ∧ qualification check_9ebeece0cf03_43 e = .yes :=
  review_iff check_9ebeece0cf03_43 e
example : tests check_9ebeece0cf03_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十七条（节选）　养犬应当交纳管理服务费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c7afb5ef876_17 : Rule :=
  ⟨"养犬", "本分句依上下文确定的适用主体", "", "交纳管理服务费", .duty⟩
theorem rule_6c7afb5ef876_17 (e : Evidence) :
    review check_6c7afb5ef876_17 e = outcome check_6c7afb5ef876_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c7afb5ef876_17.context = .yes ∧ e.party check_6c7afb5ef876_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c7afb5ef876_17.action = .yes ∧ qualification check_6c7afb5ef876_17 e = .yes :=
  review_iff check_6c7afb5ef876_17 e
example : tests check_6c7afb5ef876_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十五条（节选）　由开办者提供场地、设施以及服务、有多个经营者集中在场内独立进行现货交易的商品流通市场（以下简称商品交易市场），其建设应当符合有关建设标准和规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6334d38d8d0a_15 : Rule :=
  ⟨"由开办者提供场地、设施以及服务、有多个经营者集中在场内独立进行现货交易的商品流通市场（以下简称商品交易市场）", "其建设", "", "符合有关建设标准和规范", .duty⟩
theorem rule_6334d38d8d0a_15 (e : Evidence) :
    review check_6334d38d8d0a_15 e = outcome check_6334d38d8d0a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6334d38d8d0a_15.context = .yes ∧ e.party check_6334d38d8d0a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6334d38d8d0a_15.action = .yes ∧ qualification check_6334d38d8d0a_15 e = .yes :=
  review_iff check_6334d38d8d0a_15 e
example : tests check_6334d38d8d0a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十八条（节选）　征收未超过批准使用期限的临时建筑，应当按照建筑造价结合剩余使用年限给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5073362bb07_28 : Rule :=
  ⟨"征收未超过批准使用期限的临时建筑，", "本分句依上下文确定的适用主体", "", "按照建筑造价结合剩余使用年限给予补偿", .duty⟩
theorem rule_a5073362bb07_28 (e : Evidence) :
    review check_a5073362bb07_28 e = outcome check_a5073362bb07_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5073362bb07_28.context = .yes ∧ e.party check_a5073362bb07_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5073362bb07_28.action = .yes ∧ qualification check_a5073362bb07_28 e = .yes :=
  review_iff check_a5073362bb07_28 e
example : tests check_a5073362bb07_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十一条（节选）　采取供水应急措施时,应当优先保障居民基本生活用水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b925ffb6665_31 : Rule :=
  ⟨"采取供水应急措施时,", "本分句依上下文确定的适用主体", "优先", "保障居民基本生活用水", .duty⟩
theorem rule_4b925ffb6665_31 (e : Evidence) :
    review check_4b925ffb6665_31 e = outcome check_4b925ffb6665_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b925ffb6665_31.context = .yes ∧ e.party check_4b925ffb6665_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b925ffb6665_31.action = .yes ∧ qualification check_4b925ffb6665_31 e = .yes :=
  review_iff check_4b925ffb6665_31 e
example : tests check_4b925ffb6665_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十五条（节选）　任何单位和个人未经房产所有权单位或房产经营单位批准而擅自占用公有房屋，必须限期迁出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b8f453a6c21_25 : Rule :=
  ⟨"任何单位和个人未经房产所有权单位或房产经营单位批准而擅自占用公有房屋，", "本分句依上下文确定的适用主体", "", "限期迁出", .duty⟩
theorem rule_4b8f453a6c21_25 (e : Evidence) :
    review check_4b8f453a6c21_25 e = outcome check_4b8f453a6c21_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_25.context = .yes ∧ e.party check_4b8f453a6c21_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_25.action = .yes ∧ qualification check_4b8f453a6c21_25 e = .yes :=
  review_iff check_4b8f453a6c21_25 e
example : tests check_4b8f453a6c21_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十七条（节选）　养护责任单位应当建立城市绿化管理档案，按照绿化养护技术标准进行养护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12abdb80a507_27 : Rule :=
  ⟨"养护责任单位", "养护责任单位", "", "建立城市绿化管理档案，按照绿化养护技术标准进行养护", .duty⟩
theorem rule_12abdb80a507_27 (e : Evidence) :
    review check_12abdb80a507_27 e = outcome check_12abdb80a507_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_12abdb80a507_27.context = .yes ∧ e.party check_12abdb80a507_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12abdb80a507_27.action = .yes ∧ qualification check_12abdb80a507_27 e = .yes :=
  review_iff check_12abdb80a507_27 e
example : tests check_12abdb80a507_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二条（节选）　凡在城市规划区范围内使用城市公共供水和自建设施供水的单位(含个体经营者,以下简称用水单位)和个人,均应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2331ec7b76_2 : Rule :=
  ⟨"凡在城市规划区范围内使用城市公共供水和自建设施供水的单位(含个体经营者,以下简称用水单位)和个人,均", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_4d2331ec7b76_2 (e : Evidence) :
    review check_4d2331ec7b76_2 e = outcome check_4d2331ec7b76_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2331ec7b76_2.context = .yes ∧ e.party check_4d2331ec7b76_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2331ec7b76_2.action = .yes ∧ qualification check_4d2331ec7b76_2 e = .yes :=
  review_iff check_4d2331ec7b76_2 e
example : tests check_4d2331ec7b76_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十三条（节选）　作业完成后，应当及时清理现场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b3429cc2146_33 : Rule :=
  ⟨"作业完成后，", "本分句依上下文确定的适用主体", "及时", "清理现场", .duty⟩
theorem rule_4b3429cc2146_33 (e : Evidence) :
    review check_4b3429cc2146_33 e = outcome check_4b3429cc2146_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b3429cc2146_33.context = .yes ∧ e.party check_4b3429cc2146_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b3429cc2146_33.action = .yes ∧ qualification check_4b3429cc2146_33 e = .yes :=
  review_iff check_4b3429cc2146_33 e
example : tests check_4b3429cc2146_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十四条（节选）　公安机关交通管理部门、道路管理部门和维护作业所涉及设施的管理单位，应当为排水设施的维护提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b3429cc2146_34 : Rule :=
  ⟨"公安机关交通管理部门、道路管理部门和维护作业所涉及设施的管理单位，", "本分句依上下文确定的适用主体", "", "为排水设施的维护提供便利", .duty⟩
theorem rule_4b3429cc2146_34 (e : Evidence) :
    review check_4b3429cc2146_34 e = outcome check_4b3429cc2146_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b3429cc2146_34.context = .yes ∧ e.party check_4b3429cc2146_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b3429cc2146_34.action = .yes ∧ qualification check_4b3429cc2146_34 e = .yes :=
  review_iff check_4b3429cc2146_34 e
example : tests check_4b3429cc2146_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十八条（节选）　在排水设施保护范围内，不得建设永久性建筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b3429cc2146_38 : Rule :=
  ⟨"在排水设施保护范围内，", "本分句依上下文确定的适用主体", "", "建设永久性建筑物", .ban⟩
theorem rule_4b3429cc2146_38 (e : Evidence) :
    review check_4b3429cc2146_38 e = outcome check_4b3429cc2146_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b3429cc2146_38.context = .yes ∧ e.party check_4b3429cc2146_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b3429cc2146_38.action = .yes ∧ qualification check_4b3429cc2146_38 e = .yes :=
  review_iff check_4b3429cc2146_38 e
example : tests check_4b3429cc2146_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十二条（节选）　单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃措施，防止大气污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f8d1c09cb9c_12 : Rule :=
  ⟨"单位存放煤炭、煤矸石、煤渣、煤灰等物料，", "本分句依上下文确定的适用主体", "", "采取防燃措施，防止大气污染", .duty⟩
theorem rule_1f8d1c09cb9c_12 (e : Evidence) :
    review check_1f8d1c09cb9c_12 e = outcome check_1f8d1c09cb9c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f8d1c09cb9c_12.context = .yes ∧ e.party check_1f8d1c09cb9c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f8d1c09cb9c_12.action = .yes ∧ qualification check_1f8d1c09cb9c_12 e = .yes :=
  review_iff check_1f8d1c09cb9c_12 e
example : tests check_1f8d1c09cb9c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十七条（节选）　在大气受到严重污染，危害人体健康和安全的紧急情况下，当地人民政府应当及时向当地居民公告，采取强制性应急措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f8d1c09cb9c_27 : Rule :=
  ⟨"在大气受到严重污染，危害人体健康和安全的紧急情况下", "当地人民政府", "及时", "向当地居民公告，采取强制性应急措施", .duty⟩
theorem rule_1f8d1c09cb9c_27 (e : Evidence) :
    review check_1f8d1c09cb9c_27 e = outcome check_1f8d1c09cb9c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f8d1c09cb9c_27.context = .yes ∧ e.party check_1f8d1c09cb9c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f8d1c09cb9c_27.action = .yes ∧ qualification check_1f8d1c09cb9c_27 e = .yes :=
  review_iff check_1f8d1c09cb9c_27 e
example : tests check_1f8d1c09cb9c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第八条（节选）　幼儿园的园址，应当选择在地质安全、阳光充足、环境适宜、交通便利、公用设施比较完善的地段，避开高层建筑阴影区和自然灾害易发地带，与污染源、危险源保持安全间距，远离不利于幼儿身心健康的场所、设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ace94286c2_8 : Rule :=
  ⟨"幼儿园的园址，", "本分句依上下文确定的适用主体", "", "选择在地质安全、阳光充足、环境适宜、交通便利、公用设施比较完善的地段，避开高层建筑阴影区和自然灾害易发地带，与污染源、危险源保持安全间距，远离不利于幼儿身心健康的场所、设施", .duty⟩
theorem rule_a2ace94286c2_8 (e : Evidence) :
    review check_a2ace94286c2_8 e = outcome check_a2ace94286c2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ace94286c2_8.context = .yes ∧ e.party check_a2ace94286c2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ace94286c2_8.action = .yes ∧ qualification check_a2ace94286c2_8 e = .yes :=
  review_iff check_a2ace94286c2_8 e
example : tests check_a2ace94286c2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十九条（节选）　公安、安全生产监管、食品药品监管、工商、交通等部门应当按照各自职责，定期对幼儿园的消防安全、建筑以及设施设备安全、食品安全、校车使用安全进行检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ace94286c2_49 : Rule :=
  ⟨"公安、安全生产监管、食品药品监管、工商、交通等部门", "公安、安全生产监管、食品药品监管、工商、交通等部门", "", "按照各自职责，定期对幼儿园的消防安全、建筑以及设施设备安全、食品安全、校车使用安全进行检查", .duty⟩
theorem rule_a2ace94286c2_49 (e : Evidence) :
    review check_a2ace94286c2_49 e = outcome check_a2ace94286c2_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ace94286c2_49.context = .yes ∧ e.party check_a2ace94286c2_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ace94286c2_49.action = .yes ∧ qualification check_a2ace94286c2_49 e = .yes :=
  review_iff check_a2ace94286c2_49 e
example : tests check_a2ace94286c2_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二十三条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95956739203e_23 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_95956739203e_23 (e : Evidence) :
    review check_95956739203e_23 e = outcome check_95956739203e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_23.context = .yes ∧ e.party check_95956739203e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_23.action = .yes ∧ qualification check_95956739203e_23 e = .yes :=
  review_iff check_95956739203e_23 e
example : tests check_95956739203e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二十六条（节选）　生产经营单位应当关注从业人员的身体、心理状况和行为习惯，通过心理疏导、思想教育、安排休假、调整岗位或者开展针对性安全生产培训等方式，加强对从业人员的关怀，防范从业人员行为异常导致事故发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95956739203e_26 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "关注从业人员的身体、心理状况和行为习惯，通过心理疏导、思想教育、安排休假、调整岗位或者开展针对性安全生产培训等方式，加强对从业人员的关怀，防范从业人员行为异常导致事故发生", .duty⟩
theorem rule_95956739203e_26 (e : Evidence) :
    review check_95956739203e_26 e = outcome check_95956739203e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_26.context = .yes ∧ e.party check_95956739203e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_26.action = .yes ∧ qualification check_95956739203e_26 e = .yes :=
  review_iff check_95956739203e_26 e
example : tests check_95956739203e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十四条（节选）　生产经营单位委托其他生产经营单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，或者在委托协议中明确各自的安全生产职责，并对受托方安全生产工作统一协调管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95956739203e_34 : Rule :=
  ⟨"生产经营单位委托其他生产经营单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，或者在委托协议中明确各自的安全生产职责，并对受托方安全生产工作统一协调管理", .duty⟩
theorem rule_95956739203e_34 (e : Evidence) :
    review check_95956739203e_34 e = outcome check_95956739203e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_34.context = .yes ∧ e.party check_95956739203e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_34.action = .yes ∧ qualification check_95956739203e_34 e = .yes :=
  review_iff check_95956739203e_34 e
example : tests check_95956739203e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十八条（节选）　在危险物品生产、储存场所和重大危险源、高压输电线路、输油（气）管线等场所、设施的安全距离内以及矿区塌陷区域、尾矿库危及区域内，有关部门不得批准建设建（构）筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95956739203e_48 : Rule :=
  ⟨"在危险物品生产、储存场所和重大危险源、高压输电线路、输油（气）管线等场所、设施的安全距离内以及矿区塌陷区域、尾矿库危及区域内", "有关部门", "", "批准建设建（构）筑物", .ban⟩
theorem rule_95956739203e_48 (e : Evidence) :
    review check_95956739203e_48 e = outcome check_95956739203e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_48.context = .yes ∧ e.party check_95956739203e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_48.action = .yes ∧ qualification check_95956739203e_48 e = .yes :=
  review_iff check_95956739203e_48 e
example : tests check_95956739203e_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十一条（节选）　市、区(市)教育行政部门应当建立教育人才交流服务机制,促进教师的合理、有序流动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95d79d4d917f_11 : Rule :=
  ⟨"市、区(市)教育行政部门", "市、区(市)教育行政部门", "", "建立教育人才交流服务机制,促进教师的合理、有序流动", .duty⟩
theorem rule_95d79d4d917f_11 (e : Evidence) :
    review check_95d79d4d917f_11 e = outcome check_95d79d4d917f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_95d79d4d917f_11.context = .yes ∧ e.party check_95d79d4d917f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95d79d4d917f_11.action = .yes ∧ qualification check_95d79d4d917f_11 e = .yes :=
  review_iff check_95d79d4d917f_11 e
example : tests check_95d79d4d917f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十三条（节选）　公民献血时，应当出示居民身份证或者军官证、士兵证、护照等有效身份证件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64e46ae96f62_13 : Rule :=
  ⟨"公民献血时，", "本分句依上下文确定的适用主体", "", "出示居民身份证或者军官证、士兵证、护照等有效身份证件", .duty⟩
theorem rule_64e46ae96f62_13 (e : Evidence) :
    review check_64e46ae96f62_13 e = outcome check_64e46ae96f62_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_64e46ae96f62_13.context = .yes ∧ e.party check_64e46ae96f62_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64e46ae96f62_13.action = .yes ∧ qualification check_64e46ae96f62_13 e = .yes :=
  review_iff check_64e46ae96f62_13 e
example : tests check_64e46ae96f62_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三条（节选）　审计机关和审计人员履行审计监督职责，应当客观公正，实事求是，廉洁奉公，保守秘密，遵守回避制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4da8b1917eb_3 : Rule :=
  ⟨"审计机关和审计人员履行审计监督职责，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，保守秘密，遵守回避制度", .duty⟩
theorem rule_f4da8b1917eb_3 (e : Evidence) :
    review check_f4da8b1917eb_3 e = outcome check_f4da8b1917eb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4da8b1917eb_3.context = .yes ∧ e.party check_f4da8b1917eb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4da8b1917eb_3.action = .yes ∧ qualification check_f4da8b1917eb_3 e = .yes :=
  review_iff check_f4da8b1917eb_3 e
example : tests check_f4da8b1917eb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十一条（节选）　审计机关审计结束，应当按照规定的程序提出审计报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4da8b1917eb_41 : Rule :=
  ⟨"审计机关审计结束，", "本分句依上下文确定的适用主体", "", "按照规定的程序提出审计报告", .duty⟩
theorem rule_f4da8b1917eb_41 (e : Evidence) :
    review check_f4da8b1917eb_41 e = outcome check_f4da8b1917eb_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4da8b1917eb_41.context = .yes ∧ e.party check_f4da8b1917eb_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4da8b1917eb_41.action = .yes ∧ qualification check_f4da8b1917eb_41 e = .yes :=
  review_iff check_f4da8b1917eb_41 e
example : tests check_f4da8b1917eb_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十三条（节选）　依照国家、省法律法规须逐步迁出的开发区、建筑物、构筑物以及其他设施，应当按照风景区规划迁出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2825c2053589_13 : Rule :=
  ⟨"依照国家、省法律法规须逐步迁出的开发区、建筑物、构筑物以及其他设施，", "本分句依上下文确定的适用主体", "", "按照风景区规划迁出", .duty⟩
theorem rule_2825c2053589_13 (e : Evidence) :
    review check_2825c2053589_13 e = outcome check_2825c2053589_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2825c2053589_13.context = .yes ∧ e.party check_2825c2053589_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2825c2053589_13.action = .yes ∧ qualification check_2825c2053589_13 e = .yes :=
  review_iff check_2825c2053589_13 e
example : tests check_2825c2053589_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十九条（节选）　教育督导机构对被督导单位实施教育督导，应当根据督导中发现的问题，结合被督导单位发展实际，提出有针对性的督导建议，指导被督导单位改进工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1ab4f580d0f_29 : Rule :=
  ⟨"教育督导机构对被督导单位实施教育督导，", "本分句依上下文确定的适用主体", "", "根据督导中发现的问题，结合被督导单位发展实际，提出有针对性的督导建议，指导被督导单位改进工作", .duty⟩
theorem rule_b1ab4f580d0f_29 (e : Evidence) :
    review check_b1ab4f580d0f_29 e = outcome check_b1ab4f580d0f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ab4f580d0f_29.context = .yes ∧ e.party check_b1ab4f580d0f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ab4f580d0f_29.action = .yes ∧ qualification check_b1ab4f580d0f_29 e = .yes :=
  review_iff check_b1ab4f580d0f_29 e
example : tests check_b1ab4f580d0f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第四条（节选）　其他有关行政管理部门应当按照各自的职责，负责相关的无疫区管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_628777519e11_4 : Rule :=
  ⟨"其他有关行政管理部门", "其他有关行政管理部门", "", "按照各自的职责，负责相关的无疫区管理工作", .duty⟩
theorem rule_628777519e11_4 (e : Evidence) :
    review check_628777519e11_4 e = outcome check_628777519e11_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_4.context = .yes ∧ e.party check_628777519e11_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_4.action = .yes ∧ qualification check_628777519e11_4 e = .yes :=
  review_iff check_628777519e11_4 e
example : tests check_628777519e11_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二十八条（节选）　公路、水路、航空、铁路等管理部门应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_628777519e11_28 : Rule :=
  ⟨"公路、水路、航空、铁路等管理部门", "公路、水路、航空、铁路等管理部门", "", "予以配合", .duty⟩
theorem rule_628777519e11_28 (e : Evidence) :
    review check_628777519e11_28 e = outcome check_628777519e11_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_28.context = .yes ∧ e.party check_628777519e11_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_28.action = .yes ∧ qualification check_628777519e11_28 e = .yes :=
  review_iff check_628777519e11_28 e
example : tests check_628777519e11_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第六条（节选）　森林防火指挥机构应当设立办公室，配备专职工作人员负责日常工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2dab0be2905e_6 : Rule :=
  ⟨"森林防火指挥机构", "森林防火指挥机构", "", "设立办公室，配备专职工作人员负责日常工作", .duty⟩
theorem rule_2dab0be2905e_6 (e : Evidence) :
    review check_2dab0be2905e_6 e = outcome check_2dab0be2905e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dab0be2905e_6.context = .yes ∧ e.party check_2dab0be2905e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dab0be2905e_6.action = .yes ∧ qualification check_2dab0be2905e_6 e = .yes :=
  review_iff check_2dab0be2905e_6 e
example : tests check_2dab0be2905e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十条（节选）　在森林防火期，气象部门应当做好森林火险天气监测预报工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2dab0be2905e_20 : Rule :=
  ⟨"在森林防火期", "气象部门", "", "做好森林火险天气监测预报工作", .duty⟩
theorem rule_2dab0be2905e_20 (e : Evidence) :
    review check_2dab0be2905e_20 e = outcome check_2dab0be2905e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dab0be2905e_20.context = .yes ∧ e.party check_2dab0be2905e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dab0be2905e_20.action = .yes ∧ qualification check_2dab0be2905e_20 e = .yes :=
  review_iff check_2dab0be2905e_20 e
example : tests check_2dab0be2905e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十一条（节选）　因防治病虫鼠害、冻害等特殊情况确需野外用火的，应当经区（市）人民政府批准，并按照要求采取防火措施，严防失火；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2dab0be2905e_21 : Rule :=
  ⟨"因防治病虫鼠害、冻害等特殊情况确需野外用火的，", "本分句依上下文确定的适用主体", "", "经区（市）人民政府批准，并按照要求采取防火措施，严防失火", .duty⟩
theorem rule_2dab0be2905e_21 (e : Evidence) :
    review check_2dab0be2905e_21 e = outcome check_2dab0be2905e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dab0be2905e_21.context = .yes ∧ e.party check_2dab0be2905e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dab0be2905e_21.action = .yes ∧ qualification check_2dab0be2905e_21 e = .yes :=
  review_iff check_2dab0be2905e_21 e
example : tests check_2dab0be2905e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第五条（节选）　发展改革、教育、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水务、农业农村、海洋、园林和林业、文化和旅游、卫生健康、应急管理、海事、水文、通信等有关部门应当按照各自职责，共同做好气象灾害防御工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8060134f688_5 : Rule :=
  ⟨"发展改革、教育、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水务、农业农村、海洋、园林和林业、文化和旅游、卫生健康、应急管理、海事、水文、通信等有关部门", "发展改革、教育、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水务、农业农村、海洋、园林和林业、文化和旅游、卫生健康、应急管理、海事、水文、通信等有关部门", "", "按照各自职责，共同做好气象灾害防御工作", .duty⟩
theorem rule_b8060134f688_5 (e : Evidence) :
    review check_b8060134f688_5 e = outcome check_b8060134f688_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8060134f688_5.context = .yes ∧ e.party check_b8060134f688_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8060134f688_5.action = .yes ∧ qualification check_b8060134f688_5 e = .yes :=
  review_iff check_b8060134f688_5 e
example : tests check_b8060134f688_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十五条（节选）　各类建（构）筑物、场所和设施安装的雷电防护装置，应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8060134f688_15 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装的雷电防护装置，", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_b8060134f688_15 (e : Evidence) :
    review check_b8060134f688_15 e = outcome check_b8060134f688_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8060134f688_15.context = .yes ∧ e.party check_b8060134f688_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8060134f688_15.action = .yes ∧ qualification check_b8060134f688_15 e = .yes :=
  review_iff check_b8060134f688_15 e
example : tests check_b8060134f688_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十三条（节选）　台风、暴雨（雪）、道路结冰等红色预警信号生效期间，公安机关交通管理部门应当根据道路交通运行情况，依法采取交通管制措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8060134f688_33 : Rule :=
  ⟨"台风、暴雨（雪）、道路结冰等红色预警信号生效期间", "公安机关交通管理部门", "", "根据道路交通运行情况，依法采取交通管制措施", .duty⟩
theorem rule_b8060134f688_33 (e : Evidence) :
    review check_b8060134f688_33 e = outcome check_b8060134f688_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8060134f688_33.context = .yes ∧ e.party check_b8060134f688_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8060134f688_33.action = .yes ∧ qualification check_b8060134f688_33 e = .yes :=
  review_iff check_b8060134f688_33 e
example : tests check_b8060134f688_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十六条（节选）　沿海防护林应当以营造防风混交林和防护性景观林为主，形成多树种、多层次、多效益的防护林体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4af96de9cfd_36 : Rule :=
  ⟨"沿海防护林", "本分句依上下文确定的适用主体", "", "以营造防风混交林和防护性景观林为主，形成多树种、多层次、多效益的防护林体系", .duty⟩
theorem rule_c4af96de9cfd_36 (e : Evidence) :
    review check_c4af96de9cfd_36 e = outcome check_c4af96de9cfd_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4af96de9cfd_36.context = .yes ∧ e.party check_c4af96de9cfd_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4af96de9cfd_36.action = .yes ∧ qualification check_c4af96de9cfd_36 e = .yes :=
  review_iff check_c4af96de9cfd_36 e
example : tests check_c4af96de9cfd_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十一条（节选）　市、沿海区（市）人民政府、经济功能区管理机构应当完善海岸带滨海公共活动空间，配套建设公共服务设施，拓展公众亲海空间，畅通观海视廊。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4af96de9cfd_41 : Rule :=
  ⟨"市、沿海区（市）人民政府、经济功能区管理机构", "市、沿海区（市）人民政府、经济功能区管理机构", "", "完善海岸带滨海公共活动空间，配套建设公共服务设施，拓展公众亲海空间，畅通观海视廊", .duty⟩
theorem rule_c4af96de9cfd_41 (e : Evidence) :
    review check_c4af96de9cfd_41 e = outcome check_c4af96de9cfd_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4af96de9cfd_41.context = .yes ∧ e.party check_c4af96de9cfd_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4af96de9cfd_41.action = .yes ∧ qualification check_c4af96de9cfd_41 e = .yes :=
  review_iff check_c4af96de9cfd_41 e
example : tests check_c4af96de9cfd_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十条（节选）　建设海洋牧场，应当根据功能定位，合理设计人工鱼礁及海藻（草）场建设、底播增殖、水生生物资源增殖放流、休闲经营等配置模式，科学确定建设规模和内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_639bd327ba7c_10 : Rule :=
  ⟨"建设海洋牧场，", "本分句依上下文确定的适用主体", "", "根据功能定位，合理设计人工鱼礁及海藻（草）场建设、底播增殖、水生生物资源增殖放流、休闲经营等配置模式，科学确定建设规模和内容", .duty⟩
theorem rule_639bd327ba7c_10 (e : Evidence) :
    review check_639bd327ba7c_10 e = outcome check_639bd327ba7c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_639bd327ba7c_10.context = .yes ∧ e.party check_639bd327ba7c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_639bd327ba7c_10.action = .yes ∧ qualification check_639bd327ba7c_10 e = .yes :=
  review_iff check_639bd327ba7c_10 e
example : tests check_639bd327ba7c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十六条（节选）　市和沿海区（市）人民政府农业农村主管部门和其他有关部门，应当采取措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过度使用，防止造成海洋污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaa49c3aa5b6_26 : Rule :=
  ⟨"市和沿海区（市）人民政府农业农村主管部门和其他有关部门，", "本分句依上下文确定的适用主体", "", "采取措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过度使用，防止造成海洋污染", .duty⟩
theorem rule_aaa49c3aa5b6_26 (e : Evidence) :
    review check_aaa49c3aa5b6_26 e = outcome check_aaa49c3aa5b6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa49c3aa5b6_26.context = .yes ∧ e.party check_aaa49c3aa5b6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa49c3aa5b6_26.action = .yes ∧ qualification check_aaa49c3aa5b6_26 e = .yes :=
  review_iff check_aaa49c3aa5b6_26 e
example : tests check_aaa49c3aa5b6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十五条（节选）　发生海洋环境污染事故时，责任人应当采取有效措施，减轻或者消除危害，及时通知受到或者可能受到污染侵害的单位和个人，同时向当地生态环境、海洋与渔业或者海事等部门报告，并配合有关部门调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaa49c3aa5b6_35 : Rule :=
  ⟨"发生海洋环境污染事故时", "责任人", "", "采取有效措施，减轻或者消除危害，及时通知受到或者可能受到污染侵害的单位和个人，同时向当地生态环境、海洋与渔业或者海事等部门报告，并配合有关部门调查处理", .duty⟩
theorem rule_aaa49c3aa5b6_35 (e : Evidence) :
    review check_aaa49c3aa5b6_35 e = outcome check_aaa49c3aa5b6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa49c3aa5b6_35.context = .yes ∧ e.party check_aaa49c3aa5b6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa49c3aa5b6_35.action = .yes ∧ qualification check_aaa49c3aa5b6_35 e = .yes :=
  review_iff check_aaa49c3aa5b6_35 e
example : tests check_aaa49c3aa5b6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第七条（节选）　市、区（市）人民政府及其有关部门、新闻媒体应当加强海洋知识、海洋资源保护利用等的宣传教育，弘扬传承海洋文化，增强社会关心海洋、认识海洋、经略海洋意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_911482436ee2_7 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门、新闻媒体", "本分句依上下文确定的适用主体", "", "加强海洋知识、海洋资源保护利用等的宣传教育，弘扬传承海洋文化，增强社会关心海洋、认识海洋、经略海洋意识", .duty⟩
theorem rule_911482436ee2_7 (e : Evidence) :
    review check_911482436ee2_7 e = outcome check_911482436ee2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_911482436ee2_7.context = .yes ∧ e.party check_911482436ee2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911482436ee2_7.action = .yes ∧ qualification check_911482436ee2_7 e = .yes :=
  review_iff check_911482436ee2_7 e
example : tests check_911482436ee2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十六条（节选）　市、区（市）人民政府及其科技、发展改革、工业和信息化、海洋发展等部门应当加强海洋重大科技基础设施和创新平台建设，支持其承担国家、省、市重大创新任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_911482436ee2_26 : Rule :=
  ⟨"市、区（市）人民政府及其科技、发展改革、工业和信息化、海洋发展等部门", "市、区（市）人民政府及其科技、发展改革、工业和信息化、海洋发展等部门", "", "加强海洋重大科技基础设施和创新平台建设，支持其承担国家、省、市重大创新任务", .duty⟩
theorem rule_911482436ee2_26 (e : Evidence) :
    review check_911482436ee2_26 e = outcome check_911482436ee2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_911482436ee2_26.context = .yes ∧ e.party check_911482436ee2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911482436ee2_26.action = .yes ∧ qualification check_911482436ee2_26 e = .yes :=
  review_iff check_911482436ee2_26 e
example : tests check_911482436ee2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二十二条（节选）　燃气运输应当符合危险货物运输有关规定，使用符合国家规定的专用车辆和操作人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_802428894222_22 : Rule :=
  ⟨"燃气运输", "本分句依上下文确定的适用主体", "", "符合危险货物运输有关规定，使用符合国家规定的专用车辆和操作人员", .duty⟩
theorem rule_802428894222_22 (e : Evidence) :
    review check_802428894222_22 e = outcome check_802428894222_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_802428894222_22.context = .yes ∧ e.party check_802428894222_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_802428894222_22.action = .yes ∧ qualification check_802428894222_22 e = .yes :=
  review_iff check_802428894222_22 e
example : tests check_802428894222_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四十五条（节选）　城市管理、住房和城乡建设、应急管理、公安、交通运输、市场监督管理、城管执法（综合执法）以及相关行业（系统）主管部门，应当在各自职责范围内做好燃气监督管理工作，对监督检查中发现的燃气安全隐患依法进行处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_802428894222_45 : Rule :=
  ⟨"城市管理、住房和城乡建设、应急管理、公安、交通运输、市场监督管理、城管执法（综合执法）以及相关行业（系统）主管部门，", "本分句依上下文确定的适用主体", "", "在各自职责范围内做好燃气监督管理工作，对监督检查中发现的燃气安全隐患依法进行处理", .duty⟩
theorem rule_802428894222_45 (e : Evidence) :
    review check_802428894222_45 e = outcome check_802428894222_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_802428894222_45.context = .yes ∧ e.party check_802428894222_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_802428894222_45.action = .yes ∧ qualification check_802428894222_45 e = .yes :=
  review_iff check_802428894222_45 e
example : tests check_802428894222_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十一条（节选）　街道办事处（镇人民政府）与物业、住房城乡建设、公安、城市管理、综合执法等部门之间应当建立健全信息共享机制，互相通报物业管理信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eaa158c8689_81 : Rule :=
  ⟨"街道办事处（镇人民政府）与物业、住房城乡建设、公安、城市管理、综合执法等部门之间", "本分句依上下文确定的适用主体", "", "建立健全信息共享机制，互相通报物业管理信息", .duty⟩
theorem rule_8eaa158c8689_81 (e : Evidence) :
    review check_8eaa158c8689_81 e = outcome check_8eaa158c8689_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eaa158c8689_81.context = .yes ∧ e.party check_8eaa158c8689_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eaa158c8689_81.action = .yes ∧ qualification check_8eaa158c8689_81 e = .yes :=
  review_iff check_8eaa158c8689_81 e
example : tests check_8eaa158c8689_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第九条（节选）　受理申请的畜牧兽医主管部门应当依法进行审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e90c60df0fb_9 : Rule :=
  ⟨"受理申请的畜牧兽医主管部门", "受理申请的畜牧兽医主管部门", "依法", "进行审查", .duty⟩
theorem rule_9e90c60df0fb_9 (e : Evidence) :
    review check_9e90c60df0fb_9 e = outcome check_9e90c60df0fb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e90c60df0fb_9.context = .yes ∧ e.party check_9e90c60df0fb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e90c60df0fb_9.action = .yes ∧ qualification check_9e90c60df0fb_9 e = .yes :=
  review_iff check_9e90c60df0fb_9 e
example : tests check_9e90c60df0fb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十六条（节选）　市、区（市）人民政府应当发挥海洋科研优势，强化海洋科技源头创新，构建开放协同高效的现代海洋科技创新体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab0717cf7995_16 : Rule :=
  ⟨"市、区（市）人民政府", "市、区（市）人民政府", "", "发挥海洋科研优势，强化海洋科技源头创新，构建开放协同高效的现代海洋科技创新体系", .duty⟩
theorem rule_ab0717cf7995_16 (e : Evidence) :
    review check_ab0717cf7995_16 e = outcome check_ab0717cf7995_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab0717cf7995_16.context = .yes ∧ e.party check_ab0717cf7995_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab0717cf7995_16.action = .yes ∧ qualification check_ab0717cf7995_16 e = .yes :=
  review_iff check_ab0717cf7995_16 e
example : tests check_ab0717cf7995_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十二条（节选）　居(村)民委员会应当每年组织社区居民开展不少于一次的自救互救、信息报告和先期处置应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cd48f082797_12 : Rule :=
  ⟨"居(村)民委员会", "居(村)民委员会", "", "每年组织社区居民开展不少于一次的自救互救、信息报告和先期处置应急演练", .duty⟩
theorem rule_4cd48f082797_12 (e : Evidence) :
    review check_4cd48f082797_12 e = outcome check_4cd48f082797_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_12.context = .yes ∧ e.party check_4cd48f082797_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_12.action = .yes ∧ qualification check_4cd48f082797_12 e = .yes :=
  review_iff check_4cd48f082797_12 e
example : tests check_4cd48f082797_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十四条（节选）　公共场所的主要出入口、电梯口、疏散门、安全出口、避难层(间)等应当设置安全疏散指示图、指示标识，保持安全通道、出口的畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cd48f082797_14 : Rule :=
  ⟨"公共场所的主要出入口、电梯口、疏散门、安全出口、避难层(间)等", "本分句依上下文确定的适用主体", "", "设置安全疏散指示图、指示标识，保持安全通道、出口的畅通", .duty⟩
theorem rule_4cd48f082797_14 (e : Evidence) :
    review check_4cd48f082797_14 e = outcome check_4cd48f082797_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_14.context = .yes ∧ e.party check_4cd48f082797_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_14.action = .yes ∧ qualification check_4cd48f082797_14 e = .yes :=
  review_iff check_4cd48f082797_14 e
example : tests check_4cd48f082797_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十条（节选）　本市行政区域内可以预警的自然灾害、事故灾难和公共卫生事件的预警级别，按照突发事件发生的紧急程度、发展势态和可能造成的危害程度分为一级、二级、三级和四级，分别用红色、橙色、黄色和蓝色标示，一级为最高级别。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cd48f082797_30 : Rule :=
  ⟨"本市行政区域内", "本分句依上下文确定的适用主体", "", "预警的自然灾害、事故灾难和公共卫生事件的预警级别，按照突发事件发生的紧急程度、发展势态和可能造成的危害程度分为一级、二级、三级和四级，分别用红色、橙色、黄色和蓝色标示，一级为最高级别", .choice⟩
theorem rule_4cd48f082797_30 (e : Evidence) :
    review check_4cd48f082797_30 e = outcome check_4cd48f082797_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_30.context = .yes ∧ e.party check_4cd48f082797_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_30.action = .yes ∧ qualification check_4cd48f082797_30 e = .yes :=
  review_iff check_4cd48f082797_30 e
example : tests check_4cd48f082797_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十四条（节选）　对于尚未制定相应应急预案的突发事件，突发事件发生地的区(市)人民政府和相关单位应当按照上级政府专项应急预案、市总体应急预案或者相近的专项应急预案，采取防止突发事件扩大、升级的先期处置措施，并立即向市人民政府报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cd48f082797_34 : Rule :=
  ⟨"对于尚未制定相应应急预案的突发事件", "突发事件发生地的区(市)人民政府和相关单位", "", "按照上级政府专项应急预案、市总体应急预案或者相近的专项应急预案，采取防止突发事件扩大、升级的先期处置措施，并立即向市人民政府报告", .duty⟩
theorem rule_4cd48f082797_34 (e : Evidence) :
    review check_4cd48f082797_34 e = outcome check_4cd48f082797_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_34.context = .yes ∧ e.party check_4cd48f082797_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_34.action = .yes ∧ qualification check_4cd48f082797_34 e = .yes :=
  review_iff check_4cd48f082797_34 e
example : tests check_4cd48f082797_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十二条（节选）　公安、海关、税务、铁路、民航、邮政等部门、单位对红十字会接受境内外援助或者捐赠用于救助和公益事业的物资设备，应当按照规定优先办理有关手续，并减免其相关税费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f178e0000861_22 : Rule :=
  ⟨"公安、海关、税务、铁路、民航、邮政等部门、单位对红十字会接受境内外援助或者捐赠用于救助和公益事业的物资设备，", "本分句依上下文确定的适用主体", "", "按照规定优先办理有关手续，并减免其相关税费", .duty⟩
theorem rule_f178e0000861_22 (e : Evidence) :
    review check_f178e0000861_22 e = outcome check_f178e0000861_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f178e0000861_22.context = .yes ∧ e.party check_f178e0000861_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f178e0000861_22.action = .yes ∧ qualification check_f178e0000861_22 e = .yes :=
  review_iff check_f178e0000861_22 e
example : tests check_f178e0000861_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十四条（节选）　学生顶岗实习工作时间应当遵守劳动法律、法规规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b4a8b7eb0a5_34 : Rule :=
  ⟨"学生顶岗实习工作时间", "本分句依上下文确定的适用主体", "", "遵守劳动法律、法规规定", .duty⟩
theorem rule_7b4a8b7eb0a5_34 (e : Evidence) :
    review check_7b4a8b7eb0a5_34 e = outcome check_7b4a8b7eb0a5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b4a8b7eb0a5_34.context = .yes ∧ e.party check_7b4a8b7eb0a5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b4a8b7eb0a5_34.action = .yes ∧ qualification check_7b4a8b7eb0a5_34 e = .yes :=
  review_iff check_7b4a8b7eb0a5_34 e
example : tests check_7b4a8b7eb0a5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第十七条（节选）　胶州湾保护控制线向陆地一侧，楼山河以南至团岛湾头、洋河以南至凤凰岛脚子石、胶州湾保护控制线与经二路红岛西侧相交处至大沽河区间距离三十米范围内，其他区域距离一百米范围内，除景观、交通需要外，不得新建、扩建各类建筑物、构筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d42550b1628a_17 : Rule :=
  ⟨"胶州湾保护控制线向陆地一侧，楼山河以南至团岛湾头、洋河以南至凤凰岛脚子石、胶州湾保护控制线与经二路红岛西侧相交处至大沽河区间距离三十米范围内，其他区域距离一百米范围内，除景观、交通需要外，", "本分句依上下文确定的适用主体", "", "新建、扩建各类建筑物、构筑物", .ban⟩
theorem rule_d42550b1628a_17 (e : Evidence) :
    review check_d42550b1628a_17 e = outcome check_d42550b1628a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d42550b1628a_17.context = .yes ∧ e.party check_d42550b1628a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d42550b1628a_17.action = .yes ∧ qualification check_d42550b1628a_17 e = .yes :=
  review_iff check_d42550b1628a_17 e
example : tests check_d42550b1628a_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十五条（节选）　在特别保护区内，除必需的市政、园林、景观工程以及对现有建筑进行改建、扩建外，不得进行其他建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b80a31a8a63a_35 : Rule :=
  ⟨"在特别保护区内，除必需的市政、园林、景观工程以及对现有建筑进行改建、扩建外，", "本分句依上下文确定的适用主体", "", "进行其他建设活动", .ban⟩
theorem rule_b80a31a8a63a_35 (e : Evidence) :
    review check_b80a31a8a63a_35 e = outcome check_b80a31a8a63a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b80a31a8a63a_35.context = .yes ∧ e.party check_b80a31a8a63a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b80a31a8a63a_35.action = .yes ∧ qualification check_b80a31a8a63a_35 e = .yes :=
  review_iff check_b80a31a8a63a_35 e
example : tests check_b80a31a8a63a_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第七条（节选）　举行集会、游行、示威必须有负责人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17611a428358_7 : Rule :=
  ⟨"举行集会、游行、示威", "本分句依上下文确定的适用主体", "", "有负责人", .duty⟩
theorem rule_17611a428358_7 (e : Evidence) :
    review check_17611a428358_7 e = outcome check_17611a428358_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_17611a428358_7.context = .yes ∧ e.party check_17611a428358_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17611a428358_7.action = .yes ∧ qualification check_17611a428358_7 e = .yes :=
  review_iff check_17611a428358_7 e
example : tests check_17611a428358_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十二条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出相应的人民警察负责维护交通秩序和社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17611a428358_12 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出相应的人民警察负责维护交通秩序和社会秩序", .duty⟩
theorem rule_17611a428358_12 (e : Evidence) :
    review check_17611a428358_12 e = outcome check_17611a428358_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_17611a428358_12.context = .yes ∧ e.party check_17611a428358_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17611a428358_12.action = .yes ∧ qualification check_17611a428358_12 e = .yes :=
  review_iff check_17611a428358_12 e
example : tests check_17611a428358_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十四条（节选）　为了保障依法举行的游行、示威队伍的行进，负责维持交通秩序的人民警察可以临时变通执行交通规则的有关规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17611a428358_14 : Rule :=
  ⟨"为了保障依法举行的游行、示威队伍的行进，负责维持交通秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定", .choice⟩
theorem rule_17611a428358_14 (e : Evidence) :
    review check_17611a428358_14 e = outcome check_17611a428358_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_17611a428358_14.context = .yes ∧ e.party check_17611a428358_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17611a428358_14.action = .yes ∧ qualification check_17611a428358_14 e = .yes :=
  review_iff check_17611a428358_14 e
example : tests check_17611a428358_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十九条（节选）　在饮用水水源准保护区内，改建建设项目，不得增加排污量。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_018cd44129b4_19 : Rule :=
  ⟨"在饮用水水源准保护区内，改建建设项目，", "本分句依上下文确定的适用主体", "", "增加排污量", .ban⟩
theorem rule_018cd44129b4_19 (e : Evidence) :
    review check_018cd44129b4_19 e = outcome check_018cd44129b4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_018cd44129b4_19.context = .yes ∧ e.party check_018cd44129b4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018cd44129b4_19.action = .yes ∧ qualification check_018cd44129b4_19 e = .yes :=
  review_iff check_018cd44129b4_19 e
example : tests check_018cd44129b4_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十七条（节选）　发生饮用水水源突发环境事件导致原水供应中断时，有关单位应当按照应急预案，及时启用应急或者备用水源，并采取其他应急供水措施，保障饮用水供应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_018cd44129b4_37 : Rule :=
  ⟨"发生饮用水水源突发环境事件导致原水供应中断时", "有关单位", "", "按照应急预案，及时启用应急或者备用水源，并采取其他应急供水措施，保障饮用水供应", .duty⟩
theorem rule_018cd44129b4_37 (e : Evidence) :
    review check_018cd44129b4_37 e = outcome check_018cd44129b4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_018cd44129b4_37.context = .yes ∧ e.party check_018cd44129b4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018cd44129b4_37.action = .yes ∧ qualification check_018cd44129b4_37 e = .yes :=
  review_iff check_018cd44129b4_37 e
example : tests check_018cd44129b4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
