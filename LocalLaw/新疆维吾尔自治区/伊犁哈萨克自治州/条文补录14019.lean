import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十三条（节选）　（三）通过民主决策、村规民约等方式建立本村清洁管理制度;（四）组织本村居民落实清洁责任制;（五）落实联户长的清洁管理责任；
列明手段与对应事项核对
-/
def check_d069bc92b48a_13 : Rule :=
  ⟨"（三）通过", ["民主决策", "村规民约"], "方式", "建立本村清洁管理制度;（四）组织本村居民落实清洁责任制;（五）落实联户长的清洁管理责任"⟩
theorem rule_d069bc92b48a_13 (e : Evidence) :
    review check_d069bc92b48a_13 e = .listed ↔ matched check_d069bc92b48a_13 e :=
  listed_iff check_d069bc92b48a_13 e
example : tests check_d069bc92b48a_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
