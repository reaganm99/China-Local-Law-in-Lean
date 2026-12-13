import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第六条（节选）　市、镇人民政府应当通过系列宣传、访谈、招商、服务等活动，激发和弘扬企业家精神，
办理要求中的列举方式核对
-/
def check_1b25e04c884f_6 : Rule :=
  ⟨"市、镇人民政府应当通过", ["系列宣传", "访谈", "招商", "服务"], "活动", "激发和弘扬企业家精神"⟩
theorem rule_1b25e04c884f_6 (e : Evidence) :
    review check_1b25e04c884f_6 e = .listed ↔ matched check_1b25e04c884f_6 e :=
  listed_iff check_1b25e04c884f_6 e
example : tests check_1b25e04c884f_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十一条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式，加强对地方立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_77da23ff9927_11 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对地方立法工作的统筹安排"⟩
theorem rule_77da23ff9927_11 (e : Evidence) :
    review check_77da23ff9927_11 e = .listed ↔ matched check_77da23ff9927_11 e :=
  listed_iff check_77da23ff9927_11 e
example : tests check_77da23ff9927_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
