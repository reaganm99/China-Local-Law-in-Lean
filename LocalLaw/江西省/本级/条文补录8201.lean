import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十六条（节选）　提质询案的代表或者代表团对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_c00bf9c04d49_56 : Rule :=
  ⟨"提质询案的代表或者代表团对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_c00bf9c04d49_56 (e : Evidence) :
    review check_c00bf9c04d49_56 e = present check_c00bf9c04d49_56.mode ↔ matched check_c00bf9c04d49_56 e :=
  present_iff check_c00bf9c04d49_56 e
example : tests check_c00bf9c04d49_56 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十六条（节选）　土地使用者需要改变出让合同规定的土地用途的，应当向土地主管部门提出书面申请，
条件与行为同案核对
-/
def check_0a05f7f7fd9a_16 : Rule :=
  ⟨"土地使用者需要改变出让合同规定的土地用途", .condition, .duty, "向土地主管部门提出书面申请"⟩
theorem rule_0a05f7f7fd9a_16 (e : Evidence) :
    review check_0a05f7f7fd9a_16 e = present check_0a05f7f7fd9a_16.mode ↔ matched check_0a05f7f7fd9a_16 e :=
  present_iff check_0a05f7f7fd9a_16 e
example : tests check_0a05f7f7fd9a_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十四条（节选）　农村村民在村镇规划区内需要使用集体所有土地建住宅及其附属用房的，应当先向村集体经济组织或者村民委员会提出建房申请，
条件与行为同案核对
-/
def check_c1bc5351dba3_14 : Rule :=
  ⟨"农村村民在村镇规划区内需要使用集体所有土地建住宅及其附属用房", .condition, .duty, "先向村集体经济组织或者村民委员会提出建房申请"⟩
theorem rule_c1bc5351dba3_14 (e : Evidence) :
    review check_c1bc5351dba3_14 e = present check_c1bc5351dba3_14.mode ↔ matched check_c1bc5351dba3_14 e :=
  present_iff check_c1bc5351dba3_14 e
example : tests check_c1bc5351dba3_14 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十七条（节选）　在村镇规划区内兴建公共设施、公益事业设施、生产经营性设施以及单位的其他工程建设的，必须持村镇规划选址意见书、建设用地批准文件和工程设计图纸，
条件与行为同案核对
-/
def check_c1bc5351dba3_17 : Rule :=
  ⟨"在村镇规划区内兴建公共设施、公益事业设施、生产经营性设施以及单位的其他工程建设", .condition, .duty, "持村镇规划选址意见书、建设用地批准文件和工程设计图纸"⟩
theorem rule_c1bc5351dba3_17 (e : Evidence) :
    review check_c1bc5351dba3_17 e = present check_c1bc5351dba3_17.mode ↔ matched check_c1bc5351dba3_17 e :=
  present_iff check_c1bc5351dba3_17 e
example : tests check_c1bc5351dba3_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十九条（节选）　在答复前，可以视情况征求相关部门或者专家的意见。
参照事件与行动次序核对
-/
def check_797d3d25c0f4_69 : Rule :=
  ⟨"在答复", .before, .option, "视情况征求相关部门或者专家的意见"⟩
theorem rule_797d3d25c0f4_69 (e : Evidence) :
    review check_797d3d25c0f4_69 e = present check_797d3d25c0f4_69.mode ↔ matched check_797d3d25c0f4_69 e :=
  present_iff check_797d3d25c0f4_69 e
example : tests check_797d3d25c0f4_69 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .exercised, .wrongOccasion, .wrongOccasion] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十三条（节选）　自然人办理遗体捐献登记后，可以要求原登记机构变更登记内容或者撤销登记，
参照事件与行动次序核对
-/
def check_81daaf1c6ef2_13 : Rule :=
  ⟨"自然人办理遗体捐献登记", .after, .option, "要求原登记机构变更登记内容或者撤销登记"⟩
theorem rule_81daaf1c6ef2_13 (e : Evidence) :
    review check_81daaf1c6ef2_13 e = present check_81daaf1c6ef2_13.mode ↔ matched check_81daaf1c6ef2_13 e :=
  present_iff check_81daaf1c6ef2_13 e
example : tests check_81daaf1c6ef2_13 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .exercised] := by rfl

end LocalLaw.Supplement
