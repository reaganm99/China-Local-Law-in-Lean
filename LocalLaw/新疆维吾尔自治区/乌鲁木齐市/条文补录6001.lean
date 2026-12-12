import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十四条（节选）　临时建设应当依照规划许可建设和使用，不得买卖、交换、出租、转让、赠予或者擅自改变使用性质。
同案履行及禁止核对
-/
def check_4c38efe96492_34 : Rule :=
  ⟨"临时建设应当", "依照规划许可建设和使用", "不得", "买卖、交换、出租、转让、赠予或者擅自改变使用性质", .mustNot⟩
theorem rule_4c38efe96492_34 (e : Evidence) :
    review check_4c38efe96492_34 e = .met ↔ complete check_4c38efe96492_34 e :=
  met_iff check_4c38efe96492_34 e
example : tests check_4c38efe96492_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第九条（节选）　城市供水工程建设，应当按照城市供水专项规划及其年度建设计划进行，并按基本建设程序办理相关手续。
同案两步履行核对
-/
def check_59caad0b5898_9 : Rule :=
  ⟨"城市供水工程建设，应当", "按照城市供水专项规划及其年度建设计划进行", "并", "按基本建设程序办理相关手续", .must⟩
theorem rule_59caad0b5898_9 (e : Evidence) :
    review check_59caad0b5898_9 e = .met ↔ complete check_59caad0b5898_9 e :=
  met_iff check_59caad0b5898_9 e
example : tests check_59caad0b5898_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十条（节选）　用户应当按照规定的计量标准和水价标准按时缴纳水费，不得拖欠或拒缴；
同案履行及禁止核对
-/
def check_59caad0b5898_30 : Rule :=
  ⟨"用户应当", "按照规定的计量标准和水价标准按时缴纳水费", "不得", "拖欠或拒缴", .mustNot⟩
theorem rule_59caad0b5898_30 (e : Evidence) :
    review check_59caad0b5898_30 e = .met ↔ complete check_59caad0b5898_30 e :=
  met_iff check_59caad0b5898_30 e
example : tests check_59caad0b5898_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第八条（节选）　城市道路照明设施应当与城市道路配套建设，并与主体工程同时交付使用。
同案两步履行核对
-/
def check_8486c41c8afe_8 : Rule :=
  ⟨"城市道路照明设施应当", "与城市道路配套建设", "并", "与主体工程同时交付使用", .must⟩
theorem rule_8486c41c8afe_8 (e : Evidence) :
    review check_8486c41c8afe_8 e = .met ↔ complete check_8486c41c8afe_8 e :=
  met_iff check_8486c41c8afe_8 e
example : tests check_8486c41c8afe_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第十四条（节选）　设置户外商业、公益广告设施应当按照批准及登记的地点、期限、规格、设计图、效果图实施，不得擅自变更。
同案履行及禁止核对
-/
def check_b8a3b682fcd5_14 : Rule :=
  ⟨"设置户外商业、公益广告设施应当", "按照批准及登记的地点、期限、规格、设计图、效果图实施", "不得", "擅自变更", .mustNot⟩
theorem rule_b8a3b682fcd5_14 (e : Evidence) :
    review check_b8a3b682fcd5_14 e = .met ↔ complete check_b8a3b682fcd5_14 e :=
  met_iff check_b8a3b682fcd5_14 e
example : tests check_b8a3b682fcd5_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十八条（节选）　取水许可应当首先满足城乡居民生活用水，并兼顾生态与环境、工业、农业用水的需要。
同案两步履行核对
-/
def check_d381e2ed950a_18 : Rule :=
  ⟨"取水许可应当", "首先满足城乡居民生活用水", "并", "兼顾生态与环境、工业、农业用水的需要", .must⟩
theorem rule_d381e2ed950a_18 (e : Evidence) :
    review check_d381e2ed950a_18 e = .met ↔ complete check_d381e2ed950a_18 e :=
  met_iff check_d381e2ed950a_18 e
example : tests check_d381e2ed950a_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第九条（节选）　同一个物业管理区域内的业主，应当在物业所在地的街道办事处或者乡镇人民政府的指导下成立业主大会，并选举产生业主委员会。
同案两步履行核对
-/
def check_5a700e25ed78_9 : Rule :=
  ⟨"同一个物业管理区域内的业主，应当", "在物业所在地的街道办事处或者乡镇人民政府的指导下成立业主大会", "并", "选举产生业主委员会", .must⟩
theorem rule_5a700e25ed78_9 (e : Evidence) :
    review check_5a700e25ed78_9 e = .met ↔ complete check_5a700e25ed78_9 e :=
  met_iff check_5a700e25ed78_9 e
example : tests check_5a700e25ed78_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十五条（节选）　再生水管道、水箱、出水口等外部设施应当有明显标识，不得与公共供水管道交叉连接。
同案履行及禁止核对
-/
def check_6ecc7719b904_35 : Rule :=
  ⟨"再生水管道、水箱、出水口等外部设施应当", "有明显标识", "不得", "与公共供水管道交叉连接", .mustNot⟩
theorem rule_6ecc7719b904_35 (e : Evidence) :
    review check_6ecc7719b904_35 e = .met ↔ complete check_6ecc7719b904_35 e :=
  met_iff check_6ecc7719b904_35 e
example : tests check_6ecc7719b904_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
