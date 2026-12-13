import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第八条（节选）　（四）通过承包、租赁、转让、拍卖等形式，取得林地、林木使用权，
列明手段与对应事项核对
-/
def check_171765caf3f5_8 : Rule :=
  ⟨"（四）通过", ["承包", "租赁", "转让", "拍卖"], "形式", "取得林地、林木使用权"⟩
theorem rule_171765caf3f5_8 (e : Evidence) :
    review check_171765caf3f5_8 e = .listed ↔ matched check_171765caf3f5_8 e :=
  listed_iff check_171765caf3f5_8 e
example : tests check_171765caf3f5_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十六条（节选）　鼓励、支持社会力量依法开办公益性戒毒康复场所、社会化戒毒康复站为社区戒毒康复人员提供服务，或者通过捐赠、设立帮扶项目等方式帮助、支持社区戒毒康复工作。
列明手段与对应事项核对
-/
def check_454554ce01c4_46 : Rule :=
  ⟨"鼓励、支持社会力量依法开办公益性戒毒康复场所、社会化戒毒康复站为社区戒毒康复人员提供服务，或者通过", ["捐赠", "设立帮扶项目"], "方式", "帮助、支持社区戒毒康复工作"⟩
theorem rule_454554ce01c4_46 (e : Evidence) :
    review check_454554ce01c4_46 e = .listed ↔ matched check_454554ce01c4_46 e :=
  listed_iff check_454554ce01c4_46 e
example : tests check_454554ce01c4_46 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
