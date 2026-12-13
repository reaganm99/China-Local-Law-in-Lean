import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十条（节选）　机动车排放检验机构应当依法通过资质认定，并遵守下列规定：（一）使用经依法检定（校准）合格的计量器具，并按照规定对计量器具进行检定（校准）；（二）按有关要求定期参加资质认定部门组织的能力验证或者比对；（三）按照国家、自治区规定的检验方法、技术规范进行检验；（四）与生态环境主管部门联网，实时传送检验数据。
逐项履行和适用性核对
-/
def check_3e0acf13b01c_10 : Rule :=
  ⟨"机动车排放检验机构应当依法通过资质认定，并遵守下列规定：", .joint, "使用经依法检定（校准）合格的计量器具，并按照规定对计量器具进行检定（校准）", "按有关要求定期参加资质认定部门组织的能力验证或者比对", ["按照国家、自治区规定的检验方法、技术规范进行检验",
   "与生态环境主管部门联网，实时传送检验数据"]⟩
theorem rule_3e0acf13b01c_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3e0acf13b01c_10 s xs = hit check_3e0acf13b01c_10.mode ↔
      s = .yes ∧ xs.length = count check_3e0acf13b01c_10 ∧ witness check_3e0acf13b01c_10.mode ∈ xs :=
  hit_iff check_3e0acf13b01c_10 s xs
example : tests check_3e0acf13b01c_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十七条（节选）　经济技术开发区内的企事业组织分别享受下列优惠：（一）国家规定的沿海开放城市优惠政策；（二）国家、自治区规定的民族区域自治政策；（三）国家规定的西部大开发优惠政策；（四）外商投资企业享受国家、自治区及本市规定的鼓励外商投资优惠政策；（五）高新技术企业享受国家、自治区及本市规定的鼓励高新技术产业发展的优惠政策；（六）管理委员会制定的各项扶持和鼓励措施。
逐项权利行使核对
-/
def check_be165f0c0486_27 : Rule :=
  ⟨"经济技术开发区内的企事业组织分别享受下列优惠：", .right, "国家规定的沿海开放城市优惠政策", "国家、自治区规定的民族区域自治政策", ["国家规定的西部大开发优惠政策",
   "外商投资企业享受国家、自治区及本市规定的鼓励外商投资优惠政策",
   "高新技术企业享受国家、自治区及本市规定的鼓励高新技术产业发展的优惠政策",
   "管理委员会制定的各项扶持和鼓励措施"]⟩
theorem rule_be165f0c0486_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_be165f0c0486_27 s xs = hit check_be165f0c0486_27.mode ↔
      s = .yes ∧ xs.length = count check_be165f0c0486_27 ∧ witness check_be165f0c0486_27.mode ∈ xs :=
  hit_iff check_be165f0c0486_27 s xs
example : tests check_be165f0c0486_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
