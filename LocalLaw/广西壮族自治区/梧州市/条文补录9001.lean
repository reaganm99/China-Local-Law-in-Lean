import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第七条（节选）　鼓励公民、法人和其他组织向市、县（市、区）文化和旅游部门提供红色文化遗存线索，以捐赠、资助、寄存、租售、出借、志愿服务、技术支持等方式参与红色文化遗存保护利用工作。
列明手段与对应事项核对
-/
def check_63389f3fca5b_7 : Rule :=
  ⟨"鼓励公民、法人和其他组织向市、县（市、区）文化和旅游部门提供红色文化遗存线索，以", ["捐赠", "资助", "寄存", "租售", "出借", "志愿服务", "技术支持"], "方式", "参与红色文化遗存保护利用工作"⟩
theorem rule_63389f3fca5b_7 (e : Evidence) :
    review check_63389f3fca5b_7 e = .listed ↔ matched check_63389f3fca5b_7 e :=
  listed_iff check_63389f3fca5b_7 e
example : tests check_63389f3fca5b_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第二十条（节选）　鼓励和支持有关组织和个人以投资、入股、技术支持等方式合理利用藤县狮舞资源参与旅游开发。
列明手段与对应事项核对
-/
def check_e83b47643908_20 : Rule :=
  ⟨"鼓励和支持有关组织和个人以", ["投资", "入股", "技术支持"], "方式", "合理利用藤县狮舞资源参与旅游开发"⟩
theorem rule_e83b47643908_20 (e : Evidence) :
    review check_e83b47643908_20 e = .listed ↔ matched check_e83b47643908_20 e :=
  listed_iff check_e83b47643908_20 e
example : tests check_e83b47643908_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
