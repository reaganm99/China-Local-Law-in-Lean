import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十六条（节选）　预警方案的制定应当听取相关利害关系人的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5235ea733c1f_26 : Rule :=
  ⟨"预警方案的制定", "预警方案的制定", "", "听取相关利害关系人的意见", .duty⟩
theorem rule_5235ea733c1f_26 (e : Evidence) :
    review check_5235ea733c1f_26 e = outcome check_5235ea733c1f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5235ea733c1f_26.context = .yes ∧ e.party check_5235ea733c1f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5235ea733c1f_26.action = .yes ∧ qualification check_5235ea733c1f_26 e = .yes :=
  review_iff check_5235ea733c1f_26 e
example : tests check_5235ea733c1f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十九条（节选）　在水利工程管理范围内，不影响水利工程安全运行的前提下，确需新建建筑物、构筑物和其他设施的，应当按照管理权限报水行政主管部门和相关部门审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5235ea733c1f_29 : Rule :=
  ⟨"在水利工程管理范围内，不影响水利工程安全运行的前提下，确需新建建筑物、构筑物和其他设施的，", "本分句依上下文确定的适用主体", "", "按照管理权限报水行政主管部门和相关部门审批", .duty⟩
theorem rule_5235ea733c1f_29 (e : Evidence) :
    review check_5235ea733c1f_29 e = outcome check_5235ea733c1f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5235ea733c1f_29.context = .yes ∧ e.party check_5235ea733c1f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5235ea733c1f_29.action = .yes ∧ qualification check_5235ea733c1f_29 e = .yes :=
  review_iff check_5235ea733c1f_29 e
example : tests check_5235ea733c1f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十三条（节选）　可能发生水污染事故的企业事业单位，应当依法制定本单位的水污染事故应急方案，做好应急准备，并定期进行演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f995474ca4e9_43 : Rule :=
  ⟨"可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "依法", "制定本单位的水污染事故应急方案，做好应急准备，并定期进行演练", .duty⟩
theorem rule_f995474ca4e9_43 (e : Evidence) :
    review check_f995474ca4e9_43 e = outcome check_f995474ca4e9_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f995474ca4e9_43.context = .yes ∧ e.party check_f995474ca4e9_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f995474ca4e9_43.action = .yes ∧ qualification check_f995474ca4e9_43 e = .yes :=
  review_iff check_f995474ca4e9_43 e
example : tests check_f995474ca4e9_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第十二条（节选）　船舶修造企业和个人在建造、改造船舶或者修理因碰撞受损的出海船舶前，应当向公安边防部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a1744aeb26f_12 : Rule :=
  ⟨"船舶修造企业和个人在建造、改造船舶或者修理因碰撞受损的出海船舶前，", "本分句依上下文确定的适用主体", "", "向公安边防部门报告", .duty⟩
theorem rule_2a1744aeb26f_12 (e : Evidence) :
    review check_2a1744aeb26f_12 e = outcome check_2a1744aeb26f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a1744aeb26f_12.context = .yes ∧ e.party check_2a1744aeb26f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a1744aeb26f_12.action = .yes ∧ qualification check_2a1744aeb26f_12 e = .yes :=
  review_iff check_2a1744aeb26f_12 e
example : tests check_2a1744aeb26f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十一条（节选）　用海项目依法需要凭国有土地使用权证书办理建设工程的规划许可、施工许可、房屋产权登记等手续的，海域使用权人可以凭海域使用权证书办理；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f30a973ea2c_31 : Rule :=
  ⟨"用海项目依法需要凭国有土地使用权证书办理建设工程的规划许可、施工许可、房屋产权登记等手续的", "海域使用权人", "", "凭海域使用权证书办理", .choice⟩
theorem rule_9f30a973ea2c_31 (e : Evidence) :
    review check_9f30a973ea2c_31 e = outcome check_9f30a973ea2c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f30a973ea2c_31.context = .yes ∧ e.party check_9f30a973ea2c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f30a973ea2c_31.action = .yes ∧ qualification check_9f30a973ea2c_31 e = .yes :=
  review_iff check_9f30a973ea2c_31 e
example : tests check_9f30a973ea2c_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十二条（节选）　海域使用权人使用海域时，应当遵守海洋环境保护的有关规定，合理利用海域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f30a973ea2c_32 : Rule :=
  ⟨"海域使用权人使用海域时，", "本分句依上下文确定的适用主体", "", "遵守海洋环境保护的有关规定，合理利用海域", .duty⟩
theorem rule_9f30a973ea2c_32 (e : Evidence) :
    review check_9f30a973ea2c_32 e = outcome check_9f30a973ea2c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f30a973ea2c_32.context = .yes ∧ e.party check_9f30a973ea2c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f30a973ea2c_32.action = .yes ∧ qualification check_9f30a973ea2c_32 e = .yes :=
  review_iff check_9f30a973ea2c_32 e
example : tests check_9f30a973ea2c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第二十五条（节选）　省和设区的市人民政府及有关部门应当聚焦海洋新质生产力培育和产业高质量发展，支持企业组建创新联合体，引导推动高等学校、科研机构、企业加强海洋领域的基础研究、应用研究和科技成果转化，推动海洋科技创新和产业创新深度融合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b83d6c81f783_25 : Rule :=
  ⟨"省和设区的市人民政府及有关部门", "省和设区的市人民政府及有关部门", "", "聚焦海洋新质生产力培育和产业高质量发展，支持企业组建创新联合体，引导推动高等学校、科研机构、企业加强海洋领域的基础研究、应用研究和科技成果转化，推动海洋科技创新和产业创新深度融合", .duty⟩
theorem rule_b83d6c81f783_25 (e : Evidence) :
    review check_b83d6c81f783_25 e = outcome check_b83d6c81f783_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b83d6c81f783_25.context = .yes ∧ e.party check_b83d6c81f783_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b83d6c81f783_25.action = .yes ∧ qualification check_b83d6c81f783_25 e = .yes :=
  review_iff check_b83d6c81f783_25 e
example : tests check_b83d6c81f783_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十八条（节选）　省和设区的市人民政府及有关部门应当加强与共建“一带一路”国家（地区）在海洋领域的投资、贸易、资源开发等合作，完善国际贸易通道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b83d6c81f783_38 : Rule :=
  ⟨"省和设区的市人民政府及有关部门", "省和设区的市人民政府及有关部门", "", "加强与共建“一带一路”国家（地区）在海洋领域的投资、贸易、资源开发等合作，完善国际贸易通道", .duty⟩
theorem rule_b83d6c81f783_38 (e : Evidence) :
    review check_b83d6c81f783_38 e = outcome check_b83d6c81f783_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b83d6c81f783_38.context = .yes ∧ e.party check_b83d6c81f783_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b83d6c81f783_38.action = .yes ∧ qualification check_b83d6c81f783_38 e = .yes :=
  review_iff check_b83d6c81f783_38 e
example : tests check_b83d6c81f783_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第五十八条（节选）　符合条件的国家综合性消防救援队消防员经相关执法资格考试合格，可以从事消防执法工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c86310b273e_58 : Rule :=
  ⟨"符合条件的国家综合性消防救援队消防员经相关执法资格考试合格，", "本分句依上下文确定的适用主体", "", "从事消防执法工作", .choice⟩
theorem rule_3c86310b273e_58 (e : Evidence) :
    review check_3c86310b273e_58 e = outcome check_3c86310b273e_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_58.context = .yes ∧ e.party check_3c86310b273e_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_58.action = .yes ∧ qualification check_3c86310b273e_58 e = .yes :=
  review_iff check_3c86310b273e_58 e
example : tests check_3c86310b273e_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十七条（节选）　单位、船舶和个人向渔业水域排放污染物的，应当严格执行环境保护法律、法规，保证排放物达到渔业水质保护标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ff1733f35b3_27 : Rule :=
  ⟨"单位、船舶和个人向渔业水域排放污染物的，", "本分句依上下文确定的适用主体", "", "严格执行环境保护法律、法规，保证排放物达到渔业水质保护标准", .duty⟩
theorem rule_1ff1733f35b3_27 (e : Evidence) :
    review check_1ff1733f35b3_27 e = outcome check_1ff1733f35b3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff1733f35b3_27.context = .yes ∧ e.party check_1ff1733f35b3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff1733f35b3_27.action = .yes ∧ qualification check_1ff1733f35b3_27 e = .yes :=
  review_iff check_1ff1733f35b3_27 e
example : tests check_1ff1733f35b3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十八条（节选）　渔业生产者不得在开放性渔业水域使用畜禽排泄物、有机肥和化肥肥水养鱼。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ff1733f35b3_28 : Rule :=
  ⟨"渔业生产者", "本分句依上下文确定的适用主体", "", "在开放性渔业水域使用畜禽排泄物、有机肥和化肥肥水养鱼", .ban⟩
theorem rule_1ff1733f35b3_28 (e : Evidence) :
    review check_1ff1733f35b3_28 e = outcome check_1ff1733f35b3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff1733f35b3_28.context = .yes ∧ e.party check_1ff1733f35b3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff1733f35b3_28.action = .yes ∧ qualification check_1ff1733f35b3_28 e = .yes :=
  review_iff check_1ff1733f35b3_28 e
example : tests check_1ff1733f35b3_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第九条（节选）　港口建设项目应当按照国家和省规定的权限和程序办理项目审批或者核准手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c2858cb0fb8_9 : Rule :=
  ⟨"港口建设项目", "港口建设项目", "", "按照国家和省规定的权限和程序办理项目审批或者核准手续", .duty⟩
theorem rule_8c2858cb0fb8_9 (e : Evidence) :
    review check_8c2858cb0fb8_9 e = outcome check_8c2858cb0fb8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2858cb0fb8_9.context = .yes ∧ e.party check_8c2858cb0fb8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2858cb0fb8_9.action = .yes ∧ qualification check_8c2858cb0fb8_9 e = .yes :=
  review_iff check_8c2858cb0fb8_9 e
example : tests check_8c2858cb0fb8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十三条（节选）　委托人不得在委托作业的普通货物中夹带危险货物，或者将危险货物谎报为普通货物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c2858cb0fb8_33 : Rule :=
  ⟨"委托人", "本分句依上下文确定的适用主体", "", "在委托作业的普通货物中夹带危险货物，或者将危险货物谎报为普通货物", .ban⟩
theorem rule_8c2858cb0fb8_33 (e : Evidence) :
    review check_8c2858cb0fb8_33 e = outcome check_8c2858cb0fb8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2858cb0fb8_33.context = .yes ∧ e.party check_8c2858cb0fb8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2858cb0fb8_33.action = .yes ∧ qualification check_8c2858cb0fb8_33 e = .yes :=
  review_iff check_8c2858cb0fb8_33 e
example : tests check_8c2858cb0fb8_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十四条（节选）　在湿地内从事种植、畜牧、水产养殖等活动，应当充分考虑湿地资源承载能力，适度控制种植养殖等湿地利用规模和强度，避免破坏湿地生态系统基本功能和野生动植物栖息环境，并采取措施减轻对湿地生态功能的不利影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb778b941e24_34 : Rule :=
  ⟨"在湿地内从事种植、畜牧、水产养殖等活动，", "本分句依上下文确定的适用主体", "", "充分考虑湿地资源承载能力，适度控制种植养殖等湿地利用规模和强度，避免破坏湿地生态系统基本功能和野生动植物栖息环境，并采取措施减轻对湿地生态功能的不利影响", .duty⟩
theorem rule_bb778b941e24_34 (e : Evidence) :
    review check_bb778b941e24_34 e = outcome check_bb778b941e24_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb778b941e24_34.context = .yes ∧ e.party check_bb778b941e24_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb778b941e24_34.action = .yes ∧ qualification check_bb778b941e24_34 e = .yes :=
  review_iff check_bb778b941e24_34 e
example : tests check_bb778b941e24_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第十五条（节选）　制定和实施城乡规划、专项规划，应当充分考虑爱国卫生工作需求，统筹安排农村改水改厕、生活垃圾和污水处理、道路建设、绿化、病媒生物预防控制等项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_798d0aa54709_15 : Rule :=
  ⟨"制定和实施城乡规划、专项规划，", "本分句依上下文确定的适用主体", "", "充分考虑爱国卫生工作需求，统筹安排农村改水改厕、生活垃圾和污水处理、道路建设、绿化、病媒生物预防控制等项目", .duty⟩
theorem rule_798d0aa54709_15 (e : Evidence) :
    review check_798d0aa54709_15 e = outcome check_798d0aa54709_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_798d0aa54709_15.context = .yes ∧ e.party check_798d0aa54709_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798d0aa54709_15.action = .yes ∧ qualification check_798d0aa54709_15 e = .yes :=
  review_iff check_798d0aa54709_15 e
example : tests check_798d0aa54709_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十七条（节选）　国家机关、社会组织、企业事业单位、居民委员会、村民委员会应当落实病媒生物预防控制措施，将病媒生物的密度控制在国家和省规定的标准范围内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_798d0aa54709_27 : Rule :=
  ⟨"国家机关、社会组织、企业事业单位、居民委员会、村民委员会", "国家机关、社会组织、企业事业单位、居民委员会、村民委员会", "", "落实病媒生物预防控制措施，将病媒生物的密度控制在国家和省规定的标准范围内", .duty⟩
theorem rule_798d0aa54709_27 (e : Evidence) :
    review check_798d0aa54709_27 e = outcome check_798d0aa54709_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_798d0aa54709_27.context = .yes ∧ e.party check_798d0aa54709_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798d0aa54709_27.action = .yes ∧ qualification check_798d0aa54709_27 e = .yes :=
  review_iff check_798d0aa54709_27 e
example : tests check_798d0aa54709_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十二条（节选）　国家机关、社会组织、企业事业单位、居民委员会、村民委员会应当按照国家和省健康促进与教育工作规范的要求，采取多种形式开展健康促进与教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_798d0aa54709_32 : Rule :=
  ⟨"国家机关、社会组织、企业事业单位、居民委员会、村民委员会", "国家机关、社会组织、企业事业单位、居民委员会、村民委员会", "", "按照国家和省健康促进与教育工作规范的要求，采取多种形式开展健康促进与教育工作", .duty⟩
theorem rule_798d0aa54709_32 (e : Evidence) :
    review check_798d0aa54709_32 e = outcome check_798d0aa54709_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_798d0aa54709_32.context = .yes ∧ e.party check_798d0aa54709_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798d0aa54709_32.action = .yes ∧ qualification check_798d0aa54709_32 e = .yes :=
  review_iff check_798d0aa54709_32 e
example : tests check_798d0aa54709_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十四条（节选）　报刊、广播、电视、新闻网站等媒体应当通过设置健康教育专栏，发布公益性健康广告，开展多种形式的卫生知识宣传和健康教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_798d0aa54709_34 : Rule :=
  ⟨"报刊、广播、电视、新闻网站等媒体", "本分句依上下文确定的适用主体", "", "通过设置健康教育专栏，发布公益性健康广告，开展多种形式的卫生知识宣传和健康教育", .duty⟩
theorem rule_798d0aa54709_34 (e : Evidence) :
    review check_798d0aa54709_34 e = outcome check_798d0aa54709_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_798d0aa54709_34.context = .yes ∧ e.party check_798d0aa54709_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_798d0aa54709_34.action = .yes ∧ qualification check_798d0aa54709_34 e = .yes :=
  review_iff check_798d0aa54709_34 e
example : tests check_798d0aa54709_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第二条（节选）　本省行政区域内特种设备的生产（含设计、制造、安装、改造、维修，下同）、销售、使用、检验、检测和监督管理，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b573c856149_2 : Rule :=
  ⟨"本省行政区域内特种设备的生产（含设计、制造、安装、改造、维修，下同）、销售、使用、检验、检测和监督管理，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_1b573c856149_2 (e : Evidence) :
    review check_1b573c856149_2 e = outcome check_1b573c856149_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b573c856149_2.context = .yes ∧ e.party check_1b573c856149_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b573c856149_2.action = .yes ∧ qualification check_1b573c856149_2 e = .yes :=
  review_iff check_1b573c856149_2 e
example : tests check_1b573c856149_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十八条（节选）　县级以上人民政府应当采取措施全面提升生态环境基础设施水平，建立健全污染防治联防联控机制，加强多污染物协同控制和区域协同治理，控制大气污染物和温室气体排放，实施水土环境风险协同防控，完善河湖和海洋管理保护机制，落实固体废物收集、转移、处置等全过程监督管理制度，加强塑料污染全链条防治和噪声污染治理，严密防控生态环境风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f965052cd82_28 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取措施全面提升生态环境基础设施水平，建立健全污染防治联防联控机制，加强多污染物协同控制和区域协同治理，控制大气污染物和温室气体排放，实施水土环境风险协同防控，完善河湖和海洋管理保护机制，落实固体废物收集、转移、处置等全过程监督管理制度，加强塑料污染全链条防治和噪声污染治理，严密防控生态环境风险", .duty⟩
theorem rule_2f965052cd82_28 (e : Evidence) :
    review check_2f965052cd82_28 e = outcome check_2f965052cd82_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f965052cd82_28.context = .yes ∧ e.party check_2f965052cd82_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f965052cd82_28.action = .yes ∧ qualification check_2f965052cd82_28 e = .yes :=
  review_iff check_2f965052cd82_28 e
example : tests check_2f965052cd82_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十三条（节选）　农业农村、市场监督管理、商务等部门应当按照各自职责，加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，推行净菜上市、洁净农副产品进城。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8356279fe0f8_23 : Rule :=
  ⟨"农业农村、市场监督管理、商务等部门", "农业农村、市场监督管理、商务等部门", "", "按照各自职责，加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，推行净菜上市、洁净农副产品进城", .duty⟩
theorem rule_8356279fe0f8_23 (e : Evidence) :
    review check_8356279fe0f8_23 e = outcome check_8356279fe0f8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8356279fe0f8_23.context = .yes ∧ e.party check_8356279fe0f8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8356279fe0f8_23.action = .yes ∧ qualification check_8356279fe0f8_23 e = .yes :=
  review_iff check_8356279fe0f8_23 e
example : tests check_8356279fe0f8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十四条（节选）　电源发展应当综合考虑碳达峰碳中和目标、资源条件、供需形势等因素，构建多元协同发展的清洁能源供应体系，合理发展支撑性、保障性清洁高效煤电和气电，安全、有序发展核电，积极发展水能、太阳能、风能、生物质能等可再生能源发电。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db3c70e51283_14 : Rule :=
  ⟨"电源发展", "本分句依上下文确定的适用主体", "", "综合考虑碳达峰碳中和目标、资源条件、供需形势等因素，构建多元协同发展的清洁能源供应体系，合理发展支撑性、保障性清洁高效煤电和气电，安全、有序发展核电，积极发展水能、太阳能、风能、生物质能等可再生能源发电", .duty⟩
theorem rule_db3c70e51283_14 (e : Evidence) :
    review check_db3c70e51283_14 e = outcome check_db3c70e51283_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_db3c70e51283_14.context = .yes ∧ e.party check_db3c70e51283_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db3c70e51283_14.action = .yes ∧ qualification check_db3c70e51283_14 e = .yes :=
  review_iff check_db3c70e51283_14 e
example : tests check_db3c70e51283_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第二十条（节选）　驾驶不允许上道路行驶的电动自行车和他人发生道路交通事故的，可以根据事故情形和当事人的要求，对电动自行车属于机动车或者非机动车的属性先行鉴定，再依据车辆属性进行事故责任认定和处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a30362540735_20 : Rule :=
  ⟨"驾驶不允许上道路行驶的电动自行车和他人发生道路交通事故的，", "本分句依上下文确定的适用主体", "", "根据事故情形和当事人的要求，对电动自行车属于机动车或者非机动车的属性先行鉴定，再依据车辆属性进行事故责任认定和处理", .choice⟩
theorem rule_a30362540735_20 (e : Evidence) :
    review check_a30362540735_20 e = outcome check_a30362540735_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a30362540735_20.context = .yes ∧ e.party check_a30362540735_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a30362540735_20.action = .yes ∧ qualification check_a30362540735_20 e = .yes :=
  review_iff check_a30362540735_20 e
example : tests check_a30362540735_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十三条（节选）　最低生活保障家庭成员、特困供养人员和最低生活保障边缘家庭成员可以凭相关证件直接获得医疗救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f99aa438d81a_23 : Rule :=
  ⟨"最低生活保障家庭成员、特困供养人员和最低生活保障边缘家庭成员", "本分句依上下文确定的适用主体", "", "凭相关证件直接获得医疗救助", .choice⟩
theorem rule_f99aa438d81a_23 (e : Evidence) :
    review check_f99aa438d81a_23 e = outcome check_f99aa438d81a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99aa438d81a_23.context = .yes ∧ e.party check_f99aa438d81a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99aa438d81a_23.action = .yes ∧ qualification check_f99aa438d81a_23 e = .yes :=
  review_iff check_f99aa438d81a_23 e
example : tests check_f99aa438d81a_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第五十五条（节选）　信息公示涉及未成年人的，应当注意对未成年人的保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f99aa438d81a_55 : Rule :=
  ⟨"信息公示涉及未成年人的，", "本分句依上下文确定的适用主体", "", "注意对未成年人的保护", .duty⟩
theorem rule_f99aa438d81a_55 (e : Evidence) :
    review check_f99aa438d81a_55 e = outcome check_f99aa438d81a_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99aa438d81a_55.context = .yes ∧ e.party check_f99aa438d81a_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99aa438d81a_55.action = .yes ∧ qualification check_f99aa438d81a_55 e = .yes :=
  review_iff check_f99aa438d81a_55 e
example : tests check_f99aa438d81a_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第五十三条（节选）　网络服务提供者发现以科普名义进行危害国家安全、有损社会公共利益的活动，扰乱社会公共秩序或者骗取财物，以及发布虚假科技信息或者反科学、伪科学信息等违法行为的，应当采取必要措施及时予以纠正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d9c7892e2ec_53 : Rule :=
  ⟨"网络服务提供者发现以科普名义进行危害国家安全、有损社会公共利益的活动，扰乱社会公共秩序或者骗取财物，以及发布虚假科技信息或者反科学、伪科学信息等违法行为的，", "本分句依上下文确定的适用主体", "", "采取必要措施及时予以纠正", .duty⟩
theorem rule_3d9c7892e2ec_53 (e : Evidence) :
    review check_3d9c7892e2ec_53 e = outcome check_3d9c7892e2ec_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d9c7892e2ec_53.context = .yes ∧ e.party check_3d9c7892e2ec_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d9c7892e2ec_53.action = .yes ∧ qualification check_3d9c7892e2ec_53 e = .yes :=
  review_iff check_3d9c7892e2ec_53 e
example : tests check_3d9c7892e2ec_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第十八条（节选）　县级以上人民政府应当完善农业技术推广体系，创新发展科技特派员制度，引导农业技术推广机构与农业技术研究开发机构、农村群众性科学技术组织为农业科技创新创业、农业技术推广提供指导和服务，为农业从业人员提供科学技术培训和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84498656d85e_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "完善农业技术推广体系，创新发展科技特派员制度，引导农业技术推广机构与农业技术研究开发机构、农村群众性科学技术组织为农业科技创新创业、农业技术推广提供指导和服务，为农业从业人员提供科学技术培训和指导", .duty⟩
theorem rule_84498656d85e_18 (e : Evidence) :
    review check_84498656d85e_18 e = outcome check_84498656d85e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_84498656d85e_18.context = .yes ∧ e.party check_84498656d85e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84498656d85e_18.action = .yes ∧ qualification check_84498656d85e_18 e = .yes :=
  review_iff check_84498656d85e_18 e
example : tests check_84498656d85e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第四十七条（节选）　事业单位绩效工资分配应当向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技创新人才倾斜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84498656d85e_47 : Rule :=
  ⟨"事业单位绩效工资分配", "本分句依上下文确定的适用主体", "", "向关键创新岗位或者做出突出贡献的科学技术人员、创新团队和一线优秀人才，以及从事基础研究等研究开发周期较长的科技创新人才倾斜", .duty⟩
theorem rule_84498656d85e_47 (e : Evidence) :
    review check_84498656d85e_47 e = outcome check_84498656d85e_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_84498656d85e_47.context = .yes ∧ e.party check_84498656d85e_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84498656d85e_47.action = .yes ∧ qualification check_84498656d85e_47 e = .yes :=
  review_iff check_84498656d85e_47 e
example : tests check_84498656d85e_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第六十条（节选）　省人民政府应当完善开放包容、互惠共享的国际科学技术合作与交流机制，健全产业技术研发国际合作机制，参与“一带一路”科技创新行动计划，加强国际化科研环境建设，融入全球科技创新体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84498656d85e_60 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "完善开放包容、互惠共享的国际科学技术合作与交流机制，健全产业技术研发国际合作机制，参与“一带一路”科技创新行动计划，加强国际化科研环境建设，融入全球科技创新体系", .duty⟩
theorem rule_84498656d85e_60 (e : Evidence) :
    review check_84498656d85e_60 e = outcome check_84498656d85e_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_84498656d85e_60.context = .yes ∧ e.party check_84498656d85e_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84498656d85e_60.action = .yes ∧ qualification check_84498656d85e_60 e = .yes :=
  review_iff check_84498656d85e_60 e
example : tests check_84498656d85e_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四十四条（节选）　县级以上人民政府粮食行政主管部门应当按照国家规定，明确管理责任，实行军粮统筹，规划网点布局，协调军粮动员力量，落实各项保障措施，增强军粮应急供应保障能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb63b04da706_44 : Rule :=
  ⟨"县级以上人民政府粮食行政主管部门", "县级以上人民政府粮食行政主管部门", "", "按照国家规定，明确管理责任，实行军粮统筹，规划网点布局，协调军粮动员力量，落实各项保障措施，增强军粮应急供应保障能力", .duty⟩
theorem rule_eb63b04da706_44 (e : Evidence) :
    review check_eb63b04da706_44 e = outcome check_eb63b04da706_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb63b04da706_44.context = .yes ∧ e.party check_eb63b04da706_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb63b04da706_44.action = .yes ∧ qualification check_eb63b04da706_44 e = .yes :=
  review_iff check_eb63b04da706_44 e
example : tests check_eb63b04da706_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十六条（节选）　县级以上红十字会应当组织开展无偿献血的知识普及、宣传动员，参与无偿献血的政策制定、褒扬激励等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f95ac4c9517_16 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "组织开展无偿献血的知识普及、宣传动员，参与无偿献血的政策制定、褒扬激励等工作", .duty⟩
theorem rule_2f95ac4c9517_16 (e : Evidence) :
    review check_2f95ac4c9517_16 e = outcome check_2f95ac4c9517_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f95ac4c9517_16.context = .yes ∧ e.party check_2f95ac4c9517_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f95ac4c9517_16.action = .yes ∧ qualification check_2f95ac4c9517_16 e = .yes :=
  review_iff check_2f95ac4c9517_16 e
example : tests check_2f95ac4c9517_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十三条（节选）　属于红色资源的农村住宅，其所有权人申请另行建造住宅的，在符合建房条件的情况下，农村集体经济组织或者村民委员会可以优先安排宅基地，并通过协议方式将原住宅收归集体所有，实行原址保护。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0a93f3d2fce_23 : Rule :=
  ⟨"属于红色资源的农村住宅，其所有权人申请另行建造住宅的，在符合建房条件的情况下", "农村集体经济组织或者村民委员会", "优先", "安排宅基地，并通过协议方式将原住宅收归集体所有，实行原址保护", .choice⟩
theorem rule_a0a93f3d2fce_23 (e : Evidence) :
    review check_a0a93f3d2fce_23 e = outcome check_a0a93f3d2fce_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0a93f3d2fce_23.context = .yes ∧ e.party check_a0a93f3d2fce_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0a93f3d2fce_23.action = .yes ∧ qualification check_a0a93f3d2fce_23 e = .yes :=
  review_iff check_a0a93f3d2fce_23 e
example : tests check_a0a93f3d2fce_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十三条（节选）　革命博物馆、纪念馆、党史馆、军史馆、档案馆、方志馆以及爱国主义教育基地等单位，应当依法将馆藏或者收藏的红色资源免费向社会公众开放，并提供陈列展览、展示体验、公益讲座等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0a93f3d2fce_33 : Rule :=
  ⟨"革命博物馆、纪念馆、党史馆、军史馆、档案馆、方志馆以及爱国主义教育基地等单位，", "本分句依上下文确定的适用主体", "依法", "将馆藏或者收藏的红色资源免费向社会公众开放，并提供陈列展览、展示体验、公益讲座等服务", .duty⟩
theorem rule_a0a93f3d2fce_33 (e : Evidence) :
    review check_a0a93f3d2fce_33 e = outcome check_a0a93f3d2fce_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0a93f3d2fce_33.context = .yes ∧ e.party check_a0a93f3d2fce_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0a93f3d2fce_33.action = .yes ∧ qualification check_a0a93f3d2fce_33 e = .yes :=
  review_iff check_a0a93f3d2fce_33 e
example : tests check_a0a93f3d2fce_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十九条（节选）　房地产开发企业销售商品房，应当在售楼现场明示绿色建筑等级及相应技术措施，以及节能、节水工程和设施设备的保修期限、保护要求等内容，并在销售合同、商品房质量保证书和商品房使用说明书中载明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1084ab218d70_19 : Rule :=
  ⟨"房地产开发企业销售商品房，", "本分句依上下文确定的适用主体", "", "在售楼现场明示绿色建筑等级及相应技术措施，以及节能、节水工程和设施设备的保修期限、保护要求等内容，并在销售合同、商品房质量保证书和商品房使用说明书中载明", .duty⟩
theorem rule_1084ab218d70_19 (e : Evidence) :
    review check_1084ab218d70_19 e = outcome check_1084ab218d70_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1084ab218d70_19.context = .yes ∧ e.party check_1084ab218d70_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1084ab218d70_19.action = .yes ∧ qualification check_1084ab218d70_19 e = .yes :=
  review_iff check_1084ab218d70_19 e
example : tests check_1084ab218d70_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十一条（节选）　公共建筑和委托物业服务企业实施物业管理的居住建筑所有权人或者使用人，应当确定具有相应技术能力的人员或者委托专业服务单位，负责共用节能、节水等设施设备的维护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1084ab218d70_21 : Rule :=
  ⟨"公共建筑和委托物业服务企业实施物业管理的居住建筑所有权人或者使用人，", "本分句依上下文确定的适用主体", "", "确定具有相应技术能力的人员或者委托专业服务单位，负责共用节能、节水等设施设备的维护", .duty⟩
theorem rule_1084ab218d70_21 (e : Evidence) :
    review check_1084ab218d70_21 e = outcome check_1084ab218d70_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1084ab218d70_21.context = .yes ∧ e.party check_1084ab218d70_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1084ab218d70_21.action = .yes ∧ qualification check_1084ab218d70_21 e = .yes :=
  review_iff check_1084ab218d70_21 e
example : tests check_1084ab218d70_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第十八条（节选）　疾病预防控制机构应当加强本辖区内艾滋病的监测、流行病学调查和预防、控制的技术指导工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c27d52a2c860_18 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制机构", "", "加强本辖区内艾滋病的监测、流行病学调查和预防、控制的技术指导工作", .duty⟩
theorem rule_c27d52a2c860_18 (e : Evidence) :
    review check_c27d52a2c860_18 e = outcome check_c27d52a2c860_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c27d52a2c860_18.context = .yes ∧ e.party check_c27d52a2c860_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c27d52a2c860_18.action = .yes ∧ qualification check_c27d52a2c860_18 e = .yes :=
  review_iff check_c27d52a2c860_18 e
example : tests check_c27d52a2c860_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十八条（节选）　公共场所的经营者应当配合有关部门对服务人员落实防治艾滋病的行为干预措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c27d52a2c860_28 : Rule :=
  ⟨"公共场所的经营者", "公共场所的经营者", "", "配合有关部门对服务人员落实防治艾滋病的行为干预措施", .duty⟩
theorem rule_c27d52a2c860_28 (e : Evidence) :
    review check_c27d52a2c860_28 e = outcome check_c27d52a2c860_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c27d52a2c860_28.context = .yes ∧ e.party check_c27d52a2c860_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c27d52a2c860_28.action = .yes ∧ qualification check_c27d52a2c860_28 e = .yes :=
  review_iff check_c27d52a2c860_28 e
example : tests check_c27d52a2c860_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十三条（节选）　任何人不得以任何方式故意传播艾滋病。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c27d52a2c860_43 : Rule :=
  ⟨"任何人", "本分句依上下文确定的适用主体", "", "以任何方式故意传播艾滋病", .ban⟩
theorem rule_c27d52a2c860_43 (e : Evidence) :
    review check_c27d52a2c860_43 e = outcome check_c27d52a2c860_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c27d52a2c860_43.context = .yes ∧ e.party check_c27d52a2c860_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c27d52a2c860_43.action = .yes ∧ qualification check_c27d52a2c860_43 e = .yes :=
  review_iff check_c27d52a2c860_43 e
example : tests check_c27d52a2c860_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十八条（节选）　有关部门办理相应的救助手续，可以适当简化程序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c27d52a2c860_48 : Rule :=
  ⟨"有关部门办理相应的救助手续，", "本分句依上下文确定的适用主体", "", "适当简化程序", .choice⟩
theorem rule_c27d52a2c860_48 (e : Evidence) :
    review check_c27d52a2c860_48 e = outcome check_c27d52a2c860_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_c27d52a2c860_48.context = .yes ∧ e.party check_c27d52a2c860_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c27d52a2c860_48.action = .yes ∧ qualification check_c27d52a2c860_48 e = .yes :=
  review_iff check_c27d52a2c860_48 e
example : tests check_c27d52a2c860_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十八条（节选）　蚕种标识应当注明生产者名称或者姓名、生产地址、品种名称、生产日期、批次、执行标准、卵量等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea62e8493e30_18 : Rule :=
  ⟨"蚕种标识", "本分句依上下文确定的适用主体", "", "注明生产者名称或者姓名、生产地址、品种名称、生产日期、批次、执行标准、卵量等内容", .duty⟩
theorem rule_ea62e8493e30_18 (e : Evidence) :
    review check_ea62e8493e30_18 e = outcome check_ea62e8493e30_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea62e8493e30_18.context = .yes ∧ e.party check_ea62e8493e30_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea62e8493e30_18.action = .yes ∧ qualification check_ea62e8493e30_18 e = .yes :=
  review_iff check_ea62e8493e30_18 e
example : tests check_ea62e8493e30_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第二十条（节选）　公安、司法机关对需要保护的见义勇为人员及其亲属，应当采取有效措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a218555e218d_20 : Rule :=
  ⟨"公安、司法机关对需要保护的见义勇为人员及其亲属，", "本分句依上下文确定的适用主体", "", "采取有效措施予以保护", .duty⟩
theorem rule_a218555e218d_20 (e : Evidence) :
    review check_a218555e218d_20 e = outcome check_a218555e218d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a218555e218d_20.context = .yes ∧ e.party check_a218555e218d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a218555e218d_20.action = .yes ∧ qualification check_a218555e218d_20 e = .yes :=
  review_iff check_a218555e218d_20 e
example : tests check_a218555e218d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十七条（节选）　根据预报信息可能受灾害性风浪影响范围内的海上渔船，应当按照渔业主管部门的指令，在指定时间内转移至相对安全的水域或者进入适合防避台风的渔港和避风锚地，并服从当地安全管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95084866da84_37 : Rule :=
  ⟨"根据预报信息可能受灾害性风浪影响范围内的海上渔船，", "本分句依上下文确定的适用主体", "", "按照渔业主管部门的指令，在指定时间内转移至相对安全的水域或者进入适合防避台风的渔港和避风锚地，并服从当地安全管理", .duty⟩
theorem rule_95084866da84_37 (e : Evidence) :
    review check_95084866da84_37 e = outcome check_95084866da84_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_95084866da84_37.context = .yes ∧ e.party check_95084866da84_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95084866da84_37.action = .yes ∧ qualification check_95084866da84_37 e = .yes :=
  review_iff check_95084866da84_37 e
example : tests check_95084866da84_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十二条（节选）　乡镇（街道）已经建立协调劳动关系三方机制的，根据本区域的实际情况，可以由三方机制中的劳动者一方代表和用人单位一方代表进行集体协商。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b368bf21137f_12 : Rule :=
  ⟨"乡镇（街道）已经建立协调劳动关系三方机制的，根据本区域的实际情况，", "本分句依上下文确定的适用主体", "", "由三方机制中的劳动者一方代表和用人单位一方代表进行集体协商", .choice⟩
theorem rule_b368bf21137f_12 (e : Evidence) :
    review check_b368bf21137f_12 e = outcome check_b368bf21137f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b368bf21137f_12.context = .yes ∧ e.party check_b368bf21137f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b368bf21137f_12.action = .yes ∧ qualification check_b368bf21137f_12 e = .yes :=
  review_iff check_b368bf21137f_12 e
example : tests check_b368bf21137f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十九条（节选）　集体协商双方应当每年就职工年度工资水平、年度工资调整办法和年度工资总收入等事项进行协商，签订工资专项集体合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b368bf21137f_19 : Rule :=
  ⟨"集体协商双方", "本分句依上下文确定的适用主体", "", "每年就职工年度工资水平、年度工资调整办法和年度工资总收入等事项进行协商，签订工资专项集体合同", .duty⟩
theorem rule_b368bf21137f_19 (e : Evidence) :
    review check_b368bf21137f_19 e = outcome check_b368bf21137f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b368bf21137f_19.context = .yes ∧ e.party check_b368bf21137f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b368bf21137f_19.action = .yes ∧ qualification check_b368bf21137f_19 e = .yes :=
  review_iff check_b368bf21137f_19 e
example : tests check_b368bf21137f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第四十八条（节选）　风景名胜区门票收入和风景名胜资源有偿使用费应当专门用于风景名胜资源的保护和管理以及风景名胜区内资源、财产的所有权人、使用权人损失的补偿，具体办法由省人民政府财政、价格主管部门会同省人民政府建设主管部门等有关部门制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e3d94522811_48 : Rule :=
  ⟨"风景名胜区门票收入和风景名胜资源有偿使用费", "本分句依上下文确定的适用主体", "", "专门用于风景名胜资源的保护和管理以及风景名胜区内资源、财产的所有权人、使用权人损失的补偿，具体办法由省人民政府财政、价格主管部门会同省人民政府建设主管部门等有关部门制定", .duty⟩
theorem rule_5e3d94522811_48 (e : Evidence) :
    review check_5e3d94522811_48 e = outcome check_5e3d94522811_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e3d94522811_48.context = .yes ∧ e.party check_5e3d94522811_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e3d94522811_48.action = .yes ∧ qualification check_5e3d94522811_48 e = .yes :=
  review_iff check_5e3d94522811_48 e
example : tests check_5e3d94522811_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十四条（节选）　食品和食用农产品批发经营者应当在追溯食品、追溯食用农产品进货后二十四小时内，通过省食品安全追溯系统接收确认供货者推送的追溯信息；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d79a263e8a_14 : Rule :=
  ⟨"食品和食用农产品批发经营者", "食品和食用农产品批发经营者", "", "在追溯食品、追溯食用农产品进货后二十四小时内，通过省食品安全追溯系统接收确认供货者推送的追溯信息", .duty⟩
theorem rule_d3d79a263e8a_14 (e : Evidence) :
    review check_d3d79a263e8a_14 e = outcome check_d3d79a263e8a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d79a263e8a_14.context = .yes ∧ e.party check_d3d79a263e8a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d79a263e8a_14.action = .yes ∧ qualification check_d3d79a263e8a_14 e = .yes :=
  review_iff check_d3d79a263e8a_14 e
example : tests check_d3d79a263e8a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十九条（节选）　食品和食用农产品生产经营者按照本规定的要求录入或者接收确认了追溯信息，视为履行了法律、法规、规章规定的相应进货查验记录、出厂检验记录、销售记录等义务，有关部门不得再要求其采用纸质方式履行相应追溯义务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d79a263e8a_19 : Rule :=
  ⟨"食品和食用农产品生产经营者按照本规定的要求录入或者接收确认了追溯信息，视为履行了法律、法规、规章规定的相应进货查验记录、出厂检验记录、销售记录等义务", "有关部门", "", "再要求其采用纸质方式履行相应追溯义务", .ban⟩
theorem rule_d3d79a263e8a_19 (e : Evidence) :
    review check_d3d79a263e8a_19 e = outcome check_d3d79a263e8a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d79a263e8a_19.context = .yes ∧ e.party check_d3d79a263e8a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d79a263e8a_19.action = .yes ∧ qualification check_d3d79a263e8a_19 e = .yes :=
  review_iff check_d3d79a263e8a_19 e
example : tests check_d3d79a263e8a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第九条（节选）　县级以上人民政府应当建立健全以市场为导向的科技成果转化机制，强化平台引领和项目、人才、基地、资金一体化配置，为科技成果转化创造良好环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968e59c30dc9_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全以市场为导向的科技成果转化机制，强化平台引领和项目、人才、基地、资金一体化配置，为科技成果转化创造良好环境", .duty⟩
theorem rule_968e59c30dc9_9 (e : Evidence) :
    review check_968e59c30dc9_9 e = outcome check_968e59c30dc9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_9.context = .yes ∧ e.party check_968e59c30dc9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_9.action = .yes ∧ qualification check_968e59c30dc9_9 e = .yes :=
  review_iff check_968e59c30dc9_9 e
example : tests check_968e59c30dc9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十六条（节选）　县级以上人民政府应当坚持中西医并重，推动优质医疗资源有序扩容和区域均衡布局；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968e59c30dc9_46 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "坚持中西医并重，推动优质医疗资源有序扩容和区域均衡布局", .duty⟩
theorem rule_968e59c30dc9_46 (e : Evidence) :
    review check_968e59c30dc9_46 e = outcome check_968e59c30dc9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_46.context = .yes ∧ e.party check_968e59c30dc9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_46.action = .yes ∧ qualification check_968e59c30dc9_46 e = .yes :=
  review_iff check_968e59c30dc9_46 e
example : tests check_968e59c30dc9_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十七条（节选）　卫生健康等部门应当坚持预防为主，探索建立个人健康管理数据库，加强以老年人、残疾人、妇女、儿童为重点的全周期健康服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968e59c30dc9_47 : Rule :=
  ⟨"卫生健康等部门", "卫生健康等部门", "", "坚持预防为主，探索建立个人健康管理数据库，加强以老年人、残疾人、妇女、儿童为重点的全周期健康服务", .duty⟩
theorem rule_968e59c30dc9_47 (e : Evidence) :
    review check_968e59c30dc9_47 e = outcome check_968e59c30dc9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_47.context = .yes ∧ e.party check_968e59c30dc9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_47.action = .yes ∧ qualification check_968e59c30dc9_47 e = .yes :=
  review_iff check_968e59c30dc9_47 e
example : tests check_968e59c30dc9_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十三条（节选）　示范区建设应当繁荣文化事业，发展文化产业，推动新闻出版、广播影视和哲学社会科学发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968e59c30dc9_53 : Rule :=
  ⟨"示范区建设", "示范区建设", "", "繁荣文化事业，发展文化产业，推动新闻出版、广播影视和哲学社会科学发展", .duty⟩
theorem rule_968e59c30dc9_53 (e : Evidence) :
    review check_968e59c30dc9_53 e = outcome check_968e59c30dc9_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_53.context = .yes ∧ e.party check_968e59c30dc9_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_53.action = .yes ∧ qualification check_968e59c30dc9_53 e = .yes :=
  review_iff check_968e59c30dc9_53 e
example : tests check_968e59c30dc9_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十八条（节选）　示范区建设应当践行绿水青山就是金山银山理念，落实山水林田湖草沙一体化保护和系统治理要求，坚持生态惠民、生态利民、生态为民，加强生物多样性保护，积极稳妥推进碳达峰碳中和，强化生态安全保障，加强生态文明建设，高水平推进人与自然和谐共生的现代化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_968e59c30dc9_58 : Rule :=
  ⟨"示范区建设", "示范区建设", "", "践行绿水青山就是金山银山理念，落实山水林田湖草沙一体化保护和系统治理要求，坚持生态惠民、生态利民、生态为民，加强生物多样性保护，积极稳妥推进碳达峰碳中和，强化生态安全保障，加强生态文明建设，高水平推进人与自然和谐共生的现代化", .duty⟩
theorem rule_968e59c30dc9_58 (e : Evidence) :
    review check_968e59c30dc9_58 e = outcome check_968e59c30dc9_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_58.context = .yes ∧ e.party check_968e59c30dc9_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_58.action = .yes ∧ qualification check_968e59c30dc9_58 e = .yes :=
  review_iff check_968e59c30dc9_58 e
example : tests check_968e59c30dc9_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
