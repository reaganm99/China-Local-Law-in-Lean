import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三条（节选）　本条例所称中小学劳动教育是指发挥劳动的育人功能，对中小学生进行热爱劳动、热爱劳动人民的教育活动，在系统的文化知识学习之外，有目的、有计划地组织学生参加日常生活劳动、生产劳动和服务性劳动，让学生动手实践、出力流汗，接受锻炼、磨炼意志，培养学生正确劳动价值观和良好劳动品质。
本法规术语与完整定义的双向比对
-/
def check_5861900f2674_3 : Rule :=
  ⟨"中小学劳动教育", "发挥劳动的育人功能，对中小学生进行热爱劳动、热爱劳动人民的教育活动，在系统的文化知识学习之外，有目的、有计划地组织学生参加日常生活劳动、生产劳动和服务性劳动，让学生动手实践、出力流汗，接受锻炼、磨炼意志，培养学生正确劳动价值观和良好劳动品质"⟩
theorem rule_5861900f2674_3 (e : Review) :
    assess check_5861900f2674_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5861900f2674_3.term = .yes ∧
      ((e.description check_5861900f2674_3.meaning = .yes ∧ e.usage check_5861900f2674_3.term = .no) ∨
       (e.description check_5861900f2674_3.meaning = .no ∧ e.usage check_5861900f2674_3.term = .yes)) :=
  conflict_iff check_5861900f2674_3 e
example : tests check_5861900f2674_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
