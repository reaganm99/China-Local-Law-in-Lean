import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当依托一体化智能化公共数据平台，加强“城市大脑”工作，运用大数据、云计算、区块链等新技术，推进国际花园城市促进工作管理、监督、宣传等场景应用建设。
机构身份与应办事项记录
-/
def check_6479b605db2b_48 : Rule :=
  ⟨"市、县（市、区）人民政府", "依托一体化智能化公共数据平台，加强“城市大脑”工作，运用大数据、云计算、区块链等新技术，推进国际花园城市促进工作管理、监督、宣传等场景应用建设", .duty⟩
theorem rule_6479b605db2b_48 (e : Evidence) :
    review check_6479b605db2b_48 e = finding check_6479b605db2b_48.role true ↔ e.sameCase = true ∧
    e.identity check_6479b605db2b_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6479b605db2b_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6479b605db2b_48.office check_6479b605db2b_48.remit = .yes :=
  seen_iff check_6479b605db2b_48 e
example : tests check_6479b605db2b_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当扩大国际国内区域合作，积极参与浙闽赣皖国家生态旅游协作区建设，主动对接长三角一体化发展国家战略，联动省内和省际区域城市持续共建“衢丽花园城市群”、衢黄南饶“联盟花园”。
机构身份与应办事项记录
-/
def check_6479b605db2b_49 : Rule :=
  ⟨"市、县（市、区）人民政府", "扩大国际国内区域合作，积极参与浙闽赣皖国家生态旅游协作区建设，主动对接长三角一体化发展国家战略，联动省内和省际区域城市持续共建“衢丽花园城市群”、衢黄南饶“联盟花园”", .duty⟩
theorem rule_6479b605db2b_49 (e : Evidence) :
    review check_6479b605db2b_49 e = finding check_6479b605db2b_49.role true ↔ e.sameCase = true ∧
    e.identity check_6479b605db2b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6479b605db2b_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6479b605db2b_49.office check_6479b605db2b_49.remit = .yes :=
  seen_iff check_6479b605db2b_49 e
example : tests check_6479b605db2b_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十八条（节选）　市、县（市、区）、乡（镇）、街道社会治理综合指挥机构负责城乡网格化服务管理信息平台日常运行，承担信息平台接收事项的受理、流转、交办和督办，开展基层治理大数据研判工作。
机构身份与职责记录
-/
def check_5846782de0c8_18 : Rule :=
  ⟨"市、县（市、区）、乡（镇）、街道社会治理综合指挥机构", "城乡网格化服务管理信息平台日常运行，承担信息平台接收事项的受理、流转、交办和督办，开展基层治理大数据研判工作", .responsible⟩
theorem rule_5846782de0c8_18 (e : Evidence) :
    review check_5846782de0c8_18 e = finding check_5846782de0c8_18.role true ↔ e.sameCase = true ∧
    e.identity check_5846782de0c8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5846782de0c8_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5846782de0c8_18.office check_5846782de0c8_18.remit = .yes :=
  seen_iff check_5846782de0c8_18 e
example : tests check_5846782de0c8_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
