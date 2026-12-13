import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十九条（节选）　农村生活垃圾清理责任人按照下列规定确定：（一）村庄内的道路、河道、坑塘、沟渠、文化广场等公共区域和公共建筑，村民委员会为责任人；（二）集市、农贸市场，管理者为责任人；（三）商铺、餐饮、娱乐等场所，经营者为责任人；（四）施工现场，施工单位为责任人；（五）法人和其他组织的办公、生产经营场所，单位为责任人。
按项核对办理规定
-/
def check_83908b107ac3_19 : Rule :=
  ⟨"农村生活垃圾清理责任人按照下列规定确定：", .standard, ["村庄内的道路、河道、坑塘、沟渠、文化广场等公共区域和公共建筑，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "商铺、餐饮、娱乐等场所，经营者为责任人", "施工现场，施工单位为责任人", "法人和其他组织的办公、生产经营场所，单位为责任人"]⟩
theorem rule_83908b107ac3_19 (i : Nat) (e : Evidence) :
    review check_83908b107ac3_19 i e = positive check_83908b107ac3_19.mode ↔
    e.scope check_83908b107ac3_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83908b107ac3_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83908b107ac3_19 i e
example : tests check_83908b107ac3_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十一条（节选）　古树名木按照下列规定实行分级认定、保护：（一）名木和树龄在五百年以上的古树，实行一级保护，由县（市、区）人民政府古树名木主管部门组织认定，逐级上报经省人民政府古树名木主管部门审核后，报省人民政府确认公布；（二）树龄在三百年以上不满五百年的古树，实行二级保护，由县（市、区）人民政府古树名木主管部门组织认定，经市古树名木主管部门审核后，报市人民政府确认公布；（三）树龄在一百年以上不满三百年的古树，实行三级保护，由县（市、区）人民政府古树名木主管部门组织认定后，报本级人民政府确认公布；（四）树龄在八十年以上不满一百年的树木，作为古树后续资源，参照古树三级保护。
按项核对办理规定
-/
def check_e692d64eda79_11 : Rule :=
  ⟨"古树名木按照下列规定实行分级认定、保护：", .standard, ["名木和树龄在五百年以上的古树，实行一级保护，由县（市、区）人民政府古树名木主管部门组织认定，逐级上报经省人民政府古树名木主管部门审核后，报省人民政府确认公布", "树龄在三百年以上不满五百年的古树，实行二级保护，由县（市、区）人民政府古树名木主管部门组织认定，经市古树名木主管部门审核后，报市人民政府确认公布", "树龄在一百年以上不满三百年的古树，实行三级保护，由县（市、区）人民政府古树名木主管部门组织认定后，报本级人民政府确认公布", "树龄在八十年以上不满一百年的树木，作为古树后续资源，参照古树三级保护"]⟩
theorem rule_e692d64eda79_11 (i : Nat) (e : Evidence) :
    review check_e692d64eda79_11 i e = positive check_e692d64eda79_11.mode ↔
    e.scope check_e692d64eda79_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e692d64eda79_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e692d64eda79_11 i e
example : tests check_e692d64eda79_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十二条（节选）　古树名木保护范围由县（市、区）人民政府古树名木主管部门按照下列规定划定：（一）名木和一级保护的古树，其保护范围不小于树冠垂直投影外三米；（二）二级保护的古树，其保护范围不小于树冠垂直投影外二米；（三）三级保护的古树，其保护范围不小于树冠垂直投影外一米。
按项核对办理规定
-/
def check_e692d64eda79_12 : Rule :=
  ⟨"古树名木保护范围由县（市、区）人民政府古树名木主管部门按照下列规定划定：", .standard, ["名木和一级保护的古树，其保护范围不小于树冠垂直投影外三米", "二级保护的古树，其保护范围不小于树冠垂直投影外二米", "三级保护的古树，其保护范围不小于树冠垂直投影外一米"]⟩
theorem rule_e692d64eda79_12 (i : Nat) (e : Evidence) :
    review check_e692d64eda79_12 i e = positive check_e692d64eda79_12.mode ↔
    e.scope check_e692d64eda79_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e692d64eda79_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e692d64eda79_12 i e
example : tests check_e692d64eda79_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第十七条（节选）　各行业主管部门按照下列规定履行扬尘污染防治职责：（一）城乡水务主管部门负责水利工程施工及作业车辆和机械扬尘污染防治监管工作；（二）交通运输主管部门负责交通运输行业、交通基础设施建设及作业车辆和机械、城市建成区外运输车辆的扬尘污染防治监管工作，码头堆场、运输船舶和疏港道路等扬尘污染防治监管工作，以及国道、省道扬尘污染防治监管工作；（三）城市管理部门负责城市道路和城市道路上行驶的渣土车辆扬尘污染防治监管工作；（四）住房城乡建设主管部门负责建筑物建设和拆除施工及作业车辆和机械扬尘污染防治监管工作；（五）能源主管部门负责煤矿矿区煤场及其他储煤场、其他管理的企业及作业车辆和机械扬尘污染防治监管工作；（六）自然资源和规划主管部门负责露天非煤矿产资源开采及矿区作业车辆和矿区机械扬尘污染防治监管工作。
按项核对办理规定
-/
def check_66b0fbec1776_17 : Rule :=
  ⟨"各行业主管部门按照下列规定履行扬尘污染防治职责：", .standard, ["城乡水务主管部门负责水利工程施工及作业车辆和机械扬尘污染防治监管工作", "交通运输主管部门负责交通运输行业、交通基础设施建设及作业车辆和机械、城市建成区外运输车辆的扬尘污染防治监管工作，码头堆场、运输船舶和疏港道路等扬尘污染防治监管工作，以及国道、省道扬尘污染防治监管工作", "城市管理部门负责城市道路和城市道路上行驶的渣土车辆扬尘污染防治监管工作", "住房城乡建设主管部门负责建筑物建设和拆除施工及作业车辆和机械扬尘污染防治监管工作", "能源主管部门负责煤矿矿区煤场及其他储煤场、其他管理的企业及作业车辆和机械扬尘污染防治监管工作", "自然资源和规划主管部门负责露天非煤矿产资源开采及矿区作业车辆和矿区机械扬尘污染防治监管工作"]⟩
theorem rule_66b0fbec1776_17 (i : Nat) (e : Evidence) :
    review check_66b0fbec1776_17 i e = positive check_66b0fbec1776_17.mode ↔
    e.scope check_66b0fbec1776_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66b0fbec1776_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66b0fbec1776_17 i e
example : tests check_66b0fbec1776_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十五条（节选）　公民应当自觉践行生态文明行为规范，遵守下列规定：（一）保护生态环境，积极参加植树造林、护林防火、养绿护绿、保护野生动植物等活动；（二）节约资源，低碳生活，绿色出行，分类收集、投放垃圾，减少使用塑料购物袋，鼓励使用节能、节水和可循环利用的产品；（三）文明用餐，反对铺张浪费；（四）减少使用一次性用品，适度合理包装，反对过度包装；（五）其他生态保护规定和文明行为规范。
按项核对办理要求
-/
def check_cc49fe915bac_15 : Rule :=
  ⟨"公民应当自觉践行生态文明行为规范，遵守下列规定：", .duty, ["保护生态环境，积极参加植树造林、护林防火、养绿护绿、保护野生动植物等活动", "节约资源，低碳生活，绿色出行，分类收集、投放垃圾，减少使用塑料购物袋，鼓励使用节能、节水和可循环利用的产品", "文明用餐，反对铺张浪费", "减少使用一次性用品，适度合理包装，反对过度包装", "其他生态保护规定和文明行为规范"]⟩
theorem rule_cc49fe915bac_15 (i : Nat) (e : Evidence) :
    review check_cc49fe915bac_15 i e = positive check_cc49fe915bac_15.mode ↔
    e.scope check_cc49fe915bac_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc49fe915bac_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc49fe915bac_15 i e
example : tests check_cc49fe915bac_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十五条（节选）　物业服务合同终止的，原物业服务人应当在约定期限或者三十日内撤出物业服务区域，并向业主委员会、自行管理的业主或者其指定的人做好以下交接工作：（一）移交物业服务用房、共用设施设备以及档案、资料；（二）结算物业服务费和预收、代收的业主公共收益等费用；（三）结清委托专业机构对特种设备维修养护、工程施工等开展专项服务的费用；（四）如实告知物业的使用和管理状况；（五）法律、法规规定的其他事项。
按项核对办理要求
-/
def check_c8b7975faa86_45 : Rule :=
  ⟨"物业服务合同终止的，原物业服务人应当在约定期限或者三十日内撤出物业服务区域，并向业主委员会、自行管理的业主或者其指定的人做好以下交接工作：", .duty, ["移交物业服务用房、共用设施设备以及档案、资料", "结算物业服务费和预收、代收的业主公共收益等费用", "结清委托专业机构对特种设备维修养护、工程施工等开展专项服务的费用", "如实告知物业的使用和管理状况", "法律、法规规定的其他事项"]⟩
theorem rule_c8b7975faa86_45 (i : Nat) (e : Evidence) :
    review check_c8b7975faa86_45 i e = positive check_c8b7975faa86_45.mode ↔
    e.scope check_c8b7975faa86_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8b7975faa86_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8b7975faa86_45 i e
example : tests check_c8b7975faa86_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
