import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十条（节选）　市人民代表大会常务委员会通过立法项目库、年度立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_e7f25b64f67b_10 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法项目库", "年度立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_e7f25b64f67b_10 (e : Evidence) :
    review check_e7f25b64f67b_10 e = .listed ↔ matched check_e7f25b64f67b_10 e :=
  listed_iff check_e7f25b64f67b_10 e
example : tests check_e7f25b64f67b_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十三条（节选）　对价值重大而所有权人无力保护的革命旧址，市、县（区）人民政府可以通过购买、产权置换等方式予以保护。
可选手段及所属事项核对
-/
def check_3639ae57cd04_23 : Rule :=
  ⟨"对价值重大而所有权人无力保护的革命旧址，市、县（区）人民政府可以通过", ["购买", "产权置换"], "方式", "予以保护"⟩
theorem rule_3639ae57cd04_23 (e : Evidence) :
    review check_3639ae57cd04_23 e = .listed ↔ matched check_3639ae57cd04_23 e :=
  listed_iff check_3639ae57cd04_23 e
example : tests check_3639ae57cd04_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
