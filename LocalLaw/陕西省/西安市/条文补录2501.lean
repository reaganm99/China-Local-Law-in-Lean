import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十九条（节选）　丰镐遗址、阿房宫遗址、汉长安城遗址、隋大兴唐长安城遗址（含大明宫遗址）等列入国家大遗址保护项目库的遗址、遗址群，应当依法维护遗址遗迹的真实性、完整性，
行动合法性核对
-/
def check_d27836e9ba4b_19 : Rule := ⟨"丰镐遗址、阿房宫遗址、汉长安城遗址、隋大兴唐长安城遗址（含大明宫遗址）等列入国家大遗址保护项目库的遗址、遗址群，", .lawful, "依法", "维护遗址遗迹的真实性、完整性"⟩
theorem rule_d27836e9ba4b_19 (e : Evidence) :
    review check_d27836e9ba4b_19 e = .met ↔ fulfilled check_d27836e9ba4b_19 e :=
  met_iff check_d27836e9ba4b_19 e
example : tests check_d27836e9ba4b_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第十三条（节选）　保护范围内应当严格控制文化旅游设施和管理用房数量，
办理程度核对
-/
def check_277ff1d04d15_13 : Rule := ⟨"保护范围内", .quality, "严格", "控制文化旅游设施和管理用房数量"⟩
theorem rule_277ff1d04d15_13 (e : Evidence) :
    review check_277ff1d04d15_13 e = .met ↔ fulfilled check_277ff1d04d15_13 e :=
  met_iff check_277ff1d04d15_13 e
example : tests check_277ff1d04d15_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第六条（节选）　市、区县人民政府和开发区管理委员会应当逐步建立健全多元化的不可移动文物保护资金投融资机制，
办理程度核对
-/
def check_01dfc3440344_6 : Rule := ⟨"市、区县人民政府和开发区管理委员会", .quality, "逐步", "建立健全多元化的不可移动文物保护资金投融资机制"⟩
theorem rule_01dfc3440344_6 (e : Evidence) :
    review check_01dfc3440344_6 e = .met ↔ fulfilled check_01dfc3440344_6 e :=
  met_iff check_01dfc3440344_6 e
example : tests check_01dfc3440344_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十六条（节选）　市教育行政部门和教育督导机构，应当依法对中等职业教育机构的管理水平和教育质量进行督导、评估和考核。
行动合法性核对
-/
def check_ab9b3469abc2_16 : Rule := ⟨"市教育行政部门和教育督导机构，", .lawful, "依法", "对中等职业教育机构的管理水平和教育质量进行督导、评估和考核"⟩
theorem rule_ab9b3469abc2_16 (e : Evidence) :
    review check_ab9b3469abc2_16 e = .met ↔ fulfilled check_ab9b3469abc2_16 e :=
  met_iff check_ab9b3469abc2_16 e
example : tests check_ab9b3469abc2_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第六条（节选）　职工应当依法行使民主权利，
行动合法性核对
-/
def check_fbb1087d55a0_6 : Rule := ⟨"职工", .lawful, "依法", "行使民主权利"⟩
theorem rule_fbb1087d55a0_6 (e : Evidence) :
    review check_fbb1087d55a0_6 e = .met ↔ fulfilled check_fbb1087d55a0_6 e :=
  met_iff check_fbb1087d55a0_6 e
example : tests check_fbb1087d55a0_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十一条（节选）　公司制企业的董事会、监事会，应当依照公司法规定设立职工董事和职工监事。
行动与明示依据核对
-/
def check_fbb1087d55a0_41 : Rule := ⟨"公司制企业的董事会、监事会，", .reference, "依照公司法规定", "设立职工董事和职工监事"⟩
theorem rule_fbb1087d55a0_41 (e : Evidence) :
    review check_fbb1087d55a0_41 e = .met ↔ fulfilled check_fbb1087d55a0_41 e :=
  met_iff check_fbb1087d55a0_41 e
example : tests check_fbb1087d55a0_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十三条（节选）　单位和在职职工个人，应当按规定缴存住房公积金。
行动与明示依据核对
-/
def check_aa3fb0c3dd9d_13 : Rule := ⟨"单位和在职职工个人，", .reference, "按规定", "缴存住房公积金"⟩
theorem rule_aa3fb0c3dd9d_13 (e : Evidence) :
    review check_aa3fb0c3dd9d_13 e = .met ↔ fulfilled check_aa3fb0c3dd9d_13 e :=
  met_iff check_aa3fb0c3dd9d_13 e
example : tests check_aa3fb0c3dd9d_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十条（节选）　被检查单位应当积极配合并如实提供相关资料。
办理程度核对
-/
def check_aa3fb0c3dd9d_40 : Rule := ⟨"被检查单位", .quality, "积极", "配合并如实提供相关资料"⟩
theorem rule_aa3fb0c3dd9d_40 (e : Evidence) :
    review check_aa3fb0c3dd9d_40 e = .met ↔ fulfilled check_aa3fb0c3dd9d_40 e :=
  met_iff check_aa3fb0c3dd9d_40 e
example : tests check_aa3fb0c3dd9d_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十五条（节选）　市、区县应当依法设立消费者协会，
行动合法性核对
-/
def check_7193f0a2cdcc_25 : Rule := ⟨"市、区县", .lawful, "依法", "设立消费者协会"⟩
theorem rule_7193f0a2cdcc_25 (e : Evidence) :
    review check_7193f0a2cdcc_25 e = .met ↔ fulfilled check_7193f0a2cdcc_25 e :=
  met_iff check_7193f0a2cdcc_25 e
example : tests check_7193f0a2cdcc_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第八条（节选）　新闻媒体应当积极开展尊重、关心、帮助老年人的宣传教育活动，
办理程度核对
-/
def check_9d9c457ca49c_8 : Rule := ⟨"新闻媒体", .quality, "积极", "开展尊重、关心、帮助老年人的宣传教育活动"⟩
theorem rule_9d9c457ca49c_8 (e : Evidence) :
    review check_9d9c457ca49c_8 e = .met ↔ fulfilled check_9d9c457ca49c_8 e :=
  met_iff check_9d9c457ca49c_8 e
example : tests check_9d9c457ca49c_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十条（节选）　市、区县人民政府应当逐步开展长期护理保障工作，
办理程度核对
-/
def check_9d9c457ca49c_50 : Rule := ⟨"市、区县人民政府", .quality, "逐步", "开展长期护理保障工作"⟩
theorem rule_9d9c457ca49c_50 (e : Evidence) :
    review check_9d9c457ca49c_50 e = .met ↔ fulfilled check_9d9c457ca49c_50 e :=
  met_iff check_9d9c457ca49c_50 e
example : tests check_9d9c457ca49c_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十四条（节选）　机关、人民团体、国有企业事业单位应当严格执行公务接待、培训、会议、出差等公务活动用餐管理规定，
办理程度核对
-/
def check_c8d13dc5f9ba_14 : Rule := ⟨"机关、人民团体、国有企业事业单位", .quality, "严格", "执行公务接待、培训、会议、出差等公务活动用餐管理规定"⟩
theorem rule_c8d13dc5f9ba_14 (e : Evidence) :
    review check_c8d13dc5f9ba_14 e = .met ↔ fulfilled check_c8d13dc5f9ba_14 e :=
  met_iff check_c8d13dc5f9ba_14 e
example : tests check_c8d13dc5f9ba_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十八条（节选）　市、区县人民代表大会常务委员会应当依法开展反餐饮浪费方面的执法检查，
行动合法性核对
-/
def check_c8d13dc5f9ba_28 : Rule := ⟨"市、区县人民代表大会常务委员会", .lawful, "依法", "开展反餐饮浪费方面的执法检查"⟩
theorem rule_c8d13dc5f9ba_28 (e : Evidence) :
    review check_c8d13dc5f9ba_28 e = .met ↔ fulfilled check_c8d13dc5f9ba_28 e :=
  met_iff check_c8d13dc5f9ba_28 e
example : tests check_c8d13dc5f9ba_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十一条（节选）　编制立法规划和立法计划应当认真研究代表议案和建议，
办理程度核对
-/
def check_3c64ec771c33_11 : Rule := ⟨"编制立法规划和立法计划", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_3c64ec771c33_11 (e : Evidence) :
    review check_3c64ec771c33_11 e = .met ↔ fulfilled check_3c64ec771c33_11 e :=
  met_iff check_3c64ec771c33_11 e
example : tests check_3c64ec771c33_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十五条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_3c64ec771c33_15 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_3c64ec771c33_15 (e : Evidence) :
    review check_3c64ec771c33_15 e = .met ↔ fulfilled check_3c64ec771c33_15 e :=
  met_iff check_3c64ec771c33_15 e
example : tests check_3c64ec771c33_15 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十九条（节选）　城市建成区内架空的高压电力、路灯照明、通信、广播电视等管线应当逐步改造为地下敷设。
办理程度核对
-/
def check_c9ea1e6622f2_39 : Rule := ⟨"城市建成区内架空的高压电力、路灯照明、通信、广播电视等管线", .quality, "逐步", "改造为地下敷设"⟩
theorem rule_c9ea1e6622f2_39 (e : Evidence) :
    review check_c9ea1e6622f2_39 e = .met ↔ fulfilled check_c9ea1e6622f2_39 e :=
  met_iff check_c9ea1e6622f2_39 e
example : tests check_c9ea1e6622f2_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二十八条（节选）　水行政主管部门、卫生健康行政部门应当按各自的职责对城市供水全过程进行水质监测和检查，
行动与明示依据核对
-/
def check_ae05c865e4a8_28 : Rule := ⟨"水行政主管部门、卫生健康行政部门", .reference, "按各自的职责", "对城市供水全过程进行水质监测和检查"⟩
theorem rule_ae05c865e4a8_28 (e : Evidence) :
    review check_ae05c865e4a8_28 e = .met ↔ fulfilled check_ae05c865e4a8_28 e :=
  met_iff check_ae05c865e4a8_28 e
example : tests check_ae05c865e4a8_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第五条（节选）　发改、资源规划、住建、市场监管、财政、交通、水行政、文物、生态环境、农业等部门，应当按照各自职责做好城市绿化工作。
行动与明示依据核对
-/
def check_b6800c02fabb_5 : Rule := ⟨"发改、资源规划、住建、市场监管、财政、交通、水行政、文物、生态环境、农业等部门，", .reference, "按照各自职责", "做好城市绿化工作"⟩
theorem rule_b6800c02fabb_5 (e : Evidence) :
    review check_b6800c02fabb_5 e = .met ↔ fulfilled check_b6800c02fabb_5 e :=
  met_iff check_b6800c02fabb_5 e
example : tests check_b6800c02fabb_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十二条（节选）　半年内未开工建设的建设工程项目用地，土地使用权人和建设单位应当按照城市管理部门的要求实施临时绿化。
行动与明示依据核对
-/
def check_b6800c02fabb_22 : Rule := ⟨"半年内未开工建设的建设工程项目用地，土地使用权人和建设单位", .reference, "按照城市管理部门的要求", "实施临时绿化"⟩
theorem rule_b6800c02fabb_22 (e : Evidence) :
    review check_b6800c02fabb_22 e = .met ↔ fulfilled check_b6800c02fabb_22 e :=
  met_iff check_b6800c02fabb_22 e
example : tests check_b6800c02fabb_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第六条（节选）　机关、团体、企业、事业等单位，村民委员会、居民委员会应当依法加强消防安全宣传教育，
行动合法性核对
-/
def check_077758eb21d3_6 : Rule := ⟨"机关、团体、企业、事业等单位，村民委员会、居民委员会", .lawful, "依法", "加强消防安全宣传教育"⟩
theorem rule_077758eb21d3_6 (e : Evidence) :
    review check_077758eb21d3_6 e = .met ↔ fulfilled check_077758eb21d3_6 e :=
  met_iff check_077758eb21d3_6 e
example : tests check_077758eb21d3_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十三条（节选）　建设单位应当优先使用工程建设中产生的可现场回收利用的建筑垃圾；
行动优先性核对
-/
def check_d115a318d2bd_33 : Rule := ⟨"建设单位", .priority, "优先", "使用工程建设中产生的可现场回收利用的建筑垃圾"⟩
theorem rule_d115a318d2bd_33 (e : Evidence) :
    review check_d115a318d2bd_33 e = .met ↔ fulfilled check_d115a318d2bd_33 e :=
  met_iff check_d115a318d2bd_33 e
example : tests check_d115a318d2bd_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十五条（节选）　市城市管理部门在建筑垃圾的处置过程中，对建筑垃圾综合利用企业的生产需求应当优先予以安排。
行动优先性核对
-/
def check_d115a318d2bd_35 : Rule := ⟨"市城市管理部门在建筑垃圾的处置过程中，对建筑垃圾综合利用企业的生产需求", .priority, "优先", "予以安排"⟩
theorem rule_d115a318d2bd_35 (e : Evidence) :
    review check_d115a318d2bd_35 e = .met ↔ fulfilled check_d115a318d2bd_35 e :=
  met_iff check_d115a318d2bd_35 e
example : tests check_d115a318d2bd_35 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十八条（节选）　城市建成区内的拆除工程，应当逐步采取全封闭作业。
办理程度核对
-/
def check_725e4391ea74_28 : Rule := ⟨"城市建成区内的拆除工程，", .quality, "逐步", "采取全封闭作业"⟩
theorem rule_725e4391ea74_28 (e : Evidence) :
    review check_725e4391ea74_28 e = .met ↔ fulfilled check_725e4391ea74_28 e :=
  met_iff check_725e4391ea74_28 e
example : tests check_725e4391ea74_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十六条（节选）　用煤企业自用煤炭应当逐步实行全密闭储存。
办理程度核对
-/
def check_725e4391ea74_36 : Rule := ⟨"用煤企业自用煤炭", .quality, "逐步", "实行全密闭储存"⟩
theorem rule_725e4391ea74_36 (e : Evidence) :
    review check_725e4391ea74_36 e = .met ↔ fulfilled check_725e4391ea74_36 e :=
  met_iff check_725e4391ea74_36 e
example : tests check_725e4391ea74_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第七条（节选）　企业事业单位、社会团体、其他组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_b941546247ee_7 : Rule := ⟨"企业事业单位、社会团体、其他组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_b941546247ee_7 (e : Evidence) :
    review check_b941546247ee_7 e = .met ↔ fulfilled check_b941546247ee_7 e :=
  met_iff check_b941546247ee_7 e
example : tests check_b941546247ee_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十三条（节选）　对记录的不文明行为信息，有关部门和单位应当依法纳入本市公共信用信息平台。
行动合法性核对
-/
def check_b941546247ee_43 : Rule := ⟨"对记录的不文明行为信息，有关部门和单位", .lawful, "依法", "纳入本市公共信用信息平台"⟩
theorem rule_b941546247ee_43 (e : Evidence) :
    review check_b941546247ee_43 e = .met ↔ fulfilled check_b941546247ee_43 e :=
  met_iff check_b941546247ee_43 e
example : tests check_b941546247ee_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七十条（节选）　旅游者应当依法维护权益，
行动合法性核对
-/
def check_14146639e4df_70 : Rule := ⟨"旅游者", .lawful, "依法", "维护权益"⟩
theorem rule_14146639e4df_70 (e : Evidence) :
    review check_14146639e4df_70 e = .met ↔ fulfilled check_14146639e4df_70 e :=
  met_iff check_14146639e4df_70 e
example : tests check_14146639e4df_70 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十八条（节选）　停车场建设应当依法遵循基本建设程序。
行动合法性核对
-/
def check_e298ba20766e_18 : Rule := ⟨"停车场建设", .lawful, "依法", "遵循基本建设程序"⟩
theorem rule_e298ba20766e_18 (e : Evidence) :
    review check_e298ba20766e_18 e = .met ↔ fulfilled check_e298ba20766e_18 e :=
  met_iff check_e298ba20766e_18 e
example : tests check_e298ba20766e_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十五条（节选）　道路路内停车泊位的设置应当严格控制、逐步缩减，
办理程度核对
-/
def check_e298ba20766e_25 : Rule := ⟨"道路路内停车泊位的设置", .quality, "严格", "控制、逐步缩减"⟩
theorem rule_e298ba20766e_25 (e : Evidence) :
    review check_e298ba20766e_25 e = .met ↔ fulfilled check_e298ba20766e_25 e :=
  met_iff check_e298ba20766e_25 e
example : tests check_e298ba20766e_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十四条（节选）　利用公共停车场进行经营活动的，经营单位应当依法办理营业执照、税务等相关手续。
行动合法性核对
-/
def check_e298ba20766e_34 : Rule := ⟨"利用公共停车场进行经营活动的，经营单位", .lawful, "依法", "办理营业执照、税务等相关手续"⟩
theorem rule_e298ba20766e_34 (e : Evidence) :
    review check_e298ba20766e_34 e = .met ↔ fulfilled check_e298ba20766e_34 e :=
  met_iff check_e298ba20766e_34 e
example : tests check_e298ba20766e_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十八条（节选）　公共停车场、专用停车场出入口应当按照相关标准设置候车通道，
行动与明示依据核对
-/
def check_e298ba20766e_38 : Rule := ⟨"公共停车场、专用停车场出入口", .reference, "按照相关标准", "设置候车通道"⟩
theorem rule_e298ba20766e_38 (e : Evidence) :
    review check_e298ba20766e_38 e = .met ↔ fulfilled check_e298ba20766e_38 e :=
  met_iff check_e298ba20766e_38 e
example : tests check_e298ba20766e_38 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十一条（节选）　公务车辆、保障城市运行及管理的车辆和大型场站内的非道路移动机械应当优先使用节能环保型和清洁能源型，
行动优先性核对
-/
def check_ae33cec9d551_21 : Rule := ⟨"公务车辆、保障城市运行及管理的车辆和大型场站内的非道路移动机械", .priority, "优先", "使用节能环保型和清洁能源型"⟩
theorem rule_ae33cec9d551_21 (e : Evidence) :
    review check_ae33cec9d551_21 e = .met ↔ fulfilled check_ae33cec9d551_21 e :=
  met_iff check_ae33cec9d551_21 e
example : tests check_ae33cec9d551_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十四条（节选）　既有民用建筑节能改造应当严格落实消防安全措施。
办理程度核对
-/
def check_954c46650cc6_34 : Rule := ⟨"既有民用建筑节能改造", .quality, "严格", "落实消防安全措施"⟩
theorem rule_954c46650cc6_34 (e : Evidence) :
    review check_954c46650cc6_34 e = .met ↔ fulfilled check_954c46650cc6_34 e :=
  met_iff check_954c46650cc6_34 e
example : tests check_954c46650cc6_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十七条（节选）　绿色建筑项目的规划设计方案，应当按照绿色建筑的相关标准进行编制和审查。
行动与明示依据核对
-/
def check_954c46650cc6_37 : Rule := ⟨"绿色建筑项目的规划设计方案，", .reference, "按照绿色建筑的相关标准", "进行编制和审查"⟩
theorem rule_954c46650cc6_37 (e : Evidence) :
    review check_954c46650cc6_37 e = .met ↔ fulfilled check_954c46650cc6_37 e :=
  met_iff check_954c46650cc6_37 e
example : tests check_954c46650cc6_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十五条（节选）　市、区、县气象主管机构应当根据防御气象灾害的需要建立跨部门的联合监测网，
行动与明示依据核对
-/
def check_d54a50f9525d_15 : Rule := ⟨"市、区、县气象主管机构", .reference, "根据防御气象灾害的需要", "建立跨部门的联合监测网"⟩
theorem rule_d54a50f9525d_15 (e : Evidence) :
    review check_d54a50f9525d_15 e = .met ↔ fulfilled check_d54a50f9525d_15 e :=
  met_iff check_d54a50f9525d_15 e
example : tests check_d54a50f9525d_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第六条（节选）　市、区县人民政府应当依法设立湿地保护管理机构，
行动合法性核对
-/
def check_216763adea20_6 : Rule := ⟨"市、区县人民政府", .lawful, "依法", "设立湿地保护管理机构"⟩
theorem rule_216763adea20_6 (e : Evidence) :
    review check_216763adea20_6 e = .met ↔ fulfilled check_216763adea20_6 e :=
  met_iff check_216763adea20_6 e
example : tests check_216763adea20_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第三十条（节选）　扣押、收缴物品应当依照规定办理相关手续，
行动与明示依据核对
-/
def check_89ac5b2ca3da_30 : Rule := ⟨"扣押、收缴物品", .reference, "依照规定", "办理相关手续"⟩
theorem rule_89ac5b2ca3da_30 (e : Evidence) :
    review check_89ac5b2ca3da_30 e = .met ↔ fulfilled check_89ac5b2ca3da_30 e :=
  met_iff check_89ac5b2ca3da_30 e
example : tests check_89ac5b2ca3da_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第九条（节选）　产生生活垃圾的单位、家庭和个人应当按规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_bd90f033091b_9 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .reference, "按规定", "缴纳生活垃圾处理费"⟩
theorem rule_bd90f033091b_9 (e : Evidence) :
    review check_bd90f033091b_9 e = .met ↔ fulfilled check_bd90f033091b_9 e :=
  met_iff check_bd90f033091b_9 e
example : tests check_bd90f033091b_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十一条（节选）　机场、火车站、长途汽车站、体育场馆、风景旅游区、矿山及其他容易发生灾害性、突发性事件的单位，应当按规定建立专业性、群众性的救助组织，
行动与明示依据核对
-/
def check_c93f040a9dc9_11 : Rule := ⟨"机场、火车站、长途汽车站、体育场馆、风景旅游区、矿山及其他容易发生灾害性、突发性事件的单位，", .reference, "按规定", "建立专业性、群众性的救助组织"⟩
theorem rule_c93f040a9dc9_11 (e : Evidence) :
    review check_c93f040a9dc9_11 e = .met ↔ fulfilled check_c93f040a9dc9_11 e :=
  met_iff check_c93f040a9dc9_11 e
example : tests check_c93f040a9dc9_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十五条（节选）　急救中心应当按规定做好急救医疗资料的登记、汇总、统计、保管和上报工作。
行动与明示依据核对
-/
def check_c93f040a9dc9_15 : Rule := ⟨"急救中心", .reference, "按规定", "做好急救医疗资料的登记、汇总、统计、保管和上报工作"⟩
theorem rule_c93f040a9dc9_15 (e : Evidence) :
    review check_c93f040a9dc9_15 e = .met ↔ fulfilled check_c93f040a9dc9_15 e :=
  met_iff check_c93f040a9dc9_15 e
example : tests check_c93f040a9dc9_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十二条（节选）　市人民政府应当依法提出建设控制地带内开发建设活动的具体限制要求。
行动合法性核对
-/
def check_d3c2dd0ec7f5_32 : Rule := ⟨"市人民政府", .lawful, "依法", "提出建设控制地带内开发建设活动的具体限制要求"⟩
theorem rule_d3c2dd0ec7f5_32 (e : Evidence) :
    review check_d3c2dd0ec7f5_32 e = .met ↔ fulfilled check_d3c2dd0ec7f5_32 e :=
  met_iff check_d3c2dd0ec7f5_32 e
example : tests check_d3c2dd0ec7f5_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十条（节选）　秦岭范围和建设控制地带内的生产、生活和开发建设活动应当严格执行法律法规和市人民政府对开发建设活动的具体限制要求，
办理程度核对
-/
def check_d3c2dd0ec7f5_40 : Rule := ⟨"秦岭范围和建设控制地带内的生产、生活和开发建设活动", .quality, "严格", "执行法律法规和市人民政府对开发建设活动的具体限制要求"⟩
theorem rule_d3c2dd0ec7f5_40 (e : Evidence) :
    review check_d3c2dd0ec7f5_40 e = .met ↔ fulfilled check_d3c2dd0ec7f5_40 e :=
  met_iff check_d3c2dd0ec7f5_40 e
example : tests check_d3c2dd0ec7f5_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十条（节选）　秦岭范围内的旅游景区，应当科学确定游览线路，
办理程度核对
-/
def check_d3c2dd0ec7f5_70 : Rule := ⟨"秦岭范围内的旅游景区，", .quality, "科学", "确定游览线路"⟩
theorem rule_d3c2dd0ec7f5_70 (e : Evidence) :
    review check_d3c2dd0ec7f5_70 e = .met ↔ fulfilled check_d3c2dd0ec7f5_70 e :=
  met_iff check_d3c2dd0ec7f5_70 e
example : tests check_d3c2dd0ec7f5_70 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十二条（节选）　秦岭范围内的村镇、旅游景区、农家乐、民宿及其他有关单位应当优先选用电能、太阳能、天然气、液化气、沼气等清洁能源。
行动优先性核对
-/
def check_d3c2dd0ec7f5_72 : Rule := ⟨"秦岭范围内的村镇、旅游景区、农家乐、民宿及其他有关单位", .priority, "优先", "选用电能、太阳能、天然气、液化气、沼气等清洁能源"⟩
theorem rule_d3c2dd0ec7f5_72 (e : Evidence) :
    review check_d3c2dd0ec7f5_72 e = .met ↔ fulfilled check_d3c2dd0ec7f5_72 e :=
  met_iff check_d3c2dd0ec7f5_72 e
example : tests check_d3c2dd0ec7f5_72 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十六条（节选）　股份合作制企业终止，应当依法进行清算，
行动合法性核对
-/
def check_76c98eb6d021_36 : Rule := ⟨"股份合作制企业终止，", .lawful, "依法", "进行清算"⟩
theorem rule_76c98eb6d021_36 (e : Evidence) :
    review check_76c98eb6d021_36 e = .met ↔ fulfilled check_76c98eb6d021_36 e :=
  met_iff check_76c98eb6d021_36 e
example : tests check_76c98eb6d021_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十二条（节选）　宾馆、游泳场馆、洗车场所、洗浴场所、室外人工滑雪场等高耗水服务行业，应当严格落实用水总量控制要求。
办理程度核对
-/
def check_4cd559c5f47e_32 : Rule := ⟨"宾馆、游泳场馆、洗车场所、洗浴场所、室外人工滑雪场等高耗水服务行业，", .quality, "严格", "落实用水总量控制要求"⟩
theorem rule_4cd559c5f47e_32 (e : Evidence) :
    review check_4cd559c5f47e_32 e = .met ↔ fulfilled check_4cd559c5f47e_32 e :=
  met_iff check_4cd559c5f47e_32 e
example : tests check_4cd559c5f47e_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第三十四条（节选）　城市绿化、道路清扫、车辆清洁、建筑施工以及生态景观等用水，应当优先使用符合标准的再生水。
行动优先性核对
-/
def check_4cd559c5f47e_34 : Rule := ⟨"城市绿化、道路清扫、车辆清洁、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准的再生水"⟩
theorem rule_4cd559c5f47e_34 (e : Evidence) :
    review check_4cd559c5f47e_34 e = .met ↔ fulfilled check_4cd559c5f47e_34 e :=
  met_iff check_4cd559c5f47e_34 e
example : tests check_4cd559c5f47e_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
