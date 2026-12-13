import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十四条（节选）　（二）建立有效的社会动员机制，鼓励经营主体开展互助，采取调整薪酬、弹性工时、轮岗轮休等方式，稳定劳动关系，
列明手段与对应事项核对
-/
def check_d65569935e14_24 : Rule :=
  ⟨"（二）建立有效的社会动员机制，鼓励经营主体开展互助，采取", ["调整薪酬", "弹性工时", "轮岗轮休"], "方式", "稳定劳动关系"⟩
theorem rule_d65569935e14_24 (e : Evidence) :
    review check_d65569935e14_24 e = .listed ↔ matched check_d65569935e14_24 e :=
  listed_iff check_d65569935e14_24 e
example : tests check_d65569935e14_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第八条（节选）　提倡城市居民家庭植树、种草、养花，鼓励单位和个人以投资、捐资、认养等方式参与城市绿化建设和养护工作。
列明手段与对应事项核对
-/
def check_025ff1eca78b_8 : Rule :=
  ⟨"提倡城市居民家庭植树、种草、养花，鼓励单位和个人以", ["投资", "捐资", "认养"], "方式", "参与城市绿化建设和养护工作"⟩
theorem rule_025ff1eca78b_8 (e : Evidence) :
    review check_025ff1eca78b_8 e = .listed ↔ matched check_025ff1eca78b_8 e :=
  listed_iff check_025ff1eca78b_8 e
example : tests check_025ff1eca78b_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
