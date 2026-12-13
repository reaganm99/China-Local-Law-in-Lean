import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_f247cf0f2efd_20 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_f247cf0f2efd_20 (e : Evidence) :
    (review check_f247cf0f2efd_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f247cf0f2efd_20.exception = .yes) ∧
    (review check_f247cf0f2efd_20 e = ordinary check_f247cf0f2efd_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f247cf0f2efd_20.exception = .no ∧ e.happened check_f247cf0f2efd_20.action = .yes) :=
  ⟨exception_iff check_f247cf0f2efd_20 e, main_iff check_f247cf0f2efd_20 e⟩
example : tests check_f247cf0f2efd_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十八条（节选）　除国家建设或者公益事业需要外，不得填埋山塘。
禁止事项明示除外核对
-/
def check_85db4955626b_28 : Rule :=
  ⟨"", .ban, "填埋山塘", "国家建设或者公益事业需要"⟩
theorem rule_85db4955626b_28 (e : Evidence) :
    (review check_85db4955626b_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_85db4955626b_28.exception = .yes) ∧
    (review check_85db4955626b_28 e = ordinary check_85db4955626b_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_85db4955626b_28.exception = .no ∧ e.happened check_85db4955626b_28.action = .yes) :=
  ⟨exception_iff check_85db4955626b_28 e, main_iff check_85db4955626b_28 e⟩
example : tests check_85db4955626b_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第九条（节选）　除确需的建设用地依照本条例规定经批准使用的外，不得以出让、行政划拨等方式处置保护区内的土地。
禁止事项明示除外核对
-/
def check_74947b0dd3d5_9 : Rule :=
  ⟨"", .ban, "以出让、行政划拨等方式处置保护区内的土地", "确需的建设用地依照本条例规定经批准使用的"⟩
theorem rule_74947b0dd3d5_9 (e : Evidence) :
    (review check_74947b0dd3d5_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_74947b0dd3d5_9.exception = .yes) ∧
    (review check_74947b0dd3d5_9 e = ordinary check_74947b0dd3d5_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_74947b0dd3d5_9.exception = .no ∧ e.happened check_74947b0dd3d5_9.action = .yes) :=
  ⟨exception_iff check_74947b0dd3d5_9 e, main_iff check_74947b0dd3d5_9 e⟩
example : tests check_74947b0dd3d5_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第三十六条（节选）　禁止在湖区自然保护区人工种植、施肥培育芦苇，但为生态保护和修复需要种植的除外。
禁止事项明示除外核对
-/
def check_d5d34d1941fb_36 : Rule :=
  ⟨"", .ban, "在湖区自然保护区人工种植、施肥培育芦苇", "为生态保护和修复需要种植的"⟩
theorem rule_d5d34d1941fb_36 (e : Evidence) :
    (review check_d5d34d1941fb_36 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d5d34d1941fb_36.exception = .yes) ∧
    (review check_d5d34d1941fb_36 e = ordinary check_d5d34d1941fb_36.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d5d34d1941fb_36.exception = .no ∧ e.happened check_d5d34d1941fb_36.action = .yes) :=
  ⟨exception_iff check_d5d34d1941fb_36 e, main_iff check_d5d34d1941fb_36 e⟩
example : tests check_d5d34d1941fb_36 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
