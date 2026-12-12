import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第十二条（节选）　农业农村部门应当按照合理布局、方便接种的原则，
并列原则分项复核
-/
def check_12861f829f4b_12 : Rule :=
  ⟨"农业农村部门应当", "按照", "合理布局", "方便接种", []⟩
theorem rule_12861f829f4b_12 (e : Evidence) :
    review check_12861f829f4b_12 e = .met ↔ confirmed check_12861f829f4b_12 e :=
  met_iff check_12861f829f4b_12 e
example : tests check_12861f829f4b_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三条（节选）　地下水管理应当落实水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、全面保护、总量控制、节水优先、高效利用、系统治理的原则，
多项原则分项复核
-/
def check_c03a27a1bde6_3 : Rule :=
  ⟨"地下水管理应当落实水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "统筹规划", "全面保护", ["总量控制", "节水优先", "高效利用", "系统治理"]⟩
theorem rule_c03a27a1bde6_3 (e : Evidence) :
    review check_c03a27a1bde6_3 e = .met ↔ confirmed check_c03a27a1bde6_3 e :=
  met_iff check_c03a27a1bde6_3 e
example : tests check_c03a27a1bde6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第六条（节选）　县级人民政府按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_9eefe054f758_6 : Rule :=
  ⟨"县级人民政府", "按照", "公开", "公平", ["公正"]⟩
theorem rule_9eefe054f758_6 (e : Evidence) :
    review check_9eefe054f758_6 e = .met ↔ confirmed check_9eefe054f758_6 e :=
  met_iff check_9eefe054f758_6 e
example : tests check_9eefe054f758_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第三条（节选）　文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循属地管理、分级负责的原则。
并列原则分项复核
-/
def check_ccd1e62d2979_3 : Rule :=
  ⟨"文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "属地管理", "分级负责", []⟩
theorem rule_ccd1e62d2979_3 (e : Evidence) :
    review check_ccd1e62d2979_3 e = .met ↔ confirmed check_ccd1e62d2979_3 e :=
  met_iff check_ccd1e62d2979_3 e
example : tests check_ccd1e62d2979_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
