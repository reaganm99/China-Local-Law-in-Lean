import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十九条（节选）　漳州古城范围内的各类建筑物、构筑物的修缮、整治、改造，以及设置店牌店招、户外广告、灯光照明、空调外机、雨披等户外设施设备，应当符合漳州古城保护规划和风貌导则，不得对漳州古城传统格局和历史风貌构成破坏性影响。
同案履行及禁止核对
-/
def check_ee2e672cd247_19 : Rule :=
  ⟨"漳州古城范围内的各类建筑物、构筑物的修缮、整治、改造，以及设置店牌店招、户外广告、灯光照明、空调外机、雨披等户外设施设备，应当", "符合漳州古城保护规划和风貌导则", "不得", "对漳州古城传统格局和历史风貌构成破坏性影响", .mustNot⟩
theorem rule_ee2e672cd247_19 (e : Evidence) :
    review check_ee2e672cd247_19 e = .met ↔ complete check_ee2e672cd247_19 e :=
  met_iff check_ee2e672cd247_19 e
example : tests check_ee2e672cd247_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十二条（节选）　在用非道路移动机械应当进行编码登记，并安装定位系统。
同案两步履行核对
-/
def check_63f46cd41419_22 : Rule :=
  ⟨"在用非道路移动机械应当", "进行编码登记", "并", "安装定位系统", .must⟩
theorem rule_63f46cd41419_22 (e : Evidence) :
    review check_63f46cd41419_22 e = .met ↔ complete check_63f46cd41419_22 e :=
  met_iff check_63f46cd41419_22 e
example : tests check_63f46cd41419_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十八条（节选）　对尚未实施雨污分流的旧城区、城中村，应当在合流管道进入市区内河前设置截污设施，并实施雨污分流改造。
同案两步履行核对
-/
def check_f69eb893d04a_18 : Rule :=
  ⟨"对尚未实施雨污分流的旧城区、城中村，应当", "在合流管道进入市区内河前设置截污设施", "并", "实施雨污分流改造", .must⟩
theorem rule_f69eb893d04a_18 (e : Evidence) :
    review check_f69eb893d04a_18 e = .met ↔ complete check_f69eb893d04a_18 e :=
  met_iff check_f69eb893d04a_18 e
example : tests check_f69eb893d04a_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十八条（节选）　从事餐饮服务、食品生产加工、集体供餐等活动的单位和其他生产经营者应当将其产生的餐厨垃圾交由具备相应资质条件的单位无害化处理，不得直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾。
同案履行及禁止核对
-/
def check_cbaa54626751_18 : Rule :=
  ⟨"从事餐饮服务、食品生产加工、集体供餐等活动的单位和其他生产经营者应当", "将其产生的餐厨垃圾交由具备相应资质条件的单位无害化处理", "不得", "直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾", .mustNot⟩
theorem rule_cbaa54626751_18 (e : Evidence) :
    review check_cbaa54626751_18 e = .met ↔ complete check_cbaa54626751_18 e :=
  met_iff check_cbaa54626751_18 e
example : tests check_cbaa54626751_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
