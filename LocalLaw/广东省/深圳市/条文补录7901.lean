import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十四条（节选）　停车场管理单位应当是法人或者其他组织，并具备下列条件：（一）有一定的财产或者经费；（二）有自己的组织机构和场所；（三）有与停车场管理业务相适应的专业管理人员。
逐项履行和适用性核对
-/
def check_e77d893e5646_14 : Rule :=
  ⟨"停车场管理单位应当是法人或者其他组织，并具备下列条件：", .joint, "有一定的财产或者经费", "有自己的组织机构和场所", ["有与停车场管理业务相适应的专业管理人员"]⟩
theorem rule_e77d893e5646_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e77d893e5646_14 s xs = hit check_e77d893e5646_14.mode ↔
      s = .yes ∧ xs.length = count check_e77d893e5646_14 ∧ witness check_e77d893e5646_14.mode ∈ xs :=
  hit_iff check_e77d893e5646_14 s xs
example : tests check_e77d893e5646_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十三条（节选）　携犬人应当携带养犬登记证，并遵守下列规定：（一）避让老年人、残疾人、孕妇和儿童；（二）犬只在户外排泄的粪便，携犬人应当立即清除；（三）携带犬只乘坐出租小汽车的，应当征得驾驶员同意；（四）携带犬只乘坐电梯的，应当采取有效措施防止犬只伤人。
逐项履行和适用性核对
-/
def check_34e6d804f432_23 : Rule :=
  ⟨"携犬人应当携带养犬登记证，并遵守下列规定：", .joint, "避让老年人、残疾人、孕妇和儿童", "犬只在户外排泄的粪便，携犬人应当立即清除", ["携带犬只乘坐出租小汽车的，应当征得驾驶员同意",
   "携带犬只乘坐电梯的，应当采取有效措施防止犬只伤人"]⟩
theorem rule_34e6d804f432_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_34e6d804f432_23 s xs = hit check_34e6d804f432_23.mode ↔
      s = .yes ∧ xs.length = count check_34e6d804f432_23 ∧ witness check_34e6d804f432_23.mode ∈ xs :=
  hit_iff check_34e6d804f432_23 s xs
example : tests check_34e6d804f432_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
