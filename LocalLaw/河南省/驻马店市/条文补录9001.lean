import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十条（节选）　依法保留的证明事项，可以通过数据共享、网络查证、个人书面承诺事后核查等方式证明的事项，
可选手段及所属事项核对
-/
def check_d031c4f9c2b2_20 : Rule :=
  ⟨"依法保留的证明事项，可以通过", ["数据共享", "网络查证", "个人书面承诺事后核查"], "方式", "证明的事项"⟩
theorem rule_d031c4f9c2b2_20 (e : Evidence) :
    review check_d031c4f9c2b2_20 e = .listed ↔ matched check_d031c4f9c2b2_20 e :=
  listed_iff check_d031c4f9c2b2_20 e
example : tests check_d031c4f9c2b2_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
