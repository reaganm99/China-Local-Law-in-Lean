import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十三条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_91534527b6ac_23 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_91534527b6ac_23 (e : Evidence) :
    review check_91534527b6ac_23 e = .met ↔ complete check_91534527b6ac_23 e :=
  met_iff check_91534527b6ac_23 e
example : tests check_91534527b6ac_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十九条（节选）　单位或者个人维修、装饰房屋产生的建筑垃圾，应当在物业服务企业或者村（居）民委员会指定的地点堆放，并及时清运。
同案两步履行核对
-/
def check_91534527b6ac_29 : Rule :=
  ⟨"单位或者个人维修、装饰房屋产生的建筑垃圾，应当", "在物业服务企业或者村（居）民委员会指定的地点堆放", "并", "及时清运", .must⟩
theorem rule_91534527b6ac_29 (e : Evidence) :
    review check_91534527b6ac_29 e = .met ↔ complete check_91534527b6ac_29 e :=
  met_iff check_91534527b6ac_29 e
example : tests check_91534527b6ac_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十八条（节选）　海洋渔业船舶所有者或者经营者对渔业行政主管部门依法履行渔业安全生产监督检查职责，应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_2a5e490a7b2b_28 : Rule :=
  ⟨"海洋渔业船舶所有者或者经营者对渔业行政主管部门依法履行渔业安全生产监督检查职责，应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_2a5e490a7b2b_28 (e : Evidence) :
    review check_2a5e490a7b2b_28 e = .met ↔ complete check_2a5e490a7b2b_28 e :=
  met_iff check_2a5e490a7b2b_28 e
example : tests check_2a5e490a7b2b_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
