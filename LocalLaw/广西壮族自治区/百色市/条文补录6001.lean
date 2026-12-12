import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十一条（节选）　大中型商场、农贸市场、旅游景点、车站、码头、学校、医院及其他客流集中的公共场所，应当在规划用地内或者周边道路设置临时落客区，并明示临时停靠时间。
同案两步履行核对
-/
def check_d8bfaac483b1_11 : Rule :=
  ⟨"大中型商场、农贸市场、旅游景点、车站、码头、学校、医院及其他客流集中的公共场所，应当", "在规划用地内或者周边道路设置临时落客区", "并", "明示临时停靠时间", .must⟩
theorem rule_d8bfaac483b1_11 (e : Evidence) :
    review check_d8bfaac483b1_11 e = .met ↔ complete check_d8bfaac483b1_11 e :=
  met_iff check_d8bfaac483b1_11 e
example : tests check_d8bfaac483b1_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十八条（节选）　在右江流域范围内举行大型群体性水上活动，承办者应当采取环境保护措施，不得污染水体。
同案履行及禁止核对
-/
def check_61ffad8d2e7d_28 : Rule :=
  ⟨"在右江流域范围内举行大型群体性水上活动，承办者应当", "采取环境保护措施", "不得", "污染水体", .mustNot⟩
theorem rule_61ffad8d2e7d_28 (e : Evidence) :
    review check_61ffad8d2e7d_28 e = .met ↔ complete check_61ffad8d2e7d_28 e :=
  met_iff check_61ffad8d2e7d_28 e
example : tests check_61ffad8d2e7d_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十八条（节选）　县（市、区）人民政府市容环境卫生行政主管部门或者街道办事处、乡镇人民政府应当遵循便民原则设置公共信息张贴栏，并负责日常管理和保洁。
同案两步履行核对
-/
def check_5e148edcf900_18 : Rule :=
  ⟨"县（市、区）人民政府市容环境卫生行政主管部门或者街道办事处、乡镇人民政府应当", "遵循便民原则设置公共信息张贴栏", "并", "负责日常管理和保洁", .must⟩
theorem rule_5e148edcf900_18 (e : Evidence) :
    review check_5e148edcf900_18 e = .met ↔ complete check_5e148edcf900_18 e :=
  met_iff check_5e148edcf900_18 e
example : tests check_5e148edcf900_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第二十五条（节选）　居民饲养犬、猫等宠物应当遵守有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_5e148edcf900_25 : Rule :=
  ⟨"居民饲养犬、猫等宠物应当", "遵守有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_5e148edcf900_25 (e : Evidence) :
    review check_5e148edcf900_25 e = .met ↔ complete check_5e148edcf900_25 e :=
  met_iff check_5e148edcf900_25 e
example : tests check_5e148edcf900_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十六条（节选）　获准使用百色芒果地理标志专用标志、地理标志证明商标的芒果生产经营者应当按照相应标准生产、加工、销售，并在芒果及其制品的包装或者广告中规范标注有关标识以及产品名称。
同案两步履行核对
-/
def check_ce0ed6dd129c_26 : Rule :=
  ⟨"获准使用百色芒果地理标志专用标志、地理标志证明商标的芒果生产经营者应当", "按照相应标准生产、加工、销售", "并", "在芒果及其制品的包装或者广告中规范标注有关标识以及产品名称", .must⟩
theorem rule_ce0ed6dd129c_26 (e : Evidence) :
    review check_ce0ed6dd129c_26 e = .met ↔ complete check_ce0ed6dd129c_26 e :=
  met_iff check_ce0ed6dd129c_26 e
example : tests check_ce0ed6dd129c_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十九条（节选）　市、县（市、区）人民政府农业农村、市场监督管理等有关部门应当推行芒果及其制品质量安全追溯管理制度，鼓励芒果生产经营企业和农民专业合作社将所涉及的芒果生产、加工、销售等信息录入国家农产品质量安全追溯管理信息平台等系统。
并列行动分别核对
-/
def check_ce0ed6dd129c_29 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村、市场监督管理等有关部门应当", "推行芒果及其制品质量安全追溯管理制度", "", "鼓励芒果生产经营企业和农民专业合作社将所涉及的芒果生产、加工、销售等信息录入国家农产品质量安全追溯管理信息平台等系统", .must⟩
theorem rule_ce0ed6dd129c_29 (e : Evidence) :
    review check_ce0ed6dd129c_29 e = .met ↔ complete check_ce0ed6dd129c_29 e :=
  met_iff check_ce0ed6dd129c_29 e
example : tests check_ce0ed6dd129c_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
