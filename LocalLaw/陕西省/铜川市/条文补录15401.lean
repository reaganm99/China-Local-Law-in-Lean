import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第九条（节选）　在公共场所，公民应当自觉遵守下列规定：（一）着装整洁、得体；（二）不得使用低俗语言，不得大声喧哗、争吵谩骂；（三）等候服务依次排队；（四）在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时，保持安静，轻声接打电话，不得以音响外放的方式使用手机或者其他电子设备；（五）现场观看文艺演出、体育比赛等大型活动时，注重礼仪，服从管理，垃圾随身带走；（六）在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观时，保持庄严肃穆；（七）开展庆典、营销、广场舞、露天演唱等户外活动时，合理使用场地，控制音量，不得干扰他人正常工作、生活。
连续编号分项核对·逐项要求的履行记录
-/
def check_f20c5e627f87_9 : Rule :=
  ⟨"在公共场所，公民应当自觉遵守下列规定：", .duty, ["着装整洁、得体", "不得使用低俗语言，不得大声喧哗、争吵谩骂", "等候服务依次排队", "在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内和乘坐公共交通工具时，保持安静，轻声接打电话，不得以音响外放的方式使用手机或者其他电子设备", "现场观看文艺演出、体育比赛等大型活动时，注重礼仪，服从管理，垃圾随身带走", "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭奠、参观时，保持庄严肃穆", "开展庆典、营销、广场舞、露天演唱等户外活动时，合理使用场地，控制音量，不得干扰他人正常工作、生活"]⟩
theorem rule_f20c5e627f87_9 (e : Evidence) :
    confirmed check_f20c5e627f87_9 e = true ↔ e.sameCase = true ∧ e.common check_f20c5e627f87_9.head = .yes ∧
      (∃ s ∈ check_f20c5e627f87_9.items, matched check_f20c5e627f87_9 e s = true) ∧
      (requiresAll check_f20c5e627f87_9.mode = true → ∀ s ∈ check_f20c5e627f87_9.items, accounted check_f20c5e627f87_9 e s = true) :=
  confirmed_iff check_f20c5e627f87_9 e
set_option maxRecDepth 4096 in
example : tests check_f20c5e627f87_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十一条（节选）　下列建设项目，建设单位应当对海绵城市建设适宜性进行专家论证并出具书面论证意见：（一）在地质灾害易发区、煤矿采空区等地质结构复杂区域的建设项目；（二）对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖河、湖、渠、湿地的建设项目；（三）对原有自然生态、地形地貌影响较大的建设项目；（四）涉及城市饮用水源保护区、重要湿地、文物保护单位等环境敏感区域的建设项目；（五）位于特殊污染源地区内的建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_68bf4bd9a833_11 : Rule :=
  ⟨"下列建设项目，建设单位应当对海绵城市建设适宜性进行专家论证并出具书面论证意见：", .candidate, ["在地质灾害易发区、煤矿采空区等地质结构复杂区域的建设项目", "对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖河、湖、渠、湿地的建设项目", "对原有自然生态、地形地貌影响较大的建设项目", "涉及城市饮用水源保护区、重要湿地、文物保护单位等环境敏感区域的建设项目", "位于特殊污染源地区内的建设项目"]⟩
theorem rule_68bf4bd9a833_11 (e : Evidence) :
    confirmed check_68bf4bd9a833_11 e = true ↔ e.sameCase = true ∧ e.common check_68bf4bd9a833_11.head = .yes ∧
      (∃ s ∈ check_68bf4bd9a833_11.items, matched check_68bf4bd9a833_11 e s = true) ∧
      (requiresAll check_68bf4bd9a833_11.mode = true → ∀ s ∈ check_68bf4bd9a833_11.items, accounted check_68bf4bd9a833_11 e s = true) :=
  confirmed_iff check_68bf4bd9a833_11 e
set_option maxRecDepth 4096 in
example : tests check_68bf4bd9a833_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十二条（节选）　本市生活垃圾分类投放管理实行责任人制度，责任人按照以下规定确定：（一）住宅小区实行物业管理的，物业服务单位为责任人；单位自行管理的，单位为责任人；无物业服务单位、管理单位的，居民委员会为责任人；（二）农村居住区、城中村居住区，村民委员会为责任人；（三）机关、企业事业单位、人民团体、社会团体、学校、部队及其他组织的办公管理区域，单位为责任人；（四）集贸市场、商场、宾馆、展览展销、餐饮服务、商铺等经营场所，经营管理单位为责任人；没有经营管理单位的，经营者为责任人；（五）火车站、长途客运站、公交站场、文化体育场馆、公园、旅游景点等场所，经营管理单位为责任人；（六）公共建筑，所有权人为责任人；所有权人委托管理的，管理单位为责任人；（七）建设工程的施工现场，施工单位为责任人；尚未施工或者停工的，建设单位为责任人；（八）城市道路、公路、铁路及其管理范围，管理或者经营单位为责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_b3e9e3a88205_32 : Rule :=
  ⟨"本市生活垃圾分类投放管理实行责任人制度，责任人按照以下规定确定：", .candidate, ["住宅小区实行物业管理的，物业服务单位为责任人；单位自行管理的，单位为责任人；无物业服务单位、管理单位的，居民委员会为责任人", "农村居住区、城中村居住区，村民委员会为责任人", "机关、企业事业单位、人民团体、社会团体、学校、部队及其他组织的办公管理区域，单位为责任人", "集贸市场、商场、宾馆、展览展销、餐饮服务、商铺等经营场所，经营管理单位为责任人；没有经营管理单位的，经营者为责任人", "火车站、长途客运站、公交站场、文化体育场馆、公园、旅游景点等场所，经营管理单位为责任人", "公共建筑，所有权人为责任人；所有权人委托管理的，管理单位为责任人", "建设工程的施工现场，施工单位为责任人；尚未施工或者停工的，建设单位为责任人", "城市道路、公路、铁路及其管理范围，管理或者经营单位为责任人"]⟩
theorem rule_b3e9e3a88205_32 (e : Evidence) :
    confirmed check_b3e9e3a88205_32 e = true ↔ e.sameCase = true ∧ e.common check_b3e9e3a88205_32.head = .yes ∧
      (∃ s ∈ check_b3e9e3a88205_32.items, matched check_b3e9e3a88205_32 e s = true) ∧
      (requiresAll check_b3e9e3a88205_32.mode = true → ∀ s ∈ check_b3e9e3a88205_32.items, accounted check_b3e9e3a88205_32 e s = true) :=
  confirmed_iff check_b3e9e3a88205_32 e
set_option maxRecDepth 4096 in
example : tests check_b3e9e3a88205_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
