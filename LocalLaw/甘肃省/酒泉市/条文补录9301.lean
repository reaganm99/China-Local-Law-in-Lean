import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十二条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）本行政区域特别重大的事项；（二）涉及人民代表大会法定职权、议事程序作出具体规定的事项；（三）法律规定应当由人民代表大会制定法规的事项；（四）人民代表大会认为应当由自己制定法规的事项；（五）常务委员会认为应当提请人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_c3732a083d8c_12 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["本行政区域特别重大的事项", "涉及人民代表大会法定职权、议事程序作出具体规定的事项", "法律规定应当由人民代表大会制定法规的事项", "人民代表大会认为应当由自己制定法规的事项", "常务委员会认为应当提请人民代表大会制定法规的事项"]⟩
theorem rule_c3732a083d8c_12 (i : Nat) (e : Evidence) :
    review check_c3732a083d8c_12 i e = positive check_c3732a083d8c_12.mode ↔
    e.scope check_c3732a083d8c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3732a083d8c_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3732a083d8c_12 i e
example : tests check_c3732a083d8c_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第九条（节选）　业主在物业管理服务活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督物业共用部位、共用设施设备专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_a0ee6a018fa7_9 : Rule :=
  ⟨"业主在物业管理服务活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督物业共用部位、共用设施设备专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_a0ee6a018fa7_9 (i : Nat) (e : Evidence) :
    review check_a0ee6a018fa7_9 i e = positive check_a0ee6a018fa7_9.mode ↔
    e.scope check_a0ee6a018fa7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0ee6a018fa7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0ee6a018fa7_9 i e
example : tests check_a0ee6a018fa7_9 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二十五条（节选）　禁止在下列区域设置建筑垃圾消纳场：（一）生态保护红线区域、永久基本农田集中区域和自然保护区、风景名胜区、湿地；（二）饮用水水源保护区、水源林地；（三）河流、湖泊、水库、渠道、山体等保护范围；（四）法律、法规规定的其他需要特别保护的区域。
按项核对明列禁止
-/
def check_331d1c6e4aec_25 : Rule :=
  ⟨"禁止在下列区域设置建筑垃圾消纳场：", .ban, ["生态保护红线区域、永久基本农田集中区域和自然保护区、风景名胜区、湿地", "饮用水水源保护区、水源林地", "河流、湖泊、水库、渠道、山体等保护范围", "法律、法规规定的其他需要特别保护的区域"]⟩
theorem rule_331d1c6e4aec_25 (i : Nat) (e : Evidence) :
    review check_331d1c6e4aec_25 i e = positive check_331d1c6e4aec_25.mode ↔
    e.scope check_331d1c6e4aec_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_331d1c6e4aec_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_331d1c6e4aec_25 i e
example : tests check_331d1c6e4aec_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十二条（节选）　倡导鼓励下列文明健康生活方式：（一）低碳生活，节约水、电、气、暖等资源，减少使用一次性用品和塑料购物袋；（二）理性消费，不攀比，不铺张浪费；（三）节约粮食，文明就餐、合理配餐、适量点餐、推行小份餐，使用公筷公勺、践行“光盘行动”；（四）文明饮酒，不强行劝酒；（五）绿色出行，优先选择步行、骑车或者乘坐公共交通工具出行；（六）自觉抵制高额彩礼，文明节俭操办婚丧祭贺等事宜；（七）其他文明健康的生活方式。
按项核对政策支持
-/
def check_59343dd7948c_22 : Rule :=
  ⟨"倡导鼓励下列文明健康生活方式：", .support, ["低碳生活，节约水、电、气、暖等资源，减少使用一次性用品和塑料购物袋", "理性消费，不攀比，不铺张浪费", "节约粮食，文明就餐、合理配餐、适量点餐、推行小份餐，使用公筷公勺、践行“光盘行动”", "文明饮酒，不强行劝酒", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具出行", "自觉抵制高额彩礼，文明节俭操办婚丧祭贺等事宜", "其他文明健康的生活方式"]⟩
theorem rule_59343dd7948c_22 (i : Nat) (e : Evidence) :
    review check_59343dd7948c_22 i e = positive check_59343dd7948c_22.mode ↔
    e.scope check_59343dd7948c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59343dd7948c_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_59343dd7948c_22 i e
example : tests check_59343dd7948c_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
