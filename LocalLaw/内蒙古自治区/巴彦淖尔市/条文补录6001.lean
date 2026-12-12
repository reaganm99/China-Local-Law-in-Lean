import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十四条（节选）　在道路两侧规定地点停放机动车，应当整齐有序，不得乱停乱放。
同案履行及禁止核对
-/
def check_08783636acd4_14 : Rule :=
  ⟨"在道路两侧规定地点停放机动车，应当", "整齐有序", "不得", "乱停乱放", .mustNot⟩
theorem rule_08783636acd4_14 (e : Evidence) :
    review check_08783636acd4_14 e = .met ↔ complete check_08783636acd4_14 e :=
  met_iff check_08783636acd4_14 e
example : tests check_08783636acd4_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二十六条（节选）　在城市市容和环境卫生行政主管部门指定区域和规定时间段内从事经营的临时摊点或者举办的文化商贸会展等活动，经营者、管理者或者举办单位应当保持场所和周围环境卫生整洁，不得污染、损毁路面和公共设施。
同案履行及禁止核对
-/
def check_08783636acd4_26 : Rule :=
  ⟨"在城市市容和环境卫生行政主管部门指定区域和规定时间段内从事经营的临时摊点或者举办的文化商贸会展等活动，经营者、管理者或者举办单位应当", "保持场所和周围环境卫生整洁", "不得", "污染、损毁路面和公共设施", .mustNot⟩
theorem rule_08783636acd4_26 (e : Evidence) :
    review check_08783636acd4_26 e = .met ↔ complete check_08783636acd4_26 e :=
  met_iff check_08783636acd4_26 e
example : tests check_08783636acd4_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十五条（节选）　灌区水利工程管理单位或者水利工程经营管理者，负责水利工程的安全管理工作，应当在必要的位置设立各类明显的警示标志，并保证其完好。
同案两步履行核对
-/
def check_846b11b91c01_15 : Rule :=
  ⟨"灌区水利工程管理单位或者水利工程经营管理者，负责水利工程的安全管理工作，应当", "在必要的位置设立各类明显的警示标志", "并", "保证其完好", .must⟩
theorem rule_846b11b91c01_15 (e : Evidence) :
    review check_846b11b91c01_15 e = .met ↔ complete check_846b11b91c01_15 e :=
  met_iff check_846b11b91c01_15 e
example : tests check_846b11b91c01_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第十二条（节选）　在阴山岩画保护范围和建设控制地带内拍摄电影、电视节目或者广告，应当根据阴山岩画文物保护单位的级别向相应的文物主管部门提出申请，并提交剧本或者情节介绍的文字材料。
同案两步履行核对
-/
def check_fdd9be111385_12 : Rule :=
  ⟨"在阴山岩画保护范围和建设控制地带内拍摄电影、电视节目或者广告，应当", "根据阴山岩画文物保护单位的级别向相应的文物主管部门提出申请", "并", "提交剧本或者情节介绍的文字材料", .must⟩
theorem rule_fdd9be111385_12 (e : Evidence) :
    review check_fdd9be111385_12 e = .met ↔ complete check_fdd9be111385_12 e :=
  met_iff check_fdd9be111385_12 e
example : tests check_fdd9be111385_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
