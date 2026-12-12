import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十七条（节选）　各级矛盾纠纷多元化解工作领导机构对涉及多个单位、行政管辖不明，跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，应当组织协调有关单位和人员进行调解。
同一记录办理事项核对
-/
def check_ddd6bba47abd_37 : Rule :=
  ⟨"各级矛盾纠纷多元化解工作领导机构对涉及多个单位、行政管辖不明，跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，应当", false, .actOrganize, "协调有关单位和人员进行调解"⟩
theorem rule_ddd6bba47abd_37 (e : Evidence) :
    review check_ddd6bba47abd_37 e = .matched ↔ backed check_ddd6bba47abd_37 e :=
  matched_iff check_ddd6bba47abd_37 e
example : tests check_ddd6bba47abd_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十三条（节选）　开发区应当采取多种渠道筹集资金，
同一记录办理事项核对
-/
def check_8dbf4e1cf7ea_33 : Rule :=
  ⟨"开发区应当", false, .actTake, "多种渠道筹集资金"⟩
theorem rule_8dbf4e1cf7ea_33 (e : Evidence) :
    review check_8dbf4e1cf7ea_33 e = .matched ↔ backed check_8dbf4e1cf7ea_33 e :=
  matched_iff check_8dbf4e1cf7ea_33 e
example : tests check_8dbf4e1cf7ea_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
