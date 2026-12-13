import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第八条（节选）　鼓励公民、法人和其他组织向文化（文物）主管部门提供红色文化资源线索，以投资、捐助、捐赠、志愿服务、技术支持等方式参与红色文化资源保护利用工作。
列明手段与对应事项核对
-/
def check_5b6f965d9a34_8 : Rule :=
  ⟨"鼓励公民、法人和其他组织向文化（文物）主管部门提供红色文化资源线索，以", ["投资", "捐助", "捐赠", "志愿服务", "技术支持"], "方式", "参与红色文化资源保护利用工作"⟩
theorem rule_5b6f965d9a34_8 (e : Evidence) :
    review check_5b6f965d9a34_8 e = .listed ↔ matched check_5b6f965d9a34_8 e :=
  listed_iff check_5b6f965d9a34_8 e
example : tests check_5b6f965d9a34_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
