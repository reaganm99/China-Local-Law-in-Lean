import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面，对下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规，需要根据本行政区域的实际情况作具体规定的事项；（二）属于本行政区域地方性事务需要制定地方性法规的事项；（三）国家和省尚未制定法律、法规，根据本行政区域的实际情况，需要先制定地方性法规的事项。
按项核对地方立法事项
-/
def check_650a97aa7304_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面，对下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规，需要根据本行政区域的实际情况作具体规定的事项", "属于本行政区域地方性事务需要制定地方性法规的事项", "国家和省尚未制定法律、法规，根据本行政区域的实际情况，需要先制定地方性法规的事项"]⟩
theorem rule_650a97aa7304_7 (i : Nat) (e : Evidence) :
    review check_650a97aa7304_7 i e = positive check_650a97aa7304_7.mode ↔
    e.scope check_650a97aa7304_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_650a97aa7304_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_650a97aa7304_7 i e
example : tests check_650a97aa7304_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第八条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本行政区域的特别重大事项；（二）规范市人民代表大会自身活动需要制定地方性法规的事项。
按项核对地方立法事项
-/
def check_650a97aa7304_8 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本行政区域的特别重大事项", "规范市人民代表大会自身活动需要制定地方性法规的事项"]⟩
theorem rule_650a97aa7304_8 (i : Nat) (e : Evidence) :
    review check_650a97aa7304_8 i e = positive check_650a97aa7304_8.mode ↔
    e.scope check_650a97aa7304_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_650a97aa7304_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_650a97aa7304_8 i e
example : tests check_650a97aa7304_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十二条（节选）　科技特派员主要承担科技助力乡村全面振兴的工作任务，包括以下事项：（一）宣传解读“三农”政策法律法规，开展农业科技科普宣传；（二）开展农业科技成果引进、技术示范，促进科技成果转化与推广，发展优质特色农业；（三）开展农业实用技术和技能培训、指导与服务，培养乡土科技人才；（四）开展农业科技项目攻关和创新创业活动；（五）推进农产品生产、加工、销售一体化发展，深化一二三产融合，促进农民增收致富；（六）其他符合科技特派员工作要求的服务。
按项核对列明范围
-/
def check_1337f75b0e61_12 : Rule :=
  ⟨"科技特派员主要承担科技助力乡村全面振兴的工作任务，包括以下事项：", .includeItem, ["宣传解读“三农”政策法律法规，开展农业科技科普宣传", "开展农业科技成果引进、技术示范，促进科技成果转化与推广，发展优质特色农业", "开展农业实用技术和技能培训、指导与服务，培养乡土科技人才", "开展农业科技项目攻关和创新创业活动", "推进农产品生产、加工、销售一体化发展，深化一二三产融合，促进农民增收致富", "其他符合科技特派员工作要求的服务"]⟩
theorem rule_1337f75b0e61_12 (i : Nat) (e : Evidence) :
    review check_1337f75b0e61_12 i e = positive check_1337f75b0e61_12.mode ↔
    e.scope check_1337f75b0e61_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1337f75b0e61_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1337f75b0e61_12 i e
example : tests check_1337f75b0e61_12 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十五条（节选）　主要街道和重点区域的经营者应当遵守下列规定，保持门店美观、整洁：（一）店内应当设置垃圾收容器，不得向店外清扫、倾倒垃圾、污水、油污等废弃物；（二）不得超出门窗、外墙进行店外经营、作业或者展示商品；（三）牌匾、标识等户外设施的设置符合城市容貌标准和技术规范；（四）不得在店外置放影响市容的物品，不得擅自移动、损毁环境卫生设施。
按项核对办理要求
-/
def check_0d5594b6f57e_15 : Rule :=
  ⟨"主要街道和重点区域的经营者应当遵守下列规定，保持门店美观、整洁：", .duty, ["店内应当设置垃圾收容器，不得向店外清扫、倾倒垃圾、污水、油污等废弃物", "不得超出门窗、外墙进行店外经营、作业或者展示商品", "牌匾、标识等户外设施的设置符合城市容貌标准和技术规范", "不得在店外置放影响市容的物品，不得擅自移动、损毁环境卫生设施"]⟩
theorem rule_0d5594b6f57e_15 (i : Nat) (e : Evidence) :
    review check_0d5594b6f57e_15 i e = positive check_0d5594b6f57e_15.mode ↔
    e.scope check_0d5594b6f57e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d5594b6f57e_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0d5594b6f57e_15 i e
example : tests check_0d5594b6f57e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十四条（节选）　市、县级人民政府应当组织有关部门按照城乡规划和河岸生态地保护规划要求，对在河岸生态地保护范围内既有建筑物、构筑物及其他设施进行排查，并按照下列规定处理：（一）对违法建设的建筑物、构筑物及其他设施，依法采取责令停止建设、限期改正或者拆除等措施进行处理；（二）对已经合法建成但不符合河岸生态地保护规划要求的建筑物、构筑物及其他设施，由有关部门依法采取置换、赎买、改造、居民搬迁等方式进行处理。
按项核对办理要求
-/
def check_bbaf48241c89_14 : Rule :=
  ⟨"市、县级人民政府应当组织有关部门按照城乡规划和河岸生态地保护规划要求，对在河岸生态地保护范围内既有建筑物、构筑物及其他设施进行排查，并按照下列规定处理：", .duty, ["对违法建设的建筑物、构筑物及其他设施，依法采取责令停止建设、限期改正或者拆除等措施进行处理", "对已经合法建成但不符合河岸生态地保护规划要求的建筑物、构筑物及其他设施，由有关部门依法采取置换、赎买、改造、居民搬迁等方式进行处理"]⟩
theorem rule_bbaf48241c89_14 (i : Nat) (e : Evidence) :
    review check_bbaf48241c89_14 i e = positive check_bbaf48241c89_14.mode ↔
    e.scope check_bbaf48241c89_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bbaf48241c89_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bbaf48241c89_14 i e
example : tests check_bbaf48241c89_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十四条（节选）　建设工程项目应当按照下列规定同步配套建设海绵城市设施：（一）道路与广场建设应当增强绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等扩大使用透水铺装，推行道路与广场雨水的收集、净化和利用；（二）公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间;（三）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用、微地形等措施，提高建筑与小区雨水的积存和滞蓄能力；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和合流制污水溢流污染；（五）城市坑塘、河湖、湿地等水体的整治应当注重恢复和保护水系的自然连通，采取控源截污、清淤疏浚、生态修复等措施，恢复河流的自我净化、自我修复功能，构建城市良性水循环系统，改善水环境质量；（六）海绵城市建设的其他要求。
按项核对办理要求
-/
def check_fe51e9f285c0_14 : Rule :=
  ⟨"建设工程项目应当按照下列规定同步配套建设海绵城市设施：", .duty, ["道路与广场建设应当增强绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等扩大使用透水铺装，推行道路与广场雨水的收集、净化和利用", "公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间", "建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用、微地形等措施，提高建筑与小区雨水的积存和滞蓄能力", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和合流制污水溢流污染", "城市坑塘、河湖、湿地等水体的整治应当注重恢复和保护水系的自然连通，采取控源截污、清淤疏浚、生态修复等措施，恢复河流的自我净化、自我修复功能，构建城市良性水循环系统，改善水环境质量", "海绵城市建设的其他要求"]⟩
theorem rule_fe51e9f285c0_14 (i : Nat) (e : Evidence) :
    review check_fe51e9f285c0_14 i e = positive check_fe51e9f285c0_14.mode ↔
    e.scope check_fe51e9f285c0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe51e9f285c0_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe51e9f285c0_14 i e
example : tests check_fe51e9f285c0_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
