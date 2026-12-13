import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十二条（节选）　城市绿地建设按照下列规定分工负责：（一）公园绿地、广场绿地、道路绿地、防护绿地等公共绿地，以及其他公用设施附属绿地，由城市绿化主管部门负责；（二）驻市的石油、石化等央企，以及其他单位的附属绿地及其管界内的防护绿地、自建公园，由该央企和相关单位负责；（三）居住区公共绿地，由开发建设单位负责；（四）商业中心附属绿地，由开发建设单位负责；（五）铁路、公路、河道、水库等用地范围内的绿地，由有关主管部门负责；（六）其他建设责任不明确的绿地，由所在区人民政府确定的单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_bf6d1108ee5d_12 : Rule :=
  ⟨"城市绿地建设按照下列规定分工负责：", .candidate, ["公园绿地、广场绿地、道路绿地、防护绿地等公共绿地，以及其他公用设施附属绿地，由城市绿化主管部门负责", "驻市的石油、石化等央企，以及其他单位的附属绿地及其管界内的防护绿地、自建公园，由该央企和相关单位负责", "居住区公共绿地，由开发建设单位负责", "商业中心附属绿地，由开发建设单位负责", "铁路、公路、河道、水库等用地范围内的绿地，由有关主管部门负责", "其他建设责任不明确的绿地，由所在区人民政府确定的单位负责"]⟩
theorem rule_bf6d1108ee5d_12 (e : Evidence) :
    confirmed check_bf6d1108ee5d_12 e = true ↔ e.sameCase = true ∧ e.common check_bf6d1108ee5d_12.head = .yes ∧
      (∃ s ∈ check_bf6d1108ee5d_12.items, matched check_bf6d1108ee5d_12 e s = true) ∧
      (requiresAll check_bf6d1108ee5d_12.mode = true → ∀ s ∈ check_bf6d1108ee5d_12.items, accounted check_bf6d1108ee5d_12 e s = true) :=
  confirmed_iff check_bf6d1108ee5d_12 e
set_option maxRecDepth 4096 in
example : tests check_bf6d1108ee5d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十一条（节选）　公民应当维护乡村和谐，遵守下列文明行为规范：（一）维护村容村貌，保持房前屋后环境整洁；（二）圈养家畜家禽，保持卫生清洁，不影响周边生活环境；（三）妥善处理农用薄膜、化肥和农药包装废弃物等农业固体废物，防止污染环境；（四）其他维护乡村和谐的文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_f4bd6b296c9f_11 : Rule :=
  ⟨"公民应当维护乡村和谐，遵守下列文明行为规范：", .duty, ["维护村容村貌，保持房前屋后环境整洁", "圈养家畜家禽，保持卫生清洁，不影响周边生活环境", "妥善处理农用薄膜、化肥和农药包装废弃物等农业固体废物，防止污染环境", "其他维护乡村和谐的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_11 (e : Evidence) :
    confirmed check_f4bd6b296c9f_11 e = true ↔ e.sameCase = true ∧ e.common check_f4bd6b296c9f_11.head = .yes ∧
      (∃ s ∈ check_f4bd6b296c9f_11.items, matched check_f4bd6b296c9f_11 e s = true) ∧
      (requiresAll check_f4bd6b296c9f_11.mode = true → ∀ s ∈ check_f4bd6b296c9f_11.items, accounted check_f4bd6b296c9f_11 e s = true) :=
  confirmed_iff check_f4bd6b296c9f_11 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十条（节选）　市、区人民政府相关部门应当坚持文明执法理念，履行下列文明行为促进工作职责：（一）网信部门要强化网络信息监督管理，净化网络环境，引导文明上网，推动网络文明建设；（二）教育部门要加强师德师风和青少年思想道德建设，将文明行为规范纳入教学内容，推进文明校园建设，组织开展学校与家庭、社会的文明共建活动，促进学生养成文明行为习惯；（三）公安交通管理部门要加强交通管理和文明出行宣传，纠正交通不文明行为，引导文明出行；（四）民政部门要加强社会志愿服务指导，引导文明节俭办理婚事，促进文明祭祀，倡导绿色殡葬，规范殡仪服务，制止和纠正相关不文明行为；（五）生态环境部门要加强生态环境监督管理，制止污染生态环境的行为，推进生态文明建设；（六）交通运输部门要加强对公交车、出租车等公共交通工具运营单位的监督管理，提升文明服务水平；（七）卫生健康部门要加强医疗行业文明建设，注重医务人员医德医风教育，完善医疗服务评价和监督管理体系，引导文明就医，推进文明行医；（八）城市管理部门要加强市容和环境卫生管理，劝告、制止、纠正相关的不文明行为；（九）文体广电和旅游、商务、市场监管等部门要制定并完善行业文明服务规范，督促指导有关单位开展文明行为促进活动；（十）从事公共服务的窗口单位，要根据本行业、本单位特点，公开办事流程，合理设置服务网点和服务窗口，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务；（十一）其他有关部门要组织开展文明行为促进活动，倡导文明行为，制止相关领域不文明行为。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f4bd6b296c9f_20 : Rule :=
  ⟨"市、区人民政府相关部门应当坚持文明执法理念，履行下列文明行为促进工作职责：", .role, ["网信部门要强化网络信息监督管理，净化网络环境，引导文明上网，推动网络文明建设", "教育部门要加强师德师风和青少年思想道德建设，将文明行为规范纳入教学内容，推进文明校园建设，组织开展学校与家庭、社会的文明共建活动，促进学生养成文明行为习惯", "公安交通管理部门要加强交通管理和文明出行宣传，纠正交通不文明行为，引导文明出行", "民政部门要加强社会志愿服务指导，引导文明节俭办理婚事，促进文明祭祀，倡导绿色殡葬，规范殡仪服务，制止和纠正相关不文明行为", "生态环境部门要加强生态环境监督管理，制止污染生态环境的行为，推进生态文明建设", "交通运输部门要加强对公交车、出租车等公共交通工具运营单位的监督管理，提升文明服务水平", "卫生健康部门要加强医疗行业文明建设，注重医务人员医德医风教育，完善医疗服务评价和监督管理体系，引导文明就医，推进文明行医", "城市管理部门要加强市容和环境卫生管理，劝告、制止、纠正相关的不文明行为", "文体广电和旅游、商务、市场监管等部门要制定并完善行业文明服务规范，督促指导有关单位开展文明行为促进活动", "从事公共服务的窗口单位，要根据本行业、本单位特点，公开办事流程，合理设置服务网点和服务窗口，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", "其他有关部门要组织开展文明行为促进活动，倡导文明行为，制止相关领域不文明行为"]⟩
theorem rule_f4bd6b296c9f_20 (e : Evidence) :
    confirmed check_f4bd6b296c9f_20 e = true ↔ e.sameCase = true ∧ e.common check_f4bd6b296c9f_20.head = .yes ∧
      (∃ s ∈ check_f4bd6b296c9f_20.items, matched check_f4bd6b296c9f_20 e s = true) ∧
      (requiresAll check_f4bd6b296c9f_20.mode = true → ∀ s ∈ check_f4bd6b296c9f_20.items, accounted check_f4bd6b296c9f_20 e s = true) :=
  confirmed_iff check_f4bd6b296c9f_20 e
set_option maxRecDepth 4096 in
example : tests check_f4bd6b296c9f_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十五条（节选）　对严重失信主体应当依照法律、法规和国家规定，采取以下惩戒措施：（一）限制参与政府投资或者政府与社会资本合作的建设项目；（二）限制进入相关行业；（三）限制相关任职资格；（四）限制高消费行为；（五）取消相关荣誉称号；（六）取消依据信用承诺、信用积分、信用评价获取的资格；（七）法律、法规和国家规定的其他惩戒措施。
连续编号分项核对·列举事项的分项归属
-/
def check_7d8aeb5944ad_25 : Rule :=
  ⟨"对严重失信主体应当依照法律、法规和国家规定，采取以下惩戒措施：", .candidate, ["限制参与政府投资或者政府与社会资本合作的建设项目", "限制进入相关行业", "限制相关任职资格", "限制高消费行为", "取消相关荣誉称号", "取消依据信用承诺、信用积分、信用评价获取的资格", "法律、法规和国家规定的其他惩戒措施"]⟩
theorem rule_7d8aeb5944ad_25 (e : Evidence) :
    confirmed check_7d8aeb5944ad_25 e = true ↔ e.sameCase = true ∧ e.common check_7d8aeb5944ad_25.head = .yes ∧
      (∃ s ∈ check_7d8aeb5944ad_25.items, matched check_7d8aeb5944ad_25 e s = true) ∧
      (requiresAll check_7d8aeb5944ad_25.mode = true → ∀ s ∈ check_7d8aeb5944ad_25.items, accounted check_7d8aeb5944ad_25 e s = true) :=
  confirmed_iff check_7d8aeb5944ad_25 e
set_option maxRecDepth 4096 in
example : tests check_7d8aeb5944ad_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
