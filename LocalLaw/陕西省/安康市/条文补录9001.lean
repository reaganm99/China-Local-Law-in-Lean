import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十三条（节选）　（三）通过返现、打折、积分、停车优惠等形式，引导消费者文明节约用餐；
列明手段与对应事项核对
-/
def check_c455d5cc0af8_13 : Rule :=
  ⟨"（三）通过", ["返现", "打折", "积分", "停车优惠"], "形式", "引导消费者文明节约用餐"⟩
theorem rule_c455d5cc0af8_13 (e : Evidence) :
    review check_c455d5cc0af8_13 e = .listed ↔ matched check_c455d5cc0af8_13 e :=
  listed_iff check_c455d5cc0af8_13 e
example : tests check_c455d5cc0af8_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十八条（节选）　鼓励各类慈善组织通过资金帮扶、项目实施等方式支持居家养老服务发展，
列明手段与对应事项核对
-/
def check_7b9186209e1a_38 : Rule :=
  ⟨"鼓励各类慈善组织通过", ["资金帮扶", "项目实施"], "方式", "支持居家养老服务发展"⟩
theorem rule_7b9186209e1a_38 (e : Evidence) :
    review check_7b9186209e1a_38 e = .listed ↔ matched check_7b9186209e1a_38 e :=
  listed_iff check_7b9186209e1a_38 e
example : tests check_7b9186209e1a_38 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
