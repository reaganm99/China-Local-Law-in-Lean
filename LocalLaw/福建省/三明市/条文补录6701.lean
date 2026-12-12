import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第三十一条（节选）　市、水库水源保护区域所在的县级及乡（镇）人民政府应当建立河长制，
同一记录办理事项核对
-/
def check_c728bf1fa98c_31 : Rule :=
  ⟨"市、水库水源保护区域所在的县级及乡（镇）人民政府应当", false, .actBuild, "河长制"⟩
theorem rule_c728bf1fa98c_31 (e : Evidence) :
    review check_c728bf1fa98c_31 e = .matched ↔ backed check_c728bf1fa98c_31 e :=
  matched_iff check_c728bf1fa98c_31 e
example : tests check_c728bf1fa98c_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十三条（节选）　公民旅游应当遵守文明旅游公约，
同一记录办理事项核对
-/
def check_1ad5a704dfeb_13 : Rule :=
  ⟨"公民旅游应当", false, .actObserve, "文明旅游公约"⟩
theorem rule_1ad5a704dfeb_13 (e : Evidence) :
    review check_1ad5a704dfeb_13 e = .matched ↔ backed check_1ad5a704dfeb_13 e :=
  matched_iff check_1ad5a704dfeb_13 e
example : tests check_1ad5a704dfeb_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第三条（节选）　海绵城市规划建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_53a1c2d03c6e_3 : Rule :=
  ⟨"海绵城市规划建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_53a1c2d03c6e_3 (e : Evidence) :
    review check_53a1c2d03c6e_3 e = .matched ↔ backed check_53a1c2d03c6e_3 e :=
  matched_iff check_53a1c2d03c6e_3 e
example : tests check_53a1c2d03c6e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
