import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第五条（节选）　代表应当主要围绕本市政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，通过走访和参加调研、视察、代表小组活动等形式，了解人民群众的意愿和有关机关、组织的工作情况，
列明手段与对应事项核对
-/
def check_d452c2f4128a_5 : Rule :=
  ⟨"代表应当主要围绕本市政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，通过", ["走访和参加调研", "视察", "代表小组活动"], "形式", "了解人民群众的意愿和有关机关、组织的工作情况"⟩
theorem rule_d452c2f4128a_5 (e : Evidence) :
    review check_d452c2f4128a_5 e = .listed ↔ matched check_d452c2f4128a_5 e :=
  listed_iff check_d452c2f4128a_5 e
example : tests check_d452c2f4128a_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十五条（节选）　应当向市人大常委会报告的重大事项不报告的，对市人大常委会作出的决议、决定不执行、提出的审议意见不认真研究处理的，市人大常委会可以采取询问、质询、组织特定问题调查等方式依法实施监督。
可选手段及所属事项核对
-/
def check_c70c2068c099_15 : Rule :=
  ⟨"应当向市人大常委会报告的重大事项不报告的，对市人大常委会作出的决议、决定不执行、提出的审议意见不认真研究处理的，市人大常委会可以采取", ["询问", "质询", "组织特定问题调查"], "方式", "依法实施监督"⟩
theorem rule_c70c2068c099_15 (e : Evidence) :
    review check_c70c2068c099_15 e = .listed ↔ matched check_c70c2068c099_15 e :=
  listed_iff check_c70c2068c099_15 e
example : tests check_c70c2068c099_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十二条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频、电子化报到等方式为代表履职提供便利和服务。
列明手段与对应事项核对
-/
def check_7088bbed4a44_22 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用", ["网络视频", "电子化报到"], "方式", "为代表履职提供便利和服务"⟩
theorem rule_7088bbed4a44_22 (e : Evidence) :
    review check_7088bbed4a44_22 e = .listed ↔ matched check_7088bbed4a44_22 e :=
  listed_iff check_7088bbed4a44_22 e
example : tests check_7088bbed4a44_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十七条（节选）　市人民政府设立民办教育发展专项资金，采用政府拨款、社会融资、吸纳社会捐赠等形式筹集资金，
列明手段与对应事项核对
-/
def check_039f9bb9df6c_27 : Rule :=
  ⟨"市人民政府设立民办教育发展专项资金，采用", ["政府拨款", "社会融资", "吸纳社会捐赠"], "形式", "筹集资金"⟩
theorem rule_039f9bb9df6c_27 (e : Evidence) :
    review check_039f9bb9df6c_27 e = .listed ↔ matched check_039f9bb9df6c_27 e :=
  listed_iff check_039f9bb9df6c_27 e
example : tests check_039f9bb9df6c_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第六条（节选）　鼓励公民、法人或者其他组织通过捐赠、资助、志愿服务、技术支持等方式，参与革命历史文化以及革命历史文化遗存的保护、传承、管理和利用工作。
列明手段与对应事项核对
-/
def check_b695aa2c037e_6 : Rule :=
  ⟨"鼓励公民、法人或者其他组织通过", ["捐赠", "资助", "志愿服务", "技术支持"], "方式", "参与革命历史文化以及革命历史文化遗存的保护、传承、管理和利用工作"⟩
theorem rule_b695aa2c037e_6 (e : Evidence) :
    review check_b695aa2c037e_6 e = .listed ↔ matched check_b695aa2c037e_6 e :=
  listed_iff check_b695aa2c037e_6 e
example : tests check_b695aa2c037e_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
