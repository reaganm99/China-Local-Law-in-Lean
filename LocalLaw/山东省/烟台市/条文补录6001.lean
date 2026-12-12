import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十三条（节选）　事故调查报告批复后六个月内，负责事故调查的市、区（市）人民政府或者市、区（市）人民政府授权、委托牵头事故调查的有关部门应当对事故整改措施落实情况组织开展评估，并及时向社会公开评估结果；
同案两步履行核对
-/
def check_a3518b1c0700_33 : Rule :=
  ⟨"事故调查报告批复后六个月内，负责事故调查的市、区（市）人民政府或者市、区（市）人民政府授权、委托牵头事故调查的有关部门应当", "对事故整改措施落实情况组织开展评估", "并", "及时向社会公开评估结果", .must⟩
theorem rule_a3518b1c0700_33 (e : Evidence) :
    review check_a3518b1c0700_33 e = .met ↔ complete check_a3518b1c0700_33 e :=
  met_iff check_a3518b1c0700_33 e
example : tests check_a3518b1c0700_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第九条（节选）　山体管理单位、权属单位、承包人、使用人等应当履行山体保护义务，接受当地政府以及相关部门的监督管理。
并列行动分别核对
-/
def check_7fc810291c8b_9 : Rule :=
  ⟨"山体管理单位、权属单位、承包人、使用人等应当", "履行山体保护义务", "", "接受当地政府以及相关部门的监督管理", .must⟩
theorem rule_7fc810291c8b_9 (e : Evidence) :
    review check_7fc810291c8b_9 e = .met ↔ complete check_7fc810291c8b_9 e :=
  met_iff check_7fc810291c8b_9 e
example : tests check_7fc810291c8b_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十条（节选）　再生水的管道、水箱与城市公共供水管道应当分别铺设，不得连接。
同案履行及禁止核对
-/
def check_6401d47f0ce9_20 : Rule :=
  ⟨"再生水的管道、水箱与城市公共供水管道应当", "分别铺设", "不得", "连接", .mustNot⟩
theorem rule_6401d47f0ce9_20 (e : Evidence) :
    review check_6401d47f0ce9_20 e = .met ↔ complete check_6401d47f0ce9_20 e :=
  met_iff check_6401d47f0ce9_20 e
example : tests check_6401d47f0ce9_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
