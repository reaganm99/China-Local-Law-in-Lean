import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十六条（节选）　气象灾害发生过程中，当地气象主管机构应当组织所属气象台（站），
同一记录办理事项核对
-/
def check_4d08e0b01843_26 : Rule :=
  ⟨"气象灾害发生过程中，当地气象主管机构应当", false, .actOrganize, "所属气象台（站）"⟩
theorem rule_4d08e0b01843_26 (e : Evidence) :
    review check_4d08e0b01843_26 e = .matched ↔ backed check_4d08e0b01843_26 e :=
  matched_iff check_4d08e0b01843_26 e
example : tests check_4d08e0b01843_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第六条（节选）　科协应当组织科学技术工作者参与本省地方事务的政治协商、民主监督、科学决策;向各级人民政府提出有关科学技术发展和经济建设的咨询意见和建议。
同一记录办理事项核对
-/
def check_c65493e8105c_6 : Rule :=
  ⟨"科协应当", false, .actOrganize, "科学技术工作者参与本省地方事务的政治协商、民主监督、科学决策;向各级人民政府提出有关科学技术发展和经济建设的咨询意见和建议"⟩
theorem rule_c65493e8105c_6 (e : Evidence) :
    review check_c65493e8105c_6 e = .matched ↔ backed check_c65493e8105c_6 e :=
  matched_iff check_c65493e8105c_6 e
example : tests check_c65493e8105c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十九条（节选）　固定式、移动式测速取证设备应当设置在限速标志后500米距离以外，
同一记录办理事项核对
-/
def check_d3f68cd1e21b_69 : Rule :=
  ⟨"固定式、移动式测速取证设备应当", false, .actSetUp, "在限速标志后500米距离以外"⟩
theorem rule_d3f68cd1e21b_69 (e : Evidence) :
    review check_d3f68cd1e21b_69 e = .matched ↔ backed check_d3f68cd1e21b_69 e :=
  matched_iff check_d3f68cd1e21b_69 e
example : tests check_d3f68cd1e21b_69 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十条（节选）　已经沙化的耕地，应当采取生态治理措施，
同一记录办理事项核对
-/
def check_f772b2d3d01d_30 : Rule :=
  ⟨"已经沙化的耕地，应当", false, .actTake, "生态治理措施"⟩
theorem rule_f772b2d3d01d_30 (e : Evidence) :
    review check_f772b2d3d01d_30 e = .matched ↔ backed check_f772b2d3d01d_30 e :=
  matched_iff check_f772b2d3d01d_30 e
example : tests check_f772b2d3d01d_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
