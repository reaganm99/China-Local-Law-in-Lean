import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十条（节选）　市、县（市、区）人民政府应当每五年对本行政区域内的古树名木资源开展一次普查，进行登记、编号、拍照、建档，并向社会公布。
并列公开核对
-/
def check_b1187f136563_10 : Rule := ⟨"市、县（市、区）人民政府", "每五年对本行政区域内的古树名木资源开展一次普查，进行登记、编号、拍照、建档", .audience "向社会", "公布"⟩
theorem rule_b1187f136563_10 (e : Evidence) :
    review check_b1187f136563_10 e = .met ↔ fulfilled check_b1187f136563_10 e :=
  met_iff check_b1187f136563_10 e
example : tests check_b1187f136563_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十四条（节选）　县（市、区）人民政府应当对一定区域范围内相对集中生长、形成特定生态环境的古树群体划定保护范围，落实保护措施，并向社会公布。
并列公开核对
-/
def check_b1187f136563_24 : Rule := ⟨"县（市、区）人民政府", "对一定区域范围内相对集中生长、形成特定生态环境的古树群体划定保护范围，落实保护措施", .audience "向社会", "公布"⟩
theorem rule_b1187f136563_24 (e : Evidence) :
    review check_b1187f136563_24 e = .met ↔ fulfilled check_b1187f136563_24 e :=
  met_iff check_b1187f136563_24 e
example : tests check_b1187f136563_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第七条（节选）　市、县（市、区）人民政府应当对大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容，并将考核评价结果向社会公开。
并列行为核对
-/
def check_b0b99f4349c8_7 : Rule := ⟨"市、县（市、区）人民政府", "对大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容", .none, "将考核评价结果向社会公开"⟩
theorem rule_b0b99f4349c8_7 (e : Evidence) :
    review check_b0b99f4349c8_7 e = .met ↔ fulfilled check_b0b99f4349c8_7 e :=
  met_iff check_b0b99f4349c8_7 e
example : tests check_b0b99f4349c8_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十六条（节选）　储油储气库、加油加气站及油罐车、气罐车应当安装油气回收设施并保持正常运行，
并列行为核对
-/
def check_b0b99f4349c8_16 : Rule := ⟨"储油储气库、加油加气站及油罐车、气罐车", "安装油气回收设施", .none, "保持正常运行"⟩
theorem rule_b0b99f4349c8_16 (e : Evidence) :
    review check_b0b99f4349c8_16 e = .met ↔ fulfilled check_b0b99f4349c8_16 e :=
  met_iff check_b0b99f4349c8_16 e
example : tests check_b0b99f4349c8_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十七条（节选）　排放油烟的餐饮服务业经营者和企事业单位食堂应当安装油烟净化设施，保持正常使用，定期清洗、维护并保存记录，
并列行为核对
-/
def check_b0b99f4349c8_17 : Rule := ⟨"排放油烟的餐饮服务业经营者和企事业单位食堂", "安装油烟净化设施，保持正常使用，定期清洗、维护", .none, "保存记录"⟩
theorem rule_b0b99f4349c8_17 (e : Evidence) :
    review check_b0b99f4349c8_17 e = .met ↔ fulfilled check_b0b99f4349c8_17 e :=
  met_iff check_b0b99f4349c8_17 e
example : tests check_b0b99f4349c8_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十四条（节选）　国家机关、企业事业单位和其他组织等应当将文明行为规范纳入本单位职业规范要求，并将文明行为养成纳入本单位入职、岗位培训内容。
并列行为核对
-/
def check_bc072e6bf9dd_34 : Rule := ⟨"国家机关、企业事业单位和其他组织等", "将文明行为规范纳入本单位职业规范要求", .none, "将文明行为养成纳入本单位入职、岗位培训内容"⟩
theorem rule_bc072e6bf9dd_34 (e : Evidence) :
    review check_bc072e6bf9dd_34 e = .met ↔ fulfilled check_bc072e6bf9dd_34 e :=
  met_iff check_bc072e6bf9dd_34 e
example : tests check_bc072e6bf9dd_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十六条（节选）　县（市、区）人民政府应当根据有关规划，划定本行政区域内取土、挖砂、采石范围，并予以公告。
并列行为核对
-/
def check_c433522ff25f_16 : Rule := ⟨"县（市、区）人民政府", "根据有关规划，划定本行政区域内取土、挖砂、采石范围", .none, "予以公告"⟩
theorem rule_c433522ff25f_16 (e : Evidence) :
    review check_c433522ff25f_16 e = .met ↔ fulfilled check_c433522ff25f_16 e :=
  met_iff check_c433522ff25f_16 e
example : tests check_c433522ff25f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十一条（节选）　市、县（市、区）人民政府应当对水环境质量改善目标、水污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容，并将考核评价结果向社会公开。
并列行为核对
-/
def check_f9920f949fbf_11 : Rule := ⟨"市、县（市、区）人民政府", "对水环境质量改善目标、水污染防治重点任务完成情况实施考核，将目标和重点任务完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容", .none, "将考核评价结果向社会公开"⟩
theorem rule_f9920f949fbf_11 (e : Evidence) :
    review check_f9920f949fbf_11 e = .met ↔ fulfilled check_f9920f949fbf_11 e :=
  met_iff check_f9920f949fbf_11 e
example : tests check_f9920f949fbf_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十七条（节选）　各级人民政府应当统筹规划建设农村污水、垃圾处理设施，并保障其正常运行，
并列行为核对
-/
def check_f9920f949fbf_17 : Rule := ⟨"各级人民政府", "统筹规划建设农村污水、垃圾处理设施", .none, "保障其正常运行"⟩
theorem rule_f9920f949fbf_17 (e : Evidence) :
    review check_f9920f949fbf_17 e = .met ↔ fulfilled check_f9920f949fbf_17 e :=
  met_iff check_f9920f949fbf_17 e
example : tests check_f9920f949fbf_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十五条（节选）　城镇建成区内河道、城镇建成区外有条件的河道，沿岸绿地宽度达十五米以上的，应当建设、改造为公园绿地，并向社会公众开放。
并列行为核对
-/
def check_18b4a453138b_15 : Rule := ⟨"城镇建成区内河道、城镇建成区外有条件的河道，沿岸绿地宽度达十五米以上的，", "建设、改造为公园绿地", .none, "向社会公众开放"⟩
theorem rule_18b4a453138b_15 (e : Evidence) :
    review check_18b4a453138b_15 e = .met ↔ fulfilled check_18b4a453138b_15 e :=
  met_iff check_18b4a453138b_15 e
example : tests check_18b4a453138b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十九条（节选）　热源单位和供热单位应当签订供用热合同，并按照供热需求和运行参数确保供热质量，
并列行为核对
-/
def check_a3c4bd92e616_19 : Rule := ⟨"热源单位和供热单位", "签订供用热合同", .none, "按照供热需求和运行参数确保供热质量"⟩
theorem rule_a3c4bd92e616_19 (e : Evidence) :
    review check_a3c4bd92e616_19 e = .met ↔ fulfilled check_a3c4bd92e616_19 e :=
  met_iff check_a3c4bd92e616_19 e
example : tests check_a3c4bd92e616_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十三条（节选）　市、县（市、区）文化主管部门应当依照有关法律法规规定，结合非物质文化遗产项目特点、历史渊源、技艺水平、社会影响力、文化传承性等，制定本级非物质文化遗产代表性项目及其保护单位、代表性传承人的认定办法，并报市、县（市、区）人民政府批准公布后实施。
并列行为核对
-/
def check_ee9e0fdf7f8b_13 : Rule := ⟨"市、县（市、区）文化主管部门", "依照有关法律法规规定，结合非物质文化遗产项目特点、历史渊源、技艺水平、社会影响力、文化传承性等，制定本级非物质文化遗产代表性项目及其保护单位、代表性传承人的认定办法", .none, "报市、县（市、区）人民政府批准公布后实施"⟩
theorem rule_ee9e0fdf7f8b_13 (e : Evidence) :
    review check_ee9e0fdf7f8b_13 e = .met ↔ fulfilled check_ee9e0fdf7f8b_13 e :=
  met_iff check_ee9e0fdf7f8b_13 e
example : tests check_ee9e0fdf7f8b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
