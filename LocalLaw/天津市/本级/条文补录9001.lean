import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十二条（节选）　(四)以招标、拍卖、公开协商等方式取得的荒地等土地承包经营权；
列明手段与对应事项核对
-/
def check_33d26e8efb13_52 : Rule :=
  ⟨"(四)以", ["招标", "拍卖", "公开协商"], "方式", "取得的荒地等土地承包经营权"⟩
theorem rule_33d26e8efb13_52 (e : Evidence) :
    review check_33d26e8efb13_52 e = .listed ↔ matched check_33d26e8efb13_52 e :=
  listed_iff check_33d26e8efb13_52 e
example : tests check_33d26e8efb13_52 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第九条（节选）　常务委员会应当有计划地组织代表参加履职学习培训和交流，通过专题讲座、交流研讨、现场教学等方式，组织代表学习贯彻党的理论和路线、方针、政策，
列明手段与对应事项核对
-/
def check_a6680a482672_9 : Rule :=
  ⟨"常务委员会应当有计划地组织代表参加履职学习培训和交流，通过", ["专题讲座", "交流研讨", "现场教学"], "方式", "组织代表学习贯彻党的理论和路线、方针、政策"⟩
theorem rule_a6680a482672_9 (e : Evidence) :
    review check_a6680a482672_9 e = .listed ↔ matched check_a6680a482672_9 e :=
  listed_iff check_a6680a482672_9 e
example : tests check_a6680a482672_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十六条（节选）　交付电费可以采取抄表付费、预付电费和预购电等方式，交付电费的期限和办法按照合同的约定执行。
可选手段及所属事项核对
-/
def check_1932c9dd51bc_26 : Rule :=
  ⟨"交付电费可以采取", ["抄表付费", "预付电费和预购电"], "方式", "交付电费的期限和办法按照合同的约定执行"⟩
theorem rule_1932c9dd51bc_26 (e : Evidence) :
    review check_1932c9dd51bc_26 e = .listed ↔ matched check_1932c9dd51bc_26 e :=
  listed_iff check_1932c9dd51bc_26 e
example : tests check_1932c9dd51bc_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十一条（节选）　新闻媒体应当发挥正确舆论引导作用，宣传报道全民阅读活动，通过开辟专版专栏、策划专题节目、推介优秀出版物、普及阅读知识、刊播全民阅读公益广告等方式提供全民阅读服务，
列明手段与对应事项核对
-/
def check_9bfd96fc31c7_21 : Rule :=
  ⟨"新闻媒体应当发挥正确舆论引导作用，宣传报道全民阅读活动，通过", ["开辟专版专栏", "策划专题节目", "推介优秀出版物", "普及阅读知识", "刊播全民阅读公益广告"], "方式", "提供全民阅读服务"⟩
theorem rule_9bfd96fc31c7_21 (e : Evidence) :
    review check_9bfd96fc31c7_21 e = .listed ↔ matched check_9bfd96fc31c7_21 e :=
  listed_iff check_9bfd96fc31c7_21 e
example : tests check_9bfd96fc31c7_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十五条（节选）　本市鼓励金融机构通过创新金融产品和服务、优化业务流程等方式，为农民和农业生产经营组织购买先进适用的农业机械提供金融支持和服务。
列明手段与对应事项核对
-/
def check_140d55b85f46_35 : Rule :=
  ⟨"本市鼓励金融机构通过", ["创新金融产品和服务", "优化业务流程"], "方式", "为农民和农业生产经营组织购买先进适用的农业机械提供金融支持和服务"⟩
theorem rule_140d55b85f46_35 (e : Evidence) :
    review check_140d55b85f46_35 e = .listed ↔ matched check_140d55b85f46_35 e :=
  listed_iff check_140d55b85f46_35 e
example : tests check_140d55b85f46_35 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十二条（节选）　各级国家农业技术推广机构应当根据农事、农时，采取集中授课、现场观摩、学习培训、远程教育等方式，组织开展农业实用技术培训。
列明手段与对应事项核对
-/
def check_dbe5e9489fa4_22 : Rule :=
  ⟨"各级国家农业技术推广机构应当根据农事、农时，采取", ["集中授课", "现场观摩", "学习培训", "远程教育"], "方式", "组织开展农业实用技术培训"⟩
theorem rule_dbe5e9489fa4_22 (e : Evidence) :
    review check_dbe5e9489fa4_22 e = .listed ↔ matched check_dbe5e9489fa4_22 e :=
  listed_iff check_dbe5e9489fa4_22 e
example : tests check_dbe5e9489fa4_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第七十五条（节选）　市和区人民代表大会常务委员会通过依法听取和审议专项工作报告、开展执法检查、专题询问、专题调研等方式，加强对本条例实施情况的监督。
列明手段与对应事项核对
-/
def check_d33e5e249ba3_75 : Rule :=
  ⟨"市和区人民代表大会常务委员会通过", ["依法听取和审议专项工作报告", "开展执法检查", "专题询问", "专题调研"], "方式", "加强对本条例实施情况的监督"⟩
theorem rule_d33e5e249ba3_75 (e : Evidence) :
    review check_d33e5e249ba3_75 e = .listed ↔ matched check_d33e5e249ba3_75 e :=
  listed_iff check_d33e5e249ba3_75 e
example : tests check_d33e5e249ba3_75 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十四条（节选）　审判机关、检察机关应当将法治宣传教育与司法过程有机结合，利用办理案件各个环节充分释法说理，运用公开开庭、庭审直播、生效法律文书统一上网和公开查询等形式宣传法律法规。
列明手段与对应事项核对
-/
def check_aac27703cae1_14 : Rule :=
  ⟨"审判机关、检察机关应当将法治宣传教育与司法过程有机结合，利用办理案件各个环节充分释法说理，运用", ["公开开庭", "庭审直播", "生效法律文书统一上网和公开查询"], "形式", "宣传法律法规"⟩
theorem rule_aac27703cae1_14 (e : Evidence) :
    review check_aac27703cae1_14 e = .listed ↔ matched check_aac27703cae1_14 e :=
  listed_iff check_aac27703cae1_14 e
example : tests check_aac27703cae1_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十六条（节选）　本市落实国家工作人员学法用法考法制度，健全国家工作人员日常学法、领导干部集体学法、重大决策前学法等制度，通过法治培训、组织年度考法、旁听案件庭审等方式，增强国家工作人员的法治思维，
列明手段与对应事项核对
-/
def check_aac27703cae1_16 : Rule :=
  ⟨"本市落实国家工作人员学法用法考法制度，健全国家工作人员日常学法、领导干部集体学法、重大决策前学法等制度，通过", ["法治培训", "组织年度考法", "旁听案件庭审"], "方式", "增强国家工作人员的法治思维"⟩
theorem rule_aac27703cae1_16 (e : Evidence) :
    review check_aac27703cae1_16 e = .listed ↔ matched check_aac27703cae1_16 e :=
  listed_iff check_aac27703cae1_16 e
example : tests check_aac27703cae1_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十七条（节选）　报刊、广播、电视及网络媒体等，应当结合各自特点，通过开设宣传栏目、专题节目等方式，开展生态文明教育公益宣传。
列明手段与对应事项核对
-/
def check_23eba352c589_17 : Rule :=
  ⟨"报刊、广播、电视及网络媒体等，应当结合各自特点，通过", ["开设宣传栏目", "专题节目"], "方式", "开展生态文明教育公益宣传"⟩
theorem rule_23eba352c589_17 (e : Evidence) :
    review check_23eba352c589_17 e = .listed ↔ matched check_23eba352c589_17 e :=
  listed_iff check_23eba352c589_17 e
example : tests check_23eba352c589_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十三条（节选）　本市加强生态文明建设新闻宣传工作，通过召开新闻发布会、媒体见面会等形式，主动发布生态文明建设相关工作进展和成效。
列明手段与对应事项核对
-/
def check_23eba352c589_23 : Rule :=
  ⟨"本市加强生态文明建设新闻宣传工作，通过", ["召开新闻发布会", "媒体见面会"], "形式", "主动发布生态文明建设相关工作进展和成效"⟩
theorem rule_23eba352c589_23 (e : Evidence) :
    review check_23eba352c589_23 e = .listed ↔ matched check_23eba352c589_23 e :=
  listed_iff check_23eba352c589_23 e
example : tests check_23eba352c589_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第二十七条（节选）　(四)采用录音、录像、拍照、笔录、检测等手段收集证据；
列明手段与对应事项核对
-/
def check_42d4e63e4bc2_27 : Rule :=
  ⟨"(四)采用", ["录音", "录像", "拍照", "笔录", "检测"], "手段", "收集证据"⟩
theorem rule_42d4e63e4bc2_27 (e : Evidence) :
    review check_42d4e63e4bc2_27 e = .listed ↔ matched check_42d4e63e4bc2_27 e :=
  listed_iff check_42d4e63e4bc2_27 e
example : tests check_42d4e63e4bc2_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十二条（节选）　公证机构依法开展家事、商事等领域公证活动，通过固定事实、固化法律关系等形式，有效预防矛盾、化解纠纷。
列明手段与对应事项核对
-/
def check_2aa8d306f41a_42 : Rule :=
  ⟨"公证机构依法开展家事、商事等领域公证活动，通过", ["固定事实", "固化法律关系"], "形式", "有效预防矛盾、化解纠纷"⟩
theorem rule_2aa8d306f41a_42 (e : Evidence) :
    review check_2aa8d306f41a_42 e = .listed ↔ matched check_2aa8d306f41a_42 e :=
  listed_iff check_2aa8d306f41a_42 e
example : tests check_2aa8d306f41a_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
