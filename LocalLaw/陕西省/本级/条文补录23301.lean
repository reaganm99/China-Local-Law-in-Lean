import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十三条（节选）　地方性法规、地方政府规章不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定除外。
但书及除外情形与一般规则
-/
def check_83bf6fcfef56_83 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "地方性法规、地方政府规章不溯及既往" && (condition "为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定" == .no)
theorem rule_83bf6fcfef56_83 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_83bf6fcfef56_83 s f linked = true ↔ linked = true ∧ s "地方性法规、地方政府规章不溯及既往" = true ∧ f "为了更好地保护公民、法人和其他组织的权利和利益而作出的特别规定" = .no := by
  simp [check_83bf6fcfef56_83, and_assoc]
example : check_83bf6fcfef56_83 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_83bf6fcfef56_83 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_83bf6fcfef56_83 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_83bf6fcfef56_83 (fun _ => true) (fun _ => .no) false = false := rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十六条（节选）　直接或间接向城市排水、防洪设施排放污水的企事业单位和个体工商户，须经市政公用设施主管部门批准并发给《城市排水许可证》后，方可排放。
明示必要前提与行为顺序
-/
def check_791e915abcf8_26 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "排放" && (condition "直接或间接向城市排水、防洪设施排放污水的企事业单位和个体工商户，须经市政公用设施主管部门批准并发给《城市排水许可证》后" == .yes)
theorem rule_791e915abcf8_26 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_791e915abcf8_26 s f linked = true ↔ linked = true ∧ s "排放" = true ∧ f "直接或间接向城市排水、防洪设施排放污水的企事业单位和个体工商户，须经市政公用设施主管部门批准并发给《城市排水许可证》后" = .yes := by
  simp [check_791e915abcf8_26, and_assoc]
example : check_791e915abcf8_26 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_791e915abcf8_26 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_791e915abcf8_26 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_791e915abcf8_26 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十一条（节选）　房地产开发企业取得开发项目后，应持有关文件到有关行政主管部门申请领取建设用地规划许可证、建设用地许可证、建设工程规划许可证，方可开工。
明示必要前提与行为顺序
-/
def check_08a127f5685d_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "开工" && (condition "房地产开发企业取得开发项目后，应持有关文件到有关行政主管部门申请领取建设用地规划许可证、建设用地许可证、建设工程规划许可证" == .yes)
theorem rule_08a127f5685d_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_08a127f5685d_11 s f linked = true ↔ linked = true ∧ s "开工" = true ∧ f "房地产开发企业取得开发项目后，应持有关文件到有关行政主管部门申请领取建设用地规划许可证、建设用地许可证、建设工程规划许可证" = .yes := by
  simp [check_08a127f5685d_11, and_assoc]
example : check_08a127f5685d_11 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_08a127f5685d_11 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_08a127f5685d_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_08a127f5685d_11 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十一条（节选）　验收合格后，主体工程方可投入生产、使用。
明示必要前提与行为顺序
-/
def check_66410aa3f088_11 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "投入生产、使用" && (condition "验收合格后，主体工程" == .yes)
theorem rule_66410aa3f088_11 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_66410aa3f088_11 s f linked = true ↔ linked = true ∧ s "投入生产、使用" = true ∧ f "验收合格后，主体工程" = .yes := by
  simp [check_66410aa3f088_11, and_assoc]
example : check_66410aa3f088_11 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_66410aa3f088_11 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_66410aa3f088_11 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_66410aa3f088_11 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十七条（节选）　特种设备的检验检测机构，应当按照国务院《特种设备安全监察条例》和国家有关规定，取得国务院特种设备安全监督管理部门颁发的许可证后，方可在核准的项目和批准的范围内开展检验检测工作。
明示必要前提与行为顺序
-/
def check_0d63188a0bfd_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "在核准的项目和批准的范围内开展检验检测工作" && (condition "特种设备的检验检测机构，应当按照国务院《特种设备安全监察条例》和国家有关规定，取得国务院特种设备安全监督管理部门颁发的许可证后" == .yes)
theorem rule_0d63188a0bfd_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_0d63188a0bfd_27 s f linked = true ↔ linked = true ∧ s "在核准的项目和批准的范围内开展检验检测工作" = true ∧ f "特种设备的检验检测机构，应当按照国务院《特种设备安全监察条例》和国家有关规定，取得国务院特种设备安全监督管理部门颁发的许可证后" = .yes := by
  simp [check_0d63188a0bfd_27, and_assoc]
example : check_0d63188a0bfd_27 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_0d63188a0bfd_27 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_0d63188a0bfd_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_0d63188a0bfd_27 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十二条（节选）　质量检验机构的检验人员依法取得相应资格后，方可从事相关工作。
明示必要前提与行为顺序
-/
def check_de5a51cdc7f9_22 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事相关工作" && (condition "质量检验机构的检验人员依法取得相应资格后" == .yes)
theorem rule_de5a51cdc7f9_22 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_de5a51cdc7f9_22 s f linked = true ↔ linked = true ∧ s "从事相关工作" = true ∧ f "质量检验机构的检验人员依法取得相应资格后" = .yes := by
  simp [check_de5a51cdc7f9_22, and_assoc]
example : check_de5a51cdc7f9_22 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_de5a51cdc7f9_22 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_de5a51cdc7f9_22 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_de5a51cdc7f9_22 (fun _ => true) (fun _ => .yes) false = false := rfl

end LocalLaw.Supplement
