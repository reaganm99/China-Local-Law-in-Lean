import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十六条（节选）　海勃湾生态涵养区内以及上游的海勃湾区摩尔沟和千里沟，应当以河道清障、清淤疏浚、岸坡整治、堤防加固、水源涵养与水土保持等形式开展整沟、整河、整流域综合整治，
办理要求中的列举方式核对
-/
def check_c28a15f0abe8_16 : Rule :=
  ⟨"海勃湾生态涵养区内以及上游的海勃湾区摩尔沟和千里沟，应当以", ["河道清障", "清淤疏浚", "岸坡整治", "堤防加固", "水源涵养与水土保持"], "形式", "开展整沟、整河、整流域综合整治"⟩
theorem rule_c28a15f0abe8_16 (e : Evidence) :
    review check_c28a15f0abe8_16 e = .listed ↔ matched check_c28a15f0abe8_16 e :=
  listed_iff check_c28a15f0abe8_16 e
example : tests check_c28a15f0abe8_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
