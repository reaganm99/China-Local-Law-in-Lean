import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织以捐赠捐助、志愿服务、技术支持等方式，参与孝文化资源保护传承工作。
列明手段与对应事项核对
-/
def check_14dd5fec70dc_7 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织以", ["捐赠捐助", "志愿服务", "技术支持"], "方式", "参与孝文化资源保护传承工作"⟩
theorem rule_14dd5fec70dc_7 (e : Evidence) :
    review check_14dd5fec70dc_7 e = .listed ↔ matched check_14dd5fec70dc_7 e :=
  listed_iff check_14dd5fec70dc_7 e
example : tests check_14dd5fec70dc_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十五条（节选）　（二）高等学校、中小学校、幼儿园将孝文化传承纳入德育工作和综合实践内容，依托主题班会、选修课、研学实践等载体，开展实践指导活动；
列明手段与对应事项核对
-/
def check_14dd5fec70dc_15 : Rule :=
  ⟨"（二）高等学校、中小学校、幼儿园将孝文化传承纳入德育工作和综合实践内容，依托", ["主题班会", "选修课", "研学实践"], "载体", "开展实践指导活动"⟩
theorem rule_14dd5fec70dc_15 (e : Evidence) :
    review check_14dd5fec70dc_15 e = .listed ↔ matched check_14dd5fec70dc_15 e :=
  listed_iff check_14dd5fec70dc_15 e
example : tests check_14dd5fec70dc_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十三条（节选）　（二）采取助学、奖学等方式，资助学徒学习技艺；
列明手段与对应事项核对
-/
def check_2ce8be850ce8_13 : Rule :=
  ⟨"（二）采取", ["助学", "奖学"], "方式", "资助学徒学习技艺"⟩
theorem rule_2ce8be850ce8_13 (e : Evidence) :
    review check_2ce8be850ce8_13 e = .listed ↔ matched check_2ce8be850ce8_13 e :=
  listed_iff check_2ce8be850ce8_13 e
example : tests check_2ce8be850ce8_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
