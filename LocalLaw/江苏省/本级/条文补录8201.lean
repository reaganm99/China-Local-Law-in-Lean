import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十条（节选）　因城市建设、社会事业的规划布局等原因需要拆迁华侨捐赠工程项目的，应当事先告知捐赠人，
条件与行为同案核对
-/
def check_920ea95cbe14_20 : Rule :=
  ⟨"因城市建设、社会事业的规划布局等原因需要拆迁华侨捐赠工程项目", .condition, .duty, "事先告知捐赠人"⟩
theorem rule_920ea95cbe14_20 (e : Evidence) :
    review check_920ea95cbe14_20 e = present check_920ea95cbe14_20.mode ↔ matched check_920ea95cbe14_20 e :=
  present_iff check_920ea95cbe14_20 e
example : tests check_920ea95cbe14_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三十条（节选）　高层建筑已部分建成，已经取得国有土地使用权证、建设工程规划许可证，并且该部分建筑已通过竣工验收，经住房城乡建设部门确认，符合建筑施工安全和房屋安全使用条件的，可以出租该建筑已建成的部分。
条件与行为同案核对
-/
def check_6f9de4c4238f_30 : Rule :=
  ⟨"高层建筑已部分建成，已经取得国有土地使用权证、建设工程规划许可证，并且该部分建筑已通过竣工验收，经住房城乡建设部门确认，符合建筑施工安全和房屋安全使用条件", .condition, .option, "出租该建筑已建成的部分"⟩
theorem rule_6f9de4c4238f_30 (e : Evidence) :
    review check_6f9de4c4238f_30 e = present check_6f9de4c4238f_30.mode ↔ matched check_6f9de4c4238f_30 e :=
  present_iff check_6f9de4c4238f_30 e
example : tests check_6f9de4c4238f_30 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十三条（节选）　排放污染物质造成基本农田严重损害的，应当赔偿受损害单位或个人的损失，
条件与行为同案核对
-/
def check_34af40edb745_33 : Rule :=
  ⟨"排放污染物质造成基本农田严重损害", .condition, .duty, "赔偿受损害单位或个人的损失"⟩
theorem rule_34af40edb745_33 (e : Evidence) :
    review check_34af40edb745_33 e = present check_34af40edb745_33.mode ↔ matched check_34af40edb745_33 e :=
  present_iff check_34af40edb745_33 e
example : tests check_34af40edb745_33 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十九条（节选）　管道燃气用户安装、改装、拆除固定的燃气设施的，应当提前告知管道燃气经营者，
条件与行为同案核对
-/
def check_bd58f25bb91e_39 : Rule :=
  ⟨"管道燃气用户安装、改装、拆除固定的燃气设施", .condition, .duty, "提前告知管道燃气经营者"⟩
theorem rule_bd58f25bb91e_39 (e : Evidence) :
    review check_bd58f25bb91e_39 e = present check_bd58f25bb91e_39.mode ↔ matched check_bd58f25bb91e_39 e :=
  present_iff check_bd58f25bb91e_39 e
example : tests check_bd58f25bb91e_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
