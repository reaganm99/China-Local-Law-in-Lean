import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十八条（节选）　采伐林木应当依照《森林法》和《森林法实施条例》的规定申领林木采伐许可证，但农民采伐自留山上个人所有的薪炭林和自留地、房前屋后个人所有的零星林木除外。
义务事项明示除外核对
-/
def check_793c1186639c_38 : Rule :=
  ⟨"采伐林木", .duty, "依照《森林法》和《森林法实施条例》的规定申领林木采伐许可证", "农民采伐自留山上个人所有的薪炭林和自留地、房前屋后个人所有的零星林木"⟩
theorem rule_793c1186639c_38 (e : Evidence) :
    (review check_793c1186639c_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_793c1186639c_38.exception = .yes) ∧
    (review check_793c1186639c_38 e = ordinary check_793c1186639c_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_793c1186639c_38.exception = .no ∧ e.happened check_793c1186639c_38.action = .yes) :=
  ⟨exception_iff check_793c1186639c_38 e, main_iff check_793c1186639c_38 e⟩
example : tests check_793c1186639c_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十一条（节选）　税务机关依法实施税收检查前，应当告知被检查对象检查时间、需准备资料等，但预先通知有碍检查的除外。
义务事项明示除外核对
-/
def check_10edd4804f41_41 : Rule :=
  ⟨"税务机关依法实施税收检查前，", .duty, "告知被检查对象检查时间、需准备资料等", "预先通知有碍检查的"⟩
theorem rule_10edd4804f41_41 (e : Evidence) :
    (review check_10edd4804f41_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_10edd4804f41_41.exception = .yes) ∧
    (review check_10edd4804f41_41 e = ordinary check_10edd4804f41_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_10edd4804f41_41.exception = .no ∧ e.happened check_10edd4804f41_41.action = .yes) :=
  ⟨exception_iff check_10edd4804f41_41 e, main_iff check_10edd4804f41_41 e⟩
example : tests check_10edd4804f41_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十三条（节选）　按照姓名地址面交的快件，应当向快件收件人或者其委托的代收人当面送达，但是符合快递服务标准规定的自取情形除外。
义务事项明示除外核对
-/
def check_16f0dc247c9c_43 : Rule :=
  ⟨"按照姓名地址面交的快件，", .duty, "向快件收件人或者其委托的代收人当面送达", "符合快递服务标准规定的自取情形"⟩
theorem rule_16f0dc247c9c_43 (e : Evidence) :
    (review check_16f0dc247c9c_43 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_16f0dc247c9c_43.exception = .yes) ∧
    (review check_16f0dc247c9c_43 e = ordinary check_16f0dc247c9c_43.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_16f0dc247c9c_43.exception = .no ∧ e.happened check_16f0dc247c9c_43.action = .yes) :=
  ⟨exception_iff check_16f0dc247c9c_43 e, main_iff check_16f0dc247c9c_43 e⟩
example : tests check_16f0dc247c9c_43 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十六条（节选）　具备岸电使用条件的船舶靠泊港口、码头、水上服务区的，应当按照规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_9105903affcf_16 : Rule :=
  ⟨"具备岸电使用条件的船舶靠泊港口、码头、水上服务区的，", .duty, "按照规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_9105903affcf_16 (e : Evidence) :
    (review check_9105903affcf_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9105903affcf_16.exception = .yes) ∧
    (review check_9105903affcf_16 e = ordinary check_9105903affcf_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9105903affcf_16.exception = .no ∧ e.happened check_9105903affcf_16.action = .yes) :=
  ⟨exception_iff check_9105903affcf_16 e, main_iff check_9105903affcf_16 e⟩
example : tests check_9105903affcf_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
