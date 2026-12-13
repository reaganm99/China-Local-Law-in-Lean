import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十四条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_2d7c3fc23df0_24 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_2d7c3fc23df0_24 (e : Evidence) :
    (review check_2d7c3fc23df0_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2d7c3fc23df0_24.exception = .yes) ∧
    (review check_2d7c3fc23df0_24 e = ordinary check_2d7c3fc23df0_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2d7c3fc23df0_24.exception = .no ∧ e.happened check_2d7c3fc23df0_24.action = .yes) :=
  ⟨exception_iff check_2d7c3fc23df0_24 e, main_iff check_2d7c3fc23df0_24 e⟩
example : tests check_2d7c3fc23df0_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第七条（节选）　政府采购信息应当在省人民政府财政部门指定的政府采购信息发布媒体上及时向社会公开发布，但涉及国家秘密或者商业秘密的除外。
义务事项明示除外核对
-/
def check_fcd4a79e07d1_7 : Rule :=
  ⟨"政府采购信息", .duty, "在省人民政府财政部门指定的政府采购信息发布媒体上及时向社会公开发布", "涉及国家秘密或者商业秘密的"⟩
theorem rule_fcd4a79e07d1_7 (e : Evidence) :
    (review check_fcd4a79e07d1_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fcd4a79e07d1_7.exception = .yes) ∧
    (review check_fcd4a79e07d1_7 e = ordinary check_fcd4a79e07d1_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fcd4a79e07d1_7.exception = .no ∧ e.happened check_fcd4a79e07d1_7.action = .yes) :=
  ⟨exception_iff check_fcd4a79e07d1_7 e, main_iff check_fcd4a79e07d1_7 e⟩
example : tests check_fcd4a79e07d1_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十三条（节选）　执收的政府非税收入应当直接缴入国库或者通过财政汇缴结算账户划转国库，但按照国家和本省有关规定缴入财政专户的除外。
义务事项明示除外核对
-/
def check_0c926f0b3f59_13 : Rule :=
  ⟨"执收的政府非税收入", .duty, "直接缴入国库或者通过财政汇缴结算账户划转国库", "按照国家和本省有关规定缴入财政专户的"⟩
theorem rule_0c926f0b3f59_13 (e : Evidence) :
    (review check_0c926f0b3f59_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0c926f0b3f59_13.exception = .yes) ∧
    (review check_0c926f0b3f59_13 e = ordinary check_0c926f0b3f59_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0c926f0b3f59_13.exception = .no ∧ e.happened check_0c926f0b3f59_13.action = .yes) :=
  ⟨exception_iff check_0c926f0b3f59_13 e, main_iff check_0c926f0b3f59_13 e⟩
example : tests check_0c926f0b3f59_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十三条（节选）　执收单位不得以任何形式将政府非税收入资金直接上缴上级单位或者拨付下级单位，但国家和省人民政府财政部门另有规定的除外。
禁止事项明示除外核对
-/
def check_0c926f0b3f59_23 : Rule :=
  ⟨"执收单位", .ban, "以任何形式将政府非税收入资金直接上缴上级单位或者拨付下级单位", "国家和省人民政府财政部门另有规定的"⟩
theorem rule_0c926f0b3f59_23 (e : Evidence) :
    (review check_0c926f0b3f59_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0c926f0b3f59_23.exception = .yes) ∧
    (review check_0c926f0b3f59_23 e = ordinary check_0c926f0b3f59_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0c926f0b3f59_23.exception = .no ∧ e.happened check_0c926f0b3f59_23.action = .yes) :=
  ⟨exception_iff check_0c926f0b3f59_23 e, main_iff check_0c926f0b3f59_23 e⟩
example : tests check_0c926f0b3f59_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十一条（节选）　除科学研究活动外，禁止任何人进入自然保护区的核心区。
禁止事项明示除外核对
-/
def check_91fccf5c65b4_31 : Rule :=
  ⟨"", .ban, "任何人进入自然保护区的核心区", "科学研究活动"⟩
theorem rule_91fccf5c65b4_31 (e : Evidence) :
    (review check_91fccf5c65b4_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_91fccf5c65b4_31.exception = .yes) ∧
    (review check_91fccf5c65b4_31 e = ordinary check_91fccf5c65b4_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_91fccf5c65b4_31.exception = .no ∧ e.happened check_91fccf5c65b4_31.action = .yes) :=
  ⟨exception_iff check_91fccf5c65b4_31 e, main_iff check_91fccf5c65b4_31 e⟩
example : tests check_91fccf5c65b4_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
