import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十九条（节选）　利用建筑退让红线范围设置临时停车场的，停车管理设施应当设置在项目用地红线范围内，不得在道路红线范围内设置。
同案履行及禁止核对
-/
def check_878f8b2750ab_19 : Rule :=
  ⟨"利用建筑退让红线范围设置临时停车场的，停车管理设施应当", "设置在项目用地红线范围内", "不得", "在道路红线范围内设置", .mustNot⟩
theorem rule_878f8b2750ab_19 (e : Evidence) :
    review check_878f8b2750ab_19 e = .met ↔ complete check_878f8b2750ab_19 e :=
  met_iff check_878f8b2750ab_19 e
example : tests check_878f8b2750ab_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十五条（节选）　停放非机动车应当整齐有序，不得影响道路通行和市容环境秩序。
同案履行及禁止核对
-/
def check_878f8b2750ab_35 : Rule :=
  ⟨"停放非机动车应当", "整齐有序", "不得", "影响道路通行和市容环境秩序", .mustNot⟩
theorem rule_878f8b2750ab_35 (e : Evidence) :
    review check_878f8b2750ab_35 e = .met ↔ complete check_878f8b2750ab_35 e :=
  met_iff check_878f8b2750ab_35 e
example : tests check_878f8b2750ab_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十条（节选）　城市道路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_e96b4b3ef705_20 : Rule :=
  ⟨"城市道路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_e96b4b3ef705_20 (e : Evidence) :
    review check_e96b4b3ef705_20 e = .met ↔ complete check_e96b4b3ef705_20 e :=
  met_iff check_e96b4b3ef705_20 e
example : tests check_e96b4b3ef705_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十九条（节选）　在市容环境卫生行政主管部门指定区域和规定时间段内从事经营的临时摊点或者举办的文化商贸会展等活动，经营者或者举办单位应当保持场所和周围环境卫生整洁，不得污染、损毁路面和公共设施。
同案履行及禁止核对
-/
def check_e96b4b3ef705_29 : Rule :=
  ⟨"在市容环境卫生行政主管部门指定区域和规定时间段内从事经营的临时摊点或者举办的文化商贸会展等活动，经营者或者举办单位应当", "保持场所和周围环境卫生整洁", "不得", "污染、损毁路面和公共设施", .mustNot⟩
theorem rule_e96b4b3ef705_29 (e : Evidence) :
    review check_e96b4b3ef705_29 e = .met ↔ complete check_e96b4b3ef705_29 e :=
  met_iff check_e96b4b3ef705_29 e
example : tests check_e96b4b3ef705_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
