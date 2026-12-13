import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十二条（节选）　依法取得取水许可证的单位和个人应当在每年的12月31日前向市、县（市、区）人民政府水行政主管部门报送本年度的取水情况和下一年度取水计划建议，按照规定填报取水统计报表。
并列主体的行为义务
-/
def check_7a952116babf_42 : Rule :=
  ⟨"依法取得取水许可证的单位和个人", [.unit, .individual], .duty, "在每年的12月31日前向市、县（市、区）人民政府水行政主管部门报送本年度的取水情况和下一年度取水计划建议，按照规定填报取水统计报表"⟩
theorem rule_7a952116babf_42 (e : Evidence) :
    assess check_7a952116babf_42 e = judge check_7a952116babf_42.mode .yes ↔ e.applied check_7a952116babf_42.context = .yes ∧
      (∃ c ∈ check_7a952116babf_42.categories, e.identity c = .yes) ∧ e.observed check_7a952116babf_42.action = .yes :=
  observed_iff check_7a952116babf_42 e
example : tests check_7a952116babf_42 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
