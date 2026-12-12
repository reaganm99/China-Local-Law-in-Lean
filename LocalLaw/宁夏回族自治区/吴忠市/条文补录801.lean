import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第六条（节选）　自然资源部门负责停车场项目建设的规划审批、用地保障等工作。
直接负责事项
-/
def check_566527715ce2_6 : Rule := ⟨.direct, "自然资源部门", "停车场项目建设的规划审批、用地保障等工作"⟩
theorem rule_566527715ce2_6 (x : Record) :
    assess check_566527715ce2_6 x = .missing ↔
      x.inScope check_566527715ce2_6.office check_566527715ce2_6.matter = .yes ∧
      allocation check_566527715ce2_6 x = .yes ∧ x.performed check_566527715ce2_6.office check_566527715ce2_6.matter = .no :=
  missing_iff _ _
example : tests check_566527715ce2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第七条（节选）　市、县级人民政府农业农村部门负责村庄建设综合协调、农村宅基地管理等工作；
直接负责事项
-/
def check_d03d68c0bed9_7 : Rule := ⟨.direct, "市、县级人民政府农业农村部门", "村庄建设综合协调、农村宅基地管理等工作"⟩
theorem rule_d03d68c0bed9_7 (x : Record) :
    assess check_d03d68c0bed9_7 x = .missing ↔
      x.inScope check_d03d68c0bed9_7.office check_d03d68c0bed9_7.matter = .yes ∧
      allocation check_d03d68c0bed9_7 x = .yes ∧ x.performed check_d03d68c0bed9_7.office check_d03d68c0bed9_7.matter = .no :=
  missing_iff _ _
example : tests check_d03d68c0bed9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第六条（节选）　市、清水河流域县（区）人民政府水行政主管部门负责清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作。
直接负责事项
-/
def check_53c37b4b4f46_6 : Rule := ⟨.direct, "市、清水河流域县（区）人民政府水行政主管部门", "清水河流域水安全、水资源、水土保持、水域岸线等监督管理工作"⟩
theorem rule_53c37b4b4f46_6 (x : Record) :
    assess check_53c37b4b4f46_6 x = .missing ↔
      x.inScope check_53c37b4b4f46_6.office check_53c37b4b4f46_6.matter = .yes ∧
      allocation check_53c37b4b4f46_6 x = .yes ∧ x.performed check_53c37b4b4f46_6.office check_53c37b4b4f46_6.matter = .no :=
  missing_iff _ _
example : tests check_53c37b4b4f46_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第七条（节选）　市、县级人民政府文化行政主管部门负责红色文化遗址保护管理工作。
直接负责事项
-/
def check_7dbe70dc532a_7 : Rule := ⟨.direct, "市、县级人民政府文化行政主管部门", "红色文化遗址保护管理工作"⟩
theorem rule_7dbe70dc532a_7 (x : Record) :
    assess check_7dbe70dc532a_7 x = .missing ↔
      x.inScope check_7dbe70dc532a_7.office check_7dbe70dc532a_7.matter = .yes ∧
      allocation check_7dbe70dc532a_7 x = .yes ∧ x.performed check_7dbe70dc532a_7.office check_7dbe70dc532a_7.matter = .no :=
  missing_iff _ _
example : tests check_7dbe70dc532a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
