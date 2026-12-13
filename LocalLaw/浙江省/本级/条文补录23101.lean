import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十三条（节选）　省人大常委会会议表决人事任免案，采用无记名投票、按表决器或者其他方式。
投票表决方式与适用事项
-/
def check_17a953c60732_23 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "省人大常委会会议表决人事任免案" && !exceptionFound && verified "省人大常委会会议表决人事任免案" "采用" "无记名投票、按表决器或者其他方式"
theorem rule_17a953c60732_23 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_17a953c60732_23 s r linked exempt = true ↔ linked = true ∧ s "省人大常委会会议表决人事任免案" = true ∧ exempt = false ∧
    r "省人大常委会会议表决人事任免案" "采用" "无记名投票、按表决器或者其他方式" = true := by
  simp [check_17a953c60732_23, and_assoc]
example : check_17a953c60732_23 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_17a953c60732_23 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_17a953c60732_23 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_17a953c60732_23 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_17a953c60732_23 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
