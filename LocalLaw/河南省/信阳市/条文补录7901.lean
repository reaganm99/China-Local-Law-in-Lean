import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第二十二条（节选）　核心保护区的保护应当遵守下列规定：（一）坚持整体保护和原址保护的原则，保持传统村落传统格局、历史风貌、空间尺度、自然景观，保持传统村落历史信息的真实性和完整性；（二）不得进行新建、扩建活动。
逐项履行和适用性核对
-/
def check_ef7065c37e97_22 : Rule :=
  ⟨"核心保护区的保护应当遵守下列规定：", .joint, "坚持整体保护和原址保护的原则，保持传统村落传统格局、历史风貌、空间尺度、自然景观，保持传统村落历史信息的真实性和完整性", "不得进行新建、扩建活动", []⟩
theorem rule_ef7065c37e97_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ef7065c37e97_22 s xs = hit check_ef7065c37e97_22.mode ↔
      s = .yes ∧ xs.length = count check_ef7065c37e97_22 ∧ witness check_ef7065c37e97_22.mode ∈ xs :=
  hit_iff check_ef7065c37e97_22 s xs
example : tests check_ef7065c37e97_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第十八条（节选）　申请办理河道采砂许可，应当向采砂所在地市、县（区）人民政府水行政主管部门提出申请，并提交下列材料：（一）河道采砂申请书；（二）营业执照；（三）开采的地点、深度、范围、数量；（四）河道采砂机具和相应技术人员的基本情况；（五）砂石堆放地点，弃料处理及现场处理、平整方案；（六）与有利害关系的第三方达成的协议；（七）无违法采砂行为承诺书。
逐项履行和适用性核对
-/
def check_2438e3e147ed_18 : Rule :=
  ⟨"申请办理河道采砂许可，应当向采砂所在地市、县（区）人民政府水行政主管部门提出申请，并提交下列材料：", .joint, "河道采砂申请书", "营业执照", ["开采的地点、深度、范围、数量",
   "河道采砂机具和相应技术人员的基本情况",
   "砂石堆放地点，弃料处理及现场处理、平整方案",
   "与有利害关系的第三方达成的协议",
   "无违法采砂行为承诺书"]⟩
theorem rule_2438e3e147ed_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2438e3e147ed_18 s xs = hit check_2438e3e147ed_18.mode ↔
      s = .yes ∧ xs.length = count check_2438e3e147ed_18 ∧ witness check_2438e3e147ed_18.mode ∈ xs :=
  hit_iff check_2438e3e147ed_18 s xs
example : tests check_2438e3e147ed_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十九条（节选）　市、县（区）人民政府有关部门履行河道采砂监督管理职责时，有权采取下列措施：（一）进入采砂生产、运输、存放场所进行调查、取证；（二）要求采（运）砂人如实提供与河道采（运）砂有关的文件、证照、销售运单等资料；（三）责令采（运）砂人停止违法采（运）砂行为；（四）依法扣押非法采（运）砂船舶、采砂机具、运砂车辆以及非法采（运）的砂石。
逐项可选行为核对
-/
def check_2438e3e147ed_29 : Rule :=
  ⟨"市、县（区）人民政府有关部门履行河道采砂监督管理职责时，有权采取下列措施：", .option, "进入采砂生产、运输、存放场所进行调查、取证", "要求采（运）砂人如实提供与河道采（运）砂有关的文件、证照、销售运单等资料", ["责令采（运）砂人停止违法采（运）砂行为",
   "依法扣押非法采（运）砂船舶、采砂机具、运砂车辆以及非法采（运）的砂石"]⟩
theorem rule_2438e3e147ed_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2438e3e147ed_29 s xs = hit check_2438e3e147ed_29.mode ↔
      s = .yes ∧ xs.length = count check_2438e3e147ed_29 ∧ witness check_2438e3e147ed_29.mode ∈ xs :=
  hit_iff check_2438e3e147ed_29 s xs
example : tests check_2438e3e147ed_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
