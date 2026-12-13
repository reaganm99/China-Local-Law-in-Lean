import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十四条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频、电子化报到等方式为代表履职提供便利和服务。
列明手段与对应事项核对
-/
def check_0b5ffb63b6d9_24 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用", ["网络视频", "电子化报到"], "方式", "为代表履职提供便利和服务"⟩
theorem rule_0b5ffb63b6d9_24 (e : Evidence) :
    review check_0b5ffb63b6d9_24 e = .listed ↔ matched check_0b5ffb63b6d9_24 e :=
  listed_iff check_0b5ffb63b6d9_24 e
example : tests check_0b5ffb63b6d9_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第五条（节选）　全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，应当结合本地家庭教育的特点，通过组织公益宣传、亲子实践、讲座研讨、经验分享等活动，普及家庭教育科学知识，
列明手段与对应事项核对
-/
def check_99cf8c9b3150_5 : Rule :=
  ⟨"全国家庭教育宣传周期间，国家机关、企业事业单位、群团组织、社会组织、居民委员会、村民委员会等，应当结合本地家庭教育的特点，通过", ["组织公益宣传", "亲子实践", "讲座研讨", "经验分享"], "活动", "普及家庭教育科学知识"⟩
theorem rule_99cf8c9b3150_5 (e : Evidence) :
    review check_99cf8c9b3150_5 e = .listed ↔ matched check_99cf8c9b3150_5 e :=
  listed_iff check_99cf8c9b3150_5 e
example : tests check_99cf8c9b3150_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十二条（节选）　（二）通过设立基金、捐款等形式认养认领文物建筑；
列明手段与对应事项核对
-/
def check_de2f62edfbfe_22 : Rule :=
  ⟨"（二）通过", ["设立基金", "捐款"], "形式", "认养认领文物建筑"⟩
theorem rule_de2f62edfbfe_22 (e : Evidence) :
    review check_de2f62edfbfe_22 e = .listed ↔ matched check_de2f62edfbfe_22 e :=
  listed_iff check_de2f62edfbfe_22 e
example : tests check_de2f62edfbfe_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
