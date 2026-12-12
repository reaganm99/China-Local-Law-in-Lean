import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第二十六条（节选）　县级以上人民政府及其农业农村、自然资源等部门应当加强高标准农田建设和土地整理，
加强工作
-/
def check_8d090338a9f8_26 : Rule := ⟨"县级以上人民政府及其农业农村、自然资源等部门", .strengthen, "高标准农田建设和土地整理"⟩
theorem rule_8d090338a9f8_26 (e : Evidence) :
    review check_8d090338a9f8_26 e = .missing ↔ gap check_8d090338a9f8_26 e :=
  gap_iff check_8d090338a9f8_26 e
example : tests check_8d090338a9f8_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第五十四条（节选）　各级人民政府应当开展文明村镇、文明家庭等群众性精神文明创建活动，
开展活动
-/
def check_8d090338a9f8_54 : Rule := ⟨"各级人民政府", .conduct, "文明村镇、文明家庭等群众性精神文明创建活动"⟩
theorem rule_8d090338a9f8_54 (e : Evidence) :
    review check_8d090338a9f8_54 e = .missing ↔ gap check_8d090338a9f8_54 e :=
  gap_iff check_8d090338a9f8_54 e
example : tests check_8d090338a9f8_54 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十一条（节选）　承办单位应当加强对代表建议、批评和意见的综合分析,认真研究拟定办理工作方案；
加强工作
-/
def check_4a7ff8c618e2_21 : Rule := ⟨"承办单位", .strengthen, "对代表建议、批评和意见的综合分析,认真研究拟定办理工作方案"⟩
theorem rule_4a7ff8c618e2_21 (e : Evidence) :
    review check_4a7ff8c618e2_21 e = .missing ↔ gap check_4a7ff8c618e2_21 e :=
  gap_iff check_4a7ff8c618e2_21 e
example : tests check_4a7ff8c618e2_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十二条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当加强对代表建议、批评和意见办理工作的组织领导、协调督促和检查落实。
加强工作
-/
def check_4a7ff8c618e2_32 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", .strengthen, "对代表建议、批评和意见办理工作的组织领导、协调督促和检查落实"⟩
theorem rule_4a7ff8c618e2_32 (e : Evidence) :
    review check_4a7ff8c618e2_32 e = .missing ↔ gap check_4a7ff8c618e2_32 e :=
  gap_iff check_4a7ff8c618e2_32 e
example : tests check_4a7ff8c618e2_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十三条（节选）　审判机关、检察机关应当加强公益诉讼队伍建设，
加强工作
-/
def check_8d9f8ee866f8_23 : Rule := ⟨"审判机关、检察机关", .strengthen, "公益诉讼队伍建设"⟩
theorem rule_8d9f8ee866f8_23 (e : Evidence) :
    review check_8d9f8ee866f8_23 e = .missing ↔ gap check_8d9f8ee866f8_23 e :=
  gap_iff check_8d9f8ee866f8_23 e
example : tests check_8d9f8ee866f8_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十三条（节选）　省人大常委会应当加强法规的宣传报道工作。
加强工作
-/
def check_1d20e7b2c661_23 : Rule := ⟨"省人大常委会", .strengthen, "法规的宣传报道工作"⟩
theorem rule_1d20e7b2c661_23 (e : Evidence) :
    review check_1d20e7b2c661_23 e = .missing ↔ gap check_1d20e7b2c661_23 e :=
  gap_iff check_1d20e7b2c661_23 e
example : tests check_1d20e7b2c661_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十四条（节选）　省人大常委会应当加强法规清理、立法解释和立法咨询答复工作，
加强工作
-/
def check_1d20e7b2c661_24 : Rule := ⟨"省人大常委会", .strengthen, "法规清理、立法解释和立法咨询答复工作"⟩
theorem rule_1d20e7b2c661_24 (e : Evidence) :
    review check_1d20e7b2c661_24 e = .missing ↔ gap check_1d20e7b2c661_24 e :=
  gap_iff check_1d20e7b2c661_24 e
example : tests check_1d20e7b2c661_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十五条（节选）　省人大常委会应当加强立法干部队伍建设，
加强工作
-/
def check_1d20e7b2c661_25 : Rule := ⟨"省人大常委会", .strengthen, "立法干部队伍建设"⟩
theorem rule_1d20e7b2c661_25 (e : Evidence) :
    review check_1d20e7b2c661_25 e = .missing ↔ gap check_1d20e7b2c661_25 e :=
  gap_iff check_1d20e7b2c661_25 e
example : tests check_1d20e7b2c661_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十八条（节选）　省人民代表大会有关的专门委员会和常务委员会代表工作机构应当加强对办理工作的督促检查。
加强工作
-/
def check_e331197abdc3_38 : Rule := ⟨"省人民代表大会有关的专门委员会和常务委员会代表工作机构", .strengthen, "对办理工作的督促检查"⟩
theorem rule_e331197abdc3_38 (e : Evidence) :
    review check_e331197abdc3_38 e = .missing ↔ gap check_e331197abdc3_38 e :=
  gap_iff check_e331197abdc3_38 e
example : tests check_e331197abdc3_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十六条（节选）　省人民政府政务服务管理机构应当组织行业主管部门编制实行告知承诺制的行政许可事项目录和申请材料目录，
组织活动
-/
def check_cf896130120c_26 : Rule := ⟨"省人民政府政务服务管理机构", .organize, "行业主管部门编制实行告知承诺制的行政许可事项目录和申请材料目录"⟩
theorem rule_cf896130120c_26 (e : Evidence) :
    review check_cf896130120c_26 e = .missing ↔ gap check_cf896130120c_26 e :=
  gap_iff check_cf896130120c_26 e
example : tests check_cf896130120c_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十七条（节选）　水泥、预拌混凝土、预拌砂浆和水泥制品生产企业应当加强产品质量管理工作，
加强工作
-/
def check_9a942f8bab6c_27 : Rule := ⟨"水泥、预拌混凝土、预拌砂浆和水泥制品生产企业", .strengthen, "产品质量管理工作"⟩
theorem rule_9a942f8bab6c_27 (e : Evidence) :
    review check_9a942f8bab6c_27 e = .missing ↔ gap check_9a942f8bab6c_27 e :=
  gap_iff check_9a942f8bab6c_27 e
example : tests check_9a942f8bab6c_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第九条（节选）　党校（行政学院）、高等学校、社会主义学院、社会科学院等哲学社会科学机构应当加强马克思主义学院（研究所）、马克思主义理论学科建设。
加强工作
-/
def check_c6ceb3512dff_9 : Rule := ⟨"党校（行政学院）、高等学校、社会主义学院、社会科学院等哲学社会科学机构", .strengthen, "马克思主义学院（研究所）、马克思主义理论学科建设"⟩
theorem rule_c6ceb3512dff_9 (e : Evidence) :
    review check_c6ceb3512dff_9 e = .missing ↔ gap check_c6ceb3512dff_9 e :=
  gap_iff check_c6ceb3512dff_9 e
example : tests check_c6ceb3512dff_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第二十条（节选）　哲学社会科学工作主管部门、教育行政部门、社科联以及哲学社会科学机构应当加强学术评价制度建设，
加强工作
-/
def check_c6ceb3512dff_20 : Rule := ⟨"哲学社会科学工作主管部门、教育行政部门、社科联以及哲学社会科学机构", .strengthen, "学术评价制度建设"⟩
theorem rule_c6ceb3512dff_20 (e : Evidence) :
    review check_c6ceb3512dff_20 e = .missing ↔ gap check_c6ceb3512dff_20 e :=
  gap_iff check_c6ceb3512dff_20 e
example : tests check_c6ceb3512dff_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十条（节选）　学校应当开展生活垃圾分类以及其他固体废物污染环境防治知识普及和教育。
开展活动
-/
def check_9283ed4b6456_10 : Rule := ⟨"学校", .conduct, "生活垃圾分类以及其他固体废物污染环境防治知识普及和教育"⟩
theorem rule_9283ed4b6456_10 (e : Evidence) :
    review check_9283ed4b6456_10 e = .missing ↔ gap check_9283ed4b6456_10 e :=
  gap_iff check_9283ed4b6456_10 e
example : tests check_9283ed4b6456_10 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十条（节选）　各级人民政府及其有关部门应当加强对未污染土壤、未利用地的保护，
加强工作
-/
def check_81c1a6dd6b79_30 : Rule := ⟨"各级人民政府及其有关部门", .strengthen, "对未污染土壤、未利用地的保护"⟩
theorem rule_81c1a6dd6b79_30 (e : Evidence) :
    review check_81c1a6dd6b79_30 e = .missing ↔ gap check_81c1a6dd6b79_30 e :=
  gap_iff check_81c1a6dd6b79_30 e
example : tests check_81c1a6dd6b79_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第五条（节选）　县级以上人民政府应当加强对地方金融工作的组织领导，
加强工作
-/
def check_62e00ae2e86d_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对地方金融工作的组织领导"⟩
theorem rule_62e00ae2e86d_5 (e : Evidence) :
    review check_62e00ae2e86d_5 e = .missing ↔ gap check_62e00ae2e86d_5 e :=
  gap_iff check_62e00ae2e86d_5 e
example : tests check_62e00ae2e86d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十三条（节选）　城市、县人民政府应当开展城市设计，
开展活动
-/
def check_0713ee63705a_23 : Rule := ⟨"城市、县人民政府", .conduct, "城市设计"⟩
theorem rule_0713ee63705a_23 (e : Evidence) :
    review check_0713ee63705a_23 e = .missing ↔ gap check_0713ee63705a_23 e :=
  gap_iff check_0713ee63705a_23 e
example : tests check_0713ee63705a_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十八条（节选）　县（市、区）人民政府应当组织编制农村住宅设计方案，
组织活动
-/
def check_0713ee63705a_38 : Rule := ⟨"县（市、区）人民政府", .organize, "编制农村住宅设计方案"⟩
theorem rule_0713ee63705a_38 (e : Evidence) :
    review check_0713ee63705a_38 e = .missing ↔ gap check_0713ee63705a_38 e :=
  gap_iff check_0713ee63705a_38 e
example : tests check_0713ee63705a_38 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第六条（节选）　设区的市、县（市）人民政府应当加强城市地下管网信息综合管理工作，
加强工作
-/
def check_18369956bb4f_6 : Rule := ⟨"设区的市、县（市）人民政府", .strengthen, "城市地下管网信息综合管理工作"⟩
theorem rule_18369956bb4f_6 (e : Evidence) :
    review check_18369956bb4f_6 e = .missing ↔ gap check_18369956bb4f_6 e :=
  gap_iff check_18369956bb4f_6 e
example : tests check_18369956bb4f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十六条（节选）　居民委员会应当开展便民利民的社区服务活动，
开展活动
-/
def check_a2f8cfbacd3c_16 : Rule := ⟨"居民委员会", .conduct, "便民利民的社区服务活动"⟩
theorem rule_a2f8cfbacd3c_16 (e : Evidence) :
    review check_a2f8cfbacd3c_16 e = .missing ↔ gap check_a2f8cfbacd3c_16 e :=
  gap_iff check_a2f8cfbacd3c_16 e
example : tests check_a2f8cfbacd3c_16 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第三十九条（节选）　高等学校应当加强创业教育，
加强工作
-/
def check_72cbf271705b_39 : Rule := ⟨"高等学校", .strengthen, "创业教育"⟩
theorem rule_72cbf271705b_39 (e : Evidence) :
    review check_72cbf271705b_39 e = .missing ↔ gap check_72cbf271705b_39 e :=
  gap_iff check_72cbf271705b_39 e
example : tests check_72cbf271705b_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十八条（节选）　县级人民政府文物行政主管部门和乡、镇人民政府应当加强对文物安全保护员的培训和指导。
加强工作
-/
def check_b2b559d2d279_28 : Rule := ⟨"县级人民政府文物行政主管部门和乡、镇人民政府", .strengthen, "对文物安全保护员的培训和指导"⟩
theorem rule_b2b559d2d279_28 (e : Evidence) :
    review check_b2b559d2d279_28 e = .missing ↔ gap check_b2b559d2d279_28 e :=
  gap_iff check_b2b559d2d279_28 e
example : tests check_b2b559d2d279_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十二条（节选）　县级以上人民政府应当加强文物征集工作，
加强工作
-/
def check_b2b559d2d279_42 : Rule := ⟨"县级以上人民政府", .strengthen, "文物征集工作"⟩
theorem rule_b2b559d2d279_42 (e : Evidence) :
    review check_b2b559d2d279_42 e = .missing ↔ gap check_b2b559d2d279_42 e :=
  gap_iff check_b2b559d2d279_42 e
example : tests check_b2b559d2d279_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第二十六条（节选）　上级人民政府及其有关部门应当加强对少数民族传统工艺美术、非物质文化遗产和名胜古迹、文物等物质文化遗产的保护和抢救工作，
加强工作
-/
def check_5756c71ddf44_26 : Rule := ⟨"上级人民政府及其有关部门", .strengthen, "对少数民族传统工艺美术、非物质文化遗产和名胜古迹、文物等物质文化遗产的保护和抢救工作"⟩
theorem rule_5756c71ddf44_26 (e : Evidence) :
    review check_5756c71ddf44_26 e = .missing ↔ gap check_5756c71ddf44_26 e :=
  gap_iff check_5756c71ddf44_26 e
example : tests check_5756c71ddf44_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位和其他组织应当加强平安建设教育培训和宣传工作，
加强工作
-/
def check_64f30e7d3c81_9 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他组织", .strengthen, "平安建设教育培训和宣传工作"⟩
theorem rule_64f30e7d3c81_9 (e : Evidence) :
    review check_64f30e7d3c81_9 e = .missing ↔ gap check_64f30e7d3c81_9 e :=
  gap_iff check_64f30e7d3c81_9 e
example : tests check_64f30e7d3c81_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十一条（节选）　县级以上人民政府应当加强平安边界建设，
加强工作
-/
def check_64f30e7d3c81_41 : Rule := ⟨"县级以上人民政府", .strengthen, "平安边界建设"⟩
theorem rule_64f30e7d3c81_41 (e : Evidence) :
    review check_64f30e7d3c81_41 e = .missing ↔ gap check_64f30e7d3c81_41 e :=
  gap_iff check_64f30e7d3c81_41 e
example : tests check_64f30e7d3c81_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十三条（节选）　客运经营者、货运经营者应当加强对车辆的维护和检测，
加强工作
-/
def check_a72f1bb9e6b2_23 : Rule := ⟨"客运经营者、货运经营者", .strengthen, "对车辆的维护和检测"⟩
theorem rule_a72f1bb9e6b2_23 (e : Evidence) :
    review check_a72f1bb9e6b2_23 e = .missing ↔ gap check_a72f1bb9e6b2_23 e :=
  gap_iff check_a72f1bb9e6b2_23 e
example : tests check_a72f1bb9e6b2_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第四条（节选）　省人民政府应当加强对民用机场管理的领导和组织协调，
加强工作
-/
def check_31b9e74b77e8_4 : Rule := ⟨"省人民政府", .strengthen, "对民用机场管理的领导和组织协调"⟩
theorem rule_31b9e74b77e8_4 (e : Evidence) :
    review check_31b9e74b77e8_4 e = .missing ↔ gap check_31b9e74b77e8_4 e :=
  gap_iff check_31b9e74b77e8_4 e
example : tests check_31b9e74b77e8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三条（节选）　省人民政府水行政主管部门应当加强水文队伍建设，
加强工作
-/
def check_27b0267123e0_3 : Rule := ⟨"省人民政府水行政主管部门", .strengthen, "水文队伍建设"⟩
theorem rule_27b0267123e0_3 (e : Evidence) :
    review check_27b0267123e0_3 e = .missing ↔ gap check_27b0267123e0_3 e :=
  gap_iff check_27b0267123e0_3 e
example : tests check_27b0267123e0_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十四条（节选）　永定河流域县级以上人民政府文化和旅游、文物行政、住房城乡建设、水行政等部门应当组织对流域文化资源进行调查和认定，
组织活动
-/
def check_6f3c9167d9fc_44 : Rule := ⟨"永定河流域县级以上人民政府文化和旅游、文物行政、住房城乡建设、水行政等部门", .organize, "对流域文化资源进行调查和认定"⟩
theorem rule_6f3c9167d9fc_44 (e : Evidence) :
    review check_6f3c9167d9fc_44 e = .missing ↔ gap check_6f3c9167d9fc_44 e :=
  gap_iff check_6f3c9167d9fc_44 e
example : tests check_6f3c9167d9fc_44 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十三条（节选）　网信、电信、公安等部门应当加强对网络服务提供者和网络用户的法治宣传教育，
加强工作
-/
def check_413d8c4abd9b_33 : Rule := ⟨"网信、电信、公安等部门", .strengthen, "对网络服务提供者和网络用户的法治宣传教育"⟩
theorem rule_413d8c4abd9b_33 (e : Evidence) :
    review check_413d8c4abd9b_33 e = .missing ↔ gap check_413d8c4abd9b_33 e :=
  gap_iff check_413d8c4abd9b_33 e
example : tests check_413d8c4abd9b_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第三十八条（节选）　文化和旅游、新闻出版、广播电视、电影、网信等部门应当加强法治文化建设，
加强工作
-/
def check_413d8c4abd9b_38 : Rule := ⟨"文化和旅游、新闻出版、广播电视、电影、网信等部门", .strengthen, "法治文化建设"⟩
theorem rule_413d8c4abd9b_38 (e : Evidence) :
    review check_413d8c4abd9b_38 e = .missing ↔ gap check_413d8c4abd9b_38 e :=
  gap_iff check_413d8c4abd9b_38 e
example : tests check_413d8c4abd9b_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十六条（节选）　应急管理、公安、住房和城乡建设、市场监督管理等有关部门以及消防救援机构应当加强在消防监督检查、消防设计审查验收、消防行政处罚、火灾隐患排查治理、火灾事故调查、消防信息化建设等方面的联合执法和信息共享。
加强工作
-/
def check_7f6d626aee9b_66 : Rule := ⟨"应急管理、公安、住房和城乡建设、市场监督管理等有关部门以及消防救援机构", .strengthen, "在消防监督检查、消防设计审查验收、消防行政处罚、火灾隐患排查治理、火灾事故调查、消防信息化建设等方面的联合执法和信息共享"⟩
theorem rule_7f6d626aee9b_66 (e : Evidence) :
    review check_7f6d626aee9b_66 e = .missing ↔ gap check_7f6d626aee9b_66 e :=
  gap_iff check_7f6d626aee9b_66 e
example : tests check_7f6d626aee9b_66 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第十五条（节选）　省、设区的市人民政府及其应急管理、发展改革、交通运输、商务等有关部门和邮政管理机构应当加强应急物流体系建设，
加强工作
-/
def check_6271251644c5_15 : Rule := ⟨"省、设区的市人民政府及其应急管理、发展改革、交通运输、商务等有关部门和邮政管理机构", .strengthen, "应急物流体系建设"⟩
theorem rule_6271251644c5_15 (e : Evidence) :
    review check_6271251644c5_15 e = .missing ↔ gap check_6271251644c5_15 e :=
  gap_iff check_6271251644c5_15 e
example : tests check_6271251644c5_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第十五条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当加强联动和协调配合，
加强工作
-/
def check_11bc839b1335_15 : Rule := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门", .strengthen, "联动和协调配合"⟩
theorem rule_11bc839b1335_15 (e : Evidence) :
    review check_11bc839b1335_15 e = .missing ↔ gap check_11bc839b1335_15 e :=
  gap_iff check_11bc839b1335_15 e
example : tests check_11bc839b1335_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十二条（节选）　人民法院应当加强知识产权诉讼指引，
加强工作
-/
def check_e6bc2931737d_42 : Rule := ⟨"人民法院", .strengthen, "知识产权诉讼指引"⟩
theorem rule_e6bc2931737d_42 (e : Evidence) :
    review check_e6bc2931737d_42 e = .missing ↔ gap check_e6bc2931737d_42 e :=
  gap_iff check_e6bc2931737d_42 e
example : tests check_e6bc2931737d_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第五条（节选）　各级人民政府应当加强对科普工作的领导和管理，
加强工作
-/
def check_a84fe293e96d_5 : Rule := ⟨"各级人民政府", .strengthen, "对科普工作的领导和管理"⟩
theorem rule_a84fe293e96d_5 (e : Evidence) :
    review check_a84fe293e96d_5 e = .missing ↔ gap check_a84fe293e96d_5 e :=
  gap_iff check_a84fe293e96d_5 e
example : tests check_a84fe293e96d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十六条（节选）　影视生产、发行、放映单位应当加强科普影视作品的制作、发行和放映。
加强工作
-/
def check_a84fe293e96d_16 : Rule := ⟨"影视生产、发行、放映单位", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_a84fe293e96d_16 (e : Evidence) :
    review check_a84fe293e96d_16 e = .missing ↔ gap check_a84fe293e96d_16 e :=
  gap_iff check_a84fe293e96d_16 e
example : tests check_a84fe293e96d_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四条（节选）　县级以上人民政府应当加强对科学技术进步工作的领导，
加强工作
-/
def check_cbd3cffa2f55_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对科学技术进步工作的领导"⟩
theorem rule_cbd3cffa2f55_4 (e : Evidence) :
    review check_cbd3cffa2f55_4 e = .missing ↔ gap check_cbd3cffa2f55_4 e :=
  gap_iff check_cbd3cffa2f55_4 e
example : tests check_cbd3cffa2f55_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第十二条（节选）　县级以上人民政府教育、民政等部门和残联等组织应当加强残疾人教育培训工作，
加强工作
-/
def check_1b439d67e303_12 : Rule := ⟨"县级以上人民政府教育、民政等部门和残联等组织", .strengthen, "残疾人教育培训工作"⟩
theorem rule_1b439d67e303_12 (e : Evidence) :
    review check_1b439d67e303_12 e = .missing ↔ gap check_1b439d67e303_12 e :=
  gap_iff check_1b439d67e303_12 e
example : tests check_1b439d67e303_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十条（节选）　县级以上人民政府及其人力资源和社会保障等有关部门应当加强老年人才资源开发，
加强工作
-/
def check_278e2a2c3dd0_50 : Rule := ⟨"县级以上人民政府及其人力资源和社会保障等有关部门", .strengthen, "老年人才资源开发"⟩
theorem rule_278e2a2c3dd0_50 (e : Evidence) :
    review check_278e2a2c3dd0_50 e = .missing ↔ gap check_278e2a2c3dd0_50 e :=
  gap_iff check_278e2a2c3dd0_50 e
example : tests check_278e2a2c3dd0_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十九条（节选）　衡水市、自然保护区内县级人民政府应当加强对自然保护区内源污染的治理，
加强工作
-/
def check_98953e5f8e97_39 : Rule := ⟨"衡水市、自然保护区内县级人民政府", .strengthen, "对自然保护区内源污染的治理"⟩
theorem rule_98953e5f8e97_39 (e : Evidence) :
    review check_98953e5f8e97_39 e = .missing ↔ gap check_98953e5f8e97_39 e :=
  gap_iff check_98953e5f8e97_39 e
example : tests check_98953e5f8e97_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
