import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第四十三条（节选）　本条例所称历史文化街区是指经省人民政府或者国家部委批准公布的，保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
定义的属类与限定语核对
-/
def check_5233eeaf1b03_43 : Rule :=
  ⟨"历史文化街区", "经省人民政府或者国家部委批准公布的，保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", []⟩
theorem rule_5233eeaf1b03_43 (e : Evidence) :
    review check_5233eeaf1b03_43 e = .matched ↔ fits check_5233eeaf1b03_43 e :=
  matched_iff check_5233eeaf1b03_43 e
example : tests check_5233eeaf1b03_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
