import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第八条（节选）　鼓励单位和个人以投资、捐资、认建认养等方式，参与城乡绿化建设和养护。
列明手段与对应事项核对
-/
def check_858cca8d8c7f_8 : Rule :=
  ⟨"鼓励单位和个人以", ["投资", "捐资", "认建认养"], "方式", "参与城乡绿化建设和养护"⟩
theorem rule_858cca8d8c7f_8 (e : Evidence) :
    review check_858cca8d8c7f_8 e = .listed ↔ matched check_858cca8d8c7f_8 e :=
  listed_iff check_858cca8d8c7f_8 e
example : tests check_858cca8d8c7f_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十七条（节选）　鼓励单位和个人以提供资金、场所、技术、劳务、智力成果、媒介资源等方式支持文明行为促进工作。
列明手段与对应事项核对
-/
def check_99fc2cf806ac_17 : Rule :=
  ⟨"鼓励单位和个人以", ["提供资金", "场所", "技术", "劳务", "智力成果", "媒介资源"], "方式", "支持文明行为促进工作"⟩
theorem rule_99fc2cf806ac_17 (e : Evidence) :
    review check_99fc2cf806ac_17 e = .listed ↔ matched check_99fc2cf806ac_17 e :=
  listed_iff check_99fc2cf806ac_17 e
example : tests check_99fc2cf806ac_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
