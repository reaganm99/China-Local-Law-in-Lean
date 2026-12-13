import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第三条（节选）　本条例所称湘鄂西苏区革命遗存是指土地革命时期，中国共产党在湘鄂西苏区进行革命活动所留存的具有纪念、教育意义的遗址、遗迹和相关纪念设施,包括：（一）重要机构、重要会议旧址；（二）重要人物故居、旧居、活动地、墓地；
按引导语核对前两项的归属
-/
def check_cf7f1cc76ff7_3 : Rule :=
  ⟨"本条例所称湘鄂西苏区革命遗存是指土地革命时期，中国共产党在湘鄂西苏区进行革命活动所留存的具有纪念、教育意义的遗址、遗迹和相关纪念设施,包括", .member, "重要机构、重要会议旧址", "重要人物故居、旧居、活动地、墓地"⟩
theorem rule_cf7f1cc76ff7_3 (e : Evidence) (i : Position) :
    review check_cf7f1cc76ff7_3 e i = .listed ↔
    e.applies check_cf7f1cc76ff7_3 i (words check_cf7f1cc76ff7_3 i) = .yes ∧
    e.fact check_cf7f1cc76ff7_3 i (words check_cf7f1cc76ff7_3 i) = .yes :=
  positive_iff check_cf7f1cc76ff7_3 e i
example : tests check_cf7f1cc76ff7_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
