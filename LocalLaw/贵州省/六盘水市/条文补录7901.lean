import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十七条（节选）　机动车排放检验机构应当对检验数据的真实性和准确性负责，并遵守下列规定：（一）依法通过计量认证，使用经依法检定合格的机动车排放检验设备；（二）按照规定的检测方法、技术规范和排放标准进行检验，与生态环境主管部门联网，实时上传排放检验数据、视频等相关信息，并保证联网设备正常运行；（三）不得伪造排放检验结果或者通过安装作弊软件、更换车辆上线检测等弄虚作假的方式出具不实或者虚假排放检验报告；（四）不得以任何形式经营或者参与经营机动车排放维修业务；（五）法律、法规规定应当遵守的其他规定。
逐项履行和适用性核对
-/
def check_1967c8443af3_17 : Rule :=
  ⟨"机动车排放检验机构应当对检验数据的真实性和准确性负责，并遵守下列规定：", .joint, "依法通过计量认证，使用经依法检定合格的机动车排放检验设备", "按照规定的检测方法、技术规范和排放标准进行检验，与生态环境主管部门联网，实时上传排放检验数据、视频等相关信息，并保证联网设备正常运行", ["不得伪造排放检验结果或者通过安装作弊软件、更换车辆上线检测等弄虚作假的方式出具不实或者虚假排放检验报告",
   "不得以任何形式经营或者参与经营机动车排放维修业务",
   "法律、法规规定应当遵守的其他规定"]⟩
theorem rule_1967c8443af3_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1967c8443af3_17 s xs = hit check_1967c8443af3_17.mode ↔
      s = .yes ∧ xs.length = count check_1967c8443af3_17 ∧ witness check_1967c8443af3_17.mode ∈ xs :=
  hit_iff check_1967c8443af3_17 s xs
example : tests check_1967c8443af3_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
