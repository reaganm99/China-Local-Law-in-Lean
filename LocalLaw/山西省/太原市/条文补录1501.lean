import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第九条（节选）　鼓励推广太极拳、傅山拳、形意拳等具有本地特色的传统体育项目。
鼓励事项
-/
def check_c7284fbcbe79_9 : Rule := ⟨.encourage, "", none, "推广太极拳、傅山拳、形意拳等具有本地特色的传统体育项目"⟩
theorem rule_c7284fbcbe79_9 (e : Evidence) (c : Claim) :
    review check_c7284fbcbe79_9 e c = .matchesText ↔ applies check_c7284fbcbe79_9 e c :=
  matches_iff check_c7284fbcbe79_9 e c
example : tests check_c7284fbcbe79_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十五条（节选）　鼓励和支持国家机关、企业事业单位和其他组织的体育场地设施向公众开放。
鼓励与支持事项
-/
def check_c7284fbcbe79_15 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和其他组织的体育场地设施向公众开放"⟩
theorem rule_c7284fbcbe79_15 (e : Evidence) (c : Claim) :
    review check_c7284fbcbe79_15 e c = .matchesText ↔ applies check_c7284fbcbe79_15 e c :=
  matches_iff check_c7284fbcbe79_15 e c
example : tests check_c7284fbcbe79_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十四条（节选）　鼓励体育组织开展青少年科学健身、体育竞赛、体育研学以及体育夏（冬）令营等活动。
鼓励事项
-/
def check_c7284fbcbe79_34 : Rule := ⟨.encourage, "", none, "体育组织开展青少年科学健身、体育竞赛、体育研学以及体育夏（冬）令营等活动"⟩
theorem rule_c7284fbcbe79_34 (e : Evidence) (c : Claim) :
    review check_c7284fbcbe79_34 e c = .matchesText ↔ applies check_c7284fbcbe79_34 e c :=
  matches_iff check_c7284fbcbe79_34 e c
example : tests check_c7284fbcbe79_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十六条（节选）　支持社会资本参与投资体育竞赛、体育健身、体育培训等行业发展。
支持事项
-/
def check_c7284fbcbe79_46 : Rule := ⟨.support, "", none, "社会资本参与投资体育竞赛、体育健身、体育培训等行业发展"⟩
theorem rule_c7284fbcbe79_46 (e : Evidence) (c : Claim) :
    review check_c7284fbcbe79_46 e c = .matchesText ↔ applies check_c7284fbcbe79_46 e c :=
  matches_iff check_c7284fbcbe79_46 e c
example : tests check_c7284fbcbe79_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第八条（节选）　鼓励企业、事业单位、社会团体和个人等社会力量捐赠、赞助和投资建设公共体育设施。
鼓励事项
-/
def check_4d6bf2d4a39f_8 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人等社会力量捐赠、赞助和投资建设公共体育设施"⟩
theorem rule_4d6bf2d4a39f_8 (e : Evidence) (c : Claim) :
    review check_4d6bf2d4a39f_8 e c = .matchesText ↔ applies check_4d6bf2d4a39f_8 e c :=
  matches_iff check_4d6bf2d4a39f_8 e c
example : tests check_4d6bf2d4a39f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十七条（节选）　鼓励企业与研究机构、高等院校合作实施专利转化。
鼓励事项
-/
def check_1a7ec86dc159_17 : Rule := ⟨.encourage, "", none, "企业与研究机构、高等院校合作实施专利转化"⟩
theorem rule_1a7ec86dc159_17 (e : Evidence) (c : Claim) :
    review check_1a7ec86dc159_17 e c = .matchesText ↔ applies check_1a7ec86dc159_17 e c :=
  matches_iff check_1a7ec86dc159_17 e c
example : tests check_1a7ec86dc159_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十条（节选）　鼓励和支持国有、民间、社会力量进入文化产业领域。
鼓励与支持事项
-/
def check_d51a232df57c_10 : Rule := ⟨.both, "", none, "国有、民间、社会力量进入文化产业领域"⟩
theorem rule_d51a232df57c_10 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_10 e c = .matchesText ↔ applies check_d51a232df57c_10 e c :=
  matches_iff check_d51a232df57c_10 e c
example : tests check_d51a232df57c_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十九条（节选）　鼓励和支持文化企业依法成立各类文化行业协会。
鼓励与支持事项
-/
def check_d51a232df57c_19 : Rule := ⟨.both, "", none, "文化企业依法成立各类文化行业协会"⟩
theorem rule_d51a232df57c_19 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_19 e c = .matchesText ↔ applies check_d51a232df57c_19 e c :=
  matches_iff check_d51a232df57c_19 e c
example : tests check_d51a232df57c_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十一条（节选）　鼓励开展文化创意产业技术开发、技术转让业务和与之相关的技术咨询、技术服务等活动。
鼓励事项
-/
def check_d51a232df57c_21 : Rule := ⟨.encourage, "", none, "开展文化创意产业技术开发、技术转让业务和与之相关的技术咨询、技术服务等活动"⟩
theorem rule_d51a232df57c_21 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_21 e c = .matchesText ↔ applies check_d51a232df57c_21 e c :=
  matches_iff check_d51a232df57c_21 e c
example : tests check_d51a232df57c_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十二条（节选）　鼓励借助多种方式和技术进行文化艺术创造、生产、传播、销售。
鼓励事项
-/
def check_d51a232df57c_22 : Rule := ⟨.encourage, "", none, "借助多种方式和技术进行文化艺术创造、生产、传播、销售"⟩
theorem rule_d51a232df57c_22 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_22 e c = .matchesText ↔ applies check_d51a232df57c_22 e c :=
  matches_iff check_d51a232df57c_22 e c
example : tests check_d51a232df57c_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十五条（节选）　鼓励和支持高等院校、科研机构、职业培训机构和文化企业建立文化产业教学、科研和培训基地。
鼓励与支持事项
-/
def check_d51a232df57c_25 : Rule := ⟨.both, "", none, "高等院校、科研机构、职业培训机构和文化企业建立文化产业教学、科研和培训基地"⟩
theorem rule_d51a232df57c_25 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_25 e c = .matchesText ↔ applies check_d51a232df57c_25 e c :=
  matches_iff check_d51a232df57c_25 e c
example : tests check_d51a232df57c_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十七条（节选）　鼓励企业通过多种方式按照国家有关规定投资文化产业。
鼓励事项
-/
def check_d51a232df57c_27 : Rule := ⟨.encourage, "", none, "企业通过多种方式按照国家有关规定投资文化产业"⟩
theorem rule_d51a232df57c_27 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_27 e c = .matchesText ↔ applies check_d51a232df57c_27 e c :=
  matches_iff check_d51a232df57c_27 e c
example : tests check_d51a232df57c_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十八条（节选）　鼓励和支持民族、传统文化的技艺大师及传承人收徒授业。
鼓励与支持事项
-/
def check_d51a232df57c_38 : Rule := ⟨.both, "", none, "民族、传统文化的技艺大师及传承人收徒授业"⟩
theorem rule_d51a232df57c_38 (e : Evidence) (c : Claim) :
    review check_d51a232df57c_38 e c = .matchesText ↔ applies check_d51a232df57c_38 e c :=
  matches_iff check_d51a232df57c_38 e c
example : tests check_d51a232df57c_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十四条（节选）　支持科技服务机构和组织申请认定高新技术企业。
支持事项
-/
def check_c37173d4ef99_14 : Rule := ⟨.support, "", none, "科技服务机构和组织申请认定高新技术企业"⟩
theorem rule_c37173d4ef99_14 (e : Evidence) (c : Claim) :
    review check_c37173d4ef99_14 e c = .matchesText ↔ applies check_c37173d4ef99_14 e c :=
  matches_iff check_c37173d4ef99_14 e c
example : tests check_c37173d4ef99_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十六条（节选）　鼓励和支持社会力量和社会资本投资发展科技服务业。
鼓励与支持事项
-/
def check_c37173d4ef99_16 : Rule := ⟨.both, "", none, "社会力量和社会资本投资发展科技服务业"⟩
theorem rule_c37173d4ef99_16 (e : Evidence) (c : Claim) :
    review check_c37173d4ef99_16 e c = .matchesText ↔ applies check_c37173d4ef99_16 e c :=
  matches_iff check_c37173d4ef99_16 e c
example : tests check_c37173d4ef99_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第七条（节选）　支持和鼓励民间犬只救助机构和爱犬人士依法从事犬只救助活动。
鼓励与支持事项
-/
def check_8d9d6755b5dc_7 : Rule := ⟨.both, "", none, "民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_8d9d6755b5dc_7 (e : Evidence) (c : Claim) :
    review check_8d9d6755b5dc_7 e c = .matchesText ↔ applies check_8d9d6755b5dc_7 e c :=
  matches_iff check_8d9d6755b5dc_7 e c
example : tests check_8d9d6755b5dc_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第八条（节选）　鼓励和支持社会力量举办养老机构。
鼓励与支持事项
-/
def check_b05487710c02_8 : Rule := ⟨.both, "", none, "社会力量举办养老机构"⟩
theorem rule_b05487710c02_8 (e : Evidence) (c : Claim) :
    review check_b05487710c02_8 e c = .matchesText ↔ applies check_b05487710c02_8 e c :=
  matches_iff check_b05487710c02_8 e c
example : tests check_b05487710c02_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十条（节选）　鼓励公民、法人和其他组织向养老机构捐赠和提供志愿服务。
鼓励事项
-/
def check_b05487710c02_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向养老机构捐赠和提供志愿服务"⟩
theorem rule_b05487710c02_10 (e : Evidence) (c : Claim) :
    review check_b05487710c02_10 e c = .matchesText ↔ applies check_b05487710c02_10 e c :=
  matches_iff check_b05487710c02_10 e c
example : tests check_b05487710c02_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十六条（节选）　鼓励符合要求或者改造后符合要求的医院、宾馆、学校或者其他类型场所转用为养老机构。
鼓励事项
-/
def check_b05487710c02_16 : Rule := ⟨.encourage, "", none, "符合要求或者改造后符合要求的医院、宾馆、学校或者其他类型场所转用为养老机构"⟩
theorem rule_b05487710c02_16 (e : Evidence) (c : Claim) :
    review check_b05487710c02_16 e c = .matchesText ↔ applies check_b05487710c02_16 e c :=
  matches_iff check_b05487710c02_16 e c
example : tests check_b05487710c02_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十三条（节选）　鼓励村级组织在乡（镇）人民政府的指导下将农村自建房排水、高度、色彩等纳入村规民约。
鼓励事项
-/
def check_76cfd516c917_53 : Rule := ⟨.encourage, "", none, "村级组织在乡（镇）人民政府的指导下将农村自建房排水、高度、色彩等纳入村规民约"⟩
theorem rule_76cfd516c917_53 (e : Evidence) (c : Claim) :
    review check_76cfd516c917_53 e c = .matchesText ↔ applies check_76cfd516c917_53 e c :=
  matches_iff check_76cfd516c917_53 e c
example : tests check_76cfd516c917_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十三条（节选）　鼓励大中专毕业生到农民专业合作社就业。
鼓励事项
-/
def check_e843eefbe43f_33 : Rule := ⟨.encourage, "", none, "大中专毕业生到农民专业合作社就业"⟩
theorem rule_e843eefbe43f_33 (e : Evidence) (c : Claim) :
    review check_e843eefbe43f_33 e c = .matchesText ↔ applies check_e843eefbe43f_33 e c :=
  matches_iff check_e843eefbe43f_33 e c
example : tests check_e843eefbe43f_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十八条（节选）　鼓励博物馆通过合作、授权、独立开发等途径开发文化创意产品。
鼓励事项
-/
def check_d61fdf7a08d0_18 : Rule := ⟨.encourage, "", none, "博物馆通过合作、授权、独立开发等途径开发文化创意产品"⟩
theorem rule_d61fdf7a08d0_18 (e : Evidence) (c : Claim) :
    review check_d61fdf7a08d0_18 e c = .matchesText ↔ applies check_d61fdf7a08d0_18 e c :=
  matches_iff check_d61fdf7a08d0_18 e c
example : tests check_d61fdf7a08d0_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第十条（节选）　支持学校开展与历史文化遗产保护相关的教学科研和实践活动。
支持事项
-/
def check_0484d56bea63_10 : Rule := ⟨.support, "", none, "学校开展与历史文化遗产保护相关的教学科研和实践活动"⟩
theorem rule_0484d56bea63_10 (e : Evidence) (c : Claim) :
    review check_0484d56bea63_10 e c = .matchesText ↔ applies check_0484d56bea63_10 e c :=
  matches_iff check_0484d56bea63_10 e c
example : tests check_0484d56bea63_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十条（节选）　鼓励新型墙体材料生产企业利用粉煤灰、煤矸石、脱硫石膏等无害化工业废弃物和建筑固体废弃物生产新型墙体材料。
鼓励事项
-/
def check_fa05841297a5_10 : Rule := ⟨.encourage, "", none, "新型墙体材料生产企业利用粉煤灰、煤矸石、脱硫石膏等无害化工业废弃物和建筑固体废弃物生产新型墙体材料"⟩
theorem rule_fa05841297a5_10 (e : Evidence) (c : Claim) :
    review check_fa05841297a5_10 e c = .matchesText ↔ applies check_fa05841297a5_10 e c :=
  matches_iff check_fa05841297a5_10 e c
example : tests check_fa05841297a5_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十六条（节选）　鼓励销售或者购买新型墙体材料产品销售指导目录中的产品。
鼓励事项
-/
def check_fa05841297a5_16 : Rule := ⟨.encourage, "", none, "销售或者购买新型墙体材料产品销售指导目录中的产品"⟩
theorem rule_fa05841297a5_16 (e : Evidence) (c : Claim) :
    review check_fa05841297a5_16 e c = .matchesText ↔ applies check_fa05841297a5_16 e c :=
  matches_iff check_fa05841297a5_16 e c
example : tests check_fa05841297a5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第六条（节选）　鼓励公民、法人或者其他组织投资建设城乡环境卫生设施。
鼓励事项
-/
def check_a40f2a7cf73e_6 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织投资建设城乡环境卫生设施"⟩
theorem rule_a40f2a7cf73e_6 (e : Evidence) (c : Claim) :
    review check_a40f2a7cf73e_6 e c = .matchesText ↔ applies check_a40f2a7cf73e_6 e c :=
  matches_iff check_a40f2a7cf73e_6 e c
example : tests check_a40f2a7cf73e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十九条（节选）　鼓励环境卫生专用作业车辆使用新能源车辆。
鼓励事项
-/
def check_a40f2a7cf73e_19 : Rule := ⟨.encourage, "", none, "环境卫生专用作业车辆使用新能源车辆"⟩
theorem rule_a40f2a7cf73e_19 (e : Evidence) (c : Claim) :
    review check_a40f2a7cf73e_19 e c = .matchesText ↔ applies check_a40f2a7cf73e_19 e c :=
  matches_iff check_a40f2a7cf73e_19 e c
example : tests check_a40f2a7cf73e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十五条（节选）　鼓励商业服务窗口单位、宾馆饭店以及机关、其他企事业单位附设的内部厕所在工作（营业）时间免费对外开放。
鼓励事项
-/
def check_a40f2a7cf73e_25 : Rule := ⟨.encourage, "", none, "商业服务窗口单位、宾馆饭店以及机关、其他企事业单位附设的内部厕所在工作（营业）时间免费对外开放"⟩
theorem rule_a40f2a7cf73e_25 (e : Evidence) (c : Claim) :
    review check_a40f2a7cf73e_25 e c = .matchesText ↔ applies check_a40f2a7cf73e_25 e c :=
  matches_iff check_a40f2a7cf73e_25 e c
example : tests check_a40f2a7cf73e_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第八条（节选）　鼓励支持公民、法人和其他组织等各类主体参与城乡社区治理工作。
鼓励与支持事项
-/
def check_d8e921adfebe_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织等各类主体参与城乡社区治理工作"⟩
theorem rule_d8e921adfebe_8 (e : Evidence) (c : Claim) :
    review check_d8e921adfebe_8 e c = .matchesText ↔ applies check_d8e921adfebe_8 e c :=
  matches_iff check_d8e921adfebe_8 e c
example : tests check_d8e921adfebe_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十八条（节选）　鼓励驻社区单位为社区提供综合服务设施。
鼓励事项
-/
def check_d8e921adfebe_18 : Rule := ⟨.encourage, "", none, "驻社区单位为社区提供综合服务设施"⟩
theorem rule_d8e921adfebe_18 (e : Evidence) (c : Claim) :
    review check_d8e921adfebe_18 e c = .matchesText ↔ applies check_d8e921adfebe_18 e c :=
  matches_iff check_d8e921adfebe_18 e c
example : tests check_d8e921adfebe_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第十九条（节选）　鼓励支持社会资本投资建设城乡社区综合服务设施。
鼓励与支持事项
-/
def check_d8e921adfebe_19 : Rule := ⟨.both, "", none, "社会资本投资建设城乡社区综合服务设施"⟩
theorem rule_d8e921adfebe_19 (e : Evidence) (c : Claim) :
    review check_d8e921adfebe_19 e c = .matchesText ↔ applies check_d8e921adfebe_19 e c :=
  matches_iff check_d8e921adfebe_19 e c
example : tests check_d8e921adfebe_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十四条（节选）　鼓励支持各类公益组织为社区居民提供服务。
鼓励与支持事项
-/
def check_d8e921adfebe_34 : Rule := ⟨.both, "", none, "各类公益组织为社区居民提供服务"⟩
theorem rule_d8e921adfebe_34 (e : Evidence) (c : Claim) :
    review check_d8e921adfebe_34 e c = .matchesText ↔ applies check_d8e921adfebe_34 e c :=
  matches_iff check_d8e921adfebe_34 e c
example : tests check_d8e921adfebe_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第三十七条（节选）　鼓励物业服务企业以及其他企业发展居家和社区养老服务。
鼓励事项
-/
def check_d8e921adfebe_37 : Rule := ⟨.encourage, "", none, "物业服务企业以及其他企业发展居家和社区养老服务"⟩
theorem rule_d8e921adfebe_37 (e : Evidence) (c : Claim) :
    review check_d8e921adfebe_37 e c = .matchesText ↔ applies check_d8e921adfebe_37 e c :=
  matches_iff check_d8e921adfebe_37 e c
example : tests check_d8e921adfebe_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十三条（节选）　鼓励和支持建设单位、业主依法委托供水企业统一负责二次供水设施的建设、改造。
鼓励与支持事项
-/
def check_ab59f7882512_43 : Rule := ⟨.both, "", none, "建设单位、业主依法委托供水企业统一负责二次供水设施的建设、改造"⟩
theorem rule_ab59f7882512_43 (e : Evidence) (c : Claim) :
    review check_ab59f7882512_43 e c = .matchesText ↔ applies check_ab59f7882512_43 e c :=
  matches_iff check_ab59f7882512_43 e c
example : tests check_ab59f7882512_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第四条（节选）　鼓励和支持社会力量发展城市集中供热。
鼓励与支持事项
-/
def check_0d7fe684ef23_4 : Rule := ⟨.both, "", none, "社会力量发展城市集中供热"⟩
theorem rule_0d7fe684ef23_4 (e : Evidence) (c : Claim) :
    review check_0d7fe684ef23_4 e c = .matchesText ↔ applies check_0d7fe684ef23_4 e c :=
  matches_iff check_0d7fe684ef23_4 e c
example : tests check_0d7fe684ef23_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十九条（节选）　鼓励入廊管线产权单位、管理单位参与综合管廊投资建设和运营管理。
鼓励事项
-/
def check_95e8e9156565_39 : Rule := ⟨.encourage, "", none, "入廊管线产权单位、管理单位参与综合管廊投资建设和运营管理"⟩
theorem rule_95e8e9156565_39 (e : Evidence) (c : Claim) :
    review check_95e8e9156565_39 e c = .matchesText ↔ applies check_95e8e9156565_39 e c :=
  matches_iff check_95e8e9156565_39 e c
example : tests check_95e8e9156565_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十一条（节选）　鼓励露天停车场建设成为生态停车场。
鼓励事项
-/
def check_c2ddfae5d921_31 : Rule := ⟨.encourage, "", none, "露天停车场建设成为生态停车场"⟩
theorem rule_c2ddfae5d921_31 (e : Evidence) (c : Claim) :
    review check_c2ddfae5d921_31 e c = .matchesText ↔ applies check_c2ddfae5d921_31 e c :=
  matches_iff check_c2ddfae5d921_31 e c
example : tests check_c2ddfae5d921_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十条（节选）　鼓励符合条件的大数据企业依法进入资本市场融资。
鼓励事项
-/
def check_6f42d9794473_20 : Rule := ⟨.encourage, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_6f42d9794473_20 (e : Evidence) (c : Claim) :
    review check_6f42d9794473_20 e c = .matchesText ↔ applies check_6f42d9794473_20 e c :=
  matches_iff check_6f42d9794473_20 e c
example : tests check_6f42d9794473_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十六条（节选）　支持数据安全检测评估、认证等专业机构依法开展服务活动。
支持事项
-/
def check_6f42d9794473_26 : Rule := ⟨.support, "", none, "数据安全检测评估、认证等专业机构依法开展服务活动"⟩
theorem rule_6f42d9794473_26 (e : Evidence) (c : Claim) :
    review check_6f42d9794473_26 e c = .matchesText ↔ applies check_6f42d9794473_26 e c :=
  matches_iff check_6f42d9794473_26 e c
example : tests check_6f42d9794473_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十七条（节选）　支持行业组织、企业、教育和科研机构、有关专业机构等在数据安全风险评估、防范、处置等方面依法开展协作。
支持事项
-/
def check_6f42d9794473_27 : Rule := ⟨.support, "", none, "行业组织、企业、教育和科研机构、有关专业机构等在数据安全风险评估、防范、处置等方面依法开展协作"⟩
theorem rule_6f42d9794473_27 (e : Evidence) (c : Claim) :
    review check_6f42d9794473_27 e c = .matchesText ↔ applies check_6f42d9794473_27 e c :=
  matches_iff check_6f42d9794473_27 e c
example : tests check_6f42d9794473_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第八条（节选）　鼓励既有客运出租汽车经营者实行公司化经营。
鼓励事项
-/
def check_3d90e3285a65_8 : Rule := ⟨.encourage, "", none, "既有客运出租汽车经营者实行公司化经营"⟩
theorem rule_3d90e3285a65_8 (e : Evidence) (c : Claim) :
    review check_3d90e3285a65_8 e c = .matchesText ↔ applies check_3d90e3285a65_8 e c :=
  matches_iff check_3d90e3285a65_8 e c
example : tests check_3d90e3285a65_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十条（节选）　鼓励公民、法人或者其他组织建造与本市历史文化及名人等有关的博物馆。
鼓励事项
-/
def check_b305528cc6c1_20 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织建造与本市历史文化及名人等有关的博物馆"⟩
theorem rule_b305528cc6c1_20 (e : Evidence) (c : Claim) :
    review check_b305528cc6c1_20 e c = .matchesText ↔ applies check_b305528cc6c1_20 e c :=
  matches_iff check_b305528cc6c1_20 e c
example : tests check_b305528cc6c1_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第六条（节选）　鼓励国内外组织和个人捐助晋阳古城遗址保护事业。
鼓励事项
-/
def check_ce1786100d58_6 : Rule := ⟨.encourage, "", none, "国内外组织和个人捐助晋阳古城遗址保护事业"⟩
theorem rule_ce1786100d58_6 (e : Evidence) (c : Claim) :
    review check_ce1786100d58_6 e c = .matchesText ↔ applies check_ce1786100d58_6 e c :=
  matches_iff check_ce1786100d58_6 e c
example : tests check_ce1786100d58_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十二条（节选）　鼓励和支持在晋阳古城遗址保护范围内建立符合规划的各类专题博物馆。
鼓励与支持事项
-/
def check_ce1786100d58_22 : Rule := ⟨.both, "", none, "在晋阳古城遗址保护范围内建立符合规划的各类专题博物馆"⟩
theorem rule_ce1786100d58_22 (e : Evidence) (c : Claim) :
    review check_ce1786100d58_22 e c = .matchesText ↔ applies check_ce1786100d58_22 e c :=
  matches_iff check_ce1786100d58_22 e c
example : tests check_ce1786100d58_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十三条（节选）　支持开发展示遗址风貌、陈列出土文物等文化产业项目。
支持事项
-/
def check_ce1786100d58_23 : Rule := ⟨.support, "", none, "开发展示遗址风貌、陈列出土文物等文化产业项目"⟩
theorem rule_ce1786100d58_23 (e : Evidence) (c : Claim) :
    review check_ce1786100d58_23 e c = .matchesText ↔ applies check_ce1786100d58_23 e c :=
  matches_iff check_ce1786100d58_23 e c
example : tests check_ce1786100d58_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十条（节选）　鼓励机动车和非道路移动机械排气污染防治先进技术的科学研究和开发应用。
鼓励事项
-/
def check_6ba9e0822b7a_10 : Rule := ⟨.encourage, "", none, "机动车和非道路移动机械排气污染防治先进技术的科学研究和开发应用"⟩
theorem rule_6ba9e0822b7a_10 (e : Evidence) (c : Claim) :
    review check_6ba9e0822b7a_10 e c = .matchesText ↔ applies check_6ba9e0822b7a_10 e c :=
  matches_iff check_6ba9e0822b7a_10 e c
example : tests check_6ba9e0822b7a_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十一条（节选）　鼓励特殊教育学校、职业院校及其他教育培训机构开展多层次的残疾人职业教育培训。
鼓励事项
-/
def check_5adcd3d18e69_21 : Rule := ⟨.encourage, "", none, "特殊教育学校、职业院校及其他教育培训机构开展多层次的残疾人职业教育培训"⟩
theorem rule_5adcd3d18e69_21 (e : Evidence) (c : Claim) :
    review check_5adcd3d18e69_21 e c = .matchesText ↔ applies check_5adcd3d18e69_21 e c :=
  matches_iff check_5adcd3d18e69_21 e c
example : tests check_5adcd3d18e69_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第九条（节选）　鼓励组织和个人对献血公益事业进行捐赠。
鼓励事项
-/
def check_0d1e46b165a9_9 : Rule := ⟨.encourage, "", none, "组织和个人对献血公益事业进行捐赠"⟩
theorem rule_0d1e46b165a9_9 (e : Evidence) (c : Claim) :
    review check_0d1e46b165a9_9 e c = .matchesText ↔ applies check_0d1e46b165a9_9 e c :=
  matches_iff check_0d1e46b165a9_9 e c
example : tests check_0d1e46b165a9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十条（节选）　鼓励社会组织和志愿者参与生活垃圾减量与分类活动。
鼓励事项
-/
def check_785c70d9d9af_10 : Rule := ⟨.encourage, "", none, "社会组织和志愿者参与生活垃圾减量与分类活动"⟩
theorem rule_785c70d9d9af_10 (e : Evidence) (c : Claim) :
    review check_785c70d9d9af_10 e c = .matchesText ↔ applies check_785c70d9d9af_10 e c :=
  matches_iff check_785c70d9d9af_10 e c
example : tests check_785c70d9d9af_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第七条（节选）　鼓励电动自行车所有人为电动自行车投保相关责任保险。
鼓励事项
-/
def check_034014c7c57e_7 : Rule := ⟨.encourage, "", none, "电动自行车所有人为电动自行车投保相关责任保险"⟩
theorem rule_034014c7c57e_7 (e : Evidence) (c : Claim) :
    review check_034014c7c57e_7 e c = .matchesText ↔ applies check_034014c7c57e_7 e c :=
  matches_iff check_034014c7c57e_7 e c
example : tests check_034014c7c57e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第八条（节选）　鼓励对住宅区老旧电梯或者其部件实施更新或者技术升级。
鼓励事项
-/
def check_efcbc5125ba5_8 : Rule := ⟨.encourage, "", none, "对住宅区老旧电梯或者其部件实施更新或者技术升级"⟩
theorem rule_efcbc5125ba5_8 (e : Evidence) (c : Claim) :
    review check_efcbc5125ba5_8 e c = .matchesText ↔ applies check_efcbc5125ba5_8 e c :=
  matches_iff check_efcbc5125ba5_8 e c
example : tests check_efcbc5125ba5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第八条（节选）　鼓励和支持境内外机构和个人在本市创办科技风险投资机构或者直接从事科技风险投资。
鼓励与支持事项
-/
def check_4bca7d91571b_8 : Rule := ⟨.both, "", none, "境内外机构和个人在本市创办科技风险投资机构或者直接从事科技风险投资"⟩
theorem rule_4bca7d91571b_8 (e : Evidence) (c : Claim) :
    review check_4bca7d91571b_8 e c = .matchesText ↔ applies check_4bca7d91571b_8 e c :=
  matches_iff check_4bca7d91571b_8 e c
example : tests check_4bca7d91571b_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十三条（节选）　鼓励各类中介服务机构、其他组织和个人利用各种渠道引进科技风险投资资金、科技风险投资管理人才、高科技人才和高新技术项目。
鼓励事项
-/
def check_4bca7d91571b_33 : Rule := ⟨.encourage, "", none, "各类中介服务机构、其他组织和个人利用各种渠道引进科技风险投资资金、科技风险投资管理人才、高科技人才和高新技术项目"⟩
theorem rule_4bca7d91571b_33 (e : Evidence) (c : Claim) :
    review check_4bca7d91571b_33 e c = .matchesText ↔ applies check_4bca7d91571b_33 e c :=
  matches_iff check_4bca7d91571b_33 e c
example : tests check_4bca7d91571b_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十五条（节选）　鼓励和支持科技风险投资机构对处于研究开发阶段的高新技术项目和创业初期的科技型创业企业进行投资。
鼓励与支持事项
-/
def check_4bca7d91571b_35 : Rule := ⟨.both, "", none, "科技风险投资机构对处于研究开发阶段的高新技术项目和创业初期的科技型创业企业进行投资"⟩
theorem rule_4bca7d91571b_35 (e : Evidence) (c : Claim) :
    review check_4bca7d91571b_35 e c = .matchesText ↔ applies check_4bca7d91571b_35 e c :=
  matches_iff check_4bca7d91571b_35 e c
example : tests check_4bca7d91571b_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第五条（节选）　鼓励市民开展各种形式的终身学习活动。
鼓励事项
-/
def check_13ee6d05dd8e_5 : Rule := ⟨.encourage, "", none, "市民开展各种形式的终身学习活动"⟩
theorem rule_13ee6d05dd8e_5 (e : Evidence) (c : Claim) :
    review check_13ee6d05dd8e_5 e c = .matchesText ↔ applies check_13ee6d05dd8e_5 e c :=
  matches_iff check_13ee6d05dd8e_5 e c
example : tests check_13ee6d05dd8e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十一条（节选）　鼓励社会教育培训机构为社区居民提供公益性教育服务。
鼓励事项
-/
def check_13ee6d05dd8e_11 : Rule := ⟨.encourage, "", none, "社会教育培训机构为社区居民提供公益性教育服务"⟩
theorem rule_13ee6d05dd8e_11 (e : Evidence) (c : Claim) :
    review check_13ee6d05dd8e_11 e c = .matchesText ↔ applies check_13ee6d05dd8e_11 e c :=
  matches_iff check_13ee6d05dd8e_11 e c
example : tests check_13ee6d05dd8e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十九条（节选）　鼓励教师、学者、离退休人员以及其他具有专业知识和特殊技能的人员从事公益性终身教育工作。
鼓励事项
-/
def check_13ee6d05dd8e_19 : Rule := ⟨.encourage, "", none, "教师、学者、离退休人员以及其他具有专业知识和特殊技能的人员从事公益性终身教育工作"⟩
theorem rule_13ee6d05dd8e_19 (e : Evidence) (c : Claim) :
    review check_13ee6d05dd8e_19 e c = .matchesText ↔ applies check_13ee6d05dd8e_19 e c :=
  matches_iff check_13ee6d05dd8e_19 e c
example : tests check_13ee6d05dd8e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十三条（节选）　鼓励公民、法人和其他组织捐助终身教育或者举办终身教育机构。
鼓励事项
-/
def check_13ee6d05dd8e_23 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐助终身教育或者举办终身教育机构"⟩
theorem rule_13ee6d05dd8e_23 (e : Evidence) (c : Claim) :
    review check_13ee6d05dd8e_23 e c = .matchesText ↔ applies check_13ee6d05dd8e_23 e c :=
  matches_iff check_13ee6d05dd8e_23 e c
example : tests check_13ee6d05dd8e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十九条（节选）　鼓励采用国际标准和国外先进标准。
鼓励事项
-/
def check_85861e3d6f3a_19 : Rule := ⟨.encourage, "", none, "采用国际标准和国外先进标准"⟩
theorem rule_85861e3d6f3a_19 (e : Evidence) (c : Claim) :
    review check_85861e3d6f3a_19 e c = .matchesText ↔ applies check_85861e3d6f3a_19 e c :=
  matches_iff check_85861e3d6f3a_19 e c
example : tests check_85861e3d6f3a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十九条（节选）　鼓励国家机关、企事业单位、居住区采取错时停车等方式向社会开放其所属的停车场（库）。
鼓励事项
-/
def check_58a46af76686_39 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、居住区采取错时停车等方式向社会开放其所属的停车场（库）"⟩
theorem rule_58a46af76686_39 (e : Evidence) (c : Claim) :
    review check_58a46af76686_39 e c = .matchesText ↔ applies check_58a46af76686_39 e c :=
  matches_iff check_58a46af76686_39 e c
example : tests check_58a46af76686_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
