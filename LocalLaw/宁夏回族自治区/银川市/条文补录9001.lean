import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、志愿服务、技术支持、课题研究等方式参与西夏陵的保护管理和阐释利用工作。
列明手段与对应事项核对
-/
def check_0214f6837fd9_9 : Rule :=
  ⟨"鼓励单位和个人通过", ["捐赠", "志愿服务", "技术支持", "课题研究"], "方式", "参与西夏陵的保护管理和阐释利用工作"⟩
theorem rule_0214f6837fd9_9 (e : Evidence) :
    review check_0214f6837fd9_9 e = .listed ↔ matched check_0214f6837fd9_9 e :=
  listed_iff check_0214f6837fd9_9 e
example : tests check_0214f6837fd9_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
