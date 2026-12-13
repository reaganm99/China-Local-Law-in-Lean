import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十四条（节选）　发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房和城乡建设、应急管理以及其他依法对企业技术改造项目负有监督管理职责的部门，应当采取在线监测、现场核查等方式，依法加强对企业技术改造项目的事中事后监管，
办理要求中的列举方式核对
-/
def check_0d83127593f6_34 : Rule :=
  ⟨"发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房和城乡建设、应急管理以及其他依法对企业技术改造项目负有监督管理职责的部门，应当采取", ["在线监测", "现场核查"], "方式", "依法加强对企业技术改造项目的事中事后监管"⟩
theorem rule_0d83127593f6_34 (e : Evidence) :
    review check_0d83127593f6_34 e = .listed ↔ matched check_0d83127593f6_34 e :=
  listed_iff check_0d83127593f6_34 e
example : tests check_0d83127593f6_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
