import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第四条（节选）　市、县（市、区）人民政府应当采取科学造林绿化、森林植被修复、环境污染整治等措施，加强候鸟迁飞通道、栖息地保护和修复，保障候鸟迁飞和栖息安全。
并列三项任务
-/
def check_916ea3522b27_4 : Rule := ⟨"市、县（市、区）人民政府", "采取科学造林绿化、森林植被修复、环境污染整治等措施", "加强候鸟迁飞通道、栖息地保护和修复", ["保障候鸟迁飞和栖息安全"]⟩
theorem rule_916ea3522b27_4 (x : Record) :
    review check_916ea3522b27_4 x = .missing ↔ gap check_916ea3522b27_4 x :=
  missing_iff check_916ea3522b27_4 x
example : tests check_916ea3522b27_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第十八条（节选）　市、县（区）人民政府应当加强历史文化名城、名镇、名村保护专业人才的培育和引进力度，增加对人才培养和使用的投入。
并列两项任务
-/
def check_a45f5beba1f6_18 : Rule := ⟨"市、县（区）人民政府", "加强历史文化名城、名镇、名村保护专业人才的培育和引进力度", "增加对人才培养和使用的投入", []⟩
theorem rule_a45f5beba1f6_18 (x : Record) :
    review check_a45f5beba1f6_18 x = .missing ↔ gap check_a45f5beba1f6_18 x :=
  missing_iff check_a45f5beba1f6_18 x
example : tests check_a45f5beba1f6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第五条（节选）　市、县（区）人民政府应当加强对古树名木保护科学研究工作的支持，推广应用科研成果，宣传普及保护知识，提高保护水平。
并列四项任务
-/
def check_73df2149e8f0_5 : Rule := ⟨"市、县（区）人民政府", "加强对古树名木保护科学研究工作的支持", "推广应用科研成果", ["宣传普及保护知识", "提高保护水平"]⟩
theorem rule_73df2149e8f0_5 (x : Record) :
    review check_73df2149e8f0_5 x = .missing ↔ gap check_73df2149e8f0_5 x :=
  missing_iff check_73df2149e8f0_5 x
example : tests check_73df2149e8f0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
