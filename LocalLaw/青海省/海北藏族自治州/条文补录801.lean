import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十一条（节选）　州人民代表大会专门委员会和常务委员会工作机构应当在各自职责范围内做好立法规划和立法计划编制相关工作。
职责分工事项
-/
def check_8a2adb595eb6_11 : Rule := ⟨.allocated, "州人民代表大会专门委员会和常务委员会工作机构", "做好立法规划和立法计划编制相关工作"⟩
theorem rule_8a2adb595eb6_11 (x : Record) :
    assess check_8a2adb595eb6_11 x = .missing ↔
      x.inScope check_8a2adb595eb6_11.office check_8a2adb595eb6_11.matter = .yes ∧
      allocation check_8a2adb595eb6_11 x = .yes ∧ x.performed check_8a2adb595eb6_11.office check_8a2adb595eb6_11.matter = .no :=
  missing_iff _ _
example : tests check_8a2adb595eb6_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第六条（节选）　自治州、县的监察委员会、人民法院、人民检察院按照各自职责做好社会治理促进工作。
职责分工事项
-/
def check_70dc30a3bc9b_6 : Rule := ⟨.allocated, "自治州、县的监察委员会、人民法院、人民检察院", "做好社会治理促进工作"⟩
theorem rule_70dc30a3bc9b_6 (x : Record) :
    assess check_70dc30a3bc9b_6 x = .missing ↔
      x.inScope check_70dc30a3bc9b_6.office check_70dc30a3bc9b_6.matter = .yes ∧
      allocation check_70dc30a3bc9b_6 x = .yes ∧ x.performed check_70dc30a3bc9b_6.office check_70dc30a3bc9b_6.matter = .no :=
  missing_iff _ _
example : tests check_70dc30a3bc9b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
