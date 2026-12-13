import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第八条（节选）　县级以上人民政府民族宗教事务委员会（民族语言文字工作委员会）应当履行以下职责:（一）管理、监督本行政区域内语言文字的使用和翻译工作；（二）加强翻译人才队伍建设，组织开展翻译人员的培训、教育、资质审核和职称评定工作，提高翻译工作水平；（三）加强自治州通用语言文字规范化、标准化、信息化建设，实行分类指导，组织实施语言文字正字、正音的培训和测试；（四）鼓励各民族之间互学语言文字，会同人社、教育部门制定双语学习工作发展规划和具体措施，承办双语学习表彰奖励事项；（五）做好语言文字工作中的材料收集、整理、利用、研究和立卷归档；（六）承办涉及语言文字工作的其他事项。
按项核对明列职责
-/
def check_31e098dac39d_8 : Rule :=
  ⟨"县级以上人民政府民族宗教事务委员会（民族语言文字工作委员会）应当履行以下职责:", .role, ["管理、监督本行政区域内语言文字的使用和翻译工作", "加强翻译人才队伍建设，组织开展翻译人员的培训、教育、资质审核和职称评定工作，提高翻译工作水平", "加强自治州通用语言文字规范化、标准化、信息化建设，实行分类指导，组织实施语言文字正字、正音的培训和测试", "鼓励各民族之间互学语言文字，会同人社、教育部门制定双语学习工作发展规划和具体措施，承办双语学习表彰奖励事项", "做好语言文字工作中的材料收集、整理、利用、研究和立卷归档", "承办涉及语言文字工作的其他事项"]⟩
theorem rule_31e098dac39d_8 (i : Nat) (e : Evidence) :
    review check_31e098dac39d_8 i e = positive check_31e098dac39d_8.mode ↔
    e.scope check_31e098dac39d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31e098dac39d_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31e098dac39d_8 i e
example : tests check_31e098dac39d_8 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
