import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十五条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见，形成新的法规草案建议修改稿。
事后履责分支核对
-/
def check_fa6f03e0910b_35 : Rule := ⟨"常务委员会会议第一次审议地方性法规案后", .after, "有关委员会", .duty, "研究并整理常务委员会组成人员的审议意见，形成新的法规草案建议修改稿"⟩
theorem rule_fa6f03e0910b_35 (e : Evidence) :
    favorable (review check_fa6f03e0910b_35 e) ↔ supported check_fa6f03e0910b_35 e :=
  review_iff check_fa6f03e0910b_35 e
example : tests check_fa6f03e0910b_35 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第二十七条（节选）　从事车辆清洗、维修经营活动的，应当具备符合规范要求的经营场所和污水、污泥、废油处理设施，防止污水、废油外流，保持周围环境整洁。
条件履责分支核对
-/
def check_8ddda9670c42_27 : Rule := ⟨"从事车辆清洗、维修经营活动的", .caseFact, "", .duty, "具备符合规范要求的经营场所和污水、污泥、废油处理设施，防止污水、废油外流，保持周围环境整洁"⟩
theorem rule_8ddda9670c42_27 (e : Evidence) :
    favorable (review check_8ddda9670c42_27 e) ↔ supported check_8ddda9670c42_27 e :=
  review_iff check_8ddda9670c42_27 e
example : tests check_8ddda9670c42_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
