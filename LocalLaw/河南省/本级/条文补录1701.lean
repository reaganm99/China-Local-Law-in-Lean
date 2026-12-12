import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第四条（节选）　县级以上人民政府应当加强对人工影响天气工作的领导和协调，
加强工作
-/
def check_8d38401746cb_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对人工影响天气工作的领导和协调"⟩
theorem rule_8d38401746cb_4 (e : Evidence) :
    review check_8d38401746cb_4 e = .missing ↔ gap check_8d38401746cb_4 e :=
  gap_iff check_8d38401746cb_4 e
example : tests check_8d38401746cb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十七条（节选）　省人大常委会应当加强对重大事项决议、决定贯彻执行情况的监督检查。
加强工作
-/
def check_3f32698cdd79_17 : Rule := ⟨"省人大常委会", .strengthen, "对重大事项决议、决定贯彻执行情况的监督检查"⟩
theorem rule_3f32698cdd79_17 (e : Evidence) :
    review check_3f32698cdd79_17 e = .missing ↔ gap check_3f32698cdd79_17 e :=
  gap_iff check_3f32698cdd79_17 e
example : tests check_3f32698cdd79_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十五条（节选）　人民检察院应当加强对涉及经营主体刑事、民事、行政诉讼活动的监督，
加强工作
-/
def check_691b26ad3739_75 : Rule := ⟨"人民检察院", .strengthen, "对涉及经营主体刑事、民事、行政诉讼活动的监督"⟩
theorem rule_691b26ad3739_75 (e : Evidence) :
    review check_691b26ad3739_75 e = .missing ↔ gap check_691b26ad3739_75 e :=
  gap_iff check_691b26ad3739_75 e
example : tests check_691b26ad3739_75 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第十九条（节选）　教育、体育行政部门应当加强对学校体育工作的管理、监督和指导。
加强工作
-/
def check_4568346432a9_19 : Rule := ⟨"教育、体育行政部门", .strengthen, "对学校体育工作的管理、监督和指导"⟩
theorem rule_4568346432a9_19 (e : Evidence) :
    review check_4568346432a9_19 e = .missing ↔ gap check_4568346432a9_19 e :=
  gap_iff check_4568346432a9_19 e
example : tests check_4568346432a9_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十条（节选）　教育、体育和卫生行政部门应当加强对学生体质的监测。
加强工作
-/
def check_4568346432a9_20 : Rule := ⟨"教育、体育和卫生行政部门", .strengthen, "对学生体质的监测"⟩
theorem rule_4568346432a9_20 (e : Evidence) :
    review check_4568346432a9_20 e = .missing ↔ gap check_4568346432a9_20 e :=
  gap_iff check_4568346432a9_20 e
example : tests check_4568346432a9_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十三条（节选）　学校应当开展适合学生特点的多种形式的体育活动，
开展活动
-/
def check_4568346432a9_23 : Rule := ⟨"学校", .conduct, "适合学生特点的多种形式的体育活动"⟩
theorem rule_4568346432a9_23 (e : Evidence) :
    review check_4568346432a9_23 e = .missing ↔ gap check_4568346432a9_23 e :=
  gap_iff check_4568346432a9_23 e
example : tests check_4568346432a9_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十五条（节选）　教育、体育行政部门应当加强对体育教师的培养和培训工作。
加强工作
-/
def check_4568346432a9_25 : Rule := ⟨"教育、体育行政部门", .strengthen, "对体育教师的培养和培训工作"⟩
theorem rule_4568346432a9_25 (e : Evidence) :
    review check_4568346432a9_25 e = .missing ↔ gap check_4568346432a9_25 e :=
  gap_iff check_4568346432a9_25 e
example : tests check_4568346432a9_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第四条（节选）　信阳市人民政府应当加强南湾水库饮用水水源保护工作，
加强工作
-/
def check_396681e8ad0c_4 : Rule := ⟨"信阳市人民政府", .strengthen, "南湾水库饮用水水源保护工作"⟩
theorem rule_396681e8ad0c_4 (e : Evidence) :
    review check_396681e8ad0c_4 e = .missing ↔ gap check_396681e8ad0c_4 e :=
  gap_iff check_396681e8ad0c_4 e
example : tests check_396681e8ad0c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五条（节选）　县级以上人民政府应当加强对养老服务工作的领导，
加强工作
-/
def check_6c7ad6bbc85f_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对养老服务工作的领导"⟩
theorem rule_6c7ad6bbc85f_5 (e : Evidence) :
    review check_6c7ad6bbc85f_5 e = .missing ↔ gap check_6c7ad6bbc85f_5 e :=
  gap_iff check_6c7ad6bbc85f_5 e
example : tests check_6c7ad6bbc85f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三十三条（节选）　港口所在地设区的市、县级人民政府应当组织交通运输、城市管理、生态环境、水行政、住房城乡建设等部门，
组织活动
-/
def check_35f68b6191dd_33 : Rule := ⟨"港口所在地设区的市、县级人民政府", .organize, "交通运输、城市管理、生态环境、水行政、住房城乡建设等部门"⟩
theorem rule_35f68b6191dd_33 (e : Evidence) :
    review check_35f68b6191dd_33 e = .missing ↔ gap check_35f68b6191dd_33 e :=
  gap_iff check_35f68b6191dd_33 e
example : tests check_35f68b6191dd_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第三十八条（节选）　县级以上人民政府应当加强丹江口库区消落区的生态修复和监管，
加强工作
-/
def check_8c4887704ab6_38 : Rule := ⟨"县级以上人民政府", .strengthen, "丹江口库区消落区的生态修复和监管"⟩
theorem rule_8c4887704ab6_38 (e : Evidence) :
    review check_8c4887704ab6_38 e = .missing ↔ gap check_8c4887704ab6_38 e :=
  gap_iff check_8c4887704ab6_38 e
example : tests check_8c4887704ab6_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十五条（节选）　专项规划、区域规划编制部门应当组织对专项规划、区域规划实施情况进行中期评估、总结评估，
组织活动
-/
def check_d8803f276de1_35 : Rule := ⟨"专项规划、区域规划编制部门", .organize, "对专项规划、区域规划实施情况进行中期评估、总结评估"⟩
theorem rule_d8803f276de1_35 (e : Evidence) :
    review check_d8803f276de1_35 e = .missing ↔ gap check_d8803f276de1_35 e :=
  gap_iff check_d8803f276de1_35 e
example : tests check_d8803f276de1_35 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第六条（节选）　人大常委会应当加强规范性文件备案审查工作的组织领导、制度和能力建设、信息化建设，
加强工作
-/
def check_d76a9909748f_6 : Rule := ⟨"人大常委会", .strengthen, "规范性文件备案审查工作的组织领导、制度和能力建设、信息化建设"⟩
theorem rule_d76a9909748f_6 (e : Evidence) :
    review check_d76a9909748f_6 e = .missing ↔ gap check_d76a9909748f_6 e :=
  gap_iff check_d76a9909748f_6 e
example : tests check_d76a9909748f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第八条（节选）　人大常委会备案审查工作机构应当加强对下级人大常委会备案审查工作的指导。
加强工作
-/
def check_d76a9909748f_8 : Rule := ⟨"人大常委会备案审查工作机构", .strengthen, "对下级人大常委会备案审查工作的指导"⟩
theorem rule_d76a9909748f_8 (e : Evidence) :
    review check_d76a9909748f_8 e = .missing ↔ gap check_d76a9909748f_8 e :=
  gap_iff check_d76a9909748f_8 e
example : tests check_d76a9909748f_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第八条（节选）　各级人民政府及其有关部门、基层群众性自治组织应当加强土壤污染防治宣传教育，
加强工作
-/
def check_e299141fd178_8 : Rule := ⟨"各级人民政府及其有关部门、基层群众性自治组织", .strengthen, "土壤污染防治宣传教育"⟩
theorem rule_e299141fd178_8 (e : Evidence) :
    review check_e299141fd178_8 e = .missing ↔ gap check_e299141fd178_8 e :=
  gap_iff check_e299141fd178_8 e
example : tests check_e299141fd178_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十六条（节选）　县级以上人民政府城镇排水与污水处理主管部门应当加强对排放口设置以及预处理设施建设运行和水质、水量检测设施建设的指导和监督；
加强工作
-/
def check_3cca5c803ff5_16 : Rule := ⟨"县级以上人民政府城镇排水与污水处理主管部门", .strengthen, "对排放口设置以及预处理设施建设运行和水质、水量检测设施建设的指导和监督"⟩
theorem rule_3cca5c803ff5_16 (e : Evidence) :
    review check_3cca5c803ff5_16 e = .missing ↔ gap check_3cca5c803ff5_16 e :=
  gap_iff check_3cca5c803ff5_16 e
example : tests check_3cca5c803ff5_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十八条（节选）　市、县级人民政府城镇排水与污水处理主管部门应当组织城镇排水设施普查检测，
组织活动
-/
def check_3cca5c803ff5_28 : Rule := ⟨"市、县级人民政府城镇排水与污水处理主管部门", .organize, "城镇排水设施普查检测"⟩
theorem rule_3cca5c803ff5_28 (e : Evidence) :
    review check_3cca5c803ff5_28 e = .missing ↔ gap check_3cca5c803ff5_28 e :=
  gap_iff check_3cca5c803ff5_28 e
example : tests check_3cca5c803ff5_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十四条（节选）　排污单位应当加强大气污染物排放精细化管理，
加强工作
-/
def check_770015c23e98_34 : Rule := ⟨"排污单位", .strengthen, "大气污染物排放精细化管理"⟩
theorem rule_770015c23e98_34 (e : Evidence) :
    review check_770015c23e98_34 e = .missing ↔ gap check_770015c23e98_34 e :=
  gap_iff check_770015c23e98_34 e
example : tests check_770015c23e98_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第三十三条（节选）　人力资源社会保障部门、税务机关应当加强对社会保险服务机构、用人单位和个人遵守失业保险法律、法规情况的监督检查。
加强工作
-/
def check_7cb307de9bd4_33 : Rule := ⟨"人力资源社会保障部门、税务机关", .strengthen, "对社会保险服务机构、用人单位和个人遵守失业保险法律、法规情况的监督检查"⟩
theorem rule_7cb307de9bd4_33 (e : Evidence) :
    review check_7cb307de9bd4_33 e = .missing ↔ gap check_7cb307de9bd4_33 e :=
  gap_iff check_7cb307de9bd4_33 e
example : tests check_7cb307de9bd4_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十九条（节选）　省、安阳市人民政府和安阳殷墟保护管理机构应当加强对安阳殷墟、甲骨文价值的展示与宣传，
加强工作
-/
def check_76fb7f13717f_29 : Rule := ⟨"省、安阳市人民政府和安阳殷墟保护管理机构", .strengthen, "对安阳殷墟、甲骨文价值的展示与宣传"⟩
theorem rule_76fb7f13717f_29 (e : Evidence) :
    review check_76fb7f13717f_29 e = .missing ↔ gap check_76fb7f13717f_29 e :=
  gap_iff check_76fb7f13717f_29 e
example : tests check_76fb7f13717f_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十七条（节选）　上级人民代表大会常务委员会应当加强对开发区选举工作的指导与协助。
加强工作
-/
def check_e172c3ca7463_27 : Rule := ⟨"上级人民代表大会常务委员会", .strengthen, "对开发区选举工作的指导与协助"⟩
theorem rule_e172c3ca7463_27 (e : Evidence) :
    review check_e172c3ca7463_27 e = .missing ↔ gap check_e172c3ca7463_27 e :=
  gap_iff check_e172c3ca7463_27 e
example : tests check_e172c3ca7463_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第四条（节选）　乡镇人民政府应当加强对本行政区域内农产品生产、经营活动的指导，
加强工作
-/
def check_b94ffa642ef2_4 : Rule := ⟨"乡镇人民政府", .strengthen, "对本行政区域内农产品生产、经营活动的指导"⟩
theorem rule_b94ffa642ef2_4 (e : Evidence) :
    review check_b94ffa642ef2_4 e = .missing ↔ gap check_b94ffa642ef2_4 e :=
  gap_iff check_b94ffa642ef2_4 e
example : tests check_b94ffa642ef2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十五条（节选）　设区的市、县（市、区）人民政府应当组织开展社会稳定风险评估，
组织开展活动
-/
def check_c587b7d92cc5_35 : Rule := ⟨"设区的市、县（市、区）人民政府", .organizeConduct, "社会稳定风险评估"⟩
theorem rule_c587b7d92cc5_35 (e : Evidence) :
    review check_c587b7d92cc5_35 e = .missing ↔ gap check_c587b7d92cc5_35 e :=
  gap_iff check_c587b7d92cc5_35 e
example : tests check_c587b7d92cc5_35 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十七条（节选）　乡、镇人民政府应当组织编制本辖区内的乡规划、村庄规划，
组织活动
-/
def check_dfa23be1148e_17 : Rule := ⟨"乡、镇人民政府", .organize, "编制本辖区内的乡规划、村庄规划"⟩
theorem rule_dfa23be1148e_17 (e : Evidence) :
    review check_dfa23be1148e_17 e = .missing ↔ gap check_dfa23be1148e_17 e :=
  gap_iff check_dfa23be1148e_17 e
example : tests check_dfa23be1148e_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门应当加强对取水单位和个人的取水情况的监督检查，
加强工作
-/
def check_3241d34b8d9a_33 : Rule := ⟨"县级以上人民政府水行政主管部门", .strengthen, "对取水单位和个人的取水情况的监督检查"⟩
theorem rule_3241d34b8d9a_33 (e : Evidence) :
    review check_3241d34b8d9a_33 e = .missing ↔ gap check_3241d34b8d9a_33 e :=
  gap_iff check_3241d34b8d9a_33 e
example : tests check_3241d34b8d9a_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五十九条（节选）　黄河流域和黄河其他供水区县级以上人民政府应当加强黄河流域水资源用途管制，
加强工作
-/
def check_4cc19201a494_59 : Rule := ⟨"黄河流域和黄河其他供水区县级以上人民政府", .strengthen, "黄河流域水资源用途管制"⟩
theorem rule_4cc19201a494_59 (e : Evidence) :
    review check_4cc19201a494_59 e = .missing ↔ gap check_4cc19201a494_59 e :=
  gap_iff check_4cc19201a494_59 e
example : tests check_4cc19201a494_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九十三条（节选）　黄河流域县级以上人民政府有关部门、黄河河务部门、司法机关应当加强协同配合，
加强工作
-/
def check_4cc19201a494_93 : Rule := ⟨"黄河流域县级以上人民政府有关部门、黄河河务部门、司法机关", .strengthen, "协同配合"⟩
theorem rule_4cc19201a494_93 (e : Evidence) :
    review check_4cc19201a494_93 e = .missing ↔ gap check_4cc19201a494_93 e :=
  gap_iff check_4cc19201a494_93 e
example : tests check_4cc19201a494_93 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三十五条（节选）　财政、价格主管部门应当加强对政府非税收入管理情况的监督检查，
加强工作
-/
def check_f9862573d194_35 : Rule := ⟨"财政、价格主管部门", .strengthen, "对政府非税收入管理情况的监督检查"⟩
theorem rule_f9862573d194_35 (e : Evidence) :
    review check_f9862573d194_35 e = .missing ↔ gap check_f9862573d194_35 e :=
  gap_iff check_f9862573d194_35 e
example : tests check_f9862573d194_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第二条（节选）　省人民政府有关部门应当加强对潞简王墓保护和管理工作的指导。
加强工作
-/
def check_380f58847a3a_2 : Rule := ⟨"省人民政府有关部门", .strengthen, "对潞简王墓保护和管理工作的指导"⟩
theorem rule_380f58847a3a_2 (e : Evidence) :
    review check_380f58847a3a_2 e = .missing ↔ gap check_380f58847a3a_2 e :=
  gap_iff check_380f58847a3a_2 e
example : tests check_380f58847a3a_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十条（节选）　省、设区的市人民政府标准化行政主管部门和有关行政主管部门应当加强标准化工作信息化建设，
加强工作
-/
def check_e1751eec006a_30 : Rule := ⟨"省、设区的市人民政府标准化行政主管部门和有关行政主管部门", .strengthen, "标准化工作信息化建设"⟩
theorem rule_e1751eec006a_30 (e : Evidence) :
    review check_e1751eec006a_30 e = .missing ↔ gap check_e1751eec006a_30 e :=
  gap_iff check_e1751eec006a_30 e
example : tests check_e1751eec006a_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织应当加强涉及民生、政务、经济、文化、人事等专业档案的管理，
加强工作
-/
def check_072672fd3846_24 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "涉及民生、政务、经济、文化、人事等专业档案的管理"⟩
theorem rule_072672fd3846_24 (e : Evidence) :
    review check_072672fd3846_24 e = .missing ↔ gap check_072672fd3846_24 e :=
  gap_iff check_072672fd3846_24 e
example : tests check_072672fd3846_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第二十条（节选）　县级以上气象主管机构应当加强对气候可行性论证的组织管理。
加强工作
-/
def check_f6cfb5b52b2d_20 : Rule := ⟨"县级以上气象主管机构", .strengthen, "对气候可行性论证的组织管理"⟩
theorem rule_f6cfb5b52b2d_20 (e : Evidence) :
    review check_f6cfb5b52b2d_20 e = .missing ↔ gap check_f6cfb5b52b2d_20 e :=
  gap_iff check_f6cfb5b52b2d_20 e
example : tests check_f6cfb5b52b2d_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四条（节选）　县级以上人民政府应当加强对水污染防治工作的领导，
加强工作
-/
def check_59572cad7cb7_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对水污染防治工作的领导"⟩
theorem rule_59572cad7cb7_4 (e : Evidence) :
    review check_59572cad7cb7_4 e = .missing ↔ gap check_59572cad7cb7_4 e :=
  gap_iff check_59572cad7cb7_4 e
example : tests check_59572cad7cb7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十九条（节选）　司法机关、行政执法机关应当加强对本系统、本单位查处涉案财物的监督管理，
加强工作
-/
def check_7a7a9e3bc31f_39 : Rule := ⟨"司法机关、行政执法机关", .strengthen, "对本系统、本单位查处涉案财物的监督管理"⟩
theorem rule_7a7a9e3bc31f_39 (e : Evidence) :
    review check_7a7a9e3bc31f_39 e = .missing ↔ gap check_7a7a9e3bc31f_39 e :=
  gap_iff check_7a7a9e3bc31f_39 e
example : tests check_7a7a9e3bc31f_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十四条（节选）　人民法院应当加强一站式多元化解矛盾纠纷机制建设，
加强工作
-/
def check_2b4ffb3c0643_34 : Rule := ⟨"人民法院", .strengthen, "一站式多元化解矛盾纠纷机制建设"⟩
theorem rule_2b4ffb3c0643_34 (e : Evidence) :
    review check_2b4ffb3c0643_34 e = .missing ↔ gap check_2b4ffb3c0643_34 e :=
  gap_iff check_2b4ffb3c0643_34 e
example : tests check_2b4ffb3c0643_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十三条（节选）　司法行政部门应当加强法制宣传教育，
加强工作
-/
def check_e3c15382db1c_13 : Rule := ⟨"司法行政部门", .strengthen, "法制宣传教育"⟩
theorem rule_e3c15382db1c_13 (e : Evidence) :
    review check_e3c15382db1c_13 e = .missing ↔ gap check_e3c15382db1c_13 e :=
  gap_iff check_e3c15382db1c_13 e
example : tests check_e3c15382db1c_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第十八条（节选）　科学技术协会应当组织开展学术交流，
组织开展活动
-/
def check_4fce27b38f0f_18 : Rule := ⟨"科学技术协会", .organizeConduct, "学术交流"⟩
theorem rule_4fce27b38f0f_18 (e : Evidence) :
    review check_4fce27b38f0f_18 e = .missing ↔ gap check_4fce27b38f0f_18 e :=
  gap_iff check_4fce27b38f0f_18 e
example : tests check_4fce27b38f0f_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十六条（节选）　影视生产、发行和放映单位应当加强科普影视作品的制作、发行和放映；
加强工作
-/
def check_0f80bf35f19a_16 : Rule := ⟨"影视生产、发行和放映单位", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_0f80bf35f19a_16 (e : Evidence) :
    review check_0f80bf35f19a_16 e = .missing ↔ gap check_0f80bf35f19a_16 e :=
  gap_iff check_0f80bf35f19a_16 e
example : tests check_0f80bf35f19a_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十五条（节选）　各级人民政府和有关部门、村（居）民委员会、老年人组织应当开展适合老年人的群众性文化、体育、娱乐活动，
开展活动
-/
def check_74d5716a033c_55 : Rule := ⟨"各级人民政府和有关部门、村（居）民委员会、老年人组织", .conduct, "适合老年人的群众性文化、体育、娱乐活动"⟩
theorem rule_74d5716a033c_55 (e : Evidence) :
    review check_74d5716a033c_55 e = .missing ↔ gap check_74d5716a033c_55 e :=
  gap_iff check_74d5716a033c_55 e
example : tests check_74d5716a033c_55 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第八条（节选）　各级人民政府及有关部门、人民团体应当加强节能宣传和教育，
加强工作
-/
def check_2c3736ee30c7_8 : Rule := ⟨"各级人民政府及有关部门、人民团体", .strengthen, "节能宣传和教育"⟩
theorem rule_2c3736ee30c7_8 (e : Evidence) :
    review check_2c3736ee30c7_8 e = .missing ↔ gap check_2c3736ee30c7_8 e :=
  gap_iff check_2c3736ee30c7_8 e
example : tests check_2c3736ee30c7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第三条（节选）　县级人大常委会应当加强本行政区域内街道人大工作，
加强工作
-/
def check_b24ce65ddeb5_3 : Rule := ⟨"县级人大常委会", .strengthen, "本行政区域内街道人大工作"⟩
theorem rule_b24ce65ddeb5_3 (e : Evidence) :
    review check_b24ce65ddeb5_3 e = .missing ↔ gap check_b24ce65ddeb5_3 e :=
  gap_iff check_b24ce65ddeb5_3 e
example : tests check_b24ce65ddeb5_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第七条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_4bce119aadf3_7 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_4bce119aadf3_7 (e : Evidence) :
    review check_4bce119aadf3_7 e = .missing ↔ gap check_4bce119aadf3_7 e :=
  gap_iff check_4bce119aadf3_7 e
example : tests check_4bce119aadf3_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第十三条（节选）　省人民政府地震工作主管部门应当加强地震重点监视防御区的震情跟踪，
加强工作
-/
def check_8ce0bf711ffe_13 : Rule := ⟨"省人民政府地震工作主管部门", .strengthen, "地震重点监视防御区的震情跟踪"⟩
theorem rule_8ce0bf711ffe_13 (e : Evidence) :
    review check_8ce0bf711ffe_13 e = .missing ↔ gap check_8ce0bf711ffe_13 e :=
  gap_iff check_8ce0bf711ffe_13 e
example : tests check_8ce0bf711ffe_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十一条（节选）　县级以上人民政府文物行政部门应当加强对革命文物保护的监督管理，
加强工作
-/
def check_79fafb9e3bc0_31 : Rule := ⟨"县级以上人民政府文物行政部门", .strengthen, "对革命文物保护的监督管理"⟩
theorem rule_79fafb9e3bc0_31 (e : Evidence) :
    review check_79fafb9e3bc0_31 e = .missing ↔ gap check_79fafb9e3bc0_31 e :=
  gap_iff check_79fafb9e3bc0_31 e
example : tests check_79fafb9e3bc0_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三十五条（节选）　各级人民政府应当加强革命老区农村人居环境整治，
加强工作
-/
def check_55b46a71c163_35 : Rule := ⟨"各级人民政府", .strengthen, "革命老区农村人居环境整治"⟩
theorem rule_55b46a71c163_35 (e : Evidence) :
    review check_55b46a71c163_35 e = .missing ↔ gap check_55b46a71c163_35 e :=
  gap_iff check_55b46a71c163_35 e
example : tests check_55b46a71c163_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第九条（节选）　县级以上人民代表大会及其常务委员会应当加强对本级总预算草案、各部门预算草案总量与结构、设定的支出预算绩效目标的审查监督；
加强工作
-/
def check_cf2a0aa1c7dd_9 : Rule := ⟨"县级以上人民代表大会及其常务委员会", .strengthen, "对本级总预算草案、各部门预算草案总量与结构、设定的支出预算绩效目标的审查监督"⟩
theorem rule_cf2a0aa1c7dd_9 (e : Evidence) :
    review check_cf2a0aa1c7dd_9 e = .missing ↔ gap check_cf2a0aa1c7dd_9 e :=
  gap_iff check_cf2a0aa1c7dd_9 e
example : tests check_cf2a0aa1c7dd_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
