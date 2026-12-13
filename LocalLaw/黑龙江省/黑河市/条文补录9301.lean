import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十条（节选）　下列事项由市人民代表大会制定地方性法规：（一）本市特别重大的事项；（二）涉及市人民代表大会法定职权、议事程序作出具体规定的事项；（三）法律规定应当由市人民代表大会制定法规的事项；（四）市人民代表大会认为应当由自己制定法规的事项；（五）常务委员会认为应当提请市人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_d1e809aaf680_10 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大的事项", "涉及市人民代表大会法定职权、议事程序作出具体规定的事项", "法律规定应当由市人民代表大会制定法规的事项", "市人民代表大会认为应当由自己制定法规的事项", "常务委员会认为应当提请市人民代表大会制定法规的事项"]⟩
theorem rule_d1e809aaf680_10 (i : Nat) (e : Evidence) :
    review check_d1e809aaf680_10 i e = positive check_d1e809aaf680_10.mode ↔
    e.scope check_d1e809aaf680_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1e809aaf680_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d1e809aaf680_10 i e
example : tests check_d1e809aaf680_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十九条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）市人民政府关于债务管理情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）有关专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）市人民政府、市中级人民法院、市人民检察院和常务委员会代表工作委员会等关于市人民代表大会会议代表建议、批评和意见办理情况的报告；（九）常务委员会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_b1cd00625b3f_29 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "有关专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "市人民政府、市中级人民法院、市人民检察院和常务委员会代表工作委员会等关于市人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_b1cd00625b3f_29 (i : Nat) (e : Evidence) :
    review check_b1cd00625b3f_29 i e = positive check_b1cd00625b3f_29.mode ↔
    e.scope check_b1cd00625b3f_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1cd00625b3f_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1cd00625b3f_29 i e
example : tests check_b1cd00625b3f_29 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十一条（节选）　餐饮服务经营者应当采取下列措施，防止餐饮浪费：（一）建立反餐饮浪费制度，加强对食材食品采购、储存、加工、销售等环节的管理，将反餐饮浪费纳入从业人员培训内容；（二）主动对消费者进行反餐饮浪费提示提醒，在场所醒目位置张贴或者摆放反餐饮浪费标识标牌，或者由服务人员主动提示适量点餐，发现明显过量点餐的，进行提醒、劝导；（三）提升餐饮供给质量，合理设置小分量、多规格的餐品，在菜单上标明餐品主辅配料、分量、口味以及建议食用人数等信息；（四）明示服务项目及其收费标准，不得设置最低消费额或者以其他形式诱导、误导消费者超量点餐；（五）配备公筷公勺，为消费者文明用餐提供方便；（六）提供集体用餐服务的，应当将反餐饮浪费理念纳入菜单设计，结合消费者需求，按照用餐人数科学合理设计餐品数量、分量，引导消费者理性订餐；（七）提供自助用餐服务的，应当主动告知消费规则和反餐饮浪费要求，提供不同规格餐具，供应小份餐品，引导消费者按需适量取餐；（八）主动提示消费者餐后打包剩余饭菜，并提供卫生环保餐盒、餐袋等用具和打包服务；（九）法律、法规规定的其他措施。
按项核对办理要求
-/
def check_4bab1cb1801d_11 : Rule :=
  ⟨"餐饮服务经营者应当采取下列措施，防止餐饮浪费：", .duty, ["建立反餐饮浪费制度，加强对食材食品采购、储存、加工、销售等环节的管理，将反餐饮浪费纳入从业人员培训内容", "主动对消费者进行反餐饮浪费提示提醒，在场所醒目位置张贴或者摆放反餐饮浪费标识标牌，或者由服务人员主动提示适量点餐，发现明显过量点餐的，进行提醒、劝导", "提升餐饮供给质量，合理设置小分量、多规格的餐品，在菜单上标明餐品主辅配料、分量、口味以及建议食用人数等信息", "明示服务项目及其收费标准，不得设置最低消费额或者以其他形式诱导、误导消费者超量点餐", "配备公筷公勺，为消费者文明用餐提供方便", "提供集体用餐服务的，应当将反餐饮浪费理念纳入菜单设计，结合消费者需求，按照用餐人数科学合理设计餐品数量、分量，引导消费者理性订餐", "提供自助用餐服务的，应当主动告知消费规则和反餐饮浪费要求，提供不同规格餐具，供应小份餐品，引导消费者按需适量取餐", "主动提示消费者餐后打包剩余饭菜，并提供卫生环保餐盒、餐袋等用具和打包服务", "法律、法规规定的其他措施"]⟩
theorem rule_4bab1cb1801d_11 (i : Nat) (e : Evidence) :
    review check_4bab1cb1801d_11 i e = positive check_4bab1cb1801d_11.mode ↔
    e.scope check_4bab1cb1801d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bab1cb1801d_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bab1cb1801d_11 i e
example : tests check_4bab1cb1801d_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
