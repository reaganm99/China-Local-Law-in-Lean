import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十二条（节选）　职工董事、职工监事由公司职工通过职工代表大会、职工大会等形式民主选举产生。
列明手段与对应事项核对
-/
def check_441b8cf717e2_52 : Rule :=
  ⟨"职工董事、职工监事由公司职工通过", ["职工代表大会", "职工大会"], "形式", "民主选举产生"⟩
theorem rule_441b8cf717e2_52 (e : Evidence) :
    review check_441b8cf717e2_52 e = .listed ↔ matched check_441b8cf717e2_52 e :=
  listed_iff check_441b8cf717e2_52 e
example : tests check_441b8cf717e2_52 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十八条（节选）　市、区县人民代表大会及其常务委员会通过听取和审议专项工作报告、执法检查、规范性文件备案审查、专题询问、质询、特定问题调查等方式，开展营商环境监督。
列明手段与对应事项核对
-/
def check_3f81740941e3_58 : Rule :=
  ⟨"市、区县人民代表大会及其常务委员会通过", ["听取和审议专项工作报告", "执法检查", "规范性文件备案审查", "专题询问", "质询", "特定问题调查"], "方式", "开展营商环境监督"⟩
theorem rule_3f81740941e3_58 (e : Evidence) :
    review check_3f81740941e3_58 e = .listed ↔ matched check_3f81740941e3_58 e :=
  listed_iff check_3f81740941e3_58 e
example : tests check_3f81740941e3_58 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十一条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强地方立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_c6e29f0666d5_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_c6e29f0666d5_11 (e : Evidence) :
    review check_c6e29f0666d5_11 e = .listed ↔ matched check_c6e29f0666d5_11 e :=
  listed_iff check_c6e29f0666d5_11 e
example : tests check_c6e29f0666d5_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十九条（节选）　市人民代表大会常务委员会通过聘请专家顾问、设立地方立法研究服务基地等形式，为地方立法工作提供咨询服务和智力支持。
列明手段与对应事项核对
-/
def check_c6e29f0666d5_69 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["聘请专家顾问", "设立地方立法研究服务基地"], "形式", "为地方立法工作提供咨询服务和智力支持"⟩
theorem rule_c6e29f0666d5_69 (e : Evidence) :
    review check_c6e29f0666d5_69 e = .listed ↔ matched check_c6e29f0666d5_69 e :=
  listed_iff check_c6e29f0666d5_69 e
example : tests check_c6e29f0666d5_69 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第七条（节选）　本市采取财政、政府采购等措施推广应用节能环保型和新能源机动车、非道路移动机械，
列明手段与对应事项核对
-/
def check_e93ddb2ef599_7 : Rule :=
  ⟨"本市采取", ["财政", "政府采购"], "措施", "推广应用节能环保型和新能源机动车、非道路移动机械"⟩
theorem rule_e93ddb2ef599_7 (e : Evidence) :
    review check_e93ddb2ef599_7 e = .listed ↔ matched check_e93ddb2ef599_7 e :=
  listed_iff check_e93ddb2ef599_7 e
example : tests check_e93ddb2ef599_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第九条（节选）　通过封山育林、植树造林、兴修水利、修建梯田等措施，建立水土流失综合防护体系。
列明手段与对应事项核对
-/
def check_6dd2040e348e_9 : Rule :=
  ⟨"通过", ["封山育林", "植树造林", "兴修水利", "修建梯田"], "措施", "建立水土流失综合防护体系"⟩
theorem rule_6dd2040e348e_9 (e : Evidence) :
    review check_6dd2040e348e_9 e = .listed ↔ matched check_6dd2040e348e_9 e :=
  listed_iff check_6dd2040e348e_9 e
example : tests check_6dd2040e348e_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十条（节选）　在沿黄风沙区治理风沙危害，应当坚持沟、渠、路、林相结合的原则，采取开发水源、营造林网林带、平整土地、放淤压沙等措施，建立农田防风固沙防护体系。
列明手段与对应事项核对
-/
def check_6dd2040e348e_10 : Rule :=
  ⟨"在沿黄风沙区治理风沙危害，应当坚持沟、渠、路、林相结合的原则，采取", ["开发水源", "营造林网林带", "平整土地", "放淤压沙"], "措施", "建立农田防风固沙防护体系"⟩
theorem rule_6dd2040e348e_10 (e : Evidence) :
    review check_6dd2040e348e_10 e = .listed ↔ matched check_6dd2040e348e_10 e :=
  listed_iff check_6dd2040e348e_10 e
example : tests check_6dd2040e348e_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十二条（节选）　社会评价由绩效管理工作机构每年通过专题问卷调查、12345市民服务热线电话访问等方式，组织社会公众对绩效责任单位的总体工作情况进行满意度评价并征求意见。
列明手段与对应事项核对
-/
def check_183554a0a20c_22 : Rule :=
  ⟨"社会评价由绩效管理工作机构每年通过", ["专题问卷调查", "12345市民服务热线电话访问"], "方式", "组织社会公众对绩效责任单位的总体工作情况进行满意度评价并征求意见"⟩
theorem rule_183554a0a20c_22 (e : Evidence) :
    review check_183554a0a20c_22 e = .listed ↔ matched check_183554a0a20c_22 e :=
  listed_iff check_183554a0a20c_22 e
example : tests check_183554a0a20c_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
