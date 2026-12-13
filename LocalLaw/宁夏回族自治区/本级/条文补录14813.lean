import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十一条（节选）　刑事被害人获得救助后，办案机关发现犯罪嫌疑人、被告人或者其他赔偿义务人有能力履行民事赔偿义务的，应当依法向其追偿。
条件履责分支核对
-/
def check_9a9de5683408_11 : Rule := ⟨"刑事被害人获得救助后，办案机关发现犯罪嫌疑人、被告人或者其他赔偿义务人有能力履行民事赔偿义务的", .caseFact, "", .duty, "依法向其追偿"⟩
theorem rule_9a9de5683408_11 (e : Evidence) :
    favorable (review check_9a9de5683408_11 e) ↔ supported check_9a9de5683408_11 e :=
  review_iff check_9a9de5683408_11 e
example : tests check_9a9de5683408_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十九条（节选）　见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚的，可以取消其相关待遇。
条件授权分支核对
-/
def check_d13b2347e786_39 : Rule := ⟨"见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚的", .caseFact, "", .permission, "取消其相关待遇"⟩
theorem rule_d13b2347e786_39 (e : Evidence) :
    favorable (review check_d13b2347e786_39 e) ↔ supported check_d13b2347e786_39 e :=
  review_iff check_d13b2347e786_39 e
example : tests check_d13b2347e786_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
