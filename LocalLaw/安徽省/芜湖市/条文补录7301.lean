import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第三条（节选）　本条例所称城市管理，是指人民政府及其有关部门依法对市政公用设施、市容环境卫生、园林绿化等方面事务进行管理的活动。
定义的属类与限定语核对
-/
def check_f4b7ae0af577_3 : Rule :=
  ⟨"城市管理", "人民政府及其有关部门依法对市政公用设施、市容环境卫生、园林绿化等方面事务进行管理", "活动", []⟩
theorem rule_f4b7ae0af577_3 (e : Evidence) :
    review check_f4b7ae0af577_3 e = .matched ↔ fits check_f4b7ae0af577_3 e :=
  matched_iff check_f4b7ae0af577_3 e
example : tests check_f4b7ae0af577_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合新时代公民道德要求，体现社会主义核心价值观，维护公序良俗，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_aa450d498e0e_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合新时代公民道德要求，体现社会主义核心价值观，维护公序良俗，推动社会文明进步", "行为", []⟩
theorem rule_aa450d498e0e_3 (e : Evidence) :
    review check_aa450d498e0e_3 e = .matched ↔ fits check_aa450d498e0e_3 e :=
  matched_iff check_aa450d498e0e_3 e
example : tests check_aa450d498e0e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
