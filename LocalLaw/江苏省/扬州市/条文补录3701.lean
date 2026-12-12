import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十二条（节选）　市、县（市、区）人民政府和有关部门对市场主体采取限产、停产等措施的，应当严格依照相关法律、法规实施，并根据具体情况采取相应举措，减少对市场主体生产经营活动的影响。
条件履责分支核对
-/
def check_e58a39aaac9d_22 : Rule := ⟨"市、县（市、区）人民政府和有关部门对市场主体采取限产、停产等措施的", .caseFact, "", .duty, "严格依照相关法律、法规实施，并根据具体情况采取相应举措，减少对市场主体生产经营活动的影响"⟩
theorem rule_e58a39aaac9d_22 (e : Evidence) :
    favorable (review check_e58a39aaac9d_22 e) ↔ supported check_e58a39aaac9d_22 e :=
  review_iff check_e58a39aaac9d_22 e
example : tests check_e58a39aaac9d_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第十五条（节选）　轿厢装修施工涉及电梯改造的，应当依照本条例第十四条的规定执行。
条件履责分支核对
-/
def check_a3a0b2eb69ac_15 : Rule := ⟨"轿厢装修施工涉及电梯改造的", .caseFact, "", .duty, "依照本条例第十四条的规定执行"⟩
theorem rule_a3a0b2eb69ac_15 (e : Evidence) :
    favorable (review check_a3a0b2eb69ac_15 e) ↔ supported check_a3a0b2eb69ac_15 e :=
  review_iff check_a3a0b2eb69ac_15 e
example : tests check_a3a0b2eb69ac_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十七条（节选）　不依法履行监护职责或者严重侵犯被监护的儿童合法权益的，人民法院可以根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格。
条件授权分支核对
-/
def check_f52c6c48e12c_27 : Rule := ⟨"不依法履行监护职责或者严重侵犯被监护的儿童合法权益的", .caseFact, "人民法院", .permission, "根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格"⟩
theorem rule_f52c6c48e12c_27 (e : Evidence) :
    favorable (review check_f52c6c48e12c_27 e) ↔ supported check_f52c6c48e12c_27 e :=
  review_iff check_f52c6c48e12c_27 e
example : tests check_f52c6c48e12c_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
