import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第九条（节选）　传统村落保护发展规划应当符合传统村落实际，并与国土空间规划相衔接。
同案两步履行核对
-/
def check_da5f5b2408cd_9 : Rule :=
  ⟨"传统村落保护发展规划应当", "符合传统村落实际", "并", "与国土空间规划相衔接", .must⟩
theorem rule_da5f5b2408cd_9 (e : Evidence) :
    review check_da5f5b2408cd_9 e = .met ↔ complete check_da5f5b2408cd_9 e :=
  met_iff check_da5f5b2408cd_9 e
example : tests check_da5f5b2408cd_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十一条（节选）　传统风貌建筑、古桥、古井、古寨、古驿道等应当保持原有的传统格局和历史风貌，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_da5f5b2408cd_11 : Rule :=
  ⟨"传统风貌建筑、古桥、古井、古寨、古驿道等应当", "保持原有的传统格局和历史风貌", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_da5f5b2408cd_11 (e : Evidence) :
    review check_da5f5b2408cd_11 e = .met ↔ complete check_da5f5b2408cd_11 e :=
  met_iff check_da5f5b2408cd_11 e
example : tests check_da5f5b2408cd_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
