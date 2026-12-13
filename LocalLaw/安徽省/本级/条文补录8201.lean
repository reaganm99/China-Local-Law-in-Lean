import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第三条（节选）　编制立法规划、年度立法计划和起草、修改法规草案时，应当践行全过程人民民主，
参照事件与行动次序核对
-/
def check_b4219dd11694_3 : Rule :=
  ⟨"编制立法规划、年度立法计划和起草、修改法规草案", .during, .duty, "践行全过程人民民主"⟩
theorem rule_b4219dd11694_3 (e : Evidence) :
    review check_b4219dd11694_3 e = present check_b4219dd11694_3.mode ↔ matched check_b4219dd11694_3 e :=
  present_iff check_b4219dd11694_3 e
example : tests check_b4219dd11694_3 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十四条（节选）　提质询案的常务委员会组成人员过半数对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_4c700194e7f5_44 : Rule :=
  ⟨"提质询案的常务委员会组成人员过半数对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_4c700194e7f5_44 (e : Evidence) :
    review check_4c700194e7f5_44 e = present check_4c700194e7f5_44.mode ↔ matched check_4c700194e7f5_44 e :=
  present_iff check_4c700194e7f5_44 e
example : tests check_4c700194e7f5_44 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十五条（节选）　修志工作完成后，应当依法移交本级国家档案馆或者方志馆保存、管理，
参照事件与行动次序核对
-/
def check_bb83bd2a6dde_15 : Rule :=
  ⟨"修志工作完成", .after, .duty, "依法移交本级国家档案馆或者方志馆保存、管理"⟩
theorem rule_bb83bd2a6dde_15 (e : Evidence) :
    review check_bb83bd2a6dde_15 e = present check_bb83bd2a6dde_15.mode ↔ matched check_bb83bd2a6dde_15 e :=
  present_iff check_bb83bd2a6dde_15 e
example : tests check_bb83bd2a6dde_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十条（节选）　建设监察人员在履行公务时，应当佩带行政执法标志，
参照事件与行动次序核对
-/
def check_3ba6a20c9171_10 : Rule :=
  ⟨"建设监察人员在履行公务", .during, .duty, "佩带行政执法标志"⟩
theorem rule_3ba6a20c9171_10 (e : Evidence) :
    review check_3ba6a20c9171_10 e = present check_3ba6a20c9171_10.mode ↔ matched check_3ba6a20c9171_10 e :=
  present_iff check_3ba6a20c9171_10 e
example : tests check_3ba6a20c9171_10 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十九条（节选）　景区、游览参观点、公园等地建造的供游人参观游览的具有宗教建筑特征的建筑物、构筑物及其附属设施，不是宗教活动场所或者指定的临时活动地点的，不得组织、举行宗教活动，
条件与行为同案核对
-/
def check_761811f510b9_29 : Rule :=
  ⟨"景区、游览参观点、公园等地建造的供游人参观游览的具有宗教建筑特征的建筑物、构筑物及其附属设施，不是宗教活动场所或者指定的临时活动地点", .condition, .ban, "组织、举行宗教活动"⟩
theorem rule_761811f510b9_29 (e : Evidence) :
    review check_761811f510b9_29 e = present check_761811f510b9_29.mode ↔ matched check_761811f510b9_29 e :=
  present_iff check_761811f510b9_29 e
example : tests check_761811f510b9_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .prohibited, .prohibited,
     .prohibited, .prohibited, .prohibited] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十五条（节选）　逾期仍不治理的，可以指定有清理能力的单位代为清理，
条件与行为同案核对
-/
def check_7613982e552a_35 : Rule :=
  ⟨"逾期仍不治理", .condition, .option, "指定有清理能力的单位代为清理"⟩
theorem rule_7613982e552a_35 (e : Evidence) :
    review check_7613982e552a_35 e = present check_7613982e552a_35.mode ↔ matched check_7613982e552a_35 e :=
  present_iff check_7613982e552a_35 e
example : tests check_7613982e552a_35 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第四十三条（节选）　逾期不治理的，可以指定有治理能力的单位代为治理，
条件与行为同案核对
-/
def check_9a6a6185dab3_43 : Rule :=
  ⟨"逾期不治理", .condition, .option, "指定有治理能力的单位代为治理"⟩
theorem rule_9a6a6185dab3_43 (e : Evidence) :
    review check_9a6a6185dab3_43 e = present check_9a6a6185dab3_43.mode ↔ matched check_9a6a6185dab3_43 e :=
  present_iff check_9a6a6185dab3_43 e
example : tests check_9a6a6185dab3_43 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十六条（节选）　以会议、讲座、健康咨询等形式宣传推介保健食品的，应当真实、合法，
条件与行为同案核对
-/
def check_fc44524b33ec_26 : Rule :=
  ⟨"以会议、讲座、健康咨询等形式宣传推介保健食品", .condition, .duty, "真实、合法"⟩
theorem rule_fc44524b33ec_26 (e : Evidence) :
    review check_fc44524b33ec_26 e = present check_fc44524b33ec_26.mode ↔ matched check_fc44524b33ec_26 e :=
  present_iff check_fc44524b33ec_26 e
example : tests check_fc44524b33ec_26 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
