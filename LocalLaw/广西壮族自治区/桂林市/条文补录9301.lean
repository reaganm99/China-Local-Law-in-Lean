import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十九条（节选）　报请自治区人民代表大会常务委员会批准的地方性法规，需要对重要条款或者主要内容进行修改的，应当按照以下规定办理：（一）市人民代表大会表决通过的地方性法规，由法制委员会进行修改，经主任会议同意，提请常务委员会会议审议决定，重新报请自治区人民代表大会常务委员会批准。（二）市人民代表大会常务委员会表决通过的地方性法规，由法制委员会进行修改，提请主任会议决定，重新报请自治区人民代表大会常务委员会批准。
按项核对办理要求
-/
def check_fdd75db03942_49 : Rule :=
  ⟨"报请自治区人民代表大会常务委员会批准的地方性法规，需要对重要条款或者主要内容进行修改的，应当按照以下规定办理：", .duty, ["市人民代表大会表决通过的地方性法规，由法制委员会进行修改，经主任会议同意，提请常务委员会会议审议决定，重新报请自治区人民代表大会常务委员会批准", "市人民代表大会常务委员会表决通过的地方性法规，由法制委员会进行修改，提请主任会议决定，重新报请自治区人民代表大会常务委员会批准"]⟩
theorem rule_fdd75db03942_49 (i : Nat) (e : Evidence) :
    review check_fdd75db03942_49 i e = positive check_fdd75db03942_49.mode ↔
    e.scope check_fdd75db03942_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fdd75db03942_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fdd75db03942_49 i e
example : tests check_fdd75db03942_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十条（节选）　市、县（市、区）人民政府应当健全“高效办成一件事”重点事项清单管理机制和常态化推进机制，明确牵头部门、配合部门及各自职责，对下列事项实行集成办理并向社会公开：（一）企业开办、生产、经营、变更、注销等相关政务服务事项；（二）工程建设项目联合审批、验收等相关政务服务事项；（三）个人出生、入学、就业、就医、婚育、退休、死亡等相关政务服务事项；（四）不动产登记涉及的房产交易、税费缴纳、水电气热网联动过户等相关政务服务事项；（五）其他与企业和群众生产生活密切相关、关联性强、办理频率高、办理时间相对集中的政务服务事项。
按项核对办理要求
-/
def check_52a04dfa5f88_20 : Rule :=
  ⟨"市、县（市、区）人民政府应当健全“高效办成一件事”重点事项清单管理机制和常态化推进机制，明确牵头部门、配合部门及各自职责，对下列事项实行集成办理并向社会公开：", .duty, ["企业开办、生产、经营、变更、注销等相关政务服务事项", "工程建设项目联合审批、验收等相关政务服务事项", "个人出生、入学、就业、就医、婚育、退休、死亡等相关政务服务事项", "不动产登记涉及的房产交易、税费缴纳、水电气热网联动过户等相关政务服务事项", "其他与企业和群众生产生活密切相关、关联性强、办理频率高、办理时间相对集中的政务服务事项"]⟩
theorem rule_52a04dfa5f88_20 (i : Nat) (e : Evidence) :
    review check_52a04dfa5f88_20 i e = positive check_52a04dfa5f88_20.mode ↔
    e.scope check_52a04dfa5f88_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52a04dfa5f88_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52a04dfa5f88_20 i e
example : tests check_52a04dfa5f88_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十五条（节选）　海绵城市设施的运行维护责任人按照下列规定确定：（一）道路、广场、停车场、公园绿地、排水防涝等市政设施中的海绵城市设施，由其管理人负责；（二）公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者管理人负责；（三）竣工验收合格后未完成移交的海绵城市设施，由建设单位负责。
按项核对办理规定
-/
def check_a67b02c10b18_15 : Rule :=
  ⟨"海绵城市设施的运行维护责任人按照下列规定确定：", .standard, ["道路、广场、停车场、公园绿地、排水防涝等市政设施中的海绵城市设施，由其管理人负责", "公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者管理人负责", "竣工验收合格后未完成移交的海绵城市设施，由建设单位负责"]⟩
theorem rule_a67b02c10b18_15 (i : Nat) (e : Evidence) :
    review check_a67b02c10b18_15 i e = positive check_a67b02c10b18_15.mode ↔
    e.scope check_a67b02c10b18_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a67b02c10b18_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a67b02c10b18_15 i e
example : tests check_a67b02c10b18_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第十二条（节选）　在漓江风景名胜区内进行下列活动，应当经漓江风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、演艺等活动；（三）改变水资源、水环境自然状态的活动；（四）利用岩溶石山开展蹦极、攀岩等活动；（五）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_fdd725fcc9f1_12 : Rule :=
  ⟨"在漓江风景名胜区内进行下列活动，应当经漓江风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐、演艺等活动", "改变水资源、水环境自然状态的活动", "利用岩溶石山开展蹦极、攀岩等活动", "其他影响生态和景观的活动"]⟩
theorem rule_fdd725fcc9f1_12 (i : Nat) (e : Evidence) :
    review check_fdd725fcc9f1_12 i e = positive check_fdd725fcc9f1_12.mode ↔
    e.scope check_fdd725fcc9f1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fdd725fcc9f1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fdd725fcc9f1_12 i e
example : tests check_fdd725fcc9f1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
