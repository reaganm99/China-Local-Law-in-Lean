import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十三条（节选）　热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、循环泵、增设散热器或者改变用热性质和方式；（三）擅自排放或者取用供热系统内的热水；（四）其他妨碍供热设施正常运行或者影响供热效果的行为。
逐项禁止与行为发生核对
-/
def check_bc7809cddabc_33 : Rule :=
  ⟨"热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、循环泵、增设散热器或者改变用热性质和方式", ["擅自排放或者取用供热系统内的热水",
   "其他妨碍供热设施正常运行或者影响供热效果的行为"]⟩
theorem rule_bc7809cddabc_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc7809cddabc_33 s xs = hit check_bc7809cddabc_33.mode ↔
      s = .yes ∧ xs.length = count check_bc7809cddabc_33 ∧ witness check_bc7809cddabc_33.mode ∈ xs :=
  hit_iff check_bc7809cddabc_33 s xs
example : tests check_bc7809cddabc_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第十八条（节选）　养犬人应当依法文明饲养犬只，尊重社会公德，遵守公共秩序，并遵守下列规定：（一）不得放任犬只自行出户；（二）不得驱使、放任犬只恐吓、伤害他人；（三）不得遗弃、虐待犬只；（四）不得组织、参与斗犬活动；（五）不得影响他人正常生活；（六）不得影响公共环境卫生；（七）法律、法规及其他有关规定。
逐项履行和适用性核对
-/
def check_617c9c77aa82_18 : Rule :=
  ⟨"养犬人应当依法文明饲养犬只，尊重社会公德，遵守公共秩序，并遵守下列规定：", .joint, "不得放任犬只自行出户", "不得驱使、放任犬只恐吓、伤害他人", ["不得遗弃、虐待犬只",
   "不得组织、参与斗犬活动",
   "不得影响他人正常生活",
   "不得影响公共环境卫生",
   "法律、法规及其他有关规定"]⟩
theorem rule_617c9c77aa82_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_617c9c77aa82_18 s xs = hit check_617c9c77aa82_18.mode ↔
      s = .yes ∧ xs.length = count check_617c9c77aa82_18 ∧ witness check_617c9c77aa82_18.mode ∈ xs :=
  hit_iff check_617c9c77aa82_18 s xs
example : tests check_617c9c77aa82_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十一条（节选）　物业服务合同解除或者终止后，物业服务人应当与业主委员会按照法律规定和合同约定办理退出手续，并履行下列交接义务：（一）物业档案和物业服务档案；（二）提供物业服务期间形成的有关物业及共用设施设备改造、维修、运行、保养的有关资料；（三）物业服务用房和业主委员会委托管理的其他房屋、场地及财物；（四）预收、代收和清算欠收的有关费用；（五）法律、法规规定的其他事项。
逐项履行和适用性核对
-/
def check_1eda1e2d04f7_21 : Rule :=
  ⟨"物业服务合同解除或者终止后，物业服务人应当与业主委员会按照法律规定和合同约定办理退出手续，并履行下列交接义务：", .joint, "物业档案和物业服务档案", "提供物业服务期间形成的有关物业及共用设施设备改造、维修、运行、保养的有关资料", ["物业服务用房和业主委员会委托管理的其他房屋、场地及财物",
   "预收、代收和清算欠收的有关费用",
   "法律、法规规定的其他事项"]⟩
theorem rule_1eda1e2d04f7_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1eda1e2d04f7_21 s xs = hit check_1eda1e2d04f7_21.mode ↔
      s = .yes ∧ xs.length = count check_1eda1e2d04f7_21 ∧ witness check_1eda1e2d04f7_21.mode ∈ xs :=
  hit_iff check_1eda1e2d04f7_21 s xs
example : tests check_1eda1e2d04f7_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
