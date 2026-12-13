import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十七条（节选）　在保障生态安全的前提下，可以采取生态保护补偿、生态修复等方式，促进优质海洋生态产品的价值转化和可持续供给。
可选手段及所属事项核对
-/
def check_e3ad5a99602b_17 : Rule :=
  ⟨"在保障生态安全的前提下，可以采取", ["生态保护补偿", "生态修复"], "方式", "促进优质海洋生态产品的价值转化和可持续供给"⟩
theorem rule_e3ad5a99602b_17 (e : Evidence) :
    review check_e3ad5a99602b_17 e = .listed ↔ matched check_e3ad5a99602b_17 e :=
  listed_iff check_e3ad5a99602b_17 e
example : tests check_e3ad5a99602b_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第七条（节选）　开采砂、石、土，必须通过招标、拍卖、挂牌等方式出让取得采矿权。
办理要求中的列举方式核对
-/
def check_ec0c86a69adf_7 : Rule :=
  ⟨"开采砂、石、土，必须通过", ["招标", "拍卖", "挂牌"], "方式", "出让取得采矿权"⟩
theorem rule_ec0c86a69adf_7 (e : Evidence) :
    review check_ec0c86a69adf_7 e = .listed ↔ matched check_ec0c86a69adf_7 e :=
  listed_iff check_ec0c86a69adf_7 e
example : tests check_ec0c86a69adf_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
