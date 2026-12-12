import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十三条（节选）　乡、镇人民代表大会在审议各项报告和其他会议文件时，应当采取全体会议与分组会议、全面审议与专题审议、普遍发言与重点发言相结合的方式，保证审议时间，
明示途径核对
-/
def check_5b8472ceeae1_13 : Rule := ⟨"乡、镇人民代表大会在审议各项报告和其他会议文件时，", .means, "采取", "全体会议与分组会议、全面审议与专题审议、普遍发言与重点发言相结合的方式", "保证审议时间"⟩
theorem rule_5b8472ceeae1_13 (e : Evidence) :
    review check_5b8472ceeae1_13 e = .met ↔ fulfilled check_5b8472ceeae1_13 e :=
  met_iff check_5b8472ceeae1_13 e
example : tests check_5b8472ceeae1_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第九条（节选）　企业应当通过职工代表团（组）联席会、企业情况发布会、企业内部信息网络、广播、电视、报刊、墙报等形式公开企务。
明示途径核对
-/
def check_feb4429d0b5c_9 : Rule := ⟨"企业", .means, "通过", "职工代表团（组）联席会、企业情况发布会、企业内部信息网络、广播、电视、报刊、墙报等形式", "公开企务"⟩
theorem rule_feb4429d0b5c_9 (e : Evidence) :
    review check_feb4429d0b5c_9 e = .met ↔ fulfilled check_feb4429d0b5c_9 e :=
  met_iff check_feb4429d0b5c_9 e
example : tests check_feb4429d0b5c_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第五条（节选）　编制博物馆发展规划，应当根据藏品资源、文化特色和公众精神文化需求等要素，合理确定博物馆发展定位、数量、种类、规模和布局等发展目标，
遵照依据核对
-/
def check_40e50f5f2d1b_5 : Rule := ⟨"编制博物馆发展规划，", .source, "根据", "藏品资源、文化特色和公众精神文化需求等要素", "合理确定博物馆发展定位、数量、种类、规模和布局等发展目标"⟩
theorem rule_40e50f5f2d1b_5 (e : Evidence) :
    review check_40e50f5f2d1b_5 e = .met ↔ fulfilled check_40e50f5f2d1b_5 e :=
  met_iff check_40e50f5f2d1b_5 e
example : tests check_40e50f5f2d1b_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十三条（节选）　博物馆应当根据办馆宗旨、性质和任务，编制藏品征集规划和年度计划，
遵照依据核对
-/
def check_40e50f5f2d1b_13 : Rule := ⟨"博物馆", .source, "根据", "办馆宗旨、性质和任务", "编制藏品征集规划和年度计划"⟩
theorem rule_40e50f5f2d1b_13 (e : Evidence) :
    review check_40e50f5f2d1b_13 e = .met ↔ fulfilled check_40e50f5f2d1b_13 e :=
  met_iff check_40e50f5f2d1b_13 e
example : tests check_40e50f5f2d1b_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十三条（节选）　市、县（区）人民政府应当根据农村公路养护管理实际需要，将农村公路养护管理纳入国民经济和社会发展计划，
遵照依据核对
-/
def check_fdc9dd0261d6_13 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "农村公路养护管理实际需要", "将农村公路养护管理纳入国民经济和社会发展计划"⟩
theorem rule_fdc9dd0261d6_13 (e : Evidence) :
    review check_fdc9dd0261d6_13 e = .met ↔ fulfilled check_fdc9dd0261d6_13 e :=
  met_iff check_fdc9dd0261d6_13 e
example : tests check_fdc9dd0261d6_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十条（节选）　编制其他涉及地下空间开发建设的专项规划，应当与城市地下空间专项规划相衔接。
衔接关系核对
-/
def check_d8950c058a24_10 : Rule := ⟨"编制其他涉及地下空间开发建设的专项规划，", .relation, "与", "城市地下空间专项规划", "相衔接"⟩
theorem rule_d8950c058a24_10 (e : Evidence) :
    review check_d8950c058a24_10 e = .met ↔ fulfilled check_d8950c058a24_10 e :=
  met_iff check_d8950c058a24_10 e
example : tests check_d8950c058a24_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十三条（节选）　地下建设用地使用权登记以宗地为单位，按照规划许可建成的地下建（构）筑物，其权属范围应当与供地范围相一致。
一致关系核对
-/
def check_d8950c058a24_23 : Rule := ⟨"地下建设用地使用权登记以宗地为单位，按照规划许可建成的地下建（构）筑物，其权属范围", .relation, "与", "供地范围", "相一致"⟩
theorem rule_d8950c058a24_23 (e : Evidence) :
    review check_d8950c058a24_23 e = .met ↔ fulfilled check_d8950c058a24_23 e :=
  met_iff check_d8950c058a24_23 e
example : tests check_d8950c058a24_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十五条（节选）　御东新区建设应当按照构建生态现代化新城的要求，科学规划，
遵照依据核对
-/
def check_f61218c63b89_25 : Rule := ⟨"御东新区建设", .source, "按照", "构建生态现代化新城的要求", "科学规划"⟩
theorem rule_f61218c63b89_25 (e : Evidence) :
    review check_f61218c63b89_25 e = .met ↔ fulfilled check_f61218c63b89_25 e :=
  met_iff check_f61218c63b89_25 e
example : tests check_f61218c63b89_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十条（节选）　施工单位必须按照建设工程规划许可证规定的内容进行施工，
遵照依据核对
-/
def check_f61218c63b89_40 : Rule := ⟨"施工单位", .source, "按照", "建设工程规划许可证规定的内容", "进行施工"⟩
theorem rule_f61218c63b89_40 (e : Evidence) :
    review check_f61218c63b89_40 e = .met ↔ fulfilled check_f61218c63b89_40 e :=
  met_iff check_f61218c63b89_40 e
example : tests check_f61218c63b89_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十条（节选）　城市总体规划和镇总体规划的修改应当依据城乡规划有关法律法规的规定进行。
遵照依据核对
-/
def check_f61218c63b89_60 : Rule := ⟨"城市总体规划和镇总体规划的修改", .source, "依据", "城乡规划有关法律法规的规定", "进行"⟩
theorem rule_f61218c63b89_60 (e : Evidence) :
    review check_f61218c63b89_60 e = .met ↔ fulfilled check_f61218c63b89_60 e :=
  met_iff check_f61218c63b89_60 e
example : tests check_f61218c63b89_60 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二十一条（节选）　城市绿化主管部门、其他养护单位以及个人，应当按照城市绿化养护标准和技术规范，对管辖范围内的树木花草和绿化设施进行养护和管理。
遵照依据核对
-/
def check_5b060620975d_21 : Rule := ⟨"城市绿化主管部门、其他养护单位以及个人，", .source, "按照", "城市绿化养护标准和技术规范", "对管辖范围内的树木花草和绿化设施进行养护和管理"⟩
theorem rule_5b060620975d_21 (e : Evidence) :
    review check_5b060620975d_21 e = .met ↔ fulfilled check_5b060620975d_21 e :=
  met_iff check_5b060620975d_21 e
example : tests check_5b060620975d_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十条（节选）　电力、煤炭、化工、制药等工业企业，应当按照规定安装、使用污染防治设施，
遵照依据核对
-/
def check_6937638dab03_20 : Rule := ⟨"电力、煤炭、化工、制药等工业企业，", .source, "按照", "规定", "安装、使用污染防治设施"⟩
theorem rule_6937638dab03_20 (e : Evidence) :
    review check_6937638dab03_20 e = .met ↔ fulfilled check_6937638dab03_20 e :=
  met_iff check_6937638dab03_20 e
example : tests check_6937638dab03_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第八条（节选）　编制城市建设、生态环境保护、水利、林业、农业、气象、旅游等规划，应当与大清河流域生态修复与保护规划相协调。
协调关系核对
-/
def check_347b81e41c5a_8 : Rule := ⟨"编制城市建设、生态环境保护、水利、林业、农业、气象、旅游等规划，", .relation, "与", "大清河流域生态修复与保护规划", "相协调"⟩
theorem rule_347b81e41c5a_8 (e : Evidence) :
    review check_347b81e41c5a_8 e = .met ↔ fulfilled check_347b81e41c5a_8 e :=
  met_iff check_347b81e41c5a_8 e
example : tests check_347b81e41c5a_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十三条（节选）　市、流域内县人民政府应当采取措施加强大清河流域湿地修复，
明示途径核对
-/
def check_347b81e41c5a_13 : Rule := ⟨"市、流域内县人民政府", .means, "采取", "措施", "加强大清河流域湿地修复"⟩
theorem rule_347b81e41c5a_13 (e : Evidence) :
    review check_347b81e41c5a_13 e = .met ↔ fulfilled check_347b81e41c5a_13 e :=
  met_iff check_347b81e41c5a_13 e
example : tests check_347b81e41c5a_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十八条（节选）　市政设施养护、维修及相关经费应当按照国家有关规定和标准纳入财政预算，实行专款专用。
遵照依据核对
-/
def check_945a181b61ed_18 : Rule := ⟨"市政设施养护、维修及相关经费", .source, "按照", "国家有关规定和标准纳入财政预算", "实行专款专用"⟩
theorem rule_945a181b61ed_18 (e : Evidence) :
    review check_945a181b61ed_18 e = .met ↔ fulfilled check_945a181b61ed_18 e :=
  met_iff check_945a181b61ed_18 e
example : tests check_945a181b61ed_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十八条（节选）　市、县（区）人民政府水行政主管部门应当按照水功能区划对水质的要求和水体的自然净化能力，核定水域的纳污能力，
遵照依据核对
-/
def check_d55b51104188_18 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .source, "按照", "水功能区划对水质的要求和水体的自然净化能力", "核定水域的纳污能力"⟩
theorem rule_d55b51104188_18 (e : Evidence) :
    review check_d55b51104188_18 e = .met ↔ fulfilled check_d55b51104188_18 e :=
  met_iff check_d55b51104188_18 e
example : tests check_d55b51104188_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十六条（节选）　城乡基础设施和重点项目建设，应当采取生态环境保护措施，避开各类生态环境保护区。
明示途径核对
-/
def check_d55b51104188_26 : Rule := ⟨"城乡基础设施和重点项目建设，", .means, "采取", "生态环境保护措施", "避开各类生态环境保护区"⟩
theorem rule_d55b51104188_26 (e : Evidence) :
    review check_d55b51104188_26 e = .met ↔ fulfilled check_d55b51104188_26 e :=
  met_iff check_d55b51104188_26 e
example : tests check_d55b51104188_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十七条（节选）　御河流域内的文化旅游建设应当与当地生态环境保护相协调，
协调关系核对
-/
def check_d55b51104188_27 : Rule := ⟨"御河流域内的文化旅游建设", .relation, "与", "当地生态环境保护", "相协调"⟩
theorem rule_d55b51104188_27 (e : Evidence) :
    review check_d55b51104188_27 e = .met ↔ fulfilled check_d55b51104188_27 e :=
  met_iff check_d55b51104188_27 e
example : tests check_d55b51104188_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十四条（节选）　智慧城市项目建设，应当采取政府投资、社会投资、政府企业共建等方式，整合多种资源和汇聚多方资金，
明示途径核对
-/
def check_e5835f755be7_14 : Rule := ⟨"智慧城市项目建设，", .means, "采取", "政府投资、社会投资、政府企业共建等方式", "整合多种资源和汇聚多方资金"⟩
theorem rule_e5835f755be7_14 (e : Evidence) :
    review check_e5835f755be7_14 e = .met ↔ fulfilled check_e5835f755be7_14 e :=
  met_iff check_e5835f755be7_14 e
example : tests check_e5835f755be7_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十四条（节选）　市、县（区）人民政府应当结合小城市、小城镇建设任务，全面提升小城市、小城镇基础设施、服务能力和治理水平，
结合情形核对
-/
def check_e5835f755be7_24 : Rule := ⟨"市、县（区）人民政府", .circumstance, "结合", "小城市、小城镇建设任务", "全面提升小城市、小城镇基础设施、服务能力和治理水平"⟩
theorem rule_e5835f755be7_24 (e : Evidence) :
    review check_e5835f755be7_24 e = .met ↔ fulfilled check_e5835f755be7_24 e :=
  met_iff check_e5835f755be7_24 e
example : tests check_e5835f755be7_24 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十九条（节选）　市、县（区）人民政府应当采取措施鼓励符合条件的单位和个人依法设立网络信贷、网络证券、网络保险等新型互联网金融机构，
明示途径核对
-/
def check_e5835f755be7_39 : Rule := ⟨"市、县（区）人民政府", .means, "采取", "措施", "鼓励符合条件的单位和个人依法设立网络信贷、网络证券、网络保险等新型互联网金融机构"⟩
theorem rule_e5835f755be7_39 (e : Evidence) :
    review check_e5835f755be7_39 e = .met ↔ fulfilled check_e5835f755be7_39 e :=
  met_iff check_e5835f755be7_39 e
example : tests check_e5835f755be7_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第八条（节选）　水土保持规划应当与土地利用总体规划、水资源规划、城乡规划、环境保护规划、农业生产发展规划和地质灾害防治规划等相协调。
协调关系核对
-/
def check_361576ddd06d_8 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用总体规划、水资源规划、城乡规划、环境保护规划、农业生产发展规划和地质灾害防治规划等", "相协调"⟩
theorem rule_361576ddd06d_8 (e : Evidence) :
    review check_361576ddd06d_8 e = .met ↔ fulfilled check_361576ddd06d_8 e :=
  met_iff check_361576ddd06d_8 e
example : tests check_361576ddd06d_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第九条（节选）　开发、利用、节约、保护水资源，应当依照相关法律、法规制定流域、泉域、区域水资源综合规划和专业规划。
遵照依据核对
-/
def check_479b0ee48358_9 : Rule := ⟨"开发、利用、节约、保护水资源，", .source, "依照", "相关法律、法规", "制定流域、泉域、区域水资源综合规划和专业规划"⟩
theorem rule_479b0ee48358_9 (e : Evidence) :
    review check_479b0ee48358_9 e = .met ↔ fulfilled check_479b0ee48358_9 e :=
  met_iff check_479b0ee48358_9 e
example : tests check_479b0ee48358_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十三条（节选）　对煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，应当与本地水资源条件相适应，
适应关系核对
-/
def check_479b0ee48358_13 : Rule := ⟨"对煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，", .relation, "与", "本地水资源条件", "相适应"⟩
theorem rule_479b0ee48358_13 (e : Evidence) :
    review check_479b0ee48358_13 e = .met ↔ fulfilled check_479b0ee48358_13 e :=
  met_iff check_479b0ee48358_13 e
example : tests check_479b0ee48358_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第二十一条（节选）　在河道管理范围内采砂、采石、采矿、取土，应当按照批准的范围和作业方式进行，
遵照依据核对
-/
def check_3d83fec97de0_21 : Rule := ⟨"在河道管理范围内采砂、采石、采矿、取土，", .source, "按照", "批准的范围和作业方式", "进行"⟩
theorem rule_3d83fec97de0_21 (e : Evidence) :
    review check_3d83fec97de0_21 e = .met ↔ fulfilled check_3d83fec97de0_21 e :=
  met_iff check_3d83fec97de0_21 e
example : tests check_3d83fec97de0_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十三条（节选）　县（区）规划和自然资源主管部门每年应当根据资源赋存的地质构造、煤层稳定性等因素核定煤炭矿山企业矿井采区回采率指标，考核其实际回采率。
遵照依据核对
-/
def check_a58592d3c24a_23 : Rule := ⟨"县（区）规划和自然资源主管部门每年", .source, "根据", "资源赋存的地质构造、煤层稳定性等因素核定煤炭矿山企业矿井采区回采率指标", "考核其实际回采率"⟩
theorem rule_a58592d3c24a_23 (e : Evidence) :
    review check_a58592d3c24a_23 e = .met ↔ fulfilled check_a58592d3c24a_23 e :=
  met_iff check_a58592d3c24a_23 e
example : tests check_a58592d3c24a_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第十七条（节选）　煤炭及煤炭制品运输车辆应当采取密闭措施，防止扬尘、沿路抛洒。
明示途径核对
-/
def check_712ad7bfcee8_17 : Rule := ⟨"煤炭及煤炭制品运输车辆", .means, "采取", "密闭措施", "防止扬尘、沿路抛洒"⟩
theorem rule_712ad7bfcee8_17 (e : Evidence) :
    review check_712ad7bfcee8_17 e = .met ↔ fulfilled check_712ad7bfcee8_17 e :=
  met_iff check_712ad7bfcee8_17 e
example : tests check_712ad7bfcee8_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
