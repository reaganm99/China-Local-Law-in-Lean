import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第五条（节选）　市、乐陵市人民政府林业主管部门负责乐陵金丝小枣保护与发展的统筹协调、指导服务、宣传引导和监督管理等工作。
直接负责事项
-/
def check_44f21b9e8bee_5 : Rule := ⟨.direct, "市、乐陵市人民政府林业主管部门", "乐陵金丝小枣保护与发展的统筹协调、指导服务、宣传引导和监督管理等工作"⟩
theorem rule_44f21b9e8bee_5 (x : Record) :
    assess check_44f21b9e8bee_5 x = .missing ↔
      x.inScope check_44f21b9e8bee_5.office check_44f21b9e8bee_5.matter = .yes ∧
      allocation check_44f21b9e8bee_5 x = .yes ∧ x.performed check_44f21b9e8bee_5.office check_44f21b9e8bee_5.matter = .no :=
  missing_iff _ _
example : tests check_44f21b9e8bee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十六条（节选）　发展改革、城市管理、住房城乡建设等部门应当按照各自职责加强对供电、供水、供气等公用企业运营和服务的监督管理。
职责分工事项
-/
def check_8c5dca763ec2_16 : Rule := ⟨.allocated, "发展改革、城市管理、住房城乡建设等部门", "加强对供电、供水、供气等公用企业运营和服务的监督管理"⟩
theorem rule_8c5dca763ec2_16 (x : Record) :
    assess check_8c5dca763ec2_16 x = .missing ↔
      x.inScope check_8c5dca763ec2_16.office check_8c5dca763ec2_16.matter = .yes ∧
      allocation check_8c5dca763ec2_16 x = .yes ∧ x.performed check_8c5dca763ec2_16.office check_8c5dca763ec2_16.matter = .no :=
  missing_iff _ _
example : tests check_8c5dca763ec2_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五条（节选）　民政部门负责统筹推进、督促指导、监督管理本行政区域内的养老服务工作。
直接负责事项
-/
def check_ea2533851d58_5 : Rule := ⟨.direct, "民政部门", "统筹推进、督促指导、监督管理本行政区域内的养老服务工作"⟩
theorem rule_ea2533851d58_5 (x : Record) :
    assess check_ea2533851d58_5 x = .missing ↔
      x.inScope check_ea2533851d58_5.office check_ea2533851d58_5.matter = .yes ∧
      allocation check_ea2533851d58_5 x = .yes ∧ x.performed check_ea2533851d58_5.office check_ea2533851d58_5.matter = .no :=
  missing_iff _ _
example : tests check_ea2533851d58_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第五条（节选）　市城市绿化行政主管部门负责本市的城市绿化工作。
直接负责事项
-/
def check_fc2b1d646032_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市的城市绿化工作"⟩
theorem rule_fc2b1d646032_5 (x : Record) :
    assess check_fc2b1d646032_5 x = .missing ↔
      x.inScope check_fc2b1d646032_5.office check_fc2b1d646032_5.matter = .yes ∧
      allocation check_fc2b1d646032_5 x = .yes ∧ x.performed check_fc2b1d646032_5.office check_fc2b1d646032_5.matter = .no :=
  missing_iff _ _
example : tests check_fc2b1d646032_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第四条（节选）　市场监管、文化和旅游、发展改革、商务、财政、卫生健康、农业农村、工业和信息化、生态环境、审批服务、民政、公安等有关部门按照各自职责，做好扒鸡保护与发展相关工作。
职责分工事项
-/
def check_5203a01d21d4_4 : Rule := ⟨.allocated, "市场监管、文化和旅游、发展改革、商务、财政、卫生健康、农业农村、工业和信息化、生态环境、审批服务、民政、公安等有关部门", "做好扒鸡保护与发展相关工作"⟩
theorem rule_5203a01d21d4_4 (x : Record) :
    assess check_5203a01d21d4_4 x = .missing ↔
      x.inScope check_5203a01d21d4_4.office check_5203a01d21d4_4.matter = .yes ∧
      allocation check_5203a01d21d4_4 x = .yes ∧ x.performed check_5203a01d21d4_4.office check_5203a01d21d4_4.matter = .no :=
  missing_iff _ _
example : tests check_5203a01d21d4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第四条（节选）　应急管理部门负责烟花爆竹经营安全监督管理工作。
直接负责事项
-/
def check_12ed4f91317e_4 : Rule := ⟨.direct, "应急管理部门", "烟花爆竹经营安全监督管理工作"⟩
theorem rule_12ed4f91317e_4 (x : Record) :
    assess check_12ed4f91317e_4 x = .missing ↔
      x.inScope check_12ed4f91317e_4.office check_12ed4f91317e_4.matter = .yes ∧
      allocation check_12ed4f91317e_4 x = .yes ∧ x.performed check_12ed4f91317e_4.office check_12ed4f91317e_4.matter = .no :=
  missing_iff _ _
example : tests check_12ed4f91317e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第五条（节选）　农业农村主管部门负责本行政区域内粮食生产促进工作的统筹协调、督促指导和监督检查等工作。
直接负责事项
-/
def check_26e356267ebd_5 : Rule := ⟨.direct, "农业农村主管部门", "本行政区域内粮食生产促进工作的统筹协调、督促指导和监督检查等工作"⟩
theorem rule_26e356267ebd_5 (x : Record) :
    assess check_26e356267ebd_5 x = .missing ↔
      x.inScope check_26e356267ebd_5.office check_26e356267ebd_5.matter = .yes ∧
      allocation check_26e356267ebd_5 x = .yes ∧ x.performed check_26e356267ebd_5.office check_26e356267ebd_5.matter = .no :=
  missing_iff _ _
example : tests check_26e356267ebd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
