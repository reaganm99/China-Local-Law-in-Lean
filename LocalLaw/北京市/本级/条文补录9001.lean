import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十一条（节选）　区人民政府可以根据需要统筹各方资源，建立房屋置换、收储企业运营平台，引导、鼓励历史文化街区、成片传统平房区和特色地区的房屋所有权人、使用人，自愿通过申请式退租、房屋置换等方式改善居住条件。
列明手段与对应事项核对
-/
def check_dfbd274d6aa0_61 : Rule :=
  ⟨"区人民政府可以根据需要统筹各方资源，建立房屋置换、收储企业运营平台，引导、鼓励历史文化街区、成片传统平房区和特色地区的房屋所有权人、使用人，自愿通过", ["申请式退租", "房屋置换"], "方式", "改善居住条件"⟩
theorem rule_dfbd274d6aa0_61 (e : Evidence) :
    review check_dfbd274d6aa0_61 e = .listed ↔ matched check_dfbd274d6aa0_61 e :=
  listed_iff check_dfbd274d6aa0_61 e
example : tests check_dfbd274d6aa0_61 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十九条（节选）　对不执行决议、决定或者执行决议、决定不力的，通过询问、质询、特定问题调查等方式加强监督。
列明手段与对应事项核对
-/
def check_e3ac9ceea7c0_19 : Rule :=
  ⟨"对不执行决议、决定或者执行决议、决定不力的，通过", ["询问", "质询", "特定问题调查"], "方式", "加强监督"⟩
theorem rule_e3ac9ceea7c0_19 (e : Evidence) :
    review check_e3ac9ceea7c0_19 e = .listed ↔ matched check_e3ac9ceea7c0_19 e :=
  listed_iff check_e3ac9ceea7c0_19 e
example : tests check_e3ac9ceea7c0_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十三条（节选）　本市鼓励单位和个人通过投资建设体育场地和设施、公益捐赠赞助群众性健身赛事和活动等方式支持全民健身。
列明手段与对应事项核对
-/
def check_a0ef8dd9b933_33 : Rule :=
  ⟨"本市鼓励单位和个人通过", ["投资建设体育场地和设施", "公益捐赠赞助群众性健身赛事和活动"], "方式", "支持全民健身"⟩
theorem rule_a0ef8dd9b933_33 (e : Evidence) :
    review check_a0ef8dd9b933_33 e = .listed ↔ matched check_a0ef8dd9b933_33 e :=
  listed_iff check_a0ef8dd9b933_33 e
example : tests check_a0ef8dd9b933_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十条（节选）　本市推进国际交往中心功能建设，利用公共文化产品、服务资源和赛会节展等平台，推动在公共文化服务领域开展国际交流合作，
列明手段与对应事项核对
-/
def check_70b7445c1a91_10 : Rule :=
  ⟨"本市推进国际交往中心功能建设，利用", ["公共文化产品", "服务资源和赛会节展"], "平台", "推动在公共文化服务领域开展国际交流合作"⟩
theorem rule_70b7445c1a91_10 (e : Evidence) :
    review check_70b7445c1a91_10 e = .listed ↔ matched check_70b7445c1a91_10 e :=
  listed_iff check_70b7445c1a91_10 e
example : tests check_70b7445c1a91_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十七条（节选）　起草法规案应当从国家和人民的整体利益出发，充分调查研究，做好协调工作，采取座谈会、论证会、公开征求意见等形式听取人民群众和社会各界的意见，
列明手段与对应事项核对
-/
def check_8d2ac0144783_17 : Rule :=
  ⟨"起草法规案应当从国家和人民的整体利益出发，充分调查研究，做好协调工作，采取", ["座谈会", "论证会", "公开征求意见"], "形式", "听取人民群众和社会各界的意见"⟩
theorem rule_8d2ac0144783_17 (e : Evidence) :
    review check_8d2ac0144783_17 e = .listed ↔ matched check_8d2ac0144783_17 e :=
  listed_iff check_8d2ac0144783_17 e
example : tests check_8d2ac0144783_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十四条（节选）　常务委员会通过开展预调研、建立预算预审查工作制度、聘请财经监督顾问、发挥专业智库作用等方式，加强财政经济监督工作支撑。
列明手段与对应事项核对
-/
def check_40a96db71e92_34 : Rule :=
  ⟨"常务委员会通过", ["开展预调研", "建立预算预审查工作制度", "聘请财经监督顾问", "发挥专业智库作用"], "方式", "加强财政经济监督工作支撑"⟩
theorem rule_40a96db71e92_34 (e : Evidence) :
    review check_40a96db71e92_34 e = .listed ↔ matched check_40a96db71e92_34 e :=
  listed_iff check_40a96db71e92_34 e
example : tests check_40a96db71e92_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十九条（节选）　本市按照政府主导、多方参与的原则，建立健全外商投资服务体系，通过规划引领、购买服务、政策激励等方式引导专业机构、商会、协会、企业等主体参与外商投资服务工作。
列明手段与对应事项核对
-/
def check_2139762f0f55_29 : Rule :=
  ⟨"本市按照政府主导、多方参与的原则，建立健全外商投资服务体系，通过", ["规划引领", "购买服务", "政策激励"], "方式", "引导专业机构、商会、协会、企业等主体参与外商投资服务工作"⟩
theorem rule_2139762f0f55_29 (e : Evidence) :
    review check_2139762f0f55_29 e = .listed ↔ matched check_2139762f0f55_29 e :=
  listed_iff check_2139762f0f55_29 e
example : tests check_2139762f0f55_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十二条（节选）　本市探索通过租赁、置换、入股等方式开展森林生态资源权益交易。
列明手段与对应事项核对
-/
def check_663cc1b16af1_32 : Rule :=
  ⟨"本市探索通过", ["租赁", "置换", "入股"], "方式", "开展森林生态资源权益交易"⟩
theorem rule_663cc1b16af1_32 (e : Evidence) :
    review check_663cc1b16af1_32 e = .listed ↔ matched check_663cc1b16af1_32 e :=
  listed_iff check_663cc1b16af1_32 e
example : tests check_663cc1b16af1_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第三十六条（节选）　本市通过品牌推广、评比表彰、组织培育等措施，支持、培育优秀志愿服务组织和志愿服务项目，
列明手段与对应事项核对
-/
def check_1c2eccfbe339_36 : Rule :=
  ⟨"本市通过", ["品牌推广", "评比表彰", "组织培育"], "措施", "支持、培育优秀志愿服务组织和志愿服务项目"⟩
theorem rule_1c2eccfbe339_36 (e : Evidence) :
    review check_1c2eccfbe339_36 e = .listed ↔ matched check_1c2eccfbe339_36 e :=
  listed_iff check_1c2eccfbe339_36 e
example : tests check_1c2eccfbe339_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第八条（节选）　诉求人可以自主选择以语音、文字、图片、视频等形式提出诉求，
列明手段与对应事项核对
-/
def check_d0b8878945dc_8 : Rule :=
  ⟨"诉求人可以自主选择以", ["语音", "文字", "图片", "视频"], "形式", "提出诉求"⟩
theorem rule_d0b8878945dc_8 (e : Evidence) :
    review check_d0b8878945dc_8 e = .listed ↔ matched check_d0b8878945dc_8 e :=
  listed_iff check_d0b8878945dc_8 e
example : tests check_d0b8878945dc_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十条（节选）　本市加强接诉即办工作队伍建设，采取分级分类培训、工作指导交流、经验总结推广等措施，提升各有关单位工作人员的政治、法律、业务素质和工作能力。
列明手段与对应事项核对
-/
def check_d0b8878945dc_30 : Rule :=
  ⟨"本市加强接诉即办工作队伍建设，采取", ["分级分类培训", "工作指导交流", "经验总结推广"], "措施", "提升各有关单位工作人员的政治、法律、业务素质和工作能力"⟩
theorem rule_d0b8878945dc_30 (e : Evidence) :
    review check_d0b8878945dc_30 e = .listed ↔ matched check_d0b8878945dc_30 e :=
  listed_iff check_d0b8878945dc_30 e
example : tests check_d0b8878945dc_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十一条（节选）　市、区人民政府及其有关部门通过政府购买服务、孵化扶持、鼓励公益事业单位设置社会工作专业岗位等方式，培育和发展未成年人保护社会组织，
列明手段与对应事项核对
-/
def check_1885527c062b_41 : Rule :=
  ⟨"市、区人民政府及其有关部门通过", ["政府购买服务", "孵化扶持", "鼓励公益事业单位设置社会工作专业岗位"], "方式", "培育和发展未成年人保护社会组织"⟩
theorem rule_1885527c062b_41 (e : Evidence) :
    review check_1885527c062b_41 e = .listed ↔ matched check_1885527c062b_41 e :=
  listed_iff check_1885527c062b_41 e
example : tests check_1885527c062b_41 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十六条（节选）　本市对湿地实行分级分类保护，按照湿地生态功能和环境效益的重要性，将湿地分为国家重要湿地、市级湿地、区级湿地和一般湿地，并对国家重要湿地、市级湿地和区级湿地采取设立湿地自然保护区、湿地公园、湿地自然保护小区等方式予以保护。
列明手段与对应事项核对
-/
def check_89753a224609_16 : Rule :=
  ⟨"本市对湿地实行分级分类保护，按照湿地生态功能和环境效益的重要性，将湿地分为国家重要湿地、市级湿地、区级湿地和一般湿地，并对国家重要湿地、市级湿地和区级湿地采取", ["设立湿地自然保护区", "湿地公园", "湿地自然保护小区"], "方式", "予以保护"⟩
theorem rule_89753a224609_16 (e : Evidence) :
    review check_89753a224609_16 e = .listed ↔ matched check_89753a224609_16 e :=
  listed_iff check_89753a224609_16 e
example : tests check_89753a224609_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四十六条（节选）　本市鼓励金融机构通过创新融资产品、开辟授信审批快速通道等方式，加大对生态涵养区的支持力度；
列明手段与对应事项核对
-/
def check_3c0366df0d92_46 : Rule :=
  ⟨"本市鼓励金融机构通过", ["创新融资产品", "开辟授信审批快速通道"], "方式", "加大对生态涵养区的支持力度"⟩
theorem rule_3c0366df0d92_46 (e : Evidence) :
    review check_3c0366df0d92_46 e = .listed ↔ matched check_3c0366df0d92_46 e :=
  listed_iff check_3c0366df0d92_46 e
example : tests check_3c0366df0d92_46 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十四条（节选）　市知识产权部门或者有关区人民政府设立的知识产权保护机构，通过专利预审、维权指导、保护协作等方式，提供知识产权保护服务，
列明手段与对应事项核对
-/
def check_37cf4ece56e5_14 : Rule :=
  ⟨"市知识产权部门或者有关区人民政府设立的知识产权保护机构，通过", ["专利预审", "维权指导", "保护协作"], "方式", "提供知识产权保护服务"⟩
theorem rule_37cf4ece56e5_14 (e : Evidence) :
    review check_37cf4ece56e5_14 e = .listed ↔ matched check_37cf4ece56e5_14 e :=
  listed_iff check_37cf4ece56e5_14 e
example : tests check_37cf4ece56e5_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三条（节选）　本市对本行政区域内的非物质文化遗产采取认定、记录、建档等措施予以保存，
列明手段与对应事项核对
-/
def check_b5d83e6244aa_3 : Rule :=
  ⟨"本市对本行政区域内的非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_b5d83e6244aa_3 (e : Evidence) :
    review check_b5d83e6244aa_3 e = .listed ↔ matched check_b5d83e6244aa_3 e :=
  listed_iff check_b5d83e6244aa_3 e
example : tests check_b5d83e6244aa_3 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
