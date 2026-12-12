import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第五条（节选）　工业园区管理机构应当履行工业园区的规划建设、产业发展、科技创新等经济管理职能及其他相关职能，
同一记录办理事项核对
-/
def check_116f64bd05ae_5 : Rule :=
  ⟨"工业园区管理机构应当", false, .actFulfill, "工业园区的规划建设、产业发展、科技创新等经济管理职能及其他相关职能"⟩
theorem rule_116f64bd05ae_5 (e : Evidence) :
    review check_116f64bd05ae_5 e = .matched ↔ backed check_116f64bd05ae_5 e :=
  matched_iff check_116f64bd05ae_5 e
example : tests check_116f64bd05ae_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三十二条（节选）　农村集体经济组织或者村民委员会等应当健全宅基地管理有关制度，
同一记录办理事项核对
-/
def check_598401ebae92_32 : Rule :=
  ⟨"农村集体经济组织或者村民委员会等应当", false, .actStrengthen, "宅基地管理有关制度"⟩
theorem rule_598401ebae92_32 (e : Evidence) :
    review check_598401ebae92_32 e = .matched ↔ backed check_598401ebae92_32 e :=
  matched_iff check_598401ebae92_32 e
example : tests check_598401ebae92_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十二条（节选）　市、县（市、区）人民政府自然资源、农业农村、住房和城乡建设等部门及镇人民政府、街道办事处应当建立村庄规划违法行为举报投诉受理制度，
同一记录办理事项核对
-/
def check_598401ebae92_52 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源、农业农村、住房和城乡建设等部门及镇人民政府、街道办事处应当", false, .actBuild, "村庄规划违法行为举报投诉受理制度"⟩
theorem rule_598401ebae92_52 (e : Evidence) :
    review check_598401ebae92_52 e = .matched ↔ backed check_598401ebae92_52 e :=
  matched_iff check_598401ebae92_52 e
example : tests check_598401ebae92_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
