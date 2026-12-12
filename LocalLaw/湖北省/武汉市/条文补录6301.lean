import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十八条（节选）　代表可以按有关规定采取询问、质询或者提议组织特定问题调查等形式，
可选办理依据核对
-/
def check_17f5b6d06518_38 : Rule :=
  ⟨"代表可以", true, "按有关规定", "采取询问、质询或者提议组织特定问题调查等形式", .rules, false⟩
theorem rule_17f5b6d06518_38 (e : Evidence) :
    review check_17f5b6d06518_38 e = .met ↔ observed check_17f5b6d06518_38 e :=
  met_iff check_17f5b6d06518_38 e
example : tests check_17f5b6d06518_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十三条（节选）　为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施，以及老旧住宅成套化改造等城市更新项目，可以按照有关规定适当新增建筑规模。
可选办理依据核对
-/
def check_88e8154fb0b1_43 : Rule :=
  ⟨"为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施，以及老旧住宅成套化改造等城市更新项目，可以", true, "按照有关规定", "适当新增建筑规模", .rules, false⟩
theorem rule_88e8154fb0b1_43 (e : Evidence) :
    review check_88e8154fb0b1_43 e = .met ↔ observed check_88e8154fb0b1_43 e :=
  met_iff check_88e8154fb0b1_43 e
example : tests check_88e8154fb0b1_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十四条（节选）　人力资源、社会保障、卫生健康、自然资源、规划、生态环境、农业农村、市场监督管理、应急管理、民政、建设、金融等主管部门，应当按照各自职责依法开展行政调解、行政裁决等工作，
明示办理依据核对
-/
def check_a15f76180be2_14 : Rule :=
  ⟨"人力资源、社会保障、卫生健康、自然资源、规划、生态环境、农业农村、市场监督管理、应急管理、民政、建设、金融等主管部门，应当", false, "按照各自职责", "依法开展行政调解、行政裁决等工作", .division, false⟩
theorem rule_a15f76180be2_14 (e : Evidence) :
    review check_a15f76180be2_14 e = .met ↔ observed check_a15f76180be2_14 e :=
  met_iff check_a15f76180be2_14 e
example : tests check_a15f76180be2_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第四十三条（节选）　城市新区开发、旧城改造、新建住宅区、工业区、旅游景点、车站、码头、港口、机场等，建设单位应当按照有关标准配套建设垃圾收集和转运站、公共厕所、环卫车取水点等环境卫生设施。
明示办理依据核对
-/
def check_9ac0f760eb03_43 : Rule :=
  ⟨"城市新区开发、旧城改造、新建住宅区、工业区、旅游景点、车站、码头、港口、机场等，建设单位应当", false, "按照有关标准", "配套建设垃圾收集和转运站、公共厕所、环卫车取水点等环境卫生设施", .standard, false⟩
theorem rule_9ac0f760eb03_43 (e : Evidence) :
    review check_9ac0f760eb03_43 e = .met ↔ observed check_9ac0f760eb03_43 e :=
  met_iff check_9ac0f760eb03_43 e
example : tests check_9ac0f760eb03_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十条（节选）　单位和个人向见义勇为社会组织的捐赠，应当按照有关规定在其缴纳所得税时税前扣除。
明示办理依据核对
-/
def check_1de8a7f27c28_30 : Rule :=
  ⟨"单位和个人向见义勇为社会组织的捐赠，应当", false, "按照有关规定", "在其缴纳所得税时税前扣除", .rules, false⟩
theorem rule_1de8a7f27c28_30 (e : Evidence) :
    review check_1de8a7f27c28_30 e = .met ↔ observed check_1de8a7f27c28_30 e :=
  met_iff check_1de8a7f27c28_30 e
example : tests check_1de8a7f27c28_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
