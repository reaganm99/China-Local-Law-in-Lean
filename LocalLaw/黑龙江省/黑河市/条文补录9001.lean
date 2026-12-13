import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十三条（节选）　县（市、区）人民政府、街道办事处（乡镇人民政府）可以通过购买服务、公益创投等方式，培育引导社会组织、市场主体等承接网格服务项目，
可选手段及所属事项核对
-/
def check_0b076f2f1946_23 : Rule :=
  ⟨"县（市、区）人民政府、街道办事处（乡镇人民政府）可以通过", ["购买服务", "公益创投"], "方式", "培育引导社会组织、市场主体等承接网格服务项目"⟩
theorem rule_0b076f2f1946_23 (e : Evidence) :
    review check_0b076f2f1946_23 e = .listed ↔ matched check_0b076f2f1946_23 e :=
  listed_iff check_0b076f2f1946_23 e
example : tests check_0b076f2f1946_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
