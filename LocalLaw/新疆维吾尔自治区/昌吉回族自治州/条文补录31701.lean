import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第四十二条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_858cca8d8c7f_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_858cca8d8c7f_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_858cca8d8c7f_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_858cca8d8c7f_42]
example : eligibleReference_858cca8d8c7f_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_858cca8d8c7f_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_858cca8d8c7f_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_858cca8d8c7f_42 "法律" (fun _ _ => none) = false := by decide

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十一条（节选）　法律法规、规章规定
所引规范类别与依据范围
-/
def eligibleReference_2604c7f7ecb3_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "规定" = some true)
theorem rule_2604c7f7ecb3_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2604c7f7ecb3_11 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "规定" = some true := by simp [eligibleReference_2604c7f7ecb3_11]
example : eligibleReference_2604c7f7ecb3_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2604c7f7ecb3_11 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_2604c7f7ecb3_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2604c7f7ecb3_11 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
