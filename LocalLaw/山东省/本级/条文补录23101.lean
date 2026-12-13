import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第九条（节选）　省海上搜救中心由省发展改革、公安、财政、交通运输、应急管理、生态环境、自然资源、农业农村、卫生健康、文化旅游、气象、海洋、外事等部门和海事、海警、救助打捞等单位以及沿海设区的市人民政府组成。
组织构成及任职来源
-/
def check_b778c354ebb3_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "省海上搜救中心" && !exceptionFound && verified "省发展改革、公安、财政、交通运输、应急管理、生态环境、自然资源、农业农村、卫生健康、文化旅游、气象、海洋、外事等部门和海事、海警、救助打捞等单位以及沿海设区的市人民政府" "组成" "省海上搜救中心"
theorem rule_b778c354ebb3_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b778c354ebb3_9 s r linked exempt = true ↔ linked = true ∧ s "省海上搜救中心" = true ∧ exempt = false ∧
    r "省发展改革、公安、财政、交通运输、应急管理、生态环境、自然资源、农业农村、卫生健康、文化旅游、气象、海洋、外事等部门和海事、海警、救助打捞等单位以及沿海设区的市人民政府" "组成" "省海上搜救中心" = true := by
  simp [check_b778c354ebb3_9, and_assoc]
example : check_b778c354ebb3_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b778c354ebb3_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b778c354ebb3_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b778c354ebb3_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b778c354ebb3_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
