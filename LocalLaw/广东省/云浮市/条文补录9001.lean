import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十一条（节选）　市人民代表大会常务委员会通过建立和完善地方立法项目库、编制年度立法计划等形式，加强对本市立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_2a8025cadf57_11 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["建立和完善地方立法项目库", "编制年度立法计划"], "形式", "加强对本市立法工作的统筹安排"⟩
theorem rule_2a8025cadf57_11 (e : Evidence) :
    review check_2a8025cadf57_11 e = .listed ↔ matched check_2a8025cadf57_11 e :=
  listed_iff check_2a8025cadf57_11 e
example : tests check_2a8025cadf57_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、资助、志愿服务、技术支持等方式参与磨刀山遗址的保护利用工作。
列明手段与对应事项核对
-/
def check_ff5339fdfd24_9 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过", ["捐赠", "资助", "志愿服务", "技术支持"], "方式", "参与磨刀山遗址的保护利用工作"⟩
theorem rule_ff5339fdfd24_9 (e : Evidence) :
    review check_ff5339fdfd24_9 e = .listed ↔ matched check_ff5339fdfd24_9 e :=
  listed_iff check_ff5339fdfd24_9 e
example : tests check_ff5339fdfd24_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
