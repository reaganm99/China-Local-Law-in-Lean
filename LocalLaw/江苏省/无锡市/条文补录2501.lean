import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十二条（节选）　学校教师岗位设置、教师培养培训、骨干教师配置等应当优先保障相对薄弱学校，
行动优先性核对
-/
def check_823bd5d3c5d8_22 : Rule := ⟨"学校教师岗位设置、教师培养培训、骨干教师配置等", .priority, "优先", "保障相对薄弱学校"⟩
theorem rule_823bd5d3c5d8_22 (e : Evidence) :
    review check_823bd5d3c5d8_22 e = .met ↔ fulfilled check_823bd5d3c5d8_22 e :=
  met_iff check_823bd5d3c5d8_22 e
example : tests check_823bd5d3c5d8_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十三条（节选）　市、县级市、区人民政府及其有关部门应当依法加强对行业协会商会收费、评比、认证的监督检查。
行动合法性核对
-/
def check_fdb5285a6d90_33 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .lawful, "依法", "加强对行业协会商会收费、评比、认证的监督检查"⟩
theorem rule_fdb5285a6d90_33 (e : Evidence) :
    review check_fdb5285a6d90_33 e = .met ↔ fulfilled check_fdb5285a6d90_33 e :=
  met_iff check_fdb5285a6d90_33 e
example : tests check_fdb5285a6d90_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十八条（节选）　海关、商务等部门应当按照国家有关规定优化通关流程，
行动与明示依据核对
-/
def check_fdb5285a6d90_48 : Rule := ⟨"海关、商务等部门", .reference, "按照国家有关规定", "优化通关流程"⟩
theorem rule_fdb5285a6d90_48 (e : Evidence) :
    review check_fdb5285a6d90_48 e = .met ↔ fulfilled check_fdb5285a6d90_48 e :=
  met_iff check_fdb5285a6d90_48 e
example : tests check_fdb5285a6d90_48 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十九条（节选）　人民检察院应当依法履行刑事检察、民事检察、行政检察、公益诉讼检察等职能，
行动合法性核对
-/
def check_fdb5285a6d90_79 : Rule := ⟨"人民检察院", .lawful, "依法", "履行刑事检察、民事检察、行政检察、公益诉讼检察等职能"⟩
theorem rule_fdb5285a6d90_79 (e : Evidence) :
    review check_fdb5285a6d90_79 e = .met ↔ fulfilled check_fdb5285a6d90_79 e :=
  met_iff check_fdb5285a6d90_79 e
example : tests check_fdb5285a6d90_79 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十一条（节选）　有关部门和单位应当认真核查投诉举报事项，
办理程度核对
-/
def check_fdb5285a6d90_81 : Rule := ⟨"有关部门和单位", .quality, "认真", "核查投诉举报事项"⟩
theorem rule_fdb5285a6d90_81 (e : Evidence) :
    review check_fdb5285a6d90_81 e = .met ↔ fulfilled check_fdb5285a6d90_81 e :=
  met_iff check_fdb5285a6d90_81 e
example : tests check_fdb5285a6d90_81 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十三条（节选）　供水工程项目应当按照消防技术规范配置市政消火栓，
行动与明示依据核对
-/
def check_6c0c2b241c1d_13 : Rule := ⟨"供水工程项目", .reference, "按照消防技术规范", "配置市政消火栓"⟩
theorem rule_6c0c2b241c1d_13 (e : Evidence) :
    review check_6c0c2b241c1d_13 e = .met ↔ fulfilled check_6c0c2b241c1d_13 e :=
  met_iff check_6c0c2b241c1d_13 e
example : tests check_6c0c2b241c1d_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十四条（节选）　新建居民住宅供水设施应当按照一户一表、水表出户的要求进行设计和建设。
行动与明示依据核对
-/
def check_6c0c2b241c1d_14 : Rule := ⟨"新建居民住宅供水设施", .reference, "按照一户一表、水表出户的要求", "进行设计和建设"⟩
theorem rule_6c0c2b241c1d_14 (e : Evidence) :
    review check_6c0c2b241c1d_14 e = .met ↔ fulfilled check_6c0c2b241c1d_14 e :=
  met_iff check_6c0c2b241c1d_14 e
example : tests check_6c0c2b241c1d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五十条（节选）　市政、绿化、景观、环卫、居民住宅小区的公共环境等用水，应当优先使用再生水、雨水；
行动优先性核对
-/
def check_6c0c2b241c1d_50 : Rule := ⟨"市政、绿化、景观、环卫、居民住宅小区的公共环境等用水，", .priority, "优先", "使用再生水、雨水"⟩
theorem rule_6c0c2b241c1d_50 (e : Evidence) :
    review check_6c0c2b241c1d_50 e = .met ↔ fulfilled check_6c0c2b241c1d_50 e :=
  met_iff check_6c0c2b241c1d_50 e
example : tests check_6c0c2b241c1d_50 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十四条（节选）　编制公路规划应当合理确定公路等级和选线，
办理程度核对
-/
def check_583625fa1c80_14 : Rule := ⟨"编制公路规划", .quality, "合理", "确定公路等级和选线"⟩
theorem rule_583625fa1c80_14 (e : Evidence) :
    review check_583625fa1c80_14 e = .met ↔ fulfilled check_583625fa1c80_14 e :=
  met_iff check_583625fa1c80_14 e
example : tests check_583625fa1c80_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十八条（节选）　在用国道、省道应当逐步改造为一级以上公路，
办理程度核对
-/
def check_583625fa1c80_18 : Rule := ⟨"在用国道、省道", .quality, "逐步", "改造为一级以上公路"⟩
theorem rule_583625fa1c80_18 (e : Evidence) :
    review check_583625fa1c80_18 e = .met ↔ fulfilled check_583625fa1c80_18 e :=
  met_iff check_583625fa1c80_18 e
example : tests check_583625fa1c80_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十九条（节选）　在收费公路上行驶的车辆，应当按照规定交纳车辆通行费。
行动与明示依据核对
-/
def check_583625fa1c80_49 : Rule := ⟨"在收费公路上行驶的车辆，", .reference, "按照规定", "交纳车辆通行费"⟩
theorem rule_583625fa1c80_49 (e : Evidence) :
    review check_583625fa1c80_49 e = .met ↔ fulfilled check_583625fa1c80_49 e :=
  met_iff check_583625fa1c80_49 e
example : tests check_583625fa1c80_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_277a9dd402aa_10 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_277a9dd402aa_10 (e : Evidence) :
    review check_277a9dd402aa_10 e = .met ↔ fulfilled check_277a9dd402aa_10 e :=
  met_iff check_277a9dd402aa_10 e
example : tests check_277a9dd402aa_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十九条（节选）　地方性法规施行满两年的，法规规定的市有关主管机关应当根据常务委员会要求报告法规的实施情况。
行动与明示依据核对
-/
def check_277a9dd402aa_59 : Rule := ⟨"地方性法规施行满两年的，法规规定的市有关主管机关", .reference, "根据常务委员会要求", "报告法规的实施情况"⟩
theorem rule_277a9dd402aa_59 (e : Evidence) :
    review check_277a9dd402aa_59 e = .met ↔ fulfilled check_277a9dd402aa_59 e :=
  met_iff check_277a9dd402aa_59 e
example : tests check_277a9dd402aa_59 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十四条（节选）　发展规划以及专项规划、区域规划的编制和实施工作，应当依法接受人大监督、政协民主监督、审计监督和社会监督。
行动合法性核对
-/
def check_f20523b276f8_34 : Rule := ⟨"发展规划以及专项规划、区域规划的编制和实施工作，", .lawful, "依法", "接受人大监督、政协民主监督、审计监督和社会监督"⟩
theorem rule_f20523b276f8_34 (e : Evidence) :
    review check_f20523b276f8_34 e = .met ↔ fulfilled check_f20523b276f8_34 e :=
  met_iff check_f20523b276f8_34 e
example : tests check_f20523b276f8_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十七条（节选）　城市新建、扩建、改建工程的配套绿化工程，应当统一安排绿化工程施工，
办理程度核对
-/
def check_de93a6ce8d7a_17 : Rule := ⟨"城市新建、扩建、改建工程的配套绿化工程，", .quality, "统一", "安排绿化工程施工"⟩
theorem rule_de93a6ce8d7a_17 (e : Evidence) :
    review check_de93a6ce8d7a_17 e = .met ↔ fulfilled check_de93a6ce8d7a_17 e :=
  met_iff check_de93a6ce8d7a_17 e
example : tests check_de93a6ce8d7a_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十六条（节选）　见义勇为人员家庭生活困难，符合最低生活保障救助、专项救助和临时救助条件的，民政部门应当优先给予救助。
行动优先性核对
-/
def check_58f8394d5e5b_36 : Rule := ⟨"见义勇为人员家庭生活困难，符合最低生活保障救助、专项救助和临时救助条件的，民政部门", .priority, "优先", "给予救助"⟩
theorem rule_58f8394d5e5b_36 (e : Evidence) :
    review check_58f8394d5e5b_36 e = .met ↔ fulfilled check_58f8394d5e5b_36 e :=
  met_iff check_58f8394d5e5b_36 e
example : tests check_58f8394d5e5b_36 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十八条（节选）　对家庭经济困难的见义勇为人员及其子女，教育部门应当优先给予教育资助。
行动优先性核对
-/
def check_58f8394d5e5b_38 : Rule := ⟨"对家庭经济困难的见义勇为人员及其子女，教育部门", .priority, "优先", "给予教育资助"⟩
theorem rule_58f8394d5e5b_38 (e : Evidence) :
    review check_58f8394d5e5b_38 e = .met ↔ fulfilled check_58f8394d5e5b_38 e :=
  met_iff check_58f8394d5e5b_38 e
example : tests check_58f8394d5e5b_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第七条（节选）　市、县级市、区人民政府应当主动落实长三角一体化等发展战略，
办理程度核对
-/
def check_e2b87a45285a_7 : Rule := ⟨"市、县级市、区人民政府", .quality, "主动", "落实长三角一体化等发展战略"⟩
theorem rule_e2b87a45285a_7 (e : Evidence) :
    review check_e2b87a45285a_7 e = .met ↔ fulfilled check_e2b87a45285a_7 e :=
  met_iff check_e2b87a45285a_7 e
example : tests check_e2b87a45285a_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十三条（节选）　报刊、广播、电视、新媒体、政府门户网站等公共媒体，应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_f8e4ccbfedfb_43 : Rule := ⟨"报刊、广播、电视、新媒体、政府门户网站等公共媒体，", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_f8e4ccbfedfb_43 (e : Evidence) :
    review check_f8e4ccbfedfb_43 e = .met ↔ fulfilled check_f8e4ccbfedfb_43 e :=
  met_iff check_f8e4ccbfedfb_43 e
example : tests check_f8e4ccbfedfb_43 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第六条（节选）　举报人应当依法行使举报权利，
行动合法性核对
-/
def check_814abf84965b_6 : Rule := ⟨"举报人", .lawful, "依法", "行使举报权利"⟩
theorem rule_814abf84965b_6 (e : Evidence) :
    review check_814abf84965b_6 e = .met ↔ fulfilled check_814abf84965b_6 e :=
  met_iff check_814abf84965b_6 e
example : tests check_814abf84965b_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十六条（节选）　符合保障性住房申请条件的残疾人家庭，市、县级市、区人民政府应当优先予以安排，
行动优先性核对
-/
def check_cd04728146cd_46 : Rule := ⟨"符合保障性住房申请条件的残疾人家庭，市、县级市、区人民政府", .priority, "优先", "予以安排"⟩
theorem rule_cd04728146cd_46 (e : Evidence) :
    review check_cd04728146cd_46 e = .met ↔ fulfilled check_cd04728146cd_46 e :=
  met_iff check_cd04728146cd_46 e
example : tests check_cd04728146cd_46 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十四条（节选）　水土保持补偿费应当依法征收、应收尽收，
行动合法性核对
-/
def check_75a4bf7afca4_14 : Rule := ⟨"水土保持补偿费", .lawful, "依法", "征收、应收尽收"⟩
theorem rule_75a4bf7afca4_14 (e : Evidence) :
    review check_75a4bf7afca4_14 e = .met ↔ fulfilled check_75a4bf7afca4_14 e :=
  met_iff check_75a4bf7afca4_14 e
example : tests check_75a4bf7afca4_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十六条（节选）　市、县级市、区人民政府及其有关部门，各类开发区、产业园区应当按照规定开展相关规划的生态环境影响评价工作。
行动与明示依据核对
-/
def check_163d6b0a7b41_16 : Rule := ⟨"市、县级市、区人民政府及其有关部门，各类开发区、产业园区", .reference, "按照规定", "开展相关规划的生态环境影响评价工作"⟩
theorem rule_163d6b0a7b41_16 (e : Evidence) :
    review check_163d6b0a7b41_16 e = .met ↔ fulfilled check_163d6b0a7b41_16 e :=
  met_iff check_163d6b0a7b41_16 e
example : tests check_163d6b0a7b41_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十九条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准要求的再生水和雨水，
行动优先性核对
-/
def check_27c77244cd8b_29 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准要求的再生水和雨水"⟩
theorem rule_27c77244cd8b_29 (e : Evidence) :
    review check_27c77244cd8b_29 e = .met ↔ fulfilled check_27c77244cd8b_29 e :=
  met_iff check_27c77244cd8b_29 e
example : tests check_27c77244cd8b_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十一条（节选）　水行政主管部门、生态环境部门应当按照职责加强地表水和地下水水量、水位、水质监测，
行动与明示依据核对
-/
def check_27c77244cd8b_31 : Rule := ⟨"水行政主管部门、生态环境部门", .reference, "按照职责", "加强地表水和地下水水量、水位、水质监测"⟩
theorem rule_27c77244cd8b_31 (e : Evidence) :
    review check_27c77244cd8b_31 e = .met ↔ fulfilled check_27c77244cd8b_31 e :=
  met_iff check_27c77244cd8b_31 e
example : tests check_27c77244cd8b_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十五条（节选）　建设项目竣工验收合格后，建设单位应当按照有关规定将海绵城市设施的竣工资料纳入工程档案，
行动与明示依据核对
-/
def check_7af869af640b_25 : Rule := ⟨"建设项目竣工验收合格后，建设单位", .reference, "按照有关规定", "将海绵城市设施的竣工资料纳入工程档案"⟩
theorem rule_7af869af640b_25 (e : Evidence) :
    review check_7af869af640b_25 e = .met ↔ fulfilled check_7af869af640b_25 e :=
  met_iff check_7af869af640b_25 e
example : tests check_7af869af640b_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十一条（节选）　市、县级市、区人民政府及其有关部门应当严格执行生态保护红线制度，
办理程度核对
-/
def check_11af47361a40_21 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .quality, "严格", "执行生态保护红线制度"⟩
theorem rule_11af47361a40_21 (e : Evidence) :
    review check_11af47361a40_21 e = .met ↔ fulfilled check_11af47361a40_21 e :=
  met_iff check_11af47361a40_21 e
example : tests check_11af47361a40_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第七条（节选）　区人民政府应当根据市年度献血计划制定献血工作实施方案。
行动与明示依据核对
-/
def check_9dd445fd9ce9_7 : Rule := ⟨"区人民政府", .reference, "根据市年度献血计划", "制定献血工作实施方案"⟩
theorem rule_9dd445fd9ce9_7 (e : Evidence) :
    review check_9dd445fd9ce9_7 e = .met ↔ fulfilled check_9dd445fd9ce9_7 e :=
  met_iff check_9dd445fd9ce9_7 e
example : tests check_9dd445fd9ce9_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第二十八条（节选）　县级市、区环境卫生行政管理部门应当合理确定生活垃圾收集、运输作业时间和运输路线，
办理程度核对
-/
def check_9e42d22ba14c_28 : Rule := ⟨"县级市、区环境卫生行政管理部门", .quality, "合理", "确定生活垃圾收集、运输作业时间和运输路线"⟩
theorem rule_9e42d22ba14c_28 (e : Evidence) :
    review check_9e42d22ba14c_28 e = .met ↔ fulfilled check_9e42d22ba14c_28 e :=
  met_iff check_9e42d22ba14c_28 e
example : tests check_9e42d22ba14c_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十条（节选）　产品的生产者、销售者和有关服务者应当严格执行国家、省、市对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_9e42d22ba14c_40 : Rule := ⟨"产品的生产者、销售者和有关服务者", .quality, "严格", "执行国家、省、市对限制产品过度包装的标准和要求"⟩
theorem rule_9e42d22ba14c_40 (e : Evidence) :
    review check_9e42d22ba14c_40 e = .met ↔ fulfilled check_9e42d22ba14c_40 e :=
  met_iff check_9e42d22ba14c_40 e
example : tests check_9e42d22ba14c_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十二条（节选）　不及时消除隐患可能严重威胁公共安全的，燃气管理部门、其他有关部门和单位应当依法采取措施，
行动合法性核对
-/
def check_db966d46a0bc_12 : Rule := ⟨"不及时消除隐患可能严重威胁公共安全的，燃气管理部门、其他有关部门和单位", .lawful, "依法", "采取措施"⟩
theorem rule_db966d46a0bc_12 (e : Evidence) :
    review check_db966d46a0bc_12 e = .met ↔ fulfilled check_db966d46a0bc_12 e :=
  met_iff check_db966d46a0bc_12 e
example : tests check_db966d46a0bc_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十二条（节选）　镇人民政府（街道办事处）应当依法加强对住宅小区业主大会成立和业主委员会选举、换届的组织指导，
行动合法性核对
-/
def check_db966d46a0bc_52 : Rule := ⟨"镇人民政府（街道办事处）", .lawful, "依法", "加强对住宅小区业主大会成立和业主委员会选举、换届的组织指导"⟩
theorem rule_db966d46a0bc_52 (e : Evidence) :
    review check_db966d46a0bc_52 e = .met ↔ fulfilled check_db966d46a0bc_52 e :=
  met_iff check_db966d46a0bc_52 e
example : tests check_db966d46a0bc_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第七十二条（节选）　对社会治理工作成绩突出的单位和个人，市、县级市、区人民政府及其有关部门应当依照规定予以表扬、奖励。
行动与明示依据核对
-/
def check_db966d46a0bc_72 : Rule := ⟨"对社会治理工作成绩突出的单位和个人，市、县级市、区人民政府及其有关部门", .reference, "依照规定", "予以表扬、奖励"⟩
theorem rule_db966d46a0bc_72 (e : Evidence) :
    review check_db966d46a0bc_72 e = .met ↔ fulfilled check_db966d46a0bc_72 e :=
  met_iff check_db966d46a0bc_72 e
example : tests check_db966d46a0bc_72 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第四条（节选）　市、县级市、区人民政府应当全面推进社区戒毒康复工作，
办理程度核对
-/
def check_53e35a4c877b_4 : Rule := ⟨"市、县级市、区人民政府", .quality, "全面", "推进社区戒毒康复工作"⟩
theorem rule_53e35a4c877b_4 (e : Evidence) :
    review check_53e35a4c877b_4 e = .met ↔ fulfilled check_53e35a4c877b_4 e :=
  met_iff check_53e35a4c877b_4 e
example : tests check_53e35a4c877b_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二十五条（节选）　市人民政府应当合理确定并适时调整新菜地开发建设基金拨付标准。
办理程度核对
-/
def check_94962c93f18d_25 : Rule := ⟨"市人民政府", .quality, "合理", "确定并适时调整新菜地开发建设基金拨付标准"⟩
theorem rule_94962c93f18d_25 (e : Evidence) :
    review check_94962c93f18d_25 e = .met ↔ fulfilled check_94962c93f18d_25 e :=
  met_iff check_94962c93f18d_25 e
example : tests check_94962c93f18d_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十条（节选）　现有道路的车路协同基础设施建设，应当根据车联网基础设施建设年度计划组织推进。
行动与明示依据核对
-/
def check_1449a441bb63_10 : Rule := ⟨"现有道路的车路协同基础设施建设，", .reference, "根据车联网基础设施建设年度计划", "组织推进"⟩
theorem rule_1449a441bb63_10 (e : Evidence) :
    review check_1449a441bb63_10 e = .met ↔ fulfilled check_1449a441bb63_10 e :=
  met_iff check_1449a441bb63_10 e
example : tests check_1449a441bb63_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
