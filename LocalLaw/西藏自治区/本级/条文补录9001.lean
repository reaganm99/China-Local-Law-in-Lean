import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十六条（节选）　红十字会可以通过参与养老服务人员知识技能培训、医养结合服务、养老志愿服务、兴办公益性养老机构、对老年人的公益援助项目等方式，推动养老服务工作。
可选手段及所属事项核对
-/
def check_6a78d5be8e88_16 : Rule :=
  ⟨"红十字会可以通过", ["参与养老服务人员知识技能培训", "医养结合服务", "养老志愿服务", "兴办公益性养老机构", "对老年人的公益援助项目"], "方式", "推动养老服务工作"⟩
theorem rule_6a78d5be8e88_16 (e : Evidence) :
    review check_6a78d5be8e88_16 e = .listed ↔ matched check_6a78d5be8e88_16 e :=
  listed_iff check_6a78d5be8e88_16 e
example : tests check_6a78d5be8e88_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十一条（节选）　耕地、草地、林地、水土保持设施因采矿受到破坏的，采矿单位或个人应采取回填复垦、植树种草等措施予以恢复。
列明手段与对应事项核对
-/
def check_94352a7cabee_51 : Rule :=
  ⟨"耕地、草地、林地、水土保持设施因采矿受到破坏的，采矿单位或个人应采取", ["回填复垦", "植树种草"], "措施", "予以恢复"⟩
theorem rule_94352a7cabee_51 (e : Evidence) :
    review check_94352a7cabee_51 e = .listed ↔ matched check_94352a7cabee_51 e :=
  listed_iff check_94352a7cabee_51 e
example : tests check_94352a7cabee_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四条（节选）　立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性功能，
列明手段与对应事项核对
-/
def check_53969ad9ee78_4 : Rule :=
  ⟨"立法应当坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释地方性法规"], "形式", "发挥地方性法规的实施性、补充性、探索性功能"⟩
theorem rule_53969ad9ee78_4 (e : Evidence) :
    review check_53969ad9ee78_4 e = .listed ↔ matched check_53969ad9ee78_4 e :=
  listed_iff check_53969ad9ee78_4 e
example : tests check_53969ad9ee78_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
