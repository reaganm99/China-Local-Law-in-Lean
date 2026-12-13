import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十二条（节选）　高新区设立科技型中小企业发展专项资金，通过资助、购买服务、奖励等方式，重点支持科技型中小企业专业化、精细化、特色化、创新型发展。
列明手段与对应事项核对
-/
def check_06886133f445_22 : Rule :=
  ⟨"高新区设立科技型中小企业发展专项资金，通过", ["资助", "购买服务", "奖励"], "方式", "重点支持科技型中小企业专业化、精细化、特色化、创新型发展"⟩
theorem rule_06886133f445_22 (e : Evidence) :
    review check_06886133f445_22 e = .listed ↔ matched check_06886133f445_22 e :=
  listed_iff check_06886133f445_22 e
example : tests check_06886133f445_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
