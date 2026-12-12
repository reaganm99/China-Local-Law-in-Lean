import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十六条（节选）　中小学校幼儿园应当建立健全餐饮安全管理制度，
同一记录办理事项核对
-/
def check_1074fba9df06_16 : Rule :=
  ⟨"中小学校幼儿园应当", false, .actBuildAndImprove, "餐饮安全管理制度"⟩
theorem rule_1074fba9df06_16 (e : Evidence) :
    review check_1074fba9df06_16 e = .matched ↔ backed check_1074fba9df06_16 e :=
  matched_iff check_1074fba9df06_16 e
example : tests check_1074fba9df06_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十三条（节选）　在城市道路上运输砂石、渣土、土方、水泥、垃圾、泔水、粪便等散装或者流体物料的车辆，应当采取密封、覆盖、清洗、包扎等措施，
同一记录办理事项核对
-/
def check_6e0584873b33_33 : Rule :=
  ⟨"在城市道路上运输砂石、渣土、土方、水泥、垃圾、泔水、粪便等散装或者流体物料的车辆，应当", false, .actTake, "密封、覆盖、清洗、包扎等措施"⟩
theorem rule_6e0584873b33_33 (e : Evidence) :
    review check_6e0584873b33_33 e = .matched ↔ backed check_6e0584873b33_33 e :=
  matched_iff check_6e0584873b33_33 e
example : tests check_6e0584873b33_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十条（节选）　对已有的采矿企业，相关县（区）人民政府应当制定关停计划，
同一记录办理事项核对
-/
def check_5feb71f4ca71_20 : Rule :=
  ⟨"对已有的采矿企业，相关县（区）人民政府应当", false, .actMake, "关停计划"⟩
theorem rule_5feb71f4ca71_20 (e : Evidence) :
    review check_5feb71f4ca71_20 e = .matched ↔ backed check_5feb71f4ca71_20 e :=
  matched_iff check_5feb71f4ca71_20 e
example : tests check_5feb71f4ca71_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
