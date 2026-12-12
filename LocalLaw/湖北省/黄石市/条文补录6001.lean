import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十四条（节选）　对投入使用的公共交通设施，管理单位应当保持其干净整洁、性能完好，不得擅自停止使用或者改作他用。
同案履行及禁止核对
-/
def check_80299e21f8eb_14 : Rule :=
  ⟨"对投入使用的公共交通设施，管理单位应当", "保持其干净整洁、性能完好", "不得", "擅自停止使用或者改作他用", .mustNot⟩
theorem rule_80299e21f8eb_14 (e : Evidence) :
    review check_80299e21f8eb_14 e = .met ↔ complete check_80299e21f8eb_14 e :=
  met_iff check_80299e21f8eb_14 e
example : tests check_80299e21f8eb_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十七条（节选）　放弃饲养的犬只，养犬人应当将犬只妥善处置或者送至犬只收容留检场所，并承担相关费用。
同案两步履行核对
-/
def check_10b47653f684_27 : Rule :=
  ⟨"放弃饲养的犬只，养犬人应当", "将犬只妥善处置或者送至犬只收容留检场所", "并", "承担相关费用", .must⟩
theorem rule_10b47653f684_27 (e : Evidence) :
    review check_10b47653f684_27 e = .met ↔ complete check_10b47653f684_27 e :=
  met_iff check_10b47653f684_27 e
example : tests check_10b47653f684_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十二条（节选）　在工业遗产保护单位保护范围和建设控制地带内从事旅游或者其他生产经营活动，或者在建设控制地带内实施建设工程，应当符合工业遗产保护专项规划，不得危害工业遗产安全、破坏历史风貌和环境风貌。
同案履行及禁止核对
-/
def check_50efdab57984_22 : Rule :=
  ⟨"在工业遗产保护单位保护范围和建设控制地带内从事旅游或者其他生产经营活动，或者在建设控制地带内实施建设工程，应当", "符合工业遗产保护专项规划", "不得", "危害工业遗产安全、破坏历史风貌和环境风貌", .mustNot⟩
theorem rule_50efdab57984_22 (e : Evidence) :
    review check_50efdab57984_22 e = .met ↔ complete check_50efdab57984_22 e :=
  met_iff check_50efdab57984_22 e
example : tests check_50efdab57984_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十四条（节选）　工业遗产的修缮应当符合工业遗产保护要求，并提前征求文物行政主管部门的意见。
同案两步履行核对
-/
def check_50efdab57984_24 : Rule :=
  ⟨"工业遗产的修缮应当", "符合工业遗产保护要求", "并", "提前征求文物行政主管部门的意见", .must⟩
theorem rule_50efdab57984_24 (e : Evidence) :
    review check_50efdab57984_24 e = .met ↔ complete check_50efdab57984_24 e :=
  met_iff check_50efdab57984_24 e
example : tests check_50efdab57984_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四条（节选）　任何单位和个人都有享受整洁、优美、文明市容和环境卫生的权利，负有营造、维护整洁、优美、文明市容和环境卫生的义务，应当尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠其执法或者正常作业。
同案履行及禁止核对
-/
def check_87aa5a181f3a_4 : Rule :=
  ⟨"任何单位和个人都有享受整洁、优美、文明市容和环境卫生的权利，负有营造、维护整洁、优美、文明市容和环境卫生的义务，应当", "尊重市容和环境卫生工作人员的劳动", "不得", "妨碍、阻挠其执法或者正常作业", .mustNot⟩
theorem rule_87aa5a181f3a_4 (e : Evidence) :
    review check_87aa5a181f3a_4 e = .met ↔ complete check_87aa5a181f3a_4 e :=
  met_iff check_87aa5a181f3a_4 e
example : tests check_87aa5a181f3a_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
