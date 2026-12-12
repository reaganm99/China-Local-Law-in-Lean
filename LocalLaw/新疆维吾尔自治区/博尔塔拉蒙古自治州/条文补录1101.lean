import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十二条（节选）　自治州人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_1d541eeecafa_52 : Rule := ⟨"自治州人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_1d541eeecafa_52 (x : Record) :
    review check_1d541eeecafa_52 x = .missing ↔ gap check_1d541eeecafa_52 x :=
  missing_iff check_1d541eeecafa_52 x
example : tests check_1d541eeecafa_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
