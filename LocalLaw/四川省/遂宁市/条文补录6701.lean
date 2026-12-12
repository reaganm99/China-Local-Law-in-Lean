import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_2b25cd94db11_60 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_2b25cd94db11_60 (e : Evidence) :
    review check_2b25cd94db11_60 e = .matched ↔ backed check_2b25cd94db11_60 e :=
  matched_iff check_2b25cd94db11_60 e
example : tests check_2b25cd94db11_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全老年人财政保障制度，
同一记录办理事项核对
-/
def check_5c7da169b3a0_19 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actBuildAndImprove, "老年人财政保障制度"⟩
theorem rule_5c7da169b3a0_19 (e : Evidence) :
    review check_5c7da169b3a0_19 e = .matched ↔ backed check_5c7da169b3a0_19 e :=
  matched_iff check_5c7da169b3a0_19 e
example : tests check_5c7da169b3a0_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十八条（节选）　街道办事处、乡镇人民政府应当建立以党建为引领，
同一记录办理事项核对
-/
def check_b6a3b6533ec8_28 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", false, .actBuild, "以党建为引领"⟩
theorem rule_b6a3b6533ec8_28 (e : Evidence) :
    review check_b6a3b6533ec8_28 e = .matched ↔ backed check_b6a3b6533ec8_28 e :=
  matched_iff check_b6a3b6533ec8_28 e
example : tests check_b6a3b6533ec8_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十五条（节选）　建设单位应当组织设计、施工、监理等相关参与单位，
同一记录办理事项核对
-/
def check_e854c666f069_15 : Rule :=
  ⟨"建设单位应当", false, .actOrganize, "设计、施工、监理等相关参与单位"⟩
theorem rule_e854c666f069_15 (e : Evidence) :
    review check_e854c666f069_15 e = .matched ↔ backed check_e854c666f069_15 e :=
  matched_iff check_e854c666f069_15 e
example : tests check_e854c666f069_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
