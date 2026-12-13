import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第八条（节选）　鼓励单位和个人以投资、捐助、捐赠、志愿服务、技术支持等方式参与红色文化资源保护传承工作。
列明手段与对应事项核对
-/
def check_91d93685b12e_8 : Rule :=
  ⟨"鼓励单位和个人以", ["投资", "捐助", "捐赠", "志愿服务", "技术支持"], "方式", "参与红色文化资源保护传承工作"⟩
theorem rule_91d93685b12e_8 (e : Evidence) :
    review check_91d93685b12e_8 e = .listed ↔ matched check_91d93685b12e_8 e :=
  listed_iff check_91d93685b12e_8 e
example : tests check_91d93685b12e_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
