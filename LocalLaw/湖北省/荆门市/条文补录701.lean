import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第十二条（节选）　各级人民政府应当按照建筑垃圾处理场建设规划，组织建设建筑垃圾处理场。
各级职责
-/
def check_7d02ce5c07da_12 : Rule := ⟨.localLevels, "各级人民政府", "按照建筑垃圾处理场建设规划，组织建设建筑垃圾处理场", false⟩
theorem rule_7d02ce5c07da_12 (xs : List Entry) :
    review check_7d02ce5c07da_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d02ce5c07da_12 x :=
  witness _ _
example : tests check_7d02ce5c07da_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第六条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好城市管理工作，组织、动员、指导本区域内单位和个人参与城市管理活动，发现并报告城市管理中存在的问题。
村居委员会职责
-/
def check_0369012b6af4_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好城市管理工作，组织、动员、指导本区域内单位和个人参与城市管理活动，发现并报告城市管理中存在的问题", false⟩
theorem rule_0369012b6af4_6 (xs : List Entry) :
    review check_0369012b6af4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0369012b6af4_6 x :=
  witness _ _
example : tests check_0369012b6af4_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第四十九条（节选）　县级以上人民政府和同级审判机关、检察机关应当建立城市管理行政执法案件信息共享、案情通报、案件移送等制度。
县级以上职责
-/
def check_0369012b6af4_49 : Rule := ⟨.countyUp, "县级以上人民政府和同级审判机关、检察机关", "建立城市管理行政执法案件信息共享、案情通报、案件移送等制度", false⟩
theorem rule_0369012b6af4_49 (xs : List Entry) :
    review check_0369012b6af4_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0369012b6af4_49 x :=
  witness _ _
example : tests check_0369012b6af4_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十二条（节选）　任何单位和个人不得损毁或者擅自拆除、移动屈家岭遗址保护界桩。
普遍禁止
-/
def check_7f8ef39a9961_12 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自拆除、移动屈家岭遗址保护界桩", true⟩
theorem rule_7f8ef39a9961_12 (xs : List Entry) :
    review check_7f8ef39a9961_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f8ef39a9961_12 x :=
  witness _ _
example : tests check_7f8ef39a9961_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第六条（节选）　居民委员会、村民委员会应当加强文明行为的宣传、教育、引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_9d27e3a0d5f8_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为的宣传、教育、引导，协助做好文明行为促进工作", false⟩
theorem rule_9d27e3a0d5f8_6 (xs : List Entry) :
    review check_9d27e3a0d5f8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d27e3a0d5f8_6 x :=
  witness _ _
example : tests check_9d27e3a0d5f8_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第四条（节选）　县级以上人民政府应当加强对既有住宅加装电梯工作的领导，建立部门协作机制，协调解决工作推进中的重大问题，并将所需经费纳入本级财政预算。
县级以上职责
-/
def check_4f107cc1857d_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对既有住宅加装电梯工作的领导，建立部门协作机制，协调解决工作推进中的重大问题，并将所需经费纳入本级财政预算", false⟩
theorem rule_4f107cc1857d_4 (xs : List Entry) :
    review check_4f107cc1857d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f107cc1857d_4 x :=
  witness _ _
example : tests check_4f107cc1857d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十九条（节选）　县级以上人民政府应当在推进城镇老旧小区整治改造过程中统筹实施管线迁改等工作，降低建设成本，为既有住宅加装电梯提供便利条件。
县级以上职责
-/
def check_4f107cc1857d_19 : Rule := ⟨.countyUp, "县级以上人民政府", "在推进城镇老旧小区整治改造过程中统筹实施管线迁改等工作，降低建设成本，为既有住宅加装电梯提供便利条件", false⟩
theorem rule_4f107cc1857d_19 (xs : List Entry) :
    review check_4f107cc1857d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f107cc1857d_19 x :=
  witness _ _
example : tests check_4f107cc1857d_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当建立基层党组织领导下村民委员会、居民委员会、基层调解组织、业主委员会、物业服务企业等多方参与的既有住宅加装电梯协调机制，加强与有关部门的协调联动，多元化解矛盾纠纷。
乡镇和街道职责
-/
def check_4f107cc1857d_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立基层党组织领导下村民委员会、居民委员会、基层调解组织、业主委员会、物业服务企业等多方参与的既有住宅加装电梯协调机制，加强与有关部门的协调联动，多元化解矛盾纠纷", false⟩
theorem rule_4f107cc1857d_24 (xs : List Entry) :
    review check_4f107cc1857d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f107cc1857d_24 x :=
  witness _ _
example : tests check_4f107cc1857d_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第六条（节选）　县级以上人民政府应当将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容。
县级以上职责
-/
def check_ba0116bd5c90_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容", false⟩
theorem rule_ba0116bd5c90_6 (xs : List Entry) :
    review check_ba0116bd5c90_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba0116bd5c90_6 x :=
  witness _ _
example : tests check_ba0116bd5c90_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十条（节选）　县级以上人民政府应当根据保护饮用水水源的实际需要，在饮用水水源准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水安全。
县级以上职责
-/
def check_ba0116bd5c90_40 : Rule := ⟨.countyUp, "县级以上人民政府", "根据保护饮用水水源的实际需要，在饮用水水源准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入水体，确保饮用水安全", false⟩
theorem rule_ba0116bd5c90_40 (xs : List Entry) :
    review check_ba0116bd5c90_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba0116bd5c90_40 x :=
  witness _ _
example : tests check_ba0116bd5c90_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十六条（节选）　县级以上人民政府应当组织农业农村等有关部门在科学论证的基础上，采取适量投放水生物、放养滤食性鱼类、底栖生物移植等措施修复漳河水库生态系统。
县级以上职责
-/
def check_ba0116bd5c90_46 : Rule := ⟨.countyUp, "县级以上人民政府", "组织农业农村等有关部门在科学论证的基础上，采取适量投放水生物、放养滤食性鱼类、底栖生物移植等措施修复漳河水库生态系统", false⟩
theorem rule_ba0116bd5c90_46 (xs : List Entry) :
    review check_ba0116bd5c90_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba0116bd5c90_46 x :=
  witness _ _
example : tests check_ba0116bd5c90_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第九条（节选）　任何单位或者个人不得擅自移动、刻划、涂画或者损毁标志碑、界桩。
普遍禁止
-/
def check_4fc121543f21_9 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自移动、刻划、涂画或者损毁标志碑、界桩", true⟩
theorem rule_4fc121543f21_9 (xs : List Entry) :
    review check_4fc121543f21_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fc121543f21_9 x :=
  witness _ _
example : tests check_4fc121543f21_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
