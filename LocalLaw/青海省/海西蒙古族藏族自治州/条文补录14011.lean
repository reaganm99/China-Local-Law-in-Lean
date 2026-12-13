import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十二条（节选）　自治州县级人民政府有关部门、乡镇人民政府和街道办事处，应当定期排查、整治农牧区非正规垃圾堆放点。
主语或事项与履行记录
-/
def check_03f029b654ac_22 : Rule :=
  ⟨"自治州县级人民政府有关部门、乡镇人民政府和街道办事处，", .subject, "应当定期排查、整治农牧区非正规垃圾堆放点"⟩
theorem rule_03f029b654ac_22 (e : Evidence) :
    review check_03f029b654ac_22 e = .supports ↔ e.scope check_03f029b654ac_22.lead = .yes ∧
      e.subject check_03f029b654ac_22.lead = .yes ∧ frameMatches check_03f029b654ac_22 e = .yes ∧ e.excepted = .no ∧
      found check_03f029b654ac_22 e true = true ∧ found check_03f029b654ac_22 e false = false :=
  support_iff check_03f029b654ac_22 e
example : tests check_03f029b654ac_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十一条（节选）　自治州县级人民政府及其有关部门、乡镇人民政府和街道办事处，应当按照卫生标准，合理规划布局农牧区公共厕所，加强人员密集场所公共卫生厕所建设和管护。
主语或事项与履行记录
-/
def check_03f029b654ac_31 : Rule :=
  ⟨"自治州县级人民政府及其有关部门、乡镇人民政府和街道办事处，", .subject, "应当按照卫生标准，合理规划布局农牧区公共厕所，加强人员密集场所公共卫生厕所建设和管护"⟩
theorem rule_03f029b654ac_31 (e : Evidence) :
    review check_03f029b654ac_31 e = .supports ↔ e.scope check_03f029b654ac_31.lead = .yes ∧
      e.subject check_03f029b654ac_31.lead = .yes ∧ frameMatches check_03f029b654ac_31 e = .yes ∧ e.excepted = .no ∧
      found check_03f029b654ac_31 e true = true ∧ found check_03f029b654ac_31 e false = false :=
  support_iff check_03f029b654ac_31 e
example : tests check_03f029b654ac_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十七条（节选）　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律法规的规定和技术规范。
主语或事项与履行记录
-/
def check_03f029b654ac_37 : Rule :=
  ⟨"户外广告设施、招牌、标牌的设置以及语言文字的使用，", .subject, "应当符合有关法律法规的规定和技术规范"⟩
theorem rule_03f029b654ac_37 (e : Evidence) :
    review check_03f029b654ac_37 e = .supports ↔ e.scope check_03f029b654ac_37.lead = .yes ∧
      e.subject check_03f029b654ac_37.lead = .yes ∧ frameMatches check_03f029b654ac_37 e = .yes ∧ e.excepted = .no ∧
      found check_03f029b654ac_37 e true = true ∧ found check_03f029b654ac_37 e false = false :=
  support_iff check_03f029b654ac_37 e
example : tests check_03f029b654ac_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第九条（节选）　自治州人民政府应当制定全州城镇管理目标，州住房和城乡建设主管部门负责指导协调全州城镇管理工作,并对实施情况进行监督考核。
主语或事项与履行记录
-/
def check_0a398d4df8c8_9 : Rule :=
  ⟨"自治州人民政府", .subject, "应当制定全州城镇管理目标，州住房和城乡建设主管部门负责指导协调全州城镇管理工作,并对实施情况进行监督考核"⟩
theorem rule_0a398d4df8c8_9 (e : Evidence) :
    review check_0a398d4df8c8_9 e = .supports ↔ e.scope check_0a398d4df8c8_9.lead = .yes ∧
      e.subject check_0a398d4df8c8_9.lead = .yes ∧ frameMatches check_0a398d4df8c8_9 e = .yes ∧ e.excepted = .no ∧
      found check_0a398d4df8c8_9 e true = true ∧ found check_0a398d4df8c8_9 e false = false :=
  support_iff check_0a398d4df8c8_9 e
example : tests check_0a398d4df8c8_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
