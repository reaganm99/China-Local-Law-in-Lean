import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第三十九条（节选）　居民饲养犬、猫等宠物应当遵守有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_cd9587d1fa35_39 : Rule :=
  ⟨"居民饲养犬、猫等宠物应当", "遵守有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_cd9587d1fa35_39 (e : Evidence) :
    review check_cd9587d1fa35_39 e = .met ↔ complete check_cd9587d1fa35_39 e :=
  met_iff check_cd9587d1fa35_39 e
example : tests check_cd9587d1fa35_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十七条（节选）　在城市道路行驶的车辆，运载散体、流体物质的，应当采取严实密封的防护设施，不得泄漏、遗撒；
同案履行及禁止核对
-/
def check_cd9587d1fa35_47 : Rule :=
  ⟨"在城市道路行驶的车辆，运载散体、流体物质的，应当", "采取严实密封的防护设施", "不得", "泄漏、遗撒", .mustNot⟩
theorem rule_cd9587d1fa35_47 (e : Evidence) :
    review check_cd9587d1fa35_47 e = .met ↔ complete check_cd9587d1fa35_47 e :=
  met_iff check_cd9587d1fa35_47 e
example : tests check_cd9587d1fa35_47 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
