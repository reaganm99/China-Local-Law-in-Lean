import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十七条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
同案两步履行核对
-/
def check_eda75d09a9c1_17 : Rule :=
  ⟨"提出法规案，应当", "同时提出法规草案文本及其说明", "并", "提供必要的参阅资料", .must⟩
theorem rule_eda75d09a9c1_17 (e : Evidence) :
    review check_eda75d09a9c1_17 e = .met ↔ complete check_eda75d09a9c1_17 e :=
  met_iff check_eda75d09a9c1_17 e
example : tests check_eda75d09a9c1_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十八条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_acb4bdf41d93_48 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_acb4bdf41d93_48 (e : Evidence) :
    review check_acb4bdf41d93_48 e = .met ↔ complete check_acb4bdf41d93_48 e :=
  met_iff check_acb4bdf41d93_48 e
example : tests check_acb4bdf41d93_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十条（节选）　城镇污水管网覆盖范围以外排放污水的单位，应当建设污水处理设施，并达标排放。
同案两步履行核对
-/
def check_58458c5574c3_30 : Rule :=
  ⟨"城镇污水管网覆盖范围以外排放污水的单位，应当", "建设污水处理设施", "并", "达标排放", .must⟩
theorem rule_58458c5574c3_30 (e : Evidence) :
    review check_58458c5574c3_30 e = .met ↔ complete check_58458c5574c3_30 e :=
  met_iff check_58458c5574c3_30 e
example : tests check_58458c5574c3_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第十八条（节选）　市、县（市、区）文化主管部门认定本级非物质文化遗产代表性传承人，应当按照本条例有关非物质文化遗产代表性项目评审的规定执行，并将所认定的代表性传承人名单予以公布。
同案两步履行核对
-/
def check_1a8d9de1585a_18 : Rule :=
  ⟨"市、县（市、区）文化主管部门认定本级非物质文化遗产代表性传承人，应当", "按照本条例有关非物质文化遗产代表性项目评审的规定执行", "并", "将所认定的代表性传承人名单予以公布", .must⟩
theorem rule_1a8d9de1585a_18 (e : Evidence) :
    review check_1a8d9de1585a_18 e = .met ↔ complete check_1a8d9de1585a_18 e :=
  met_iff check_1a8d9de1585a_18 e
example : tests check_1a8d9de1585a_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
