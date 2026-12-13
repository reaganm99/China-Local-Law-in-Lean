import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十条（节选）　市人民政府供水行政主管部门和卫生健康主管部门负责本市行政区域内城市供水水质的监督管理工作，定期对水质进行监测并向社会公布供水水质监测结果。
明示公共机构与工作事项核对
-/
def check_b3d531296679_20 : Rule :=
  ⟨"市人民政府供水行政主管部门和卫生健康主管部门", "负责本市行政区域内城市供水水质的监督管理工作，定期对水质进行监测并向社会公布供水水质监测结果", .responsible⟩
theorem rule_b3d531296679_20 (e : Evidence) :
    review check_b3d531296679_20 e = finding check_b3d531296679_20.role true ↔ e.sameCase = true ∧
    e.identity check_b3d531296679_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3d531296679_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3d531296679_20.office check_b3d531296679_20.remit = .yes :=
  seen_iff check_b3d531296679_20 e
example : tests check_b3d531296679_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十一条（节选）　市人民政府自然资源行政主管部门根据城市国土空间总体规划的要求和本条例的规定，在组织编制的控制性详细规划中，规定绿地率控制标准，落实绿地系统规划。
明示公共机构与工作事项核对
-/
def check_e4c762e9c138_11 : Rule :=
  ⟨"市人民政府自然资源行政主管部门", "根据城市国土空间总体规划的要求和本条例的规定，在组织编制的控制性详细规划中，规定绿地率控制标准，落实绿地系统规划", .responsible⟩
theorem rule_e4c762e9c138_11 (e : Evidence) :
    review check_e4c762e9c138_11 e = finding check_e4c762e9c138_11.role true ↔ e.sameCase = true ∧
    e.identity check_e4c762e9c138_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4c762e9c138_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4c762e9c138_11.office check_e4c762e9c138_11.remit = .yes :=
  seen_iff check_e4c762e9c138_11 e
example : tests check_e4c762e9c138_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三十六条（节选）　市、旗县区人民政府及其相关行政管理部门开展房屋使用安全应急抢险时，按照突发事件相关法律法规、应急预案规定采取应急措施。
明示公共机构与工作事项核对
-/
def check_c6254c05db57_36 : Rule :=
  ⟨"市、旗县区人民政府及其相关行政管理部门", "开展房屋使用安全应急抢险时，按照突发事件相关法律法规、应急预案规定采取应急措施", .responsible⟩
theorem rule_c6254c05db57_36 (e : Evidence) :
    review check_c6254c05db57_36 e = finding check_c6254c05db57_36.role true ↔ e.sameCase = true ∧
    e.identity check_c6254c05db57_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c6254c05db57_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c6254c05db57_36.office check_c6254c05db57_36.remit = .yes :=
  seen_iff check_c6254c05db57_36 e
example : tests check_c6254c05db57_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第四条（节选）　市人民政府旅游行政主管部门负责全市旅游监督管理工作。
明示公共机构与工作事项核对
-/
def check_664afed4335e_4 : Rule :=
  ⟨"市人民政府旅游行政主管部门", "负责全市旅游监督管理工作", .responsible⟩
theorem rule_664afed4335e_4 (e : Evidence) :
    review check_664afed4335e_4 e = finding check_664afed4335e_4.role true ↔ e.sameCase = true ∧
    e.identity check_664afed4335e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_664afed4335e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_664afed4335e_4.office check_664afed4335e_4.remit = .yes :=
  seen_iff check_664afed4335e_4 e
example : tests check_664afed4335e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十二条（节选）　公安机关对管制、缓刑、假释、监外执行、保外就医的人员和保教、保外就医的劳教人员，会同所在单位、基层组织和监护人进行监督、定期考察和教育改造工作。
明示公共机构与工作事项核对
-/
def check_6763d18b9d4d_22 : Rule :=
  ⟨"公安机关", "对管制、缓刑、假释、监外执行、保外就医的人员和保教、保外就医的劳教人员，会同所在单位、基层组织和监护人进行监督、定期考察和教育改造工作", .responsible⟩
theorem rule_6763d18b9d4d_22 (e : Evidence) :
    review check_6763d18b9d4d_22 e = finding check_6763d18b9d4d_22.role true ↔ e.sameCase = true ∧
    e.identity check_6763d18b9d4d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6763d18b9d4d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6763d18b9d4d_22.office check_6763d18b9d4d_22.remit = .yes :=
  seen_iff check_6763d18b9d4d_22 e
example : tests check_6763d18b9d4d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第九条（节选）　街道办事处实行主任负责制，主任主持街道办事处的全面工作，副主任协助主任工作。
明示公共机构与工作事项核对
-/
def check_f0d140b1bfe4_9 : Rule :=
  ⟨"街道办事处", "实行主任负责制，主任主持街道办事处的全面工作，副主任协助主任工作", .responsible⟩
theorem rule_f0d140b1bfe4_9 (e : Evidence) :
    review check_f0d140b1bfe4_9 e = finding check_f0d140b1bfe4_9.role true ↔ e.sameCase = true ∧
    e.identity check_f0d140b1bfe4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f0d140b1bfe4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f0d140b1bfe4_9.office check_f0d140b1bfe4_9.remit = .yes :=
  seen_iff check_f0d140b1bfe4_9 e
example : tests check_f0d140b1bfe4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
