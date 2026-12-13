import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第六条（节选）　市、县级市（区）人民政府应当加强与长三角区域相关城市优化营商环境的交流合作，推动市场规则衔接和政务服务协作，实现政务服务标准统一、资质互认和政务服务事项跨区域通办，促进市场要素自由流动。
主语或事项与履行记录
-/
def check_b18b82cdcd80_6 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当加强与长三角区域相关城市优化营商环境的交流合作，推动市场规则衔接和政务服务协作，实现政务服务标准统一、资质互认和政务服务事项跨区域通办，促进市场要素自由流动"⟩
theorem rule_b18b82cdcd80_6 (e : Evidence) :
    review check_b18b82cdcd80_6 e = .supports ↔ e.scope check_b18b82cdcd80_6.lead = .yes ∧
      e.subject check_b18b82cdcd80_6.lead = .yes ∧ frameMatches check_b18b82cdcd80_6 e = .yes ∧ e.excepted = .no ∧
      found check_b18b82cdcd80_6 e true = true ∧ found check_b18b82cdcd80_6 e false = false :=
  support_iff check_b18b82cdcd80_6 e
example : tests check_b18b82cdcd80_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十七条（节选）　市、县级市（区）人民政府应当给予必要的物资和资金支持。
主语或事项与履行记录
-/
def check_c919c7221288_37 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当给予必要的物资和资金支持"⟩
theorem rule_c919c7221288_37 (e : Evidence) :
    review check_c919c7221288_37 e = .supports ↔ e.scope check_c919c7221288_37.lead = .yes ∧
      e.subject check_c919c7221288_37.lead = .yes ∧ frameMatches check_c919c7221288_37 e = .yes ∧ e.excepted = .no ∧
      found check_c919c7221288_37 e true = true ∧ found check_c919c7221288_37 e false = false :=
  support_iff check_c919c7221288_37 e
example : tests check_c919c7221288_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六条（节选）　制定地方性法规应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_d069e9d7b926_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_d069e9d7b926_6 (e : Evidence) :
    review check_d069e9d7b926_6 e = .supports ↔ e.scope check_d069e9d7b926_6.lead = .yes ∧
      e.subject check_d069e9d7b926_6.lead = .yes ∧ frameMatches check_d069e9d7b926_6 e = .yes ∧ e.excepted = .no ∧
      found check_d069e9d7b926_6 e true = true ∧ found check_d069e9d7b926_6 e false = false :=
  support_iff check_d069e9d7b926_6 e
example : tests check_d069e9d7b926_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_d069e9d7b926_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设"⟩
theorem rule_d069e9d7b926_7 (e : Evidence) :
    review check_d069e9d7b926_7 e = .supports ↔ e.scope check_d069e9d7b926_7.lead = .yes ∧
      e.subject check_d069e9d7b926_7.lead = .yes ∧ frameMatches check_d069e9d7b926_7 e = .yes ∧ e.excepted = .no ∧
      found check_d069e9d7b926_7 e true = true ∧ found check_d069e9d7b926_7 e false = false :=
  support_iff check_d069e9d7b926_7 e
example : tests check_d069e9d7b926_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十条（节选）　编制历史文化街区、历史文化名镇保护规划，应当划定核心保护范围和建设控制地带。
主语或事项与履行记录
-/
def check_906544868dc1_20 : Rule :=
  ⟨"编制历史文化街区、历史文化名镇保护规划，", .subject, "应当划定核心保护范围和建设控制地带"⟩
theorem rule_906544868dc1_20 (e : Evidence) :
    review check_906544868dc1_20 e = .supports ↔ e.scope check_906544868dc1_20.lead = .yes ∧
      e.subject check_906544868dc1_20.lead = .yes ∧ frameMatches check_906544868dc1_20 e = .yes ∧ e.excepted = .no ∧
      found check_906544868dc1_20 e true = true ∧ found check_906544868dc1_20 e false = false :=
  support_iff check_906544868dc1_20 e
example : tests check_906544868dc1_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当针对列入重点治理清单的不文明行为，建立健全综合整治工作机制和查处协调联动机制，组织开展重点监管、联合执法等工作。
主语或事项与履行记录
-/
def check_d81e3b84bb66_22 : Rule :=
  ⟨"市、县级市（区）人民政府", .subject, "应当针对列入重点治理清单的不文明行为，建立健全综合整治工作机制和查处协调联动机制，组织开展重点监管、联合执法等工作"⟩
theorem rule_d81e3b84bb66_22 (e : Evidence) :
    review check_d81e3b84bb66_22 e = .supports ↔ e.scope check_d81e3b84bb66_22.lead = .yes ∧
      e.subject check_d81e3b84bb66_22.lead = .yes ∧ frameMatches check_d81e3b84bb66_22 e = .yes ∧ e.excepted = .no ∧
      found check_d81e3b84bb66_22 e true = true ∧ found check_d81e3b84bb66_22 e false = false :=
  support_iff check_d81e3b84bb66_22 e
example : tests check_d81e3b84bb66_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十一条（节选）　全社会应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人平等地充分参与社会生活、老年人参与社会发展提供便利。
主语或事项与履行记录
-/
def check_d81e3b84bb66_31 : Rule :=
  ⟨"全社会", .subject, "应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人平等地充分参与社会生活、老年人参与社会发展提供便利"⟩
theorem rule_d81e3b84bb66_31 (e : Evidence) :
    review check_d81e3b84bb66_31 e = .supports ↔ e.scope check_d81e3b84bb66_31.lead = .yes ∧
      e.subject check_d81e3b84bb66_31.lead = .yes ∧ frameMatches check_d81e3b84bb66_31 e = .yes ∧ e.excepted = .no ∧
      found check_d81e3b84bb66_31 e true = true ∧ found check_d81e3b84bb66_31 e false = false :=
  support_iff check_d81e3b84bb66_31 e
example : tests check_d81e3b84bb66_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第二十六条（节选）　剩余电流保护等末端保护装置应当与用户受电工程同时设计、同时施工、同时验收、同时投入使用。
主语或事项与履行记录
-/
def check_60f694c8ea35_26 : Rule :=
  ⟨"剩余电流保护等末端保护装置", .subject, "应当与用户受电工程同时设计、同时施工、同时验收、同时投入使用"⟩
theorem rule_60f694c8ea35_26 (e : Evidence) :
    review check_60f694c8ea35_26 e = .supports ↔ e.scope check_60f694c8ea35_26.lead = .yes ∧
      e.subject check_60f694c8ea35_26.lead = .yes ∧ frameMatches check_60f694c8ea35_26 e = .yes ∧ e.excepted = .no ∧
      found check_60f694c8ea35_26 e true = true ∧ found check_60f694c8ea35_26 e false = false :=
  support_iff check_60f694c8ea35_26 e
example : tests check_60f694c8ea35_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
