import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第三条（节选）　本条例所称开办者，是指依法投资开办农贸市场或者从事市场经营服务管理的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_9e8259f8f749_3 : Rule :=
  ⟨"开办者", "依法投资开办农贸市场或者从事市场经营服务管理", "自然人", ["法人", "非法人组织"]⟩
theorem rule_9e8259f8f749_3 (e : Evidence) :
    review check_9e8259f8f749_3 e = .matched ↔ fits check_9e8259f8f749_3 e :=
  matched_iff check_9e8259f8f749_3 e
example : tests check_9e8259f8f749_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第六十条（节选）　本条例所称城中村，是指在城市建成区范围内全部或者大部分耕地被征收征用，仍然实行村民自治和农村集体所有制的村庄。
定义的属类与限定语核对
-/
def check_b837ab368e97_60 : Rule :=
  ⟨"城中村", "在城市建成区范围内全部或者大部分耕地被征收征用，仍然实行村民自治和农村集体所有制", "村庄", []⟩
theorem rule_b837ab368e97_60 (e : Evidence) :
    review check_b837ab368e97_60 e = .matched ↔ fits check_b837ab368e97_60 e :=
  matched_iff check_b837ab368e97_60 e
example : tests check_b837ab368e97_60 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第三十三条（节选）　本条例所称用水户协会，是指在一定供水区域内经过民主协商和用水户同意，由受益者自愿组建的具有法人资格，实行自主经营、独立核算，从事饮用水保护工作的非营利性社团组织。
定义的属类与限定语核对
-/
def check_6f5d7de4f754_33 : Rule :=
  ⟨"用水户协会", "在一定供水区域内经过民主协商和用水户同意，由受益者自愿组建的具有法人资格，实行自主经营、独立核算，从事饮用水保护工作", "非营利性社团组织", []⟩
theorem rule_6f5d7de4f754_33 (e : Evidence) :
    review check_6f5d7de4f754_33 e = .matched ↔ fits check_6f5d7de4f754_33 e :=
  matched_iff check_6f5d7de4f754_33 e
example : tests check_6f5d7de4f754_33 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
