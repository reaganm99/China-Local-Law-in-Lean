import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二十一条（节选）　建设单位或者个人在城乡规划确定的建设用地上进行建设活动，应当依照本条例的规定取得规划许可，并按照规划许可的内容进行建设。
同案两步履行核对
-/
def check_4a91a1a6dd0d_21 : Rule :=
  ⟨"建设单位或者个人在城乡规划确定的建设用地上进行建设活动，应当", "依照本条例的规定取得规划许可", "并", "按照规划许可的内容进行建设", .must⟩
theorem rule_4a91a1a6dd0d_21 (e : Evidence) :
    review check_4a91a1a6dd0d_21 e = .met ↔ complete check_4a91a1a6dd0d_21 e :=
  met_iff check_4a91a1a6dd0d_21 e
example : tests check_4a91a1a6dd0d_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二十五条（节选）　在已经取得土地使用权的土地上进行新建、改建、扩建项目，不再重新提出规划条件，但应当符合控制性详细规划要求，并在申报项目时提交所在地块的修建性详细规划。
同案两步履行核对
-/
def check_4a91a1a6dd0d_25 : Rule :=
  ⟨"在已经取得土地使用权的土地上进行新建、改建、扩建项目，不再重新提出规划条件，但应当", "符合控制性详细规划要求", "并", "在申报项目时提交所在地块的修建性详细规划", .must⟩
theorem rule_4a91a1a6dd0d_25 (e : Evidence) :
    review check_4a91a1a6dd0d_25 e = .met ↔ complete check_4a91a1a6dd0d_25 e :=
  met_iff check_4a91a1a6dd0d_25 e
example : tests check_4a91a1a6dd0d_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十八条（节选）　经批准临时占用道路或者其他公共场地举办节庆、文化、体育等活动的，组织者应当设置生活垃圾收集容器、移动式公共厕所等临时环境卫生设施，并保持卫生、整洁、有序。
同案两步履行核对
-/
def check_3d281de1720f_38 : Rule :=
  ⟨"经批准临时占用道路或者其他公共场地举办节庆、文化、体育等活动的，组织者应当", "设置生活垃圾收集容器、移动式公共厕所等临时环境卫生设施", "并", "保持卫生、整洁、有序", .must⟩
theorem rule_3d281de1720f_38 (e : Evidence) :
    review check_3d281de1720f_38 e = .met ↔ complete check_3d281de1720f_38 e :=
  met_iff check_3d281de1720f_38 e
example : tests check_3d281de1720f_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
