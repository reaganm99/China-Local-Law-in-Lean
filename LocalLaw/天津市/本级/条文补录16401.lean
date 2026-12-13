import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十九条（节选）　不动产登记机构完成登记，应当依法向申请人核发不动产权属证书或者不动产登记证明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_33d26e8efb13_19 : Rule :=
  ⟨"不动产登记机构完成登记，", "本分句依上下文确定的适用主体", "", "依法向申请人核发不动产权属证书或者不动产登记证明", .duty⟩
theorem rule_33d26e8efb13_19 (e : Evidence) :
    review check_33d26e8efb13_19 e = outcome check_33d26e8efb13_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_33d26e8efb13_19.context = .yes ∧ e.party check_33d26e8efb13_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33d26e8efb13_19.action = .yes ∧ qualification check_33d26e8efb13_19 e = .yes :=
  review_iff check_33d26e8efb13_19 e
example : tests check_33d26e8efb13_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十六条（节选）　严禁利用超声技术和其他技术进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a0fc0b3c2f55_36 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_a0fc0b3c2f55_36 (e : Evidence) :
    review check_a0fc0b3c2f55_36 e = outcome check_a0fc0b3c2f55_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0fc0b3c2f55_36.context = .yes ∧ e.party check_a0fc0b3c2f55_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0fc0b3c2f55_36.action = .yes ∧ qualification check_a0fc0b3c2f55_36 e = .yes :=
  review_iff check_a0fc0b3c2f55_36 e
example : tests check_a0fc0b3c2f55_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十条（节选）　承办单位办理代表建议、批评和意见，应当当面听取代表意见，对有关情况和问题进行深入调查，研究解决方案和落实措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6d1388a5ca37_20 : Rule :=
  ⟨"承办单位办理代表建议、批评和意见，", "本分句依上下文确定的适用主体", "", "当面听取代表意见，对有关情况和问题进行深入调查，研究解决方案和落实措施", .duty⟩
theorem rule_6d1388a5ca37_20 (e : Evidence) :
    review check_6d1388a5ca37_20 e = outcome check_6d1388a5ca37_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d1388a5ca37_20.context = .yes ∧ e.party check_6d1388a5ca37_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d1388a5ca37_20.action = .yes ∧ qualification check_6d1388a5ca37_20 e = .yes :=
  review_iff check_6d1388a5ca37_20 e
example : tests check_6d1388a5ca37_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十七条（节选）　人民政府、监察委员会、人民法院或者人民检察院因特殊原因不能在规定时限送交研究处理情况报告或者决议执行情况报告，应当向人大常委会作出书面说明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cbb8d993db2b_17 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院因特殊原因不能在规定时限送交研究处理情况报告或者决议执行情况报告，", "本分句依上下文确定的适用主体", "", "向人大常委会作出书面说明", .duty⟩
theorem rule_cbb8d993db2b_17 (e : Evidence) :
    review check_cbb8d993db2b_17 e = outcome check_cbb8d993db2b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb8d993db2b_17.context = .yes ∧ e.party check_cbb8d993db2b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb8d993db2b_17.action = .yes ∧ qualification check_cbb8d993db2b_17 e = .yes :=
  review_iff check_cbb8d993db2b_17 e
example : tests check_cbb8d993db2b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十二条（节选）　协商代表应当保守在工资集体协商过程中知悉的企业商业秘密，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_47fa301e08d2_12 : Rule :=
  ⟨"本条适用范围与共同条件", "协商代表", "", "保守在工资集体协商过程中知悉的企业商业秘密", .duty⟩
theorem rule_47fa301e08d2_12 (e : Evidence) :
    review check_47fa301e08d2_12 e = outcome check_47fa301e08d2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fa301e08d2_12.context = .yes ∧ e.party check_47fa301e08d2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fa301e08d2_12.action = .yes ∧ qualification check_47fa301e08d2_12 e = .yes :=
  review_iff check_47fa301e08d2_12 e
example : tests check_47fa301e08d2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十八条（节选）　职工也可以向人民法院提起诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_545467a8a381_48 : Rule :=
  ⟨"职工也", "本分句依上下文确定的适用主体", "", "向人民法院提起诉讼", .choice⟩
theorem rule_545467a8a381_48 (e : Evidence) :
    review check_545467a8a381_48 e = outcome check_545467a8a381_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_545467a8a381_48.context = .yes ∧ e.party check_545467a8a381_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_545467a8a381_48.action = .yes ∧ qualification check_545467a8a381_48 e = .yes :=
  review_iff check_545467a8a381_48 e
example : tests check_545467a8a381_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十七条（节选）　对已实施供热但未交付使用的房屋，房屋开发建设单位应当交纳供热采暖费。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ce0f903c0b2_27 : Rule :=
  ⟨"对已实施供热但未交付使用的房屋", "房屋开发建设单位", "", "交纳供热采暖费", .duty⟩
theorem rule_0ce0f903c0b2_27 (e : Evidence) :
    review check_0ce0f903c0b2_27 e = outcome check_0ce0f903c0b2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ce0f903c0b2_27.context = .yes ∧ e.party check_0ce0f903c0b2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ce0f903c0b2_27.action = .yes ∧ qualification check_0ce0f903c0b2_27 e = .yes :=
  review_iff check_0ce0f903c0b2_27 e
example : tests check_0ce0f903c0b2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市制定规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87
原文节选
第三条（节选）　市人民政府制定规章时，可以在本规定第二条规定的罚款限额内，根据实际需要和过罚相当的原则，对公民、法人或者其他组织设定不同幅度的罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f993e8cfc3b_3 : Rule :=
  ⟨"市人民政府制定规章时，", "本分句依上下文确定的适用主体", "", "在本规定第二条规定的罚款限额内，根据实际需要和过罚相当的原则，对公民、法人或者其他组织设定不同幅度的罚款", .choice⟩
theorem rule_5f993e8cfc3b_3 (e : Evidence) :
    review check_5f993e8cfc3b_3 e = outcome check_5f993e8cfc3b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f993e8cfc3b_3.context = .yes ∧ e.party check_5f993e8cfc3b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f993e8cfc3b_3.action = .yes ∧ qualification check_5f993e8cfc3b_3 e = .yes :=
  review_iff check_5f993e8cfc3b_3 e
example : tests check_5f993e8cfc3b_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十九条（节选）　患者及其家属应当文明表达意见和要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d66391822e46_29 : Rule :=
  ⟨"患者及其家属", "本分句依上下文确定的适用主体", "", "文明表达意见和要求", .duty⟩
theorem rule_d66391822e46_29 (e : Evidence) :
    review check_d66391822e46_29 e = outcome check_d66391822e46_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d66391822e46_29.context = .yes ∧ e.party check_d66391822e46_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d66391822e46_29.action = .yes ∧ qualification check_d66391822e46_29 e = .yes :=
  review_iff check_d66391822e46_29 e
example : tests check_d66391822e46_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十八条（节选）　医院应当畅通投诉、举报渠道，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2fec6f709158_18 : Rule :=
  ⟨"医院", "本分句依上下文确定的适用主体", "", "畅通投诉、举报渠道", .duty⟩
theorem rule_2fec6f709158_18 (e : Evidence) :
    review check_2fec6f709158_18 e = outcome check_2fec6f709158_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fec6f709158_18.context = .yes ∧ e.party check_2fec6f709158_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fec6f709158_18.action = .yes ∧ qualification check_2fec6f709158_18 e = .yes :=
  review_iff check_2fec6f709158_18 e
example : tests check_2fec6f709158_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十五条（节选）　以未成年人为对象的图书、报刊不得含有诱发未成年人模仿违反社会公德的行为和违法犯罪的行为的内容，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b45572ad6059_15 : Rule :=
  ⟨"以未成年人为对象的图书、报刊", "本分句依上下文确定的适用主体", "", "含有诱发未成年人模仿违反社会公德的行为和违法犯罪的行为的内容", .ban⟩
theorem rule_b45572ad6059_15 (e : Evidence) :
    review check_b45572ad6059_15 e = outcome check_b45572ad6059_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b45572ad6059_15.context = .yes ∧ e.party check_b45572ad6059_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b45572ad6059_15.action = .yes ∧ qualification check_b45572ad6059_15 e = .yes :=
  review_iff check_b45572ad6059_15 e
example : tests check_b45572ad6059_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第六十六条（节选）　建设单位或者个人在建设工程施工区内临时搭建的施工设施和应当拆除的原有建筑，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2f1437f4504_66 : Rule :=
  ⟨"建设单位或者个人在建设工程施工区内临时搭建的施工设施和", "本分句依上下文确定的适用主体", "", "拆除的原有建筑", .duty⟩
theorem rule_c2f1437f4504_66 (e : Evidence) :
    review check_c2f1437f4504_66 e = outcome check_c2f1437f4504_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2f1437f4504_66.context = .yes ∧ e.party check_c2f1437f4504_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2f1437f4504_66.action = .yes ∧ qualification check_c2f1437f4504_66 e = .yes :=
  review_iff check_c2f1437f4504_66 e
example : tests check_c2f1437f4504_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十七条（节选）　网络产品和服务提供者不得制作、复制、发布、传播侵害妇女合法权益的信息，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a245b9d067f2_27 : Rule :=
  ⟨"网络产品和服务提供者", "本分句依上下文确定的适用主体", "", "制作、复制、发布、传播侵害妇女合法权益的信息", .ban⟩
theorem rule_a245b9d067f2_27 (e : Evidence) :
    review check_a245b9d067f2_27 e = outcome check_a245b9d067f2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a245b9d067f2_27.context = .yes ∧ e.party check_a245b9d067f2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a245b9d067f2_27.action = .yes ∧ qualification check_a245b9d067f2_27 e = .yes :=
  review_iff check_a245b9d067f2_27 e
example : tests check_a245b9d067f2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十三条（节选）　幼儿园招生应当公开、公平、公正，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_14e681cbdce0_13 : Rule :=
  ⟨"幼儿园招生", "本分句依上下文确定的适用主体", "", "公开、公平、公正", .duty⟩
theorem rule_14e681cbdce0_13 (e : Evidence) :
    review check_14e681cbdce0_13 e = outcome check_14e681cbdce0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_14e681cbdce0_13.context = .yes ∧ e.party check_14e681cbdce0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14e681cbdce0_13.action = .yes ∧ qualification check_14e681cbdce0_13 e = .yes :=
  review_iff check_14e681cbdce0_13 e
example : tests check_14e681cbdce0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十七条（节选）　学校应当建立健全与家长的联系制度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5d0d9d206bc_27 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "建立健全与家长的联系制度", .duty⟩
theorem rule_a5d0d9d206bc_27 (e : Evidence) :
    review check_a5d0d9d206bc_27 e = outcome check_a5d0d9d206bc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d0d9d206bc_27.context = .yes ∧ e.party check_a5d0d9d206bc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d0d9d206bc_27.action = .yes ∧ qualification check_a5d0d9d206bc_27 e = .yes :=
  review_iff check_a5d0d9d206bc_27 e
example : tests check_a5d0d9d206bc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十条（节选）　市和区、县教育行政部门应当改革学生考试评价制度和学校评价办法，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5d0d9d206bc_40 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县教育行政部门", "", "改革学生考试评价制度和学校评价办法", .duty⟩
theorem rule_a5d0d9d206bc_40 (e : Evidence) :
    review check_a5d0d9d206bc_40 e = outcome check_a5d0d9d206bc_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d0d9d206bc_40.context = .yes ∧ e.party check_a5d0d9d206bc_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d0d9d206bc_40.action = .yes ∧ qualification check_a5d0d9d206bc_40 e = .yes :=
  review_iff check_a5d0d9d206bc_40 e
example : tests check_a5d0d9d206bc_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十条（节选）　区婚检机构对婚前医学检查中不能确诊的病例，应当转到市婚检机构确诊。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f6c88a4c174_10 : Rule :=
  ⟨"区婚检机构对婚前医学检查中不能确诊的病例，", "本分句依上下文确定的适用主体", "", "转到市婚检机构确诊", .duty⟩
theorem rule_2f6c88a4c174_10 (e : Evidence) :
    review check_2f6c88a4c174_10 e = outcome check_2f6c88a4c174_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f6c88a4c174_10.context = .yes ∧ e.party check_2f6c88a4c174_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f6c88a4c174_10.action = .yes ∧ qualification check_2f6c88a4c174_10 e = .yes :=
  review_iff check_2f6c88a4c174_10 e
example : tests check_2f6c88a4c174_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十三条（节选）　未成年人的父母或者其他监护人及其他家庭成员应当注重家庭建设，弘扬中华民族家庭美德，培育积极健康的家庭文化，树立和传承优良家风，共同构建相亲相爱、向上向善、文明和睦的家庭关系，为未成年人健康成长营造良好的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c3fd5a83cc88_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭建设，弘扬中华民族家庭美德，培育积极健康的家庭文化，树立和传承优良家风，共同构建相亲相爱、向上向善、文明和睦的家庭关系，为未成年人健康成长营造良好的家庭环境", .duty⟩
theorem rule_c3fd5a83cc88_13 (e : Evidence) :
    review check_c3fd5a83cc88_13 e = outcome check_c3fd5a83cc88_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3fd5a83cc88_13.context = .yes ∧ e.party check_c3fd5a83cc88_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3fd5a83cc88_13.action = .yes ∧ qualification check_c3fd5a83cc88_13 e = .yes :=
  review_iff check_c3fd5a83cc88_13 e
example : tests check_c3fd5a83cc88_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十六条（节选）　未成年人的父母或者其他监护人应当积极参加有关国家机关、人民团体、社会组织、居民委员会、村民委员会、学校、幼儿园和婴幼儿照护服务机构等开展的公益性家庭教育指导和实践活动。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c3fd5a83cc88_16 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "积极参加有关国家机关、人民团体、社会组织、居民委员会、村民委员会、学校、幼儿园和婴幼儿照护服务机构等开展的公益性家庭教育指导和实践活动", .duty⟩
theorem rule_c3fd5a83cc88_16 (e : Evidence) :
    review check_c3fd5a83cc88_16 e = outcome check_c3fd5a83cc88_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3fd5a83cc88_16.context = .yes ∧ e.party check_c3fd5a83cc88_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3fd5a83cc88_16.action = .yes ∧ qualification check_c3fd5a83cc88_16 e = .yes :=
  review_iff check_c3fd5a83cc88_16 e
example : tests check_c3fd5a83cc88_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十条（节选）　依法必须公开招标的建设工程施工招标，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11269947277d_30 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "公开招标的建设工程施工招标", .duty⟩
theorem rule_11269947277d_30 (e : Evidence) :
    review check_11269947277d_30 e = outcome check_11269947277d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_11269947277d_30.context = .yes ∧ e.party check_11269947277d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11269947277d_30.action = .yes ∧ qualification check_11269947277d_30 e = .yes :=
  review_iff check_11269947277d_30 e
example : tests check_11269947277d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二十一条（节选）　房地产拍卖机构在拍卖房屋前应当到房地产权属登记机构对所拍卖的房屋进行查询，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd2c5a07b0f7_21 : Rule :=
  ⟨"房地产拍卖机构在拍卖房屋前", "本分句依上下文确定的适用主体", "", "到房地产权属登记机构对所拍卖的房屋进行查询", .duty⟩
theorem rule_fd2c5a07b0f7_21 (e : Evidence) :
    review check_fd2c5a07b0f7_21 e = outcome check_fd2c5a07b0f7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd2c5a07b0f7_21.context = .yes ∧ e.party check_fd2c5a07b0f7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd2c5a07b0f7_21.action = .yes ∧ qualification check_fd2c5a07b0f7_21 e = .yes :=
  review_iff check_fd2c5a07b0f7_21 e
example : tests check_fd2c5a07b0f7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第六条（节选）　医疗设备和药品的采购项目、住宅前期物业管理项目和市人民政府决定的其他必须招标的项目，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ace1addfd1ec_6 : Rule :=
  ⟨"医疗设备和药品的采购项目、住宅前期物业管理项目和市人民政府决定的其他", "本分句依上下文确定的适用主体", "", "招标的项目", .duty⟩
theorem rule_ace1addfd1ec_6 (e : Evidence) :
    review check_ace1addfd1ec_6 e = outcome check_ace1addfd1ec_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ace1addfd1ec_6.context = .yes ∧ e.party check_ace1addfd1ec_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ace1addfd1ec_6.action = .yes ∧ qualification check_ace1addfd1ec_6 e = .yes :=
  review_iff check_ace1addfd1ec_6 e
example : tests check_ace1addfd1ec_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十九条（节选）　销售依法应当取得型号核准的无线电发射设备，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a9f4e770646b_19 : Rule :=
  ⟨"销售依法", "本分句依上下文确定的适用主体", "", "取得型号核准的无线电发射设备", .duty⟩
theorem rule_a9f4e770646b_19 (e : Evidence) :
    review check_a9f4e770646b_19 e = outcome check_a9f4e770646b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f4e770646b_19.context = .yes ∧ e.party check_a9f4e770646b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f4e770646b_19.action = .yes ∧ qualification check_a9f4e770646b_19 e = .yes :=
  review_iff check_a9f4e770646b_19 e
example : tests check_a9f4e770646b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当增强安全保护意识，对未成年人的交通出行、户外活动给予安全指导和保护，避免未成年人发生交通事故、溺水、走失、动物伤害及其他意外伤害事故。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e3984df81cb9_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "增强安全保护意识，对未成年人的交通出行、户外活动给予安全指导和保护，避免未成年人发生交通事故、溺水、走失、动物伤害及其他意外伤害事故", .duty⟩
theorem rule_e3984df81cb9_15 (e : Evidence) :
    review check_e3984df81cb9_15 e = outcome check_e3984df81cb9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3984df81cb9_15.context = .yes ∧ e.party check_e3984df81cb9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3984df81cb9_15.action = .yes ∧ qualification check_e3984df81cb9_15 e = .yes :=
  review_iff check_e3984df81cb9_15 e
example : tests check_e3984df81cb9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十一条（节选）　生产、销售用于未成年人的食品、药品、用具、玩具和游戏游艺设备、游乐设施等，应当符合国家或者行业标准，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e3984df81cb9_41 : Rule :=
  ⟨"生产、销售用于未成年人的食品、药品、用具、玩具和游戏游艺设备、游乐设施等，", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准", .duty⟩
theorem rule_e3984df81cb9_41 (e : Evidence) :
    review check_e3984df81cb9_41 e = outcome check_e3984df81cb9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3984df81cb9_41.context = .yes ∧ e.party check_e3984df81cb9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3984df81cb9_41.action = .yes ∧ qualification check_e3984df81cb9_41 e = .yes :=
  review_iff check_e3984df81cb9_41 e
example : tests check_e3984df81cb9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第五十一条（节选）　发展改革、生态环境、交通运输、市场监管等部门应当将机动车排放检验机构、维修单位在排放检验、维修中的违法行为及行政处罚结果，纳入信用信息共享平台和市场主体信用信息公示系统，依法实施联合惩戒。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f951d25b636_51 : Rule :=
  ⟨"本条适用范围与共同条件", "发展改革、生态环境、交通运输、市场监管等部门", "", "将机动车排放检验机构、维修单位在排放检验、维修中的违法行为及行政处罚结果，纳入信用信息共享平台和市场主体信用信息公示系统，依法实施联合惩戒", .duty⟩
theorem rule_2f951d25b636_51 (e : Evidence) :
    review check_2f951d25b636_51 e = outcome check_2f951d25b636_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f951d25b636_51.context = .yes ∧ e.party check_2f951d25b636_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f951d25b636_51.action = .yes ∧ qualification check_2f951d25b636_51 e = .yes :=
  review_iff check_2f951d25b636_51 e
example : tests check_2f951d25b636_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十二条（节选）　部分无法辨认和部分不按规定符号填写的选票，可以辨认和按规定符号填写的部分有效，无法辨认和不按规定符号填写的部分无效。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_86e101a0c174_32 : Rule :=
  ⟨"部分无法辨认和部分不按规定符号填写的选票，", "本分句依上下文确定的适用主体", "", "辨认和按规定符号填写的部分有效，无法辨认和不按规定符号填写的部分无效", .choice⟩
theorem rule_86e101a0c174_32 (e : Evidence) :
    review check_86e101a0c174_32 e = outcome check_86e101a0c174_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_86e101a0c174_32.context = .yes ∧ e.party check_86e101a0c174_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86e101a0c174_32.action = .yes ∧ qualification check_86e101a0c174_32 e = .yes :=
  review_iff check_86e101a0c174_32 e
example : tests check_86e101a0c174_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十七条（节选）　法律援助机构收到人民法院、人民检察院、公安机关通知后，对于可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，应当指派具有三年以上刑事辩护执业经历的律师担任辩护人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8a4910fa2c92_27 : Rule :=
  ⟨"法律援助机构收到人民法院、人民检察院、公安机关通知后，对于可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，", "本分句依上下文确定的适用主体", "", "指派具有三年以上刑事辩护执业经历的律师担任辩护人", .duty⟩
theorem rule_8a4910fa2c92_27 (e : Evidence) :
    review check_8a4910fa2c92_27 e = outcome check_8a4910fa2c92_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a4910fa2c92_27.context = .yes ∧ e.party check_8a4910fa2c92_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a4910fa2c92_27.action = .yes ∧ qualification check_8a4910fa2c92_27 e = .yes :=
  review_iff check_8a4910fa2c92_27 e
example : tests check_8a4910fa2c92_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三十一条（节选）　禁止任何单位和个人向渔业水域倾倒污染物或者超标排污。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d30e0f7c973c_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人向渔业水域倾倒污染物或者超标排污", .ban⟩
theorem rule_d30e0f7c973c_31 (e : Evidence) :
    review check_d30e0f7c973c_31 e = outcome check_d30e0f7c973c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30e0f7c973c_31.context = .yes ∧ e.party check_d30e0f7c973c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30e0f7c973c_31.action = .yes ∧ qualification check_d30e0f7c973c_31 e = .yes :=
  review_iff check_d30e0f7c973c_31 e
example : tests check_d30e0f7c973c_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第二十六条（节选）　在湿地范围内从事科学研究、科普教育、旅游、种植、畜牧、水产养殖、航运等利用活动，应当避免改变湿地的自然状况，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_39ebd596ca3b_26 : Rule :=
  ⟨"在湿地范围内从事科学研究、科普教育、旅游、种植、畜牧、水产养殖、航运等利用活动，", "本分句依上下文确定的适用主体", "", "避免改变湿地的自然状况", .duty⟩
theorem rule_39ebd596ca3b_26 (e : Evidence) :
    review check_39ebd596ca3b_26 e = outcome check_39ebd596ca3b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ebd596ca3b_26.context = .yes ∧ e.party check_39ebd596ca3b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ebd596ca3b_26.action = .yes ∧ qualification check_39ebd596ca3b_26 e = .yes :=
  review_iff check_39ebd596ca3b_26 e
example : tests check_39ebd596ca3b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十三条（节选）　自然人、法人和非法人组织受到知识产权行政处罚，或者拒不执行人民法院已经生效的知识产权判决、裁定和决定，知识产权主管部门和知识产权管理部门、人民法院应当按照国家和本市的有关规定将有关信息纳入统一的信用信息系统。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9845eba9a994_53 : Rule :=
  ⟨"自然人、法人和非法人组织受到知识产权行政处罚，或者拒不执行人民法院已经生效的知识产权判决、裁定和决定", "知识产权主管部门和知识产权管理部门、人民法院", "", "按照国家和本市的有关规定将有关信息纳入统一的信用信息系统", .duty⟩
theorem rule_9845eba9a994_53 (e : Evidence) :
    review check_9845eba9a994_53 e = outcome check_9845eba9a994_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_9845eba9a994_53.context = .yes ∧ e.party check_9845eba9a994_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9845eba9a994_53.action = .yes ∧ qualification check_9845eba9a994_53 e = .yes :=
  review_iff check_9845eba9a994_53 e
example : tests check_9845eba9a994_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十条（节选）　禁止在管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场的上方架设电力线路、通信线路或者在储气库构造区域范围内进行工程挖掘、工程钻探、采矿。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_90dd59f693af_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场的上方架设电力线路、通信线路或者在储气库构造区域范围内进行工程挖掘、工程钻探、采矿", .ban⟩
theorem rule_90dd59f693af_20 (e : Evidence) :
    review check_90dd59f693af_20 e = outcome check_90dd59f693af_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_20.context = .yes ∧ e.party check_90dd59f693af_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_20.action = .yes ∧ qualification check_90dd59f693af_20 e = .yes :=
  review_iff check_90dd59f693af_20 e
example : tests check_90dd59f693af_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十条（节选）　承担本市突发事件处置任务的机动车应当统一报备，按照突发事件应急指挥机构调派，在处置突发事件期间不受交通限行措施的限制，在本市免交高速公路通行费。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_17aebc376d83_60 : Rule :=
  ⟨"承担本市突发事件处置任务的机动车", "本分句依上下文确定的适用主体", "", "统一报备，按照突发事件应急指挥机构调派，在处置突发事件期间不受交通限行措施的限制，在本市免交高速公路通行费", .duty⟩
theorem rule_17aebc376d83_60 (e : Evidence) :
    review check_17aebc376d83_60 e = outcome check_17aebc376d83_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_60.context = .yes ∧ e.party check_17aebc376d83_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_60.action = .yes ∧ qualification check_17aebc376d83_60 e = .yes :=
  review_iff check_17aebc376d83_60 e
example : tests check_17aebc376d83_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第三条（节选）　突发公共卫生事件应急工作应当始终把人民群众生命安全和身体健康放在第一位，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_65f63c8970f6_3 : Rule :=
  ⟨"本条适用范围与共同条件", "突发公共卫生事件应急工作", "", "始终把人民群众生命安全和身体健康放在第一位", .duty⟩
theorem rule_65f63c8970f6_3 (e : Evidence) :
    review check_65f63c8970f6_3 e = outcome check_65f63c8970f6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_3.context = .yes ∧ e.party check_65f63c8970f6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_3.action = .yes ∧ qualification check_65f63c8970f6_3 e = .yes :=
  review_iff check_65f63c8970f6_3 e
example : tests check_65f63c8970f6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第六条（节选）　未经登记的肥料产品，不得生产、进口、经营和使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f226822ee1b4_6 : Rule :=
  ⟨"未经登记的肥料产品，", "本分句依上下文确定的适用主体", "", "生产、进口、经营和使用", .ban⟩
theorem rule_f226822ee1b4_6 (e : Evidence) :
    review check_f226822ee1b4_6 e = outcome check_f226822ee1b4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f226822ee1b4_6.context = .yes ∧ e.party check_f226822ee1b4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f226822ee1b4_6.action = .yes ∧ qualification check_f226822ee1b4_6 e = .yes :=
  review_iff check_f226822ee1b4_6 e
example : tests check_f226822ee1b4_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十五条（节选）　道路投入使用前应当告知公安机关交通管理部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a97898b6f428_25 : Rule :=
  ⟨"道路投入使用前", "本分句依上下文确定的适用主体", "", "告知公安机关交通管理部门", .duty⟩
theorem rule_a97898b6f428_25 (e : Evidence) :
    review check_a97898b6f428_25 e = outcome check_a97898b6f428_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_25.context = .yes ∧ e.party check_a97898b6f428_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_25.action = .yes ∧ qualification check_a97898b6f428_25 e = .yes :=
  review_iff check_a97898b6f428_25 e
example : tests check_a97898b6f428_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十九条（节选）　禁止出售、购买、利用国家重点保护野生动物及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_898ca07b41fa_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "出售、购买、利用国家重点保护野生动物及其制品", .ban⟩
theorem rule_898ca07b41fa_29 (e : Evidence) :
    review check_898ca07b41fa_29 e = outcome check_898ca07b41fa_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_898ca07b41fa_29.context = .yes ∧ e.party check_898ca07b41fa_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898ca07b41fa_29.action = .yes ∧ qualification check_898ca07b41fa_29 e = .yes :=
  review_iff check_898ca07b41fa_29 e
example : tests check_898ca07b41fa_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十一条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_898ca07b41fa_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_898ca07b41fa_31 (e : Evidence) :
    review check_898ca07b41fa_31 e = outcome check_898ca07b41fa_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_898ca07b41fa_31.context = .yes ∧ e.party check_898ca07b41fa_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898ca07b41fa_31.action = .yes ∧ qualification check_898ca07b41fa_31 e = .yes :=
  review_iff check_898ca07b41fa_31 e
example : tests check_898ca07b41fa_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十八条（节选）　学校教职工发现校园欺凌的，应当立即制止并向学校报告;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c815777aa26_28 : Rule :=
  ⟨"学校教职工发现校园欺凌的，", "本分句依上下文确定的适用主体", "", "立即制止并向学校报告", .duty⟩
theorem rule_7c815777aa26_28 (e : Evidence) :
    review check_7c815777aa26_28 e = outcome check_7c815777aa26_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c815777aa26_28.context = .yes ∧ e.party check_7c815777aa26_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c815777aa26_28.action = .yes ∧ qualification check_7c815777aa26_28 e = .yes :=
  review_iff check_7c815777aa26_28 e
example : tests check_7c815777aa26_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十六条（节选）　因实施校园欺凌承担治安、刑事责任的未成年学生，拘留所、看守所、未成年犯管教所、社区矫正机构应当对其开展必要的教育和矫治。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c815777aa26_36 : Rule :=
  ⟨"因实施校园欺凌承担治安、刑事责任的未成年学生", "拘留所、看守所、未成年犯管教所、社区矫正机构", "", "对其开展必要的教育和矫治", .duty⟩
theorem rule_7c815777aa26_36 (e : Evidence) :
    review check_7c815777aa26_36 e = outcome check_7c815777aa26_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c815777aa26_36.context = .yes ∧ e.party check_7c815777aa26_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c815777aa26_36.action = .yes ∧ qualification check_7c815777aa26_36 e = .yes :=
  review_iff check_7c815777aa26_36 e
example : tests check_7c815777aa26_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十八条（节选）　未成年人的父母或者其他监护人和学校、居民委员会、村民委员会对接受社区矫正、刑满释放的未成年人，应当采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7748fcb17c58_48 : Rule :=
  ⟨"未成年人的父母或者其他监护人和学校、居民委员会、村民委员会对接受社区矫正、刑满释放的未成年人，", "本分句依上下文确定的适用主体", "", "采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作", .duty⟩
theorem rule_7748fcb17c58_48 (e : Evidence) :
    review check_7748fcb17c58_48 e = outcome check_7748fcb17c58_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_7748fcb17c58_48.context = .yes ∧ e.party check_7748fcb17c58_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7748fcb17c58_48.action = .yes ∧ qualification check_7748fcb17c58_48 e = .yes :=
  review_iff check_7748fcb17c58_48 e
example : tests check_7748fcb17c58_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
