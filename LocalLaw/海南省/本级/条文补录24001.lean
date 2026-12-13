import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二条（节选）　本办法所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、威胁、恐吓、侮辱、诽谤、骚扰等方式实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_e7f397a13336_2 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、威胁、恐吓、侮辱、诽谤、骚扰等方式实施的身体、精神等侵害行为"⟩
theorem rule_e7f397a13336_2 (e : Review) :
    assess check_e7f397a13336_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e7f397a13336_2.term = .yes ∧
      ((e.description check_e7f397a13336_2.meaning = .yes ∧ e.usage check_e7f397a13336_2.term = .no) ∨
       (e.description check_e7f397a13336_2.meaning = .no ∧ e.usage check_e7f397a13336_2.term = .yes)) :=
  conflict_iff check_e7f397a13336_2 e
example : tests check_e7f397a13336_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四十三条（节选）　本条例所称的检定，是指省级以上人民政府计量行政部门制定的计量技术规范及国家标准中所称的检定、测试、校准、对比、确认等计量技术行为。
地方文件明列术语与完整释义
-/
def check_80853f44d315_43 : Rule :=
  ⟨"检定", "省级以上人民政府计量行政部门制定的计量技术规范及国家标准中所称的检定、测试、校准、对比、确认等计量技术行为"⟩
theorem rule_80853f44d315_43 (e : Review) :
    assess check_80853f44d315_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_80853f44d315_43.term = .yes ∧
      ((e.description check_80853f44d315_43.meaning = .yes ∧ e.usage check_80853f44d315_43.term = .no) ∨
       (e.description check_80853f44d315_43.meaning = .no ∧ e.usage check_80853f44d315_43.term = .yes)) :=
  conflict_iff check_80853f44d315_43 e
example : tests check_80853f44d315_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
