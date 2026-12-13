import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第十五条（节选）　经营者进行有奖销售，不得存在下列情形：（一）所设奖的种类、兑奖条件、奖品种类、兑奖时间、兑奖地点、兑奖方式、中奖概率（奖品数量）、奖金金额（奖品价格）等有奖销售信息不明确，影响兑奖；（二）采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售；（三）抽奖式的有奖销售，最高奖的金额超过五万元。
逐项禁止与行为发生核对
-/
def check_72fef06329bb_15 : Rule :=
  ⟨"经营者进行有奖销售，不得存在下列情形：", .ban, "所设奖的种类、兑奖条件、奖品种类、兑奖时间、兑奖地点、兑奖方式、中奖概率（奖品数量）、奖金金额（奖品价格）等有奖销售信息不明确，影响兑奖", "采用谎称有奖或者故意让内定人员中奖的欺骗方式进行有奖销售", ["抽奖式的有奖销售，最高奖的金额超过五万元"]⟩
theorem rule_72fef06329bb_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_72fef06329bb_15 s xs = hit check_72fef06329bb_15.mode ↔
      s = .yes ∧ xs.length = count check_72fef06329bb_15 ∧ witness check_72fef06329bb_15.mode ∈ xs :=
  hit_iff check_72fef06329bb_15 s xs
example : tests check_72fef06329bb_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十条（节选）　省地方金融监督管理部门可以根据监督管理需要，依法对地方金融组织实施现场检查，并有权采取下列措施：（一）询问有关工作人员；（二）约谈其法定代表人、实际控制人、主要股东、董事（理事）、监事、高级管理人员或者经营管理人员；（三）查阅、复制与检查事项有关的文件、资料；（四）先行登记保存可能被转移、隐匿、毁损或者伪造的文件、资料、电子设备；（五）检查有关业务数据管理系统；（六）其他依法可以采取的措施。
逐项可选行为核对
-/
def check_2aa226d2ee0f_20 : Rule :=
  ⟨"省地方金融监督管理部门可以根据监督管理需要，依法对地方金融组织实施现场检查，并有权采取下列措施：", .option, "询问有关工作人员", "约谈其法定代表人、实际控制人、主要股东、董事（理事）、监事、高级管理人员或者经营管理人员", ["查阅、复制与检查事项有关的文件、资料",
   "先行登记保存可能被转移、隐匿、毁损或者伪造的文件、资料、电子设备",
   "检查有关业务数据管理系统",
   "其他依法可以采取的措施"]⟩
theorem rule_2aa226d2ee0f_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2aa226d2ee0f_20 s xs = hit check_2aa226d2ee0f_20.mode ↔
      s = .yes ∧ xs.length = count check_2aa226d2ee0f_20 ∧ witness check_2aa226d2ee0f_20.mode ∈ xs :=
  hit_iff check_2aa226d2ee0f_20 s xs
example : tests check_2aa226d2ee0f_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
