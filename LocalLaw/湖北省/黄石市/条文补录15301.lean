import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十八条（节选）　调整或者撤除道路停车泊位的，公安机关交通管理部门应当在七日前向社会公告，并及时恢复道路原状。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_526414e6e088_18 : Rule :=
  ⟨"调整或者撤除道路停车泊位的", "公安机关交通管理部门", "", "在七日前向社会公告，并及时恢复道路原状", .duty⟩
theorem rule_526414e6e088_18 (e : Evidence) :
    review check_526414e6e088_18 e = outcome check_526414e6e088_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_526414e6e088_18.context = .yes ∧ e.party check_526414e6e088_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_526414e6e088_18.action = .yes ∧ qualification check_526414e6e088_18 e = .yes :=
  review_iff check_526414e6e088_18 e
example : tests check_526414e6e088_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十二条（节选）　公共交通运营企业不得擅自变更运营线路、停靠站点、运营时间或者中断运营服务；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80299e21f8eb_22 : Rule :=
  ⟨"公共交通运营企业", "公共交通运营企业", "擅自", "变更运营线路、停靠站点、运营时间或者中断运营服务", .ban⟩
theorem rule_80299e21f8eb_22 (e : Evidence) :
    review check_80299e21f8eb_22 e = outcome check_80299e21f8eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_80299e21f8eb_22.context = .yes ∧ e.party check_80299e21f8eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80299e21f8eb_22.action = .yes ∧ qualification check_80299e21f8eb_22 e = .yes :=
  review_iff check_80299e21f8eb_22 e
example : tests check_80299e21f8eb_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十七条（节选）　相关部门接到报告后，应当及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80299e21f8eb_27 : Rule :=
  ⟨"相关部门接到报告后，", "本分句依上下文确定的适用主体", "", "及时处理", .duty⟩
theorem rule_80299e21f8eb_27 (e : Evidence) :
    review check_80299e21f8eb_27 e = outcome check_80299e21f8eb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_80299e21f8eb_27.context = .yes ∧ e.party check_80299e21f8eb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80299e21f8eb_27.action = .yes ∧ qualification check_80299e21f8eb_27 e = .yes :=
  review_iff check_80299e21f8eb_27 e
example : tests check_80299e21f8eb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第六条（节选）　物业服务企业或者其他管理人、业主委员会应当采取措施加强对文明养犬的宣传、引导，协助社区做好居民养犬信息登记工作，劝阻、制止违法养犬行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10b47653f684_6 : Rule :=
  ⟨"物业服务企业或者其他管理人、业主委员会", "物业服务企业或者其他管理人、业主委员会", "", "采取措施加强对文明养犬的宣传、引导，协助社区做好居民养犬信息登记工作，劝阻、制止违法养犬行为", .duty⟩
theorem rule_10b47653f684_6 (e : Evidence) :
    review check_10b47653f684_6 e = outcome check_10b47653f684_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_10b47653f684_6.context = .yes ∧ e.party check_10b47653f684_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10b47653f684_6.action = .yes ∧ qualification check_10b47653f684_6 e = .yes :=
  review_iff check_10b47653f684_6 e
example : tests check_10b47653f684_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第十七条（节选）　本条例施行前，超过限养数量的犬只，养犬人应当自本条例施行之日起两个月内妥善处置或者送交犬只收容留检场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10b47653f684_17 : Rule :=
  ⟨"本条例施行前，超过限养数量的犬只，养犬人", "本分句依上下文确定的适用主体", "", "自本条例施行之日起两个月内妥善处置或者送交犬只收容留检场所", .duty⟩
theorem rule_10b47653f684_17 (e : Evidence) :
    review check_10b47653f684_17 e = outcome check_10b47653f684_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_10b47653f684_17.context = .yes ∧ e.party check_10b47653f684_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10b47653f684_17.action = .yes ∧ qualification check_10b47653f684_17 e = .yes :=
  review_iff check_10b47653f684_17 e
example : tests check_10b47653f684_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第二十四条（节选）　施工可能影响周边房屋安全的，建设单位或者施工单位应当在施工前实地调查周边房屋情况，进行房屋安全影响评估，必要时委托房屋安全鉴定机构进行安全影响鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_706422380809_24 : Rule :=
  ⟨"施工可能影响周边房屋安全的", "建设单位或者施工单位", "", "在施工前实地调查周边房屋情况，进行房屋安全影响评估，必要时委托房屋安全鉴定机构进行安全影响鉴定", .duty⟩
theorem rule_706422380809_24 (e : Evidence) :
    review check_706422380809_24 e = outcome check_706422380809_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_706422380809_24.context = .yes ∧ e.party check_706422380809_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_706422380809_24.action = .yes ∧ qualification check_706422380809_24 e = .yes :=
  review_iff check_706422380809_24 e
example : tests check_706422380809_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第二十六条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任主体应当按照原标准予以恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dc2b558c1ff_26 : Rule :=
  ⟨"因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的", "运营维护责任主体", "", "按照原标准予以恢复", .duty⟩
theorem rule_1dc2b558c1ff_26 (e : Evidence) :
    review check_1dc2b558c1ff_26 e = outcome check_1dc2b558c1ff_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dc2b558c1ff_26.context = .yes ∧ e.party check_1dc2b558c1ff_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dc2b558c1ff_26.action = .yes ∧ qualification check_1dc2b558c1ff_26 e = .yes :=
  review_iff check_1dc2b558c1ff_26 e
example : tests check_1dc2b558c1ff_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
