import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十六条（节选）　采取政策支持、多形式培育、多渠道挖掘等方式充实乡村公共法律服务人才队伍。
列明手段与对应事项核对
-/
def check_0abd633ae6c7_56 : Rule :=
  ⟨"采取", ["政策支持", "多形式培育", "多渠道挖掘"], "方式", "充实乡村公共法律服务人才队伍"⟩
theorem rule_0abd633ae6c7_56 (e : Evidence) :
    review check_0abd633ae6c7_56 e = .listed ↔ matched check_0abd633ae6c7_56 e :=
  listed_iff check_0abd633ae6c7_56 e
example : tests check_0abd633ae6c7_56 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第十一条（节选）　（四）合同中有关质量的条款和以产品说明书、质量保证书、标签、实物样品等方式表明的产品质量状况。
列明手段与对应事项核对
-/
def check_b689571f0aea_11 : Rule :=
  ⟨"（四）合同中有关质量的条款和以", ["产品说明书", "质量保证书", "标签", "实物样品"], "方式", "表明的产品质量状况"⟩
theorem rule_b689571f0aea_11 (e : Evidence) :
    review check_b689571f0aea_11 e = .listed ↔ matched check_b689571f0aea_11 e :=
  listed_iff check_b689571f0aea_11 e
example : tests check_b689571f0aea_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十三条（节选）　鼓励和支持通过兼并、收购、重组、联盟等方式培育有核心产品、成长性好、竞争力强的人力资源服务机构；
列明手段与对应事项核对
-/
def check_9384ca51bc0b_13 : Rule :=
  ⟨"鼓励和支持通过", ["兼并", "收购", "重组", "联盟"], "方式", "培育有核心产品、成长性好、竞争力强的人力资源服务机构"⟩
theorem rule_9384ca51bc0b_13 (e : Evidence) :
    review check_9384ca51bc0b_13 e = .listed ↔ matched check_9384ca51bc0b_13 e :=
  listed_iff check_9384ca51bc0b_13 e
example : tests check_9384ca51bc0b_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十四条（节选）　消费者权益保护组织可以通过座谈会、问卷调查、点评等方式收集消费者对合同格式条款的意见，
可选手段及所属事项核对
-/
def check_27510068e21b_24 : Rule :=
  ⟨"消费者权益保护组织可以通过", ["座谈会", "问卷调查", "点评"], "方式", "收集消费者对合同格式条款的意见"⟩
theorem rule_27510068e21b_24 (e : Evidence) :
    review check_27510068e21b_24 e = .listed ↔ matched check_27510068e21b_24 e :=
  listed_iff check_27510068e21b_24 e
example : tests check_27510068e21b_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十一条（节选）　（三）以勘验、拍照、录音、录像等方式进行现场取证；
列明手段与对应事项核对
-/
def check_168518b7c9d2_21 : Rule :=
  ⟨"（三）以", ["勘验", "拍照", "录音", "录像"], "方式", "进行现场取证"⟩
theorem rule_168518b7c9d2_21 (e : Evidence) :
    review check_168518b7c9d2_21 e = .listed ↔ matched check_168518b7c9d2_21 e :=
  listed_iff check_168518b7c9d2_21 e
example : tests check_168518b7c9d2_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十六条（节选）　对其中家庭经济困难的学生，所在城市应当通过免除学杂费、免费提供教科书、补助寄宿生生活费等方式，帮助其入学就读。
办理要求中的列举方式核对
-/
def check_ef1d1c65a24d_26 : Rule :=
  ⟨"对其中家庭经济困难的学生，所在城市应当通过", ["免除学杂费", "免费提供教科书", "补助寄宿生生活费"], "方式", "帮助其入学就读"⟩
theorem rule_ef1d1c65a24d_26 (e : Evidence) :
    review check_ef1d1c65a24d_26 e = .listed ↔ matched check_ef1d1c65a24d_26 e :=
  listed_iff check_ef1d1c65a24d_26 e
example : tests check_ef1d1c65a24d_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第八条（节选）　鼓励和支持单位和个人通过捐赠、资助、志愿服务等方式参与红色资源保护传承活动。
列明手段与对应事项核对
-/
def check_0e52eec342f2_8 : Rule :=
  ⟨"鼓励和支持单位和个人通过", ["捐赠", "资助", "志愿服务"], "方式", "参与红色资源保护传承活动"⟩
theorem rule_0e52eec342f2_8 (e : Evidence) :
    review check_0e52eec342f2_8 e = .listed ↔ matched check_0e52eec342f2_8 e :=
  listed_iff check_0e52eec342f2_8 e
example : tests check_0e52eec342f2_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
