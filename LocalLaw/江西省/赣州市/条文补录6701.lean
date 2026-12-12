import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十四条（节选）　对纳入保护名录的赣南客家围屋进行维护修缮，应当遵循不改变原状的原则，
同一记录办理事项核对
-/
def check_c6344acd3aa4_24 : Rule :=
  ⟨"对纳入保护名录的赣南客家围屋进行维护修缮，应当", false, .actFollow, "不改变原状的原则"⟩
theorem rule_c6344acd3aa4_24 (e : Evidence) :
    review check_c6344acd3aa4_24 e = .matched ↔ backed check_c6344acd3aa4_24 e :=
  matched_iff check_c6344acd3aa4_24 e
example : tests check_c6344acd3aa4_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三条（节选）　赣南脐橙保护工作应当遵循科学规划、依法管理、绿色安全、品质提升、行业自律、公众参与的原则，
同一记录办理事项核对
-/
def check_b5b0f644db03_3 : Rule :=
  ⟨"赣南脐橙保护工作应当", false, .actFollow, "科学规划、依法管理、绿色安全、品质提升、行业自律、公众参与的原则"⟩
theorem rule_b5b0f644db03_3 (e : Evidence) :
    review check_b5b0f644db03_3 e = .matched ↔ backed check_b5b0f644db03_3 e :=
  matched_iff check_b5b0f644db03_3 e
example : tests check_b5b0f644db03_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十六条（节选）　列入会议议程的议案，提案人和市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_f0f6c9e5c15a_26 : Rule :=
  ⟨"列入会议议程的议案，提案人和市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_f0f6c9e5c15a_26 (e : Evidence) :
    review check_f0f6c9e5c15a_26 e = .matched ↔ backed check_f0f6c9e5c15a_26 e :=
  matched_iff check_f0f6c9e5c15a_26 e
example : tests check_f0f6c9e5c15a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十二条（节选）　市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会或者十分之一以上的代表联名，可以提出对市人民代表大会常务委员会组成人员、市人民政府组成人员、市监察委员会主任、市中级人民法院院长、市人民检察院检察长的罢免案，
同一记录可选事项核对
-/
def check_f0f6c9e5c15a_52 : Rule :=
  ⟨"市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会或者十分之一以上的代表联名，可以", true, .actPropose, "对市人民代表大会常务委员会组成人员、市人民政府组成人员、市监察委员会主任、市中级人民法院院长、市人民检察院检察长的罢免案"⟩
theorem rule_f0f6c9e5c15a_52 (e : Evidence) :
    review check_f0f6c9e5c15a_52 e = .matched ↔ backed check_f0f6c9e5c15a_52 e :=
  matched_iff check_f0f6c9e5c15a_52 e
example : tests check_f0f6c9e5c15a_52 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十三条（节选）　市人民代表大会举行会议的时候，主席团或者十分之一以上的市人民代表大会代表联名可以提出对本市选出的省人民代表大会代表的罢免案，
同一记录可选事项核对
-/
def check_f0f6c9e5c15a_53 : Rule :=
  ⟨"市人民代表大会举行会议的时候，主席团或者十分之一以上的市人民代表大会代表联名可以", true, .actPropose, "对本市选出的省人民代表大会代表的罢免案"⟩
theorem rule_f0f6c9e5c15a_53 (e : Evidence) :
    review check_f0f6c9e5c15a_53 e = .matched ↔ backed check_f0f6c9e5c15a_53 e :=
  matched_iff check_f0f6c9e5c15a_53 e
example : tests check_f0f6c9e5c15a_53 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第四条（节选）　城市管理应当遵循以人为本、服务为先，
同一记录办理事项核对
-/
def check_cbe634df6daf_4 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、服务为先"⟩
theorem rule_cbe634df6daf_4 (e : Evidence) :
    review check_cbe634df6daf_4 e = .matched ↔ backed check_cbe634df6daf_4 e :=
  matched_iff check_cbe634df6daf_4 e
example : tests check_cbe634df6daf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十六条（节选）　按照国家规定主体工程应当实施工程施工监理的生产建设项目，
同一记录办理事项核对
-/
def check_184970c0b804_26 : Rule :=
  ⟨"按照国家规定主体工程应当", false, .actApply, "工程施工监理的生产建设项目"⟩
theorem rule_184970c0b804_26 (e : Evidence) :
    review check_184970c0b804_26 e = .matched ↔ backed check_184970c0b804_26 e :=
  matched_iff check_184970c0b804_26 e
example : tests check_184970c0b804_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
