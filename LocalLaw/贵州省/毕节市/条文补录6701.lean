import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第十四条（节选）　畜禽养殖场应当设置污染物处理设施，
同一记录办理事项核对
-/
def check_a2992bc77491_14 : Rule :=
  ⟨"畜禽养殖场应当", false, .actSetUp, "污染物处理设施"⟩
theorem rule_a2992bc77491_14 (e : Evidence) :
    review check_a2992bc77491_14 e = .matched ↔ backed check_a2992bc77491_14 e :=
  matched_iff check_a2992bc77491_14 e
example : tests check_a2992bc77491_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第十六条（节选）　村（居）民应当履行清洁义务，
同一记录办理事项核对
-/
def check_a2992bc77491_16 : Rule :=
  ⟨"村（居）民应当", false, .actFulfill, "清洁义务"⟩
theorem rule_a2992bc77491_16 (e : Evidence) :
    review check_a2992bc77491_16 e = .matched ↔ backed check_a2992bc77491_16 e :=
  matched_iff check_a2992bc77491_16 e
example : tests check_a2992bc77491_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十二条（节选）　任何单位、组织和个人在使用体育设施时应当遵守公共秩序，
同一记录办理事项核对
-/
def check_00e1b4ab477f_22 : Rule :=
  ⟨"任何单位、组织和个人在使用体育设施时应当", false, .actObserve, "公共秩序"⟩
theorem rule_00e1b4ab477f_22 (e : Evidence) :
    review check_00e1b4ab477f_22 e = .matched ↔ backed check_00e1b4ab477f_22 e :=
  matched_iff check_00e1b4ab477f_22 e
example : tests check_00e1b4ab477f_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第十三条（节选）　城市规划确定的重要片区、重要节点、主要景观轴线、主要交通干道以及特定区域应当开展城市设计，
同一记录办理事项核对
-/
def check_2022ca70e534_13 : Rule :=
  ⟨"城市规划确定的重要片区、重要节点、主要景观轴线、主要交通干道以及特定区域应当", false, .actCarryOut, "城市设计"⟩
theorem rule_2022ca70e534_13 (e : Evidence) :
    review check_2022ca70e534_13 e = .matched ↔ backed check_2022ca70e534_13 e :=
  matched_iff check_2022ca70e534_13 e
example : tests check_2022ca70e534_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十七条（节选）　餐饮服务业应当配备公筷公勺，
同一记录办理事项核对
-/
def check_4000e221409e_17 : Rule :=
  ⟨"餐饮服务业应当", false, .actEquip, "公筷公勺"⟩
theorem rule_4000e221409e_17 (e : Evidence) :
    review check_4000e221409e_17 e = .matched ↔ backed check_4000e221409e_17 e :=
  matched_iff check_4000e221409e_17 e
example : tests check_4000e221409e_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第三条（节选）　海绵城市建设应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_fa3347508eea_3 : Rule :=
  ⟨"海绵城市建设应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_fa3347508eea_3 (e : Evidence) :
    review check_fa3347508eea_3 e = .matched ↔ backed check_fa3347508eea_3 e :=
  matched_iff check_fa3347508eea_3 e
example : tests check_fa3347508eea_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十条（节选）　编制风景名胜区规划应当划定生态保护红线，
同一记录办理事项核对
-/
def check_8682d7e20e7c_10 : Rule :=
  ⟨"编制风景名胜区规划应当", false, .actDemarcate, "生态保护红线"⟩
theorem rule_8682d7e20e7c_10 (e : Evidence) :
    review check_8682d7e20e7c_10 e = .matched ↔ backed check_8682d7e20e7c_10 e :=
  matched_iff check_8682d7e20e7c_10 e
example : tests check_8682d7e20e7c_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第二条（节选）　景区与自然保护地重合的区域，还应当遵守自然保护地相关规定。
同一记录办理事项核对
-/
def check_cf28c853c3ef_2 : Rule :=
  ⟨"景区与自然保护地重合的区域，还应当", false, .actObserve, "自然保护地相关规定"⟩
theorem rule_cf28c853c3ef_2 (e : Evidence) :
    review check_cf28c853c3ef_2 e = .matched ↔ backed check_cf28c853c3ef_2 e :=
  matched_iff check_cf28c853c3ef_2 e
example : tests check_cf28c853c3ef_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十七条（节选）　景区经营管理者应当建立旅游应急救援制度，
同一记录办理事项核对
-/
def check_cf28c853c3ef_17 : Rule :=
  ⟨"景区经营管理者应当", false, .actBuild, "旅游应急救援制度"⟩
theorem rule_cf28c853c3ef_17 (e : Evidence) :
    review check_cf28c853c3ef_17 e = .matched ↔ backed check_cf28c853c3ef_17 e :=
  matched_iff check_cf28c853c3ef_17 e
example : tests check_cf28c853c3ef_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十五条（节选）　饮用水水源应当设置保护区。
同一记录办理事项核对
-/
def check_c65d18a93cf7_15 : Rule :=
  ⟨"饮用水水源应当", false, .actSetUp, "保护区"⟩
theorem rule_c65d18a93cf7_15 (e : Evidence) :
    review check_c65d18a93cf7_15 e = .matched ↔ backed check_c65d18a93cf7_15 e :=
  matched_iff check_c65d18a93cf7_15 e
example : tests check_c65d18a93cf7_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
