import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十五条（节选）　镇人民政府、街道办事处应当利用社区养老服务设施，通过委托运营、购买服务等方式，扶持养老专业服务机构以及其他组织和个人参与居家养老服务。
列明手段与对应事项核对
-/
def check_f9d788f9021c_25 : Rule :=
  ⟨"镇人民政府、街道办事处应当利用社区养老服务设施，通过", ["委托运营", "购买服务"], "方式", "扶持养老专业服务机构以及其他组织和个人参与居家养老服务"⟩
theorem rule_f9d788f9021c_25 (e : Evidence) :
    review check_f9d788f9021c_25 e = .listed ↔ matched check_f9d788f9021c_25 e :=
  listed_iff check_f9d788f9021c_25 e
example : tests check_f9d788f9021c_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
