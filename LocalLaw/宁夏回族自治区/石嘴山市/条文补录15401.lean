import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十七条（节选）　城市公园管理机构应当履行下列服务管理责任：(一)建立健全城市公园服务和投诉管理制度，规范城市公园管理人员的服务行为；(二)维护园容园貌，组织实施绿化养护、病媒生物防治；(三)保护园内古树名木、文物遗迹和历史建筑；(四)加强园内环境卫生管理，做好垃圾分类，保持环境整洁、水体清洁；(五)规范园内游憩、健身、文化娱乐及商业配套服务，维护文明游览秩序，加强游园巡查，开展践行社会主义核心价值观、科普教育等健康文明的公益活动；(六)其他应当履行的责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_216f9cbd1eb5_17 : Rule :=
  ⟨"城市公园管理机构应当履行下列服务管理责任：", .duty, ["建立健全城市公园服务和投诉管理制度，规范城市公园管理人员的服务行为", "维护园容园貌，组织实施绿化养护、病媒生物防治", "保护园内古树名木、文物遗迹和历史建筑", "加强园内环境卫生管理，做好垃圾分类，保持环境整洁、水体清洁", "规范园内游憩、健身、文化娱乐及商业配套服务，维护文明游览秩序，加强游园巡查，开展践行社会主义核心价值观、科普教育等健康文明的公益活动", "其他应当履行的责任"]⟩
theorem rule_216f9cbd1eb5_17 (e : Evidence) :
    confirmed check_216f9cbd1eb5_17 e = true ↔ e.sameCase = true ∧ e.common check_216f9cbd1eb5_17.head = .yes ∧
      (∃ s ∈ check_216f9cbd1eb5_17.items, matched check_216f9cbd1eb5_17 e s = true) ∧
      (requiresAll check_216f9cbd1eb5_17.mode = true → ∀ s ∈ check_216f9cbd1eb5_17.items, accounted check_216f9cbd1eb5_17 e s = true) :=
  confirmed_iff check_216f9cbd1eb5_17 e
set_option maxRecDepth 4096 in
example : tests check_216f9cbd1eb5_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十四条（节选）　市容和环境卫生责任区的责任人按照下列规定确定：（一）主要街道、广场的环境卫生，由环境卫生专业单位负责；（二）实行物业管理的街巷、居住区，由物业管理者负责；未实行物业管理的居住区，由镇人民政府或者街道办事处负责；（三）高架道路、公路、铁路及其管理范围，由经营、管理单位负责；（四）湖泊、流经城市的渠、沟及其管理范围，由管理单位负责；（五）文化、体育、娱乐、游览、公园、公共绿地、车站、水域、码头等公共场所，由经营者、管理单位负责；（六）集市贸易市场、展览展销场所、商场、饭店等场所，由开办人或者经营管理者负责；（七）各类摊点、售货亭等由经营者负责；（八）机关、团体、学校、部队、企事业等单位区域，由相关单位负责；（九）施工工地由施工单位负责，待建地块由土地使用权人负责；（十）经济开发区内的公共区域，由管理单位负责；（十一）公共厕所、垃圾中转站及其他环境卫生设施由环境卫生专业管理单位或产权所有者负责。
连续编号分项核对·列举事项的分项归属
-/
def check_049b5ff1637b_14 : Rule :=
  ⟨"市容和环境卫生责任区的责任人按照下列规定确定：", .candidate, ["主要街道、广场的环境卫生，由环境卫生专业单位负责", "实行物业管理的街巷、居住区，由物业管理者负责；未实行物业管理的居住区，由镇人民政府或者街道办事处负责", "高架道路、公路、铁路及其管理范围，由经营、管理单位负责", "湖泊、流经城市的渠、沟及其管理范围，由管理单位负责", "文化、体育、娱乐、游览、公园、公共绿地、车站、水域、码头等公共场所，由经营者、管理单位负责", "集市贸易市场、展览展销场所、商场、饭店等场所，由开办人或者经营管理者负责", "各类摊点、售货亭等由经营者负责", "机关、团体、学校、部队、企事业等单位区域，由相关单位负责", "施工工地由施工单位负责，待建地块由土地使用权人负责", "经济开发区内的公共区域，由管理单位负责", "公共厕所、垃圾中转站及其他环境卫生设施由环境卫生专业管理单位或产权所有者负责"]⟩
theorem rule_049b5ff1637b_14 (e : Evidence) :
    confirmed check_049b5ff1637b_14 e = true ↔ e.sameCase = true ∧ e.common check_049b5ff1637b_14.head = .yes ∧
      (∃ s ∈ check_049b5ff1637b_14.items, matched check_049b5ff1637b_14 e s = true) ∧
      (requiresAll check_049b5ff1637b_14.mode = true → ∀ s ∈ check_049b5ff1637b_14.items, accounted check_049b5ff1637b_14 e s = true) :=
  confirmed_iff check_049b5ff1637b_14 e
set_option maxRecDepth 4096 in
example : tests check_049b5ff1637b_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十一条（节选）　本条例所称户外广告是指利用户外媒体直接或者间接介绍商品与服务或者其他信息的下列商业广告和公益广告：（一）设置于建（构）筑物外部或者道路、交通设施上以广告牌、霓虹灯、电子显示屏、电子翻板装置、灯箱、实物模型、布幅以及张贴等形式发布的广告；（二）车、船等交通工具外部设置、绘制、张贴的广告；（三）气球等升空器具悬挂、绘制的广告；（四）其他户外媒体设置的广告。
连续编号分项核对·列举事项的分项归属
-/
def check_049b5ff1637b_31 : Rule :=
  ⟨"本条例所称户外广告是指利用户外媒体直接或者间接介绍商品与服务或者其他信息的下列商业广告和公益广告：", .candidate, ["设置于建（构）筑物外部或者道路、交通设施上以广告牌、霓虹灯、电子显示屏、电子翻板装置、灯箱、实物模型、布幅以及张贴等形式发布的广告", "车、船等交通工具外部设置、绘制、张贴的广告", "气球等升空器具悬挂、绘制的广告", "其他户外媒体设置的广告"]⟩
theorem rule_049b5ff1637b_31 (e : Evidence) :
    confirmed check_049b5ff1637b_31 e = true ↔ e.sameCase = true ∧ e.common check_049b5ff1637b_31.head = .yes ∧
      (∃ s ∈ check_049b5ff1637b_31.items, matched check_049b5ff1637b_31 e s = true) ∧
      (requiresAll check_049b5ff1637b_31.mode = true → ∀ s ∈ check_049b5ff1637b_31.items, accounted check_049b5ff1637b_31 e s = true) :=
  confirmed_iff check_049b5ff1637b_31 e
set_option maxRecDepth 4096 in
example : tests check_049b5ff1637b_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十二条（节选）　业主委员会委员候选人通过下列方式产生：（一）社区推荐；（二）居（村）民委员会推荐；（三）业主自荐或者联名推荐。
连续编号分项核对·列举事项的分项归属
-/
def check_e18d872fbe8c_32 : Rule :=
  ⟨"业主委员会委员候选人通过下列方式产生：", .candidate, ["社区推荐", "居（村）民委员会推荐", "业主自荐或者联名推荐"]⟩
theorem rule_e18d872fbe8c_32 (e : Evidence) :
    confirmed check_e18d872fbe8c_32 e = true ↔ e.sameCase = true ∧ e.common check_e18d872fbe8c_32.head = .yes ∧
      (∃ s ∈ check_e18d872fbe8c_32.items, matched check_e18d872fbe8c_32 e s = true) ∧
      (requiresAll check_e18d872fbe8c_32.mode = true → ∀ s ∈ check_e18d872fbe8c_32.items, accounted check_e18d872fbe8c_32 e s = true) :=
  confirmed_iff check_e18d872fbe8c_32 e
set_option maxRecDepth 4096 in
example : tests check_e18d872fbe8c_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
