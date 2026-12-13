import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十四条（节选）　物料的装卸、输送要采取密闭、喷淋等方式控制扬尘排放。
列明手段与对应事项核对
-/
def check_27cc98f88101_44 : Rule :=
  ⟨"物料的装卸、输送要采取", ["密闭", "喷淋"], "方式", "控制扬尘排放"⟩
theorem rule_27cc98f88101_44 (e : Evidence) :
    review check_27cc98f88101_44 e = .listed ↔ matched check_27cc98f88101_44 e :=
  listed_iff check_27cc98f88101_44 e
example : tests check_27cc98f88101_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十六条（节选）　（二）利用报刊、广播、影视、自媒体、人工智能、虚拟现实等形式开展牡丹文化宣传；
列明手段与对应事项核对
-/
def check_9b63ffe859fa_36 : Rule :=
  ⟨"（二）利用", ["报刊", "广播", "影视", "自媒体", "人工智能", "虚拟现实"], "形式", "开展牡丹文化宣传"⟩
theorem rule_9b63ffe859fa_36 (e : Evidence) :
    review check_9b63ffe859fa_36 e = .listed ↔ matched check_9b63ffe859fa_36 e :=
  listed_iff check_9b63ffe859fa_36 e
example : tests check_9b63ffe859fa_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
