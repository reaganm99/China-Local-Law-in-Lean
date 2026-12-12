import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内养犬管理工作。
直接负责事项
-/
def check_15b3136bd09d_4 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内养犬管理工作"⟩
theorem rule_15b3136bd09d_4 (x : Record) :
    assess check_15b3136bd09d_4 x = .missing ↔
      x.inScope check_15b3136bd09d_4.office check_15b3136bd09d_4.matter = .yes ∧
      allocation check_15b3136bd09d_4 x = .yes ∧ x.performed check_15b3136bd09d_4.office check_15b3136bd09d_4.matter = .no :=
  missing_iff _ _
example : tests check_15b3136bd09d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第五条（节选）　市交通运输主管部门负责本市行政区域内城市公共交通管理和监督工作。
直接负责事项
-/
def check_9eb9a0c108b6_5 : Rule := ⟨.direct, "市交通运输主管部门", "本市行政区域内城市公共交通管理和监督工作"⟩
theorem rule_9eb9a0c108b6_5 (x : Record) :
    assess check_9eb9a0c108b6_5 x = .missing ↔
      x.inScope check_9eb9a0c108b6_5.office check_9eb9a0c108b6_5.matter = .yes ∧
      allocation check_9eb9a0c108b6_5 x = .yes ∧ x.performed check_9eb9a0c108b6_5.office check_9eb9a0c108b6_5.matter = .no :=
  missing_iff _ _
example : tests check_9eb9a0c108b6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第六条（节选）　市城市管理执法主管部门负责市区餐厨废弃物产生、收集、运输、处置监督管理工作。
直接负责事项
-/
def check_61bfda2ad365_6 : Rule := ⟨.direct, "市城市管理执法主管部门", "市区餐厨废弃物产生、收集、运输、处置监督管理工作"⟩
theorem rule_61bfda2ad365_6 (x : Record) :
    assess check_61bfda2ad365_6 x = .missing ↔
      x.inScope check_61bfda2ad365_6.office check_61bfda2ad365_6.matter = .yes ∧
      allocation check_61bfda2ad365_6 x = .yes ∧ x.performed check_61bfda2ad365_6.office check_61bfda2ad365_6.matter = .no :=
  missing_iff _ _
example : tests check_61bfda2ad365_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第二十三条（节选）　生态环境主管部门负责查处餐厨废弃物产生、收集、运输、贮存、处置、利用等相关活动中污染环境的违法行为；
直接负责事项
-/
def check_61bfda2ad365_23 : Rule := ⟨.direct, "生态环境主管部门", "查处餐厨废弃物产生、收集、运输、贮存、处置、利用等相关活动中污染环境的违法行为"⟩
theorem rule_61bfda2ad365_23 (x : Record) :
    assess check_61bfda2ad365_23 x = .missing ↔
      x.inScope check_61bfda2ad365_23.office check_61bfda2ad365_23.matter = .yes ∧
      allocation check_61bfda2ad365_23 x = .yes ∧ x.performed check_61bfda2ad365_23.office check_61bfda2ad365_23.matter = .no :=
  missing_iff _ _
example : tests check_61bfda2ad365_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第六条（节选）　非物质文化遗产保护工作机构负责具体实施非物质文化遗产保护工作。
直接负责事项
-/
def check_9ccd462ab41d_6 : Rule := ⟨.direct, "非物质文化遗产保护工作机构", "具体实施非物质文化遗产保护工作"⟩
theorem rule_9ccd462ab41d_6 (x : Record) :
    assess check_9ccd462ab41d_6 x = .missing ↔
      x.inScope check_9ccd462ab41d_6.office check_9ccd462ab41d_6.matter = .yes ∧
      allocation check_9ccd462ab41d_6 x = .yes ∧ x.performed check_9ccd462ab41d_6.office check_9ccd462ab41d_6.matter = .no :=
  missing_iff _ _
example : tests check_9ccd462ab41d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
