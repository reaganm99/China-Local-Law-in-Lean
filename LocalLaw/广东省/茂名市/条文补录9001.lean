import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十五条（节选）　市人民政府、高州市人民政府鼓励水库保护区居民通过转移就业、外出务工、外迁安家、建设安置园区等形式，提高水库保护区人口自然生态水平。
列明手段与对应事项核对
-/
def check_a7ad57ee3bcb_25 : Rule :=
  ⟨"市人民政府、高州市人民政府鼓励水库保护区居民通过", ["转移就业", "外出务工", "外迁安家", "建设安置园区"], "形式", "提高水库保护区人口自然生态水平"⟩
theorem rule_a7ad57ee3bcb_25 (e : Evidence) :
    review check_a7ad57ee3bcb_25 e = .listed ↔ matched check_a7ad57ee3bcb_25 e :=
  listed_iff check_a7ad57ee3bcb_25 e
example : tests check_a7ad57ee3bcb_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
