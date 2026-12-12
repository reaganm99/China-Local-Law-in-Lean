import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十七条（节选）　提案人组织起草地方性法规草案，应当邀请市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与。
同一记录办理事项核对
-/
def check_d623301e6458_27 : Rule :=
  ⟨"提案人组织起草地方性法规草案，应当", false, .actInvite, "市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与"⟩
theorem rule_d623301e6458_27 (e : Evidence) :
    review check_d623301e6458_27 e = .matched ↔ backed check_d623301e6458_27 e :=
  matched_iff check_d623301e6458_27 e
example : tests check_d623301e6458_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十一条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_d623301e6458_91 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_d623301e6458_91 (e : Evidence) :
    review check_d623301e6458_91 e = .matched ↔ backed check_d623301e6458_91 e :=
  matched_iff check_d623301e6458_91 e
example : tests check_d623301e6458_91 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十条（节选）　广播、电视、报刊、新媒体等应当开展倭肯河流域水环境保护知识的宣传，
同一记录办理事项核对
-/
def check_4f04aee2ba23_10 : Rule :=
  ⟨"广播、电视、报刊、新媒体等应当", false, .actCarryOut, "倭肯河流域水环境保护知识的宣传"⟩
theorem rule_4f04aee2ba23_10 (e : Evidence) :
    review check_4f04aee2ba23_10 e = .matched ↔ backed check_4f04aee2ba23_10 e :=
  matched_iff check_4f04aee2ba23_10 e
example : tests check_4f04aee2ba23_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第三条（节选）　冰雪产业发展应当遵循市场主导、政府引导、社会参与、开放合作、创新驱动、融合发展原则，
同一记录办理事项核对
-/
def check_eddd041e01e6_3 : Rule :=
  ⟨"冰雪产业发展应当", false, .actFollow, "市场主导、政府引导、社会参与、开放合作、创新驱动、融合发展原则"⟩
theorem rule_eddd041e01e6_3 (e : Evidence) :
    review check_eddd041e01e6_3 e = .matched ↔ backed check_eddd041e01e6_3 e :=
  matched_iff check_eddd041e01e6_3 e
example : tests check_eddd041e01e6_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十三条（节选）　(四)父母或者其他监护人应当履行对未成年人的监护职责和抚养义务，
同一记录办理事项核对
-/
def check_eeaafe91fb3f_13 : Rule :=
  ⟨"(四)父母或者其他监护人应当", false, .actFulfill, "对未成年人的监护职责和抚养义务"⟩
theorem rule_eeaafe91fb3f_13 (e : Evidence) :
    review check_eeaafe91fb3f_13 e = .matched ↔ backed check_eeaafe91fb3f_13 e :=
  matched_iff check_eeaafe91fb3f_13 e
example : tests check_eeaafe91fb3f_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十六条（节选）　(五)巡游出租汽车驾驶人应当遵守职业规范，
同一记录办理事项核对
-/
def check_eeaafe91fb3f_16 : Rule :=
  ⟨"(五)巡游出租汽车驾驶人应当", false, .actObserve, "职业规范"⟩
theorem rule_eeaafe91fb3f_16 (e : Evidence) :
    review check_eeaafe91fb3f_16 e = .matched ↔ backed check_eeaafe91fb3f_16 e :=
  matched_iff check_eeaafe91fb3f_16 e
example : tests check_eeaafe91fb3f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第八条（节选）　停车设施规划与建设，应当遵循集约利用土地原则，
同一记录办理事项核对
-/
def check_db33760e3529_8 : Rule :=
  ⟨"停车设施规划与建设，应当", false, .actFollow, "集约利用土地原则"⟩
theorem rule_db33760e3529_8 (e : Evidence) :
    review check_db33760e3529_8 e = .matched ↔ backed check_db33760e3529_8 e :=
  matched_iff check_db33760e3529_8 e
example : tests check_db33760e3529_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
