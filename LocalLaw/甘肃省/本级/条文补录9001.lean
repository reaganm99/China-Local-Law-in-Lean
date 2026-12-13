import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十一条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络、视频等方式为代表履职提供便利和服务。
列明手段与对应事项核对
-/
def check_12b985e4e692_21 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用", ["网络", "视频"], "方式", "为代表履职提供便利和服务"⟩
theorem rule_12b985e4e692_21 (e : Evidence) :
    review check_12b985e4e692_21 e = .listed ↔ matched check_12b985e4e692_21 e :=
  listed_iff check_12b985e4e692_21 e
example : tests check_12b985e4e692_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第七条（节选）　村民委员会通过制定村规民约、签订责任书等方式，开展农村生活垃圾的清扫、分类、投放等工作，
列明手段与对应事项核对
-/
def check_fb350007d8fa_7 : Rule :=
  ⟨"村民委员会通过", ["制定村规民约", "签订责任书"], "方式", "开展农村生活垃圾的清扫、分类、投放等工作"⟩
theorem rule_fb350007d8fa_7 (e : Evidence) :
    review check_fb350007d8fa_7 e = .listed ↔ matched check_fb350007d8fa_7 e :=
  listed_iff check_fb350007d8fa_7 e
example : tests check_fb350007d8fa_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第七条（节选）　鼓励企业事业单位、社会团体、其他社会组织以及个人参与或者通过资助、捐赠等方式支持农民教育培训事业。
列明手段与对应事项核对
-/
def check_5eb2087f7e16_7 : Rule :=
  ⟨"鼓励企业事业单位、社会团体、其他社会组织以及个人参与或者通过", ["资助", "捐赠"], "方式", "支持农民教育培训事业"⟩
theorem rule_5eb2087f7e16_7 (e : Evidence) :
    review check_5eb2087f7e16_7 e = .listed ↔ matched check_5eb2087f7e16_7 e :=
  listed_iff check_5eb2087f7e16_7 e
example : tests check_5eb2087f7e16_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十七条（节选）　起草地方性法规案，应当就需要立法解决的问题进行调查研究，通过召开座谈会、论证会、听证会、协商会和向社会公开法规案草稿等形式征求各方面意见。
列明手段与对应事项核对
-/
def check_32091514bb1a_27 : Rule :=
  ⟨"起草地方性法规案，应当就需要立法解决的问题进行调查研究，通过", ["召开座谈会", "论证会", "听证会", "协商会和向社会公开法规案草稿"], "形式", "征求各方面意见"⟩
theorem rule_32091514bb1a_27 (e : Evidence) :
    review check_32091514bb1a_27 e = .listed ↔ matched check_32091514bb1a_27 e :=
  listed_iff check_32091514bb1a_27 e
example : tests check_32091514bb1a_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第二十六条（节选）　对妇女在就业过程中遭到性别歧视的投诉举报，人力资源和社会保障、工会、妇女联合会等相关部门应当根据具体情况对涉嫌就业性别歧视的用人单位开展约谈或者联合约谈，采取谈话、对话、函询等方式，开展调查和调解，
列明手段与对应事项核对
-/
def check_572ccde5d809_26 : Rule :=
  ⟨"对妇女在就业过程中遭到性别歧视的投诉举报，人力资源和社会保障、工会、妇女联合会等相关部门应当根据具体情况对涉嫌就业性别歧视的用人单位开展约谈或者联合约谈，采取", ["谈话", "对话", "函询"], "方式", "开展调查和调解"⟩
theorem rule_572ccde5d809_26 (e : Evidence) :
    review check_572ccde5d809_26 e = .listed ↔ matched check_572ccde5d809_26 e :=
  listed_iff check_572ccde5d809_26 e
example : tests check_572ccde5d809_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十条（节选）　鼓励、支持开展公益广告活动，鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与公益广告宣传。
列明手段与对应事项核对
-/
def check_78669e779933_30 : Rule :=
  ⟨"鼓励、支持开展公益广告活动，鼓励、支持、引导单位和个人以", ["提供资金", "技术", "劳动力", "智力成果", "媒介资源"], "方式", "参与公益广告宣传"⟩
theorem rule_78669e779933_30 (e : Evidence) :
    review check_78669e779933_30 e = .listed ↔ matched check_78669e779933_30 e :=
  listed_iff check_78669e779933_30 e
example : tests check_78669e779933_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三十三条（节选）　（二）通过设立社会基金、捐款捐物等形式参与文物保护；
列明手段与对应事项核对
-/
def check_a7cee6142817_33 : Rule :=
  ⟨"（二）通过", ["设立社会基金", "捐款捐物"], "形式", "参与文物保护"⟩
theorem rule_a7cee6142817_33 (e : Evidence) :
    review check_a7cee6142817_33 e = .listed ↔ matched check_a7cee6142817_33 e :=
  listed_iff check_a7cee6142817_33 e
example : tests check_a7cee6142817_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
