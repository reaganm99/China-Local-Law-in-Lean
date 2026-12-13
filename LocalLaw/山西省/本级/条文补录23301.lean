import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第二十六条（节选）　因签订集体合同发生争议，双方协商解决不成的，一方或双方可向劳动行政部门提出协商处理申请。
明示必要前提与行为顺序
-/
def check_ba35a0ef2261_26 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "向劳动行政部门提出协商处理申请" && (condition "因签订集体合同发生争议，双方协商解决不成的，一方或双" == .yes)
theorem rule_ba35a0ef2261_26 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_ba35a0ef2261_26 s f linked = true ↔ linked = true ∧ s "向劳动行政部门提出协商处理申请" = true ∧ f "因签订集体合同发生争议，双方协商解决不成的，一方或双" = .yes := by
  simp [check_ba35a0ef2261_26, and_assoc]
example : check_ba35a0ef2261_26 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_ba35a0ef2261_26 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_ba35a0ef2261_26 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_ba35a0ef2261_26 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第三十七条（节选）　申请驾驶、操作实行登记或者备案管理的农业机械的人员，须经培训、考试合格并领取驾驶证或者操作证后，方可驾驶、操作。
明示必要前提与行为顺序
-/
def check_b56e1dea9421_37 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "驾驶、操作" && (condition "申请驾驶、操作实行登记或者备案管理的农业机械的人员，须经培训、考试合格并领取驾驶证或者操作证后" == .yes)
theorem rule_b56e1dea9421_37 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_b56e1dea9421_37 s f linked = true ↔ linked = true ∧ s "驾驶、操作" = true ∧ f "申请驾驶、操作实行登记或者备案管理的农业机械的人员，须经培训、考试合格并领取驾驶证或者操作证后" = .yes := by
  simp [check_b56e1dea9421_37, and_assoc]
example : check_b56e1dea9421_37 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_b56e1dea9421_37 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_b56e1dea9421_37 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_b56e1dea9421_37 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第六条（节选）　社会公用计量标准器具，由县级以上人民政府技术监督行政部门建立，并按国家规定的办法考核、审批，取得社会公用计量标准证书后，方可使用。
明示必要前提与行为顺序
-/
def check_e2127be64680_6 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用" && (condition "社会公用计量标准器具，由县级以上人民政府技术监督行政部门建立，并按国家规定的办法考核、审批，取得社会公用计量标准证书后" == .yes)
theorem rule_e2127be64680_6 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e2127be64680_6 s f linked = true ↔ linked = true ∧ s "使用" = true ∧ f "社会公用计量标准器具，由县级以上人民政府技术监督行政部门建立，并按国家规定的办法考核、审批，取得社会公用计量标准证书后" = .yes := by
  simp [check_e2127be64680_6, and_assoc]
example : check_e2127be64680_6 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e2127be64680_6 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e2127be64680_6 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e2127be64680_6 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第七条（节选）　省人民政府有关主管部门和企业、事业单位依法建立标准计量器具，其各项最高计量标准器具按国家规定办法考核合格后，方可使用。
明示必要前提与行为顺序
-/
def check_e2127be64680_7 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "使用" && (condition "省人民政府有关主管部门和企业、事业单位依法建立标准计量器具，其各项最高计量标准器具按国家规定办法考核合格后" == .yes)
theorem rule_e2127be64680_7 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e2127be64680_7 s f linked = true ↔ linked = true ∧ s "使用" = true ∧ f "省人民政府有关主管部门和企业、事业单位依法建立标准计量器具，其各项最高计量标准器具按国家规定办法考核合格后" = .yes := by
  simp [check_e2127be64680_7, and_assoc]
example : check_e2127be64680_7 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e2127be64680_7 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e2127be64680_7 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e2127be64680_7 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十七条（节选）　销售进口计量器具，必须经省级以上技术监督行政部门指定的计量检定机构检定合格后，方可销售。
明示必要前提与行为顺序
-/
def check_e2127be64680_17 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "销售" && (condition "销售进口计量器具，必须经省级以上技术监督行政部门指定的计量检定机构检定合格后" == .yes)
theorem rule_e2127be64680_17 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_e2127be64680_17 s f linked = true ↔ linked = true ∧ s "销售" = true ∧ f "销售进口计量器具，必须经省级以上技术监督行政部门指定的计量检定机构检定合格后" = .yes := by
  simp [check_e2127be64680_17, and_assoc]
example : check_e2127be64680_17 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_e2127be64680_17 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_e2127be64680_17 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_e2127be64680_17 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
