import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十三条（节选）　地名更名应当符合地名命名规范，并依照地名命名程序申请与办理。
同案两步履行核对
-/
def check_d817c29c4d9b_13 : Rule :=
  ⟨"地名更名应当", "符合地名命名规范", "并", "依照地名命名程序申请与办理", .must⟩
theorem rule_d817c29c4d9b_13 (e : Evidence) :
    review check_d817c29c4d9b_13 e = .met ↔ complete check_d817c29c4d9b_13 e :=
  met_iff check_d817c29c4d9b_13 e
example : tests check_d817c29c4d9b_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第二十七条（节选）　产权管理单位对城市行道树和道路两侧绿地内的树木花草应当适时修剪整形、补植，并及时清扫作业现场。
同案两步履行核对
-/
def check_8c9f6a70c9f2_27 : Rule :=
  ⟨"产权管理单位对城市行道树和道路两侧绿地内的树木花草应当", "适时修剪整形、补植", "并", "及时清扫作业现场", .must⟩
theorem rule_8c9f6a70c9f2_27 (e : Evidence) :
    review check_8c9f6a70c9f2_27 e = .met ↔ complete check_8c9f6a70c9f2_27 e :=
  met_iff check_8c9f6a70c9f2_27 e
example : tests check_8c9f6a70c9f2_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第九条（节选）　新建、扩建、改建城市供热工程应当符合城市供热专项规划，并按照规定程序办理工程项目审批或者核准手续。
同案两步履行核对
-/
def check_3915041743a0_9 : Rule :=
  ⟨"新建、扩建、改建城市供热工程应当", "符合城市供热专项规划", "并", "按照规定程序办理工程项目审批或者核准手续", .must⟩
theorem rule_3915041743a0_9 (e : Evidence) :
    review check_3915041743a0_9 e = .met ↔ complete check_3915041743a0_9 e :=
  met_iff check_3915041743a0_9 e
example : tests check_3915041743a0_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
