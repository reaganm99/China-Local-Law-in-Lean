import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十条（节选）　报请本级人民政府批准
报请议决环节与受文机关
-/
def check_f610e5a9c0ba_40 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报请批准" && sameMatter && scope && onRecord == some true
theorem rule_f610e5a9c0ba_40 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f610e5a9c0ba_40 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报请批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f610e5a9c0ba_40, and_assoc]
example : check_f610e5a9c0ba_40 "本级人民政府" "报请批准" true true (some true) = true := by decide
example : check_f610e5a9c0ba_40 "本级人民政府" "报请批准" true true (some false) = false := by decide
example : check_f610e5a9c0ba_40 "本级人民政府" "报请批准" true true none = false := by decide
example : check_f610e5a9c0ba_40 "另一机关" "报请批准" true true (some true) = false := by decide
example : check_f610e5a9c0ba_40 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十五条（节选）　常务委员会会议审议
机关与会议行为对应
-/
def check_35f278c2ae71_45 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_35f278c2ae71_45 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_35f278c2ae71_45 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_35f278c2ae71_45, and_assoc]
example : check_35f278c2ae71_45 "常务委员会" "会议审议" true true (some true) = true := by decide
example : check_35f278c2ae71_45 "常务委员会" "会议审议" true true (some false) = false := by decide
example : check_35f278c2ae71_45 "常务委员会" "会议审议" true true none = false := by decide
example : check_35f278c2ae71_45 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_35f278c2ae71_45 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十九条（节选）　省人民代表大会常务委员会会议审议
机关与会议行为对应
-/
def check_35f278c2ae71_59 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_35f278c2ae71_59 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_35f278c2ae71_59 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_35f278c2ae71_59, and_assoc]
example : check_35f278c2ae71_59 "省人民代表大会常务委员会" "会议审议" true true (some true) = true := by decide
example : check_35f278c2ae71_59 "省人民代表大会常务委员会" "会议审议" true true (some false) = false := by decide
example : check_35f278c2ae71_59 "省人民代表大会常务委员会" "会议审议" true true none = false := by decide
example : check_35f278c2ae71_59 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_35f278c2ae71_59 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
