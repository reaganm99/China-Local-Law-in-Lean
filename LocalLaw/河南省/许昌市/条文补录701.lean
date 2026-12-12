import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照各自职责，做好辖区内水系保护的相关工作。
乡镇和街道职责
-/
def check_27ec65d568d8_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，做好辖区内水系保护的相关工作", false⟩
theorem rule_27ec65d568d8_5 (xs : List Entry) :
    review check_27ec65d568d8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27ec65d568d8_5 x :=
  witness _ _
example : tests check_27ec65d568d8_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十一条（节选）　任何单位和个人不得干扰、拒绝执行或者任意改变调蓄、调度计划。
普遍禁止
-/
def check_27ec65d568d8_21 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、拒绝执行或者任意改变调蓄、调度计划", true⟩
theorem rule_27ec65d568d8_21 (xs : List Entry) :
    review check_27ec65d568d8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27ec65d568d8_21 x :=
  witness _ _
example : tests check_27ec65d568d8_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十七条（节选）　任何单位和个人不得违反法律、法规的规定，擅自引进、释放或者丢弃外来物种。
普遍禁止
-/
def check_27ec65d568d8_37 : Rule := ⟨.publicActors, "任何单位和个人", "违反法律、法规的规定，擅自引进、释放或者丢弃外来物种", true⟩
theorem rule_27ec65d568d8_37 (xs : List Entry) :
    review check_27ec65d568d8_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27ec65d568d8_37 x :=
  witness _ _
example : tests check_27ec65d568d8_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十二条（节选）　任何单位和个人不得损坏或者擅自移动、拆除夜景灯饰设施。
普遍禁止
-/
def check_9835f3a0e0aa_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动、拆除夜景灯饰设施", true⟩
theorem rule_9835f3a0e0aa_22 (xs : List Entry) :
    review check_9835f3a0e0aa_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9835f3a0e0aa_22 x :=
  witness _ _
example : tests check_9835f3a0e0aa_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本辖区的政务服务工作，负责乡镇（街道）便民服务中心和村（社区）便民服务站的管理工作。
乡镇和街道职责
-/
def check_c8ebe208d210_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区的政务服务工作，负责乡镇（街道）便民服务中心和村（社区）便民服务站的管理工作", false⟩
theorem rule_c8ebe208d210_5 (xs : List Entry) :
    review check_c8ebe208d210_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8ebe208d210_5 x :=
  witness _ _
example : tests check_c8ebe208d210_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当加强对辖区内电动车停放、充电消防安全的综合治理，开展电动车停放、充电火灾防范宣传教育，督促单位和个人落实消防安全主体责任，做好电动车规范停放、安全充电等工作。
乡镇和街道职责
-/
def check_683f9d47e9aa_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对辖区内电动车停放、充电消防安全的综合治理，开展电动车停放、充电火灾防范宣传教育，督促单位和个人落实消防安全主体责任，做好电动车规范停放、安全充电等工作", false⟩
theorem rule_683f9d47e9aa_3 (xs : List Entry) :
    review check_683f9d47e9aa_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_683f9d47e9aa_3 x :=
  witness _ _
example : tests check_683f9d47e9aa_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好钧瓷文化保护利用和传承发展工作。
乡镇和街道职责
-/
def check_947351cf4aa2_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好钧瓷文化保护利用和传承发展工作", false⟩
theorem rule_947351cf4aa2_5 (xs : List Entry) :
    review check_947351cf4aa2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_947351cf4aa2_5 x :=
  witness _ _
example : tests check_947351cf4aa2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
