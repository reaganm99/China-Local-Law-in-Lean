import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十八条（节选）　市人民代表大会对计划草案及其报告、上年度计划执行情况的报告重点审查下列内容：（一）计划的编制是否符合国家的法律规定和宏观经济政策，是否有利于发挥市场配置资源基础作用，是否适应本市经济生活和社会发展的实际要求；（二）计划草案提出的国内生产总值增长目标、物价水平、就业水平、城乡居民收入水平、进出口总额等主要预测指标的依据是否充分；（三）计划草案提出的科教文卫体和其他公益事业等方面的发展目标是否符合本市经济、社会发展的需要和可持续发展战略的要求；（四）对计划草案中人民群众普遍关心的热点问题的解决措施是否可行；（五）年度计划安排与五年规划是否相衔接。
按项核对审议与决定事项
-/
def check_55f0e797b17b_18 : Rule :=
  ⟨"市人民代表大会对计划草案及其报告、上年度计划执行情况的报告重点审查下列内容：", .agenda, ["计划的编制是否符合国家的法律规定和宏观经济政策，是否有利于发挥市场配置资源基础作用，是否适应本市经济生活和社会发展的实际要求", "计划草案提出的国内生产总值增长目标、物价水平、就业水平、城乡居民收入水平、进出口总额等主要预测指标的依据是否充分", "计划草案提出的科教文卫体和其他公益事业等方面的发展目标是否符合本市经济、社会发展的需要和可持续发展战略的要求", "对计划草案中人民群众普遍关心的热点问题的解决措施是否可行", "年度计划安排与五年规划是否相衔接"]⟩
theorem rule_55f0e797b17b_18 (i : Nat) (e : Evidence) :
    review check_55f0e797b17b_18 i e = positive check_55f0e797b17b_18.mode ↔
    e.scope check_55f0e797b17b_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55f0e797b17b_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55f0e797b17b_18 i e
example : tests check_55f0e797b17b_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十九条（节选）　市人民代表大会对预算草案及其报告、上年度预算执行情况的报告重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合《预算法》和有关法律、法规的规定；（三）预算安排是否贯彻国民经济和社会发展的方针政策；（四）预算收入和预算支出编制是否完整；（五）对下级政府的转移性支出预算是否规范、适当；（六）预算安排举借的债务是否合法、合理；（七）为完成预算提出的政策措施是否切实可行；（八）与预算有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_55f0e797b17b_19 : Rule :=
  ⟨"市人民代表大会对预算草案及其报告、上年度预算执行情况的报告重点审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合《预算法》和有关法律、法规的规定", "预算安排是否贯彻国民经济和社会发展的方针政策", "预算收入和预算支出编制是否完整", "对下级政府的转移性支出预算是否规范、适当", "预算安排举借的债务是否合法、合理", "为完成预算提出的政策措施是否切实可行", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_55f0e797b17b_19 (i : Nat) (e : Evidence) :
    review check_55f0e797b17b_19 i e = positive check_55f0e797b17b_19.mode ↔
    e.scope check_55f0e797b17b_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55f0e797b17b_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55f0e797b17b_19 i e
example : tests check_55f0e797b17b_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十条（节选）　经市人民代表大会批准的预算，在执行中出现下列情况之一的，应当进行调整：(一)需要增加或者减少预算总支出的;(二)需要调入预算稳定调节基金的;(三)需要调减预算安排的重点支出数额的;(四)需要增加举借债务数额的。
按项核对择一事由
-/
def check_55f0e797b17b_30 : Rule :=
  ⟨"经市人民代表大会批准的预算，在执行中出现下列情况之一的，应当进行调整：", .trigger, ["需要增加或者减少预算总支出的", "需要调入预算稳定调节基金的", "需要调减预算安排的重点支出数额的", "需要增加举借债务数额的"]⟩
theorem rule_55f0e797b17b_30 (i : Nat) (e : Evidence) :
    review check_55f0e797b17b_30 i e = positive check_55f0e797b17b_30.mode ↔
    e.scope check_55f0e797b17b_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55f0e797b17b_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_55f0e797b17b_30 i e
example : tests check_55f0e797b17b_30 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第七条（节选）　城市道路的养护、维修责任按下列规定划分：（一）市城市道路行政主管部门直接管理的城市道路，由其负责组织养护和维修；（二）区、县人民政府城市道路行政主管部门管理的城市道路，分别由其组织养护和维修；（三）单位投资建设和管理的道路，由投资建设的单位组织养护和维修。
按项核对办理规定
-/
def check_5263dfcf94ea_7 : Rule :=
  ⟨"城市道路的养护、维修责任按下列规定划分：", .standard, ["市城市道路行政主管部门直接管理的城市道路，由其负责组织养护和维修", "区、县人民政府城市道路行政主管部门管理的城市道路，分别由其组织养护和维修", "单位投资建设和管理的道路，由投资建设的单位组织养护和维修"]⟩
theorem rule_5263dfcf94ea_7 (i : Nat) (e : Evidence) :
    review check_5263dfcf94ea_7 i e = positive check_5263dfcf94ea_7.mode ↔
    e.scope check_5263dfcf94ea_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5263dfcf94ea_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5263dfcf94ea_7 i e
example : tests check_5263dfcf94ea_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十三条（节选）　专用停车场按照下列规定管理：（一）停车场属建设单位的，建设单位可以自行管理，也可以委托物业服务企业或者其他管理人管理；（二）停车场属业主共有的，由业主共同决定管理方式和管理人；（三）停车场属业主个人所有的，业主可以自行管理，也可以委托物业服务企业或者其他管理人管理。
按项核对办理规定
-/
def check_3d742c8d7643_23 : Rule :=
  ⟨"专用停车场按照下列规定管理：", .standard, ["停车场属建设单位的，建设单位可以自行管理，也可以委托物业服务企业或者其他管理人管理", "停车场属业主共有的，由业主共同决定管理方式和管理人", "停车场属业主个人所有的，业主可以自行管理，也可以委托物业服务企业或者其他管理人管理"]⟩
theorem rule_3d742c8d7643_23 (i : Nat) (e : Evidence) :
    review check_3d742c8d7643_23 i e = positive check_3d742c8d7643_23.mode ↔
    e.scope check_3d742c8d7643_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d742c8d7643_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d742c8d7643_23 i e
example : tests check_3d742c8d7643_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第七条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督物业共用部位、共用设施设备专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_5a700e25ed78_7 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督物业共用部位、共用设施设备专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_5a700e25ed78_7 (i : Nat) (e : Evidence) :
    review check_5a700e25ed78_7 i e = positive check_5a700e25ed78_7.mode ↔
    e.scope check_5a700e25ed78_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a700e25ed78_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a700e25ed78_7 i e
example : tests check_5a700e25ed78_7 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十二条（节选）　下列再生水供水管网覆盖区域内的用水，应当使用再生水：（一）城乡绿化、环境卫生、车辆冲洗、建筑施工等市政设施用水；（二）冷却用水、洗涤用水、工艺用水等工业生产用水；（三）观赏性景观用水、人工湿地用水等环境用水；（四）单位、居住小区等适宜使用再生水的；（五）其他适宜使用再生水的。
按项核对办理要求
-/
def check_6ecc7719b904_32 : Rule :=
  ⟨"下列再生水供水管网覆盖区域内的用水，应当使用再生水：", .duty, ["城乡绿化、环境卫生、车辆冲洗、建筑施工等市政设施用水", "冷却用水、洗涤用水、工艺用水等工业生产用水", "观赏性景观用水、人工湿地用水等环境用水", "单位、居住小区等适宜使用再生水的", "其他适宜使用再生水的"]⟩
theorem rule_6ecc7719b904_32 (i : Nat) (e : Evidence) :
    review check_6ecc7719b904_32 i e = positive check_6ecc7719b904_32.mode ↔
    e.scope check_6ecc7719b904_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ecc7719b904_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ecc7719b904_32 i e
example : tests check_6ecc7719b904_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
