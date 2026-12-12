import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十七条（节选）　运营过程中，出租车车载卫星定位终端设备，巡游车智能视频监控报警装置、顶灯、营运状态标志、计价器等专用设备应当保持正常使用状态，不得擅自改装、损坏、屏蔽和遮挡。
同案履行及禁止核对
-/
def check_f6201bbfb285_17 : Rule :=
  ⟨"运营过程中，出租车车载卫星定位终端设备，巡游车智能视频监控报警装置、顶灯、营运状态标志、计价器等专用设备应当", "保持正常使用状态", "不得", "擅自改装、损坏、屏蔽和遮挡", .mustNot⟩
theorem rule_f6201bbfb285_17 (e : Evidence) :
    review check_f6201bbfb285_17 e = .met ↔ complete check_f6201bbfb285_17 e :=
  met_iff check_f6201bbfb285_17 e
example : tests check_f6201bbfb285_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第十一条（节选）　编制户外广告设置专项规划以及户外广告、招牌设置技术规范，应当向社会公示，并采取听证会、论证会或者座谈会等形式听取相关行业组织、有关专家和社会公众的意见。
同案两步履行核对
-/
def check_ac2e5769b9c7_11 : Rule :=
  ⟨"编制户外广告设置专项规划以及户外广告、招牌设置技术规范，应当", "向社会公示", "并", "采取听证会、论证会或者座谈会等形式听取相关行业组织、有关专家和社会公众的意见", .must⟩
theorem rule_ac2e5769b9c7_11 (e : Evidence) :
    review check_ac2e5769b9c7_11 e = .met ↔ complete check_ac2e5769b9c7_11 e :=
  met_iff check_ac2e5769b9c7_11 e
example : tests check_ac2e5769b9c7_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十七条（节选）　大型户外广告设施、临时性大型户外广告设施设置期限届满不再设置或者延续申请未获得批准的，设置人应当在设置期限届满前自行拆除，并将载体恢复原状。
同案两步履行核对
-/
def check_ac2e5769b9c7_27 : Rule :=
  ⟨"大型户外广告设施、临时性大型户外广告设施设置期限届满不再设置或者延续申请未获得批准的，设置人应当", "在设置期限届满前自行拆除", "并", "将载体恢复原状", .must⟩
theorem rule_ac2e5769b9c7_27 (e : Evidence) :
    review check_ac2e5769b9c7_27 e = .met ↔ complete check_ac2e5769b9c7_27 e :=
  met_iff check_ac2e5769b9c7_27 e
example : tests check_ac2e5769b9c7_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
