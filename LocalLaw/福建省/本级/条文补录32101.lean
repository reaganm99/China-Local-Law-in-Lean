import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第十三条（节选）　渔业行政主管部门
部门的职能领域与原文称谓
-/
def dept_2b5ab6ebacc1_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true)
theorem rule_2b5ab6ebacc1_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2b5ab6ebacc1_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true := by simp [dept_2b5ab6ebacc1_13]
example : dept_2b5ab6ebacc1_13 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) = true := by decide
example : dept_2b5ab6ebacc1_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2b5ab6ebacc1_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_2b5ab6ebacc1_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十四条（节选）　人事行政部门
部门的职能领域与原文称谓
-/
def dept_60835743f05b_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人事" "行政部门" = some true)
theorem rule_60835743f05b_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_60835743f05b_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "人事" "行政部门" = some true := by simp [dept_60835743f05b_24]
example : dept_60835743f05b_24 1 true (fun _ a f => some (a == "人事" && f == "行政部门")) = true := by decide
example : dept_60835743f05b_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_60835743f05b_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_60835743f05b_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第二十三条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_2dcc2e042df1_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_2dcc2e042df1_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2dcc2e042df1_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_2dcc2e042df1_23]
example : dept_2dcc2e042df1_23 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_2dcc2e042df1_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2dcc2e042df1_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_2dcc2e042df1_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第二十八条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_2dcc2e042df1_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_2dcc2e042df1_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2dcc2e042df1_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_2dcc2e042df1_28]
example : dept_2dcc2e042df1_28 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_2dcc2e042df1_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2dcc2e042df1_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_2dcc2e042df1_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_2dcc2e042df1_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_2dcc2e042df1_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2dcc2e042df1_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_2dcc2e042df1_30]
example : dept_2dcc2e042df1_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_2dcc2e042df1_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2dcc2e042df1_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_2dcc2e042df1_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第四十条（节选）　林业主管部门
部门的职能领域与原文称谓
-/
def dept_7638779670e2_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true)
theorem rule_7638779670e2_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7638779670e2_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true := by simp [dept_7638779670e2_40]
example : dept_7638779670e2_40 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) = true := by decide
example : dept_7638779670e2_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7638779670e2_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_7638779670e2_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第十九条（节选）　经济和信息化主管部门
部门的职能领域与原文称谓
-/
def dept_d3a595e3c30e_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "经济和信息化" "主管部门" = some true)
theorem rule_d3a595e3c30e_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d3a595e3c30e_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "经济和信息化" "主管部门" = some true := by simp [dept_d3a595e3c30e_19]
example : dept_d3a595e3c30e_19 1 true (fun _ a f => some (a == "经济和信息化" && f == "主管部门")) = true := by decide
example : dept_d3a595e3c30e_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d3a595e3c30e_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_d3a595e3c30e_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十四条（节选）　土地管理部门
部门的职能领域与原文称谓
-/
def dept_358088361cfc_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "土地" "管理部门" = some true)
theorem rule_358088361cfc_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_358088361cfc_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "土地" "管理部门" = some true := by simp [dept_358088361cfc_14]
example : dept_358088361cfc_14 1 true (fun _ a f => some (a == "土地" && f == "管理部门")) = true := by decide
example : dept_358088361cfc_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_358088361cfc_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_358088361cfc_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十三条（节选）　园林绿化主管部门
部门的职能领域与原文称谓
-/
def dept_437065f75dd8_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "园林绿化" "主管部门" = some true)
theorem rule_437065f75dd8_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_437065f75dd8_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "园林绿化" "主管部门" = some true := by simp [dept_437065f75dd8_23]
example : dept_437065f75dd8_23 1 true (fun _ a f => some (a == "园林绿化" && f == "主管部门")) = true := by decide
example : dept_437065f75dd8_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_437065f75dd8_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_437065f75dd8_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十六条（节选）　能源管理部门
部门的职能领域与原文称谓
-/
def dept_9a3a72d2880f_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "能源" "管理部门" = some true)
theorem rule_9a3a72d2880f_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9a3a72d2880f_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "能源" "管理部门" = some true := by simp [dept_9a3a72d2880f_16]
example : dept_9a3a72d2880f_16 1 true (fun _ a f => some (a == "能源" && f == "管理部门")) = true := by decide
example : dept_9a3a72d2880f_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9a3a72d2880f_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_9a3a72d2880f_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十条（节选）　城市管理部门
部门的职能领域与原文称谓
-/
def dept_9a3a72d2880f_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市" "管理部门" = some true)
theorem rule_9a3a72d2880f_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9a3a72d2880f_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市" "管理部门" = some true := by simp [dept_9a3a72d2880f_20]
example : dept_9a3a72d2880f_20 1 true (fun _ a f => some (a == "城市" && f == "管理部门")) = true := by decide
example : dept_9a3a72d2880f_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9a3a72d2880f_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_9a3a72d2880f_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二十九条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_cff8c7c62e58_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_cff8c7c62e58_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cff8c7c62e58_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_cff8c7c62e58_29]
example : dept_cff8c7c62e58_29 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_cff8c7c62e58_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cff8c7c62e58_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_cff8c7c62e58_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十三条（节选）　劳动行政主管部门
部门的职能领域与原文称谓
-/
def dept_536d3066d874_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政主管部门" = some true)
theorem rule_536d3066d874_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_536d3066d874_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政主管部门" = some true := by simp [dept_536d3066d874_23]
example : dept_536d3066d874_23 1 true (fun _ a f => some (a == "劳动" && f == "行政主管部门")) = true := by decide
example : dept_536d3066d874_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_536d3066d874_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_536d3066d874_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四十三条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_8c2a5e439b99_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_8c2a5e439b99_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8c2a5e439b99_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_8c2a5e439b99_43]
example : dept_8c2a5e439b99_43 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_8c2a5e439b99_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8c2a5e439b99_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_8c2a5e439b99_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十六条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_a068e8f87dec_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_a068e8f87dec_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a068e8f87dec_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_a068e8f87dec_26]
example : dept_a068e8f87dec_26 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_a068e8f87dec_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a068e8f87dec_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_a068e8f87dec_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第九条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_87af5dab2e76_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_87af5dab2e76_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_87af5dab2e76_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_87af5dab2e76_9]
example : dept_87af5dab2e76_9 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_87af5dab2e76_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_87af5dab2e76_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_87af5dab2e76_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十四条（节选）　航道主管部门
部门的职能领域与原文称谓
-/
def dept_8279be21f511_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "航道" "主管部门" = some true)
theorem rule_8279be21f511_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8279be21f511_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "航道" "主管部门" = some true := by simp [dept_8279be21f511_34]
example : dept_8279be21f511_34 1 true (fun _ a f => some (a == "航道" && f == "主管部门")) = true := by decide
example : dept_8279be21f511_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8279be21f511_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_8279be21f511_34 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
