import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十四条（节选）　市、区县（自治县）人民政府及有关部门应当协调供水、供电、供气等单位，采取增加供给、错峰调配等方式，保障中小企业生产经营需求，
列明手段与对应事项核对
-/
def check_01a011b1d5d0_44 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门应当协调供水、供电、供气等单位，采取", ["增加供给", "错峰调配"], "方式", "保障中小企业生产经营需求"⟩
theorem rule_01a011b1d5d0_44 (e : Evidence) :
    review check_01a011b1d5d0_44 e = .listed ↔ matched check_01a011b1d5d0_44 e :=
  listed_iff check_01a011b1d5d0_44 e
example : tests check_01a011b1d5d0_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十四条（节选）　实施区域协调发展战略，开展区县协同、川渝等省际协同，健全完善政策制度，通过基础设施互联互通、产业联动、创新开放协同等机制，形成结构科学、集约高效、功能互补的乡村振兴发展空间格局。
列明手段与对应事项核对
-/
def check_50f12768379e_44 : Rule :=
  ⟨"实施区域协调发展战略，开展区县协同、川渝等省际协同，健全完善政策制度，通过", ["基础设施互联互通", "产业联动", "创新开放协同"], "机制", "形成结构科学、集约高效、功能互补的乡村振兴发展空间格局"⟩
theorem rule_50f12768379e_44 (e : Evidence) :
    review check_50f12768379e_44 e = .listed ↔ matched check_50f12768379e_44 e :=
  listed_iff check_50f12768379e_44 e
example : tests check_50f12768379e_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十五条（节选）　对不执行决议、决定或者执行决议、决定不力的，通过询问、质询、特定问题调查等方式加强监督。
列明手段与对应事项核对
-/
def check_2fd623423ffc_15 : Rule :=
  ⟨"对不执行决议、决定或者执行决议、决定不力的，通过", ["询问", "质询", "特定问题调查"], "方式", "加强监督"⟩
theorem rule_2fd623423ffc_15 (e : Evidence) :
    review check_2fd623423ffc_15 e = .listed ↔ matched check_2fd623423ffc_15 e :=
  listed_iff check_2fd623423ffc_15 e
example : tests check_2fd623423ffc_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十六条（节选）　市、区县（自治县）人民代表大会常务委员会通过听取和审议专项工作报告、开展规范性文件备案审查和执法检查等方式，加强优化营商环境工作的监督。
列明手段与对应事项核对
-/
def check_f5a18c8da102_76 : Rule :=
  ⟨"市、区县（自治县）人民代表大会常务委员会通过", ["听取和审议专项工作报告", "开展规范性文件备案审查和执法检查"], "方式", "加强优化营商环境工作的监督"⟩
theorem rule_f5a18c8da102_76 (e : Evidence) :
    review check_f5a18c8da102_76 e = .listed ↔ matched check_f5a18c8da102_76 e :=
  listed_iff check_f5a18c8da102_76 e
example : tests check_f5a18c8da102_76 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第九条（节选）　各级财政部门安排科学技术、基本建设投资、技术改造的经费以及农业综合开发支出等经费应提取一定比例的资金，采取投资、贷款贴息、补助资金和风险投资等形式支持科技成果转化。
列明手段与对应事项核对
-/
def check_a891e7501187_9 : Rule :=
  ⟨"各级财政部门安排科学技术、基本建设投资、技术改造的经费以及农业综合开发支出等经费应提取一定比例的资金，采取", ["投资", "贷款贴息", "补助资金和风险投资"], "形式", "支持科技成果转化"⟩
theorem rule_a891e7501187_9 (e : Evidence) :
    review check_a891e7501187_9 e = .listed ↔ matched check_a891e7501187_9 e :=
  listed_iff check_a891e7501187_9 e
example : tests check_a891e7501187_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十条（节选）　鼓励和支持养老机构、家政服务企业、物业服务企业、社会工作服务机构、志愿服务组织等通过上门服务、远程支持等方式，为居家老年人提供生活照料、助餐助浴、康复护理、精神慰藉、代办代买等养老服务，
列明手段与对应事项核对
-/
def check_d1e863f783fb_30 : Rule :=
  ⟨"鼓励和支持养老机构、家政服务企业、物业服务企业、社会工作服务机构、志愿服务组织等通过", ["上门服务", "远程支持"], "方式", "为居家老年人提供生活照料、助餐助浴、康复护理、精神慰藉、代办代买等养老服务"⟩
theorem rule_d1e863f783fb_30 (e : Evidence) :
    review check_d1e863f783fb_30 e = .listed ↔ matched check_d1e863f783fb_30 e :=
  listed_iff check_d1e863f783fb_30 e
example : tests check_d1e863f783fb_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十四条（节选）　人大常委会通过听取和审议专项工作报告和履职情况报告、视察工作、执法检查、提出质询、工作评议等方式，监督决定任命、任命、批准任命的国家机关工作人员依法履行职责。
列明手段与对应事项核对
-/
def check_d247b3f1c772_34 : Rule :=
  ⟨"人大常委会通过", ["听取和审议专项工作报告和履职情况报告", "视察工作", "执法检查", "提出质询", "工作评议"], "方式", "监督决定任命、任命、批准任命的国家机关工作人员依法履行职责"⟩
theorem rule_d247b3f1c772_34 (e : Evidence) :
    review check_d247b3f1c772_34 e = .listed ↔ matched check_d247b3f1c772_34 e :=
  listed_iff check_d247b3f1c772_34 e
example : tests check_d247b3f1c772_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等形式，发挥地方立法的实施性、补充性、探索性作用。
列明手段与对应事项核对
-/
def check_6e1533977beb_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释法规"], "形式", "发挥地方立法的实施性、补充性、探索性作用"⟩
theorem rule_6e1533977beb_10 (e : Evidence) :
    review check_6e1533977beb_10 e = .listed ↔ matched check_6e1533977beb_10 e :=
  listed_iff check_6e1533977beb_10 e
example : tests check_6e1533977beb_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第九条（节选）　农村移民在本市行政区域内以农业生产形式安置的，安置地的区县（自治县）人民政府应采取调整、开发、改造等措施，给农村移民每人安排一份不低于安置地人均标准的耕地。
列明手段与对应事项核对
-/
def check_540e00300e52_9 : Rule :=
  ⟨"农村移民在本市行政区域内以农业生产形式安置的，安置地的区县（自治县）人民政府应采取", ["调整", "开发", "改造"], "措施", "给农村移民每人安排一份不低于安置地人均标准的耕地"⟩
theorem rule_540e00300e52_9 (e : Evidence) :
    review check_540e00300e52_9 e = .listed ↔ matched check_540e00300e52_9 e :=
  listed_iff check_540e00300e52_9 e
example : tests check_540e00300e52_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十七条（节选）　绿化委员会统一领导本行政区域内的全民义务植树工作，引导社会公众通过造林绿化、抚育管护、自然保护、认种认养、设施修建、捐资捐物、志愿服务等形式履行植树义务。
列明手段与对应事项核对
-/
def check_6a51f6bb66ea_17 : Rule :=
  ⟨"绿化委员会统一领导本行政区域内的全民义务植树工作，引导社会公众通过", ["造林绿化", "抚育管护", "自然保护", "认种认养", "设施修建", "捐资捐物", "志愿服务"], "形式", "履行植树义务"⟩
theorem rule_6a51f6bb66ea_17 (e : Evidence) :
    review check_6a51f6bb66ea_17 e = .listed ↔ matched check_6a51f6bb66ea_17 e :=
  listed_iff check_6a51f6bb66ea_17 e
example : tests check_6a51f6bb66ea_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第七条（节选）　鼓励企业、高等学校、科研机构等单位或者个人通过投入资金、场地、技术、数据等方式，为青年创业提供支持和服务。
列明手段与对应事项核对
-/
def check_ea51b41c1ea1_7 : Rule :=
  ⟨"鼓励企业、高等学校、科研机构等单位或者个人通过", ["投入资金", "场地", "技术", "数据"], "方式", "为青年创业提供支持和服务"⟩
theorem rule_ea51b41c1ea1_7 (e : Evidence) :
    review check_ea51b41c1ea1_7 e = .listed ↔ matched check_ea51b41c1ea1_7 e :=
  listed_iff check_ea51b41c1ea1_7 e
example : tests check_ea51b41c1ea1_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三条（节选）　市、区县（自治县）人民政府及其相关部门应当对非物质文化遗产采取认定、记录、建档等措施予以保存，
列明手段与对应事项核对
-/
def check_004e049e1fa0_3 : Rule :=
  ⟨"市、区县（自治县）人民政府及其相关部门应当对非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_004e049e1fa0_3 (e : Evidence) :
    review check_004e049e1fa0_3 e = .listed ↔ matched check_004e049e1fa0_3 e :=
  listed_iff check_004e049e1fa0_3 e
example : tests check_004e049e1fa0_3 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
