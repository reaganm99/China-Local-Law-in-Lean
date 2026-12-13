import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十九条（节选）　有关专门委员会、常务委员会工作机构应当对收集到的立法建议项目进行研究论证，
对字限定与同案行为核对
-/
def check_de56739a2c3a_39 : Rule :=
  ⟨"有关专门委员会、常务委员会工作机构", false, .regarding, "收集到的立法建议项目", "进行", "研究论证"⟩
theorem rule_de56739a2c3a_39 (e : Evidence) :
    review check_de56739a2c3a_39 e = .matched ↔ confirmed check_de56739a2c3a_39 e :=
  matched_iff check_de56739a2c3a_39 e
example : tests check_de56739a2c3a_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五十一条（节选）　本条例涉及行政审批、行政许可事项，应当在法律、法规规定的时限内完成。
在字限定与同案行为核对
-/
def check_d03d68c0bed9_51 : Rule :=
  ⟨"本条例涉及行政审批、行政许可事项，", false, .setting, "法律、法规规定的时限内", "完成", ""⟩
theorem rule_d03d68c0bed9_51 (e : Evidence) :
    review check_d03d68c0bed9_51 e = .matched ↔ confirmed check_d03d68c0bed9_51 e :=
  matched_iff check_d03d68c0bed9_51 e
example : tests check_d03d68c0bed9_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十九条（节选）　市、清水河流域县（区）人民政府应当与固原市、中卫市同级人民政府探索开展清水河流域横向生态保护补偿，
与字限定与同案行为核对
-/
def check_53c37b4b4f46_19 : Rule :=
  ⟨"市、清水河流域县（区）人民政府", false, .withParty, "固原市、中卫市同级人民政府探索", "开展", "清水河流域横向生态保护补偿"⟩
theorem rule_53c37b4b4f46_19 (e : Evidence) :
    review check_53c37b4b4f46_19 e = .matched ↔ confirmed check_53c37b4b4f46_19 e :=
  matched_iff check_53c37b4b4f46_19 e
example : tests check_53c37b4b4f46_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二十一条（节选）　市、清水河流域县（区）人民政府及其有关部门应当与固原市、中卫市同级人民政府及其相关部门建立清水河流域协同执法机制，
与字限定与同案行为核对
-/
def check_53c37b4b4f46_21 : Rule :=
  ⟨"市、清水河流域县（区）人民政府及其有关部门", false, .withParty, "固原市、中卫市同级人民政府及其相关部门", "建立", "清水河流域协同执法机制"⟩
theorem rule_53c37b4b4f46_21 (e : Evidence) :
    review check_53c37b4b4f46_21 e = .matched ↔ confirmed check_53c37b4b4f46_21 e :=
  matched_iff check_53c37b4b4f46_21 e
example : tests check_53c37b4b4f46_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二十三条（节选）　市、清水河流域县（区）人民代表大会常务委员会应当与固原市、中卫市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_53c37b4b4f46_23 : Rule :=
  ⟨"市、清水河流域县（区）人民代表大会常务委员会", false, .withParty, "固原市、中卫市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_53c37b4b4f46_23 (e : Evidence) :
    review check_53c37b4b4f46_23 e = .matched ↔ confirmed check_53c37b4b4f46_23 e :=
  matched_iff check_53c37b4b4f46_23 e
example : tests check_53c37b4b4f46_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
