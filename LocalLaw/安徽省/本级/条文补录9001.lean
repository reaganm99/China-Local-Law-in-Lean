import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十七条（节选）　编制常务委员会立法规划和立法计划，应当通过报刊、广播、电视、网络等媒体，征集公众、部门、人民团体和社会各方面的立法建议项目。
办理要求中的列举方式核对
-/
def check_f6f074ff7291_77 : Rule :=
  ⟨"编制常务委员会立法规划和立法计划，应当通过", ["报刊", "广播", "电视", "网络"], "媒体", "征集公众、部门、人民团体和社会各方面的立法建议项目"⟩
theorem rule_f6f074ff7291_77 (e : Evidence) :
    review check_f6f074ff7291_77 e = .listed ↔ matched check_f6f074ff7291_77 e :=
  listed_iff check_f6f074ff7291_77 e
example : tests check_f6f074ff7291_77 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十四条（节选）　常务委员会会议运用现代信息技术，通过会议文件资料电子化、网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
列明手段与对应事项核对
-/
def check_2ae63ddb6c9a_14 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，通过", ["会议文件资料电子化", "网络视频"], "方式", "为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_2ae63ddb6c9a_14 (e : Evidence) :
    review check_2ae63ddb6c9a_14 e = .listed ↔ matched check_2ae63ddb6c9a_14 e :=
  listed_iff check_2ae63ddb6c9a_14 e
example : tests check_2ae63ddb6c9a_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十一条（节选）　采用网络、电视等方式销售商品的经营者和网络、电视等销售平台经营者，
列明手段与对应事项核对
-/
def check_5ab207dc2548_11 : Rule :=
  ⟨"采用", ["网络", "电视"], "方式", "销售商品的经营者和网络、电视等销售平台经营者"⟩
theorem rule_5ab207dc2548_11 (e : Evidence) :
    review check_5ab207dc2548_11 e = .listed ↔ matched check_5ab207dc2548_11 e :=
  listed_iff check_5ab207dc2548_11 e
example : tests check_5ab207dc2548_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十九条（节选）　以技术转让、技术承包、技术设计等形式提供农村能源技术，
列明手段与对应事项核对
-/
def check_4d620c48defe_19 : Rule :=
  ⟨"以", ["技术转让", "技术承包", "技术设计"], "形式", "提供农村能源技术"⟩
theorem rule_4d620c48defe_19 (e : Evidence) :
    review check_4d620c48defe_19 e = .listed ↔ matched check_4d620c48defe_19 e :=
  listed_iff check_4d620c48defe_19 e
example : tests check_4d620c48defe_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第二十九条（节选）　对规范性文件进行审查，可以通过座谈会、听证会、论证会、委托第三方研究等方式，听取国家机关、社会组织、企业事业单位、人大代表、政协委员、专家学者以及利益相关方的意见。
可选手段及所属事项核对
-/
def check_b59bc37483d7_29 : Rule :=
  ⟨"对规范性文件进行审查，可以通过", ["座谈会", "听证会", "论证会", "委托第三方研究"], "方式", "听取国家机关、社会组织、企业事业单位、人大代表、政协委员、专家学者以及利益相关方的意见"⟩
theorem rule_b59bc37483d7_29 (e : Evidence) :
    review check_b59bc37483d7_29 e = .listed ↔ matched check_b59bc37483d7_29 e :=
  listed_iff check_b59bc37483d7_29 e
example : tests check_b59bc37483d7_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第四条（节选）　（三）以产品说明、实物样品等方式表明的质量状况；
列明手段与对应事项核对
-/
def check_2ddd2eea2da8_4 : Rule :=
  ⟨"（三）以", ["产品说明", "实物样品"], "方式", "表明的质量状况"⟩
theorem rule_2ddd2eea2da8_4 (e : Evidence) :
    review check_2ddd2eea2da8_4 e = .listed ↔ matched check_2ddd2eea2da8_4 e :=
  listed_iff check_2ddd2eea2da8_4 e
example : tests check_2ddd2eea2da8_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第六条（节选）　鼓励和引导企业事业单位、社会组织、个人等依法通过捐赠、设立基金、志愿服务等方式为拥军优属工作提供支持。
列明手段与对应事项核对
-/
def check_95cb8e645411_6 : Rule :=
  ⟨"鼓励和引导企业事业单位、社会组织、个人等依法通过", ["捐赠", "设立基金", "志愿服务"], "方式", "为拥军优属工作提供支持"⟩
theorem rule_95cb8e645411_6 (e : Evidence) :
    review check_95cb8e645411_6 e = .listed ↔ matched check_95cb8e645411_6 e :=
  listed_iff check_95cb8e645411_6 e
example : tests check_95cb8e645411_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第二十三条（节选）　省人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本省推进长三角一卡通相关情况的监督。
列明手段与对应事项核对
-/
def check_8762c8b02065_23 : Rule :=
  ⟨"省人民代表大会常务委员会通过", ["听取和审议专项工作报告", "开展执法检查"], "方式", "加强对本省推进长三角一卡通相关情况的监督"⟩
theorem rule_8762c8b02065_23 (e : Evidence) :
    review check_8762c8b02065_23 e = .listed ↔ matched check_8762c8b02065_23 e :=
  listed_iff check_8762c8b02065_23 e
example : tests check_8762c8b02065_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十六条（节选）　科技馆、科普基地等科普场所和博物馆、图书馆、文化宫、青少年宫（中心）、妇女儿童活动中心等文化场所应当发挥科普教育功能，通过展览、培训、影视播放、报告、讲座等形式，开展科普活动。
列明手段与对应事项核对
-/
def check_253f3f6f4997_26 : Rule :=
  ⟨"科技馆、科普基地等科普场所和博物馆、图书馆、文化宫、青少年宫（中心）、妇女儿童活动中心等文化场所应当发挥科普教育功能，通过", ["展览", "培训", "影视播放", "报告", "讲座"], "形式", "开展科普活动"⟩
theorem rule_253f3f6f4997_26 (e : Evidence) :
    review check_253f3f6f4997_26 e = .listed ↔ matched check_253f3f6f4997_26 e :=
  listed_iff check_253f3f6f4997_26 e
example : tests check_253f3f6f4997_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十五条（节选）　（二）对受众较为广泛、活态传承基础较好的项目，通过培育、扶持传习基地等方式，进行传承性保护；
列明手段与对应事项核对
-/
def check_68013b865e6c_15 : Rule :=
  ⟨"（二）对受众较为广泛、活态传承基础较好的项目，通过", ["培育", "扶持传习基地"], "方式", "进行传承性保护"⟩
theorem rule_68013b865e6c_15 (e : Evidence) :
    review check_68013b865e6c_15 e = .listed ↔ matched check_68013b865e6c_15 e :=
  listed_iff check_68013b865e6c_15 e
example : tests check_68013b865e6c_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十二条（节选）　（三）采取助学、奖学等方式，资助传承人的学徒学习技艺；
列明手段与对应事项核对
-/
def check_68013b865e6c_22 : Rule :=
  ⟨"（三）采取", ["助学", "奖学"], "方式", "资助传承人的学徒学习技艺"⟩
theorem rule_68013b865e6c_22 (e : Evidence) :
    review check_68013b865e6c_22 e = .listed ↔ matched check_68013b865e6c_22 e :=
  listed_iff check_68013b865e6c_22 e
example : tests check_68013b865e6c_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十五条（节选）　食品安全监督管理部门发现食品、食品添加剂腐败变质、油脂酸败、霉变生虫、掺杂异物或者感官性状异常的，应当通过拍照、录音、录像、制作现场检查笔录等方式保存证据，
办理要求中的列举方式核对
-/
def check_fc44524b33ec_65 : Rule :=
  ⟨"食品安全监督管理部门发现食品、食品添加剂腐败变质、油脂酸败、霉变生虫、掺杂异物或者感官性状异常的，应当通过", ["拍照", "录音", "录像", "制作现场检查笔录"], "方式", "保存证据"⟩
theorem rule_fc44524b33ec_65 (e : Evidence) :
    review check_fc44524b33ec_65 e = .listed ↔ matched check_fc44524b33ec_65 e :=
  listed_iff check_fc44524b33ec_65 e
example : tests check_fc44524b33ec_65 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
