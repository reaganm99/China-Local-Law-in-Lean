import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第八条（节选）　爱卫会的主要职责:（一）贯彻实施爱国卫生相关法律、法规、规章和政策；（二）统一规划、部署本行政区域内的爱国卫生工作;（三）指导、协调、督促、检查和考核爱国卫生工作；（四）开展爱国卫生工作培训、交流合作和科学研究；（五）组织动员公众参加爱国卫生活动；（六）完成同级人民政府交办的其他爱国卫生工作。
职责清单中适用项目的记录
-/
def check_ee65727510aa_8 : Rule :=
  ⟨"爱卫会的主要职责:", .role, ["贯彻实施爱国卫生相关法律、法规、规章和政策", "统一规划、部署本行政区域内的爱国卫生工作", "指导、协调、督促、检查和考核爱国卫生工作", "开展爱国卫生工作培训、交流合作和科学研究", "组织动员公众参加爱国卫生活动", "完成同级人民政府交办的其他爱国卫生工作"]⟩
theorem rule_ee65727510aa_8 (e : Evidence) :
    confirmed check_ee65727510aa_8 e = true ↔ e.sameCase = true ∧ e.common check_ee65727510aa_8.head = .yes ∧
      (∃ s ∈ check_ee65727510aa_8.items, matched check_ee65727510aa_8 e s = true) ∧
      (requiresAll check_ee65727510aa_8.mode = true → ∀ s ∈ check_ee65727510aa_8.items, accounted check_ee65727510aa_8 e s = true) :=
  confirmed_iff check_ee65727510aa_8 e
set_option maxRecDepth 4096 in
example : tests check_ee65727510aa_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
