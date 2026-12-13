import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第十九条（节选）　拒不改正的，住宅物业所在地乡镇人民政府、街道办事处、村民委员会、居民委员会应当指导和协助业主组织召开业主大会会议，调整或者重新选举产生业主委员会。
条件与规范方向核对
-/
def check_c919c7221288_19 : Rule :=
  ⟨"拒不改正", .condition, "住宅物业所在地乡镇人民政府、街道办事处、村民委员会、居民委员会", .duty, "指导和协助业主组织召开业主大会会议，调整或者重新选举产生业主委员会"⟩
theorem rule_c919c7221288_19 (e : Evidence) :
    (review check_c919c7221288_19 e = .missing ∨ review check_c919c7221288_19 e = .prohibited) ↔
    conflict check_c919c7221288_19 e := conflict_iff check_c919c7221288_19 e
example : tests check_c919c7221288_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十二条（节选）　建设单位已先行交存住宅专项维修资金的，可以在物业售出或者交付时向业主收取住宅专项维修资金，并向业主转交住宅专项维修资金专用票据。
条件与规范方向核对
-/
def check_c919c7221288_52 : Rule :=
  ⟨"建设单位已先行交存住宅专项维修资金", .condition, "", .option, "在物业售出或者交付时向业主收取住宅专项维修资金，并向业主转交住宅专项维修资金专用票据"⟩
theorem rule_c919c7221288_52 (e : Evidence) :
    (review check_c919c7221288_52 e = .missing ∨ review check_c919c7221288_52 e = .prohibited) ↔
    conflict check_c919c7221288_52 e := conflict_iff check_c919c7221288_52 e
example : tests check_c919c7221288_52 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十四条（节选）　需要对保护名录进行调整的，应当由城乡规划主管部门会同文化（文物）主管部门提出方案，经专家论证、社会公示等程序，报本级人民政府批准后予以调整。
条件与规范方向核对
-/
def check_906544868dc1_14 : Rule :=
  ⟨"需要对保护名录进行调整", .condition, "", .duty, "由城乡规划主管部门会同文化（文物）主管部门提出方案，经专家论证、社会公示等程序，报本级人民政府批准后予以调整"⟩
theorem rule_906544868dc1_14 (e : Evidence) :
    (review check_906544868dc1_14 e = .missing ∨ review check_906544868dc1_14 e = .prohibited) ↔
    conflict check_906544868dc1_14 e := conflict_iff check_906544868dc1_14 e
example : tests check_906544868dc1_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十七条（节选）　因国家、省重点工程建设以及城市公共服务设施、市政基础设施等公益项目建设，确需调整永久性绿地的，应当由市、县级市人民政府提出议案，经同级人民代表大会常务委员会审查批准后方可进行调整，并向社会公布。
条件与规范方向核对
-/
def check_737f61e9ffd7_27 : Rule :=
  ⟨"因国家、省重点工程建设以及城市公共服务设施、市政基础设施等公益项目建设，确需调整永久性绿地", .condition, "", .duty, "由市、县级市人民政府提出议案，经同级人民代表大会常务委员会审查批准后方可进行调整，并向社会公布"⟩
theorem rule_737f61e9ffd7_27 (e : Evidence) :
    (review check_737f61e9ffd7_27 e = .missing ∨ review check_737f61e9ffd7_27 e = .prohibited) ↔
    conflict check_737f61e9ffd7_27 e := conflict_iff check_737f61e9ffd7_27 e
example : tests check_737f61e9ffd7_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
