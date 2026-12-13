import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_6541e4dba106_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_6541e4dba106_9 (qualified : Bool) (status : String → Bool) :
    party_6541e4dba106_9 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_6541e4dba106_9]
example : party_6541e4dba106_9 true (fun x => x == "单位") = true := by decide
example : party_6541e4dba106_9 true (fun x => x == "个人") = true := by decide
example : party_6541e4dba106_9 true (fun _ => false) = false := by decide
example : party_6541e4dba106_9 false (fun _ => true) = false := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十六条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_0dada6e1046a_16 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0dada6e1046a_16 (qualified : Bool) (status : String → Bool) :
    party_0dada6e1046a_16 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0dada6e1046a_16]
example : party_0dada6e1046a_16 true (fun x => x == "单位") = true := by decide
example : party_0dada6e1046a_16 true (fun x => x == "个人") = true := by decide
example : party_0dada6e1046a_16 true (fun _ => false) = false := by decide
example : party_0dada6e1046a_16 false (fun _ => true) = false := by decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十五条（节选）　邮政企业及其从业人员
单位和所属人员的关联身份
-/
def party_02f218506635_35 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)))
theorem rule_02f218506635_35 (qualified : Bool) (status affiliation : String → Bool) :
    party_02f218506635_35 qualified status affiliation = true ↔ qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)) := by simp [party_02f218506635_35]
example : party_02f218506635_35 true (fun x => x == "从业人员") (fun _ => true) = true := by decide
example : party_02f218506635_35 true (fun x => x == "从业人员") (fun _ => false) = false := by decide
example : party_02f218506635_35 true (fun x => x == "邮政企业") (fun _ => false) = true := by decide

end LocalLaw.Supplement
