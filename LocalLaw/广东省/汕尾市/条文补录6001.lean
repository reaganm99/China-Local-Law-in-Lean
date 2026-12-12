import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第八条（节选）　广播、电视、报纸、期刊、网络等媒体应当开展生活垃圾分类的公益宣传，加强舆论引导和监督。
并列行动分别核对
-/
def check_6bcbf1f710e4_8 : Rule :=
  ⟨"广播、电视、报纸、期刊、网络等媒体应当", "开展生活垃圾分类的公益宣传", "", "加强舆论引导和监督", .must⟩
theorem rule_6bcbf1f710e4_8 (e : Evidence) :
    review check_6bcbf1f710e4_8 e = .met ↔ complete check_6bcbf1f710e4_8 e :=
  met_iff check_6bcbf1f710e4_8 e
example : tests check_6bcbf1f710e4_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十六条（节选）　车辆运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当采取密闭、覆盖或者其他有效措施，不得沿途泄漏、遗撒或者飞扬。
同案履行及禁止核对
-/
def check_54e14f82404f_26 : Rule :=
  ⟨"车辆运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当", "采取密闭、覆盖或者其他有效措施", "不得", "沿途泄漏、遗撒或者飞扬", .mustNot⟩
theorem rule_54e14f82404f_26 (e : Evidence) :
    review check_54e14f82404f_26 e = .met ↔ complete check_54e14f82404f_26 e :=
  met_iff check_54e14f82404f_26 e
example : tests check_54e14f82404f_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四十四条（节选）　从事餐饮服务、集体供餐、食品生产加工等活动的单位和其他生产经营者产生的餐饮垃圾，应当交给具有经营许可证的单位收运处理，不得直接排入公共水域、厕所、市政管道或者混入其他生活垃圾。
同案履行及禁止核对
-/
def check_54e14f82404f_44 : Rule :=
  ⟨"从事餐饮服务、集体供餐、食品生产加工等活动的单位和其他生产经营者产生的餐饮垃圾，应当", "交给具有经营许可证的单位收运处理", "不得", "直接排入公共水域、厕所、市政管道或者混入其他生活垃圾", .mustNot⟩
theorem rule_54e14f82404f_44 (e : Evidence) :
    review check_54e14f82404f_44 e = .met ↔ complete check_54e14f82404f_44 e :=
  met_iff check_54e14f82404f_44 e
example : tests check_54e14f82404f_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十一条（节选）　新建、改建、扩建的建设项目，建设单位应当按照建筑物配建停车设施标准和设计规范配建停车设施，并与主体工程同步设计、施工、验收和交付使用。
同案两步履行核对
-/
def check_a24f30ef88c4_21 : Rule :=
  ⟨"新建、改建、扩建的建设项目，建设单位应当", "按照建筑物配建停车设施标准和设计规范配建停车设施", "并", "与主体工程同步设计、施工、验收和交付使用", .must⟩
theorem rule_a24f30ef88c4_21 (e : Evidence) :
    review check_a24f30ef88c4_21 e = .met ↔ complete check_a24f30ef88c4_21 e :=
  met_iff check_a24f30ef88c4_21 e
example : tests check_a24f30ef88c4_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
