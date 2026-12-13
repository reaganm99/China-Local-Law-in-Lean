import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十七条（节选）　城市绿地管护单位按照国家和本市绿地养护规范进行管护，及时清除绿地内的垃圾、污水和作业留下的枝叶、渣土，并进行资源化利用，保持绿地功能完整和绿化设施完好；
分句明示机构与承办事项
-/
def check_fb6ea4ccd338_27 : Rule :=
  ⟨"城市绿地管护单位", "按照国家和本市绿地养护规范进行管护，及时清除绿地内的垃圾、污水和作业留下的枝叶、渣土，并进行资源化利用，保持绿地功能完整和绿化设施完好", .responsible⟩
theorem rule_fb6ea4ccd338_27 (e : Evidence) :
    review check_fb6ea4ccd338_27 e = finding check_fb6ea4ccd338_27.role true ↔ e.sameCase = true ∧
    e.identity check_fb6ea4ccd338_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb6ea4ccd338_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb6ea4ccd338_27.office check_fb6ea4ccd338_27.remit = .yes :=
  seen_iff check_fb6ea4ccd338_27 e
example : tests check_fb6ea4ccd338_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第八条（节选）　嘎查村民委员会、居民委员会协助苏木乡镇人民政府、街道办事处做好物业管理相关工作。
分句明示机构与承办事项
-/
def check_e2279b50fbf3_8 : Rule :=
  ⟨"嘎查村民委员会、居民委员会", "协助苏木乡镇人民政府、街道办事处做好物业管理相关工作", .responsible⟩
theorem rule_e2279b50fbf3_8 (e : Evidence) :
    review check_e2279b50fbf3_8 e = finding check_e2279b50fbf3_8.role true ↔ e.sameCase = true ∧
    e.identity check_e2279b50fbf3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2279b50fbf3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2279b50fbf3_8.office check_e2279b50fbf3_8.remit = .yes :=
  seen_iff check_e2279b50fbf3_8 e
example : tests check_e2279b50fbf3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十二条（节选）　市人民政府文物主管部门会同有关部门按照国家、自治区长城保护总体规划，结合本市实际，制定长城重点段落抢救性保护方案，根据文物保护单位级别报相应文物主管部门批准。
分句明示机构与承办事项
-/
def check_ba4ec63e8bdc_12 : Rule :=
  ⟨"市人民政府文物主管部门", "会同有关部门按照国家、自治区长城保护总体规划，结合本市实际，制定长城重点段落抢救性保护方案，根据文物保护单位级别报相应文物主管部门批准", .responsible⟩
theorem rule_ba4ec63e8bdc_12 (e : Evidence) :
    review check_ba4ec63e8bdc_12 e = finding check_ba4ec63e8bdc_12.role true ↔ e.sameCase = true ∧
    e.identity check_ba4ec63e8bdc_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba4ec63e8bdc_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba4ec63e8bdc_12.office check_ba4ec63e8bdc_12.remit = .yes :=
  seen_iff check_ba4ec63e8bdc_12 e
example : tests check_ba4ec63e8bdc_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
