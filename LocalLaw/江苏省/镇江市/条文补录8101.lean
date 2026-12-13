import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十四条（节选）　农贸市场开办者应当与场内经营者签订书面协议，
与字限定与同案行为核对
-/
def check_2b7ce37ec522_14 : Rule :=
  ⟨"农贸市场开办者", false, .withParty, "场内经营者", "签订", "书面协议"⟩
theorem rule_2b7ce37ec522_14 (e : Evidence) :
    review check_2b7ce37ec522_14 e = .matched ↔ confirmed check_2b7ce37ec522_14 e :=
  matched_iff check_2b7ce37ec522_14 e
example : tests check_2b7ce37ec522_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十条（节选）　在历史文化街区、名镇、名村、传统村落、历史地段、历史建筑、传统风貌建筑的建设控制地带内，新建、改建、扩建建（构）筑物及其他设施的，其高度、体量、形态、风格、色彩等，应当与传统格局和历史风貌保持一致。
与字限定与同案行为核对
-/
def check_cb9e1d1b3a21_20 : Rule :=
  ⟨"在历史文化街区、名镇、名村、传统村落、历史地段、历史建筑、传统风貌建筑的建设控制地带内，新建、改建、扩建建（构）筑物及其他设施的，其高度、体量、形态、风格、色彩等，", false, .withParty, "传统格局和历史风貌", "保持", "一致"⟩
theorem rule_cb9e1d1b3a21_20 (e : Evidence) :
    review check_cb9e1d1b3a21_20 e = .matched ↔ confirmed check_cb9e1d1b3a21_20 e :=
  matched_iff check_cb9e1d1b3a21_20 e
example : tests check_cb9e1d1b3a21_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十四条（节选）　镇人民政府、街道办事处应当与所辖地保护对象的保护责任人签订保护责任书，
与字限定与同案行为核对
-/
def check_cb9e1d1b3a21_44 : Rule :=
  ⟨"镇人民政府、街道办事处", false, .withParty, "所辖地保护对象的保护责任人", "签订", "保护责任书"⟩
theorem rule_cb9e1d1b3a21_44 (e : Evidence) :
    review check_cb9e1d1b3a21_44 e = .matched ↔ confirmed check_cb9e1d1b3a21_44 e :=
  matched_iff check_cb9e1d1b3a21_44 e
example : tests check_cb9e1d1b3a21_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
