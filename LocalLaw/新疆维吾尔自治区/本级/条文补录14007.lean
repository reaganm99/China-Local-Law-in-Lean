import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十二条（节选）　经开区应当建立安全风险防范机制，
同一记录办理事项核对
-/
def check_97bf0be8645e_12 : Rule :=
  ⟨"经开区应当", false, .actBuild, "安全风险防范机制"⟩
theorem rule_97bf0be8645e_12 (e : Evidence) :
    review check_97bf0be8645e_12 e = .matched ↔ backed check_97bf0be8645e_12 e :=
  matched_iff check_97bf0be8645e_12 e
example : tests check_97bf0be8645e_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十三条（节选）　自治区人民代表大会专门委员会应当邀请代表参与代表建议办理情况的督促检查，
同一记录办理事项核对
-/
def check_2f7eb99c2b52_23 : Rule :=
  ⟨"自治区人民代表大会专门委员会应当", false, .actInvite, "代表参与代表建议办理情况的督促检查"⟩
theorem rule_2f7eb99c2b52_23 (e : Evidence) :
    review check_2f7eb99c2b52_23 e = .matched ↔ backed check_2f7eb99c2b52_23 e :=
  matched_iff check_2f7eb99c2b52_23 e
example : tests check_2f7eb99c2b52_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十六条（节选）　根据需要，可以召开联组会议。
同一记录可选事项核对
-/
def check_f9fdba8a2601_16 : Rule :=
  ⟨"根据需要，可以", true, .actConvene, "联组会议"⟩
theorem rule_f9fdba8a2601_16 (e : Evidence) :
    review check_f9fdba8a2601_16 e = .matched ↔ backed check_f9fdba8a2601_16 e :=
  matched_iff check_f9fdba8a2601_16 e
example : tests check_f9fdba8a2601_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十一条（节选）　县级以上人民政府应当建立农业机械化示范基地，
同一记录办理事项核对
-/
def check_1feeab2ab626_11 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "农业机械化示范基地"⟩
theorem rule_1feeab2ab626_11 (e : Evidence) :
    review check_1feeab2ab626_11 e = .matched ↔ backed check_1feeab2ab626_11 e :=
  matched_iff check_1feeab2ab626_11 e
example : tests check_1feeab2ab626_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十六条（节选）　县级以上人民政府应当落实粮食安全责任制，
同一记录办理事项核对
-/
def check_3eae60db6476_16 : Rule :=
  ⟨"县级以上人民政府应当", false, .actImplement, "粮食安全责任制"⟩
theorem rule_3eae60db6476_16 (e : Evidence) :
    review check_3eae60db6476_16 e = .matched ↔ backed check_3eae60db6476_16 e :=
  matched_iff check_3eae60db6476_16 e
example : tests check_3eae60db6476_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十三条（节选）　县级以上国家安全领导机构应当开展国家安全风险排查、评估，
同一记录办理事项核对
-/
def check_3eae60db6476_33 : Rule :=
  ⟨"县级以上国家安全领导机构应当", false, .actCarryOut, "国家安全风险排查、评估"⟩
theorem rule_3eae60db6476_33 (e : Evidence) :
    review check_3eae60db6476_33 e = .matched ↔ backed check_3eae60db6476_33 e :=
  matched_iff check_3eae60db6476_33 e
example : tests check_3eae60db6476_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十二条（节选）　未成年人的父母或者其他监护人应当监督管理未成年人使用智能终端产品，
同一记录办理事项核对
-/
def check_5206f77c34a1_32 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", false, .actOversee, "管理未成年人使用智能终端产品"⟩
theorem rule_5206f77c34a1_32 (e : Evidence) :
    review check_5206f77c34a1_32 e = .matched ↔ backed check_5206f77c34a1_32 e :=
  matched_iff check_5206f77c34a1_32 e
example : tests check_5206f77c34a1_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
