import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第六十九条（节选）　国家机关、社会团体、企事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、本省地方性法规相抵触的，或者与本市其他地方性法规不协调的，或者与现实情况不适应的，可以向常务委员会法制工作机构提出修改或者废止的意见和建议。
条件授权分支核对
-/
def check_b2cfa1cf6481_69 : Rule := ⟨"国家机关、社会团体、企事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、本省地方性法规相抵触的，或者与本市其他地方性法规不协调的，或者与现实情况不适应的", .caseFact, "", .permission, "向常务委员会法制工作机构提出修改或者废止的意见和建议"⟩
theorem rule_b2cfa1cf6481_69 (e : Evidence) :
    favorable (review check_b2cfa1cf6481_69 e) ↔ supported check_b2cfa1cf6481_69 e :=
  review_iff check_b2cfa1cf6481_69 e
example : tests check_b2cfa1cf6481_69 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十二条（节选）　城市、镇总体规划在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会或者镇人民代表大会审议，审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_f83da281729f_12 : Rule := ⟨"城市、镇总体规划在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会或者镇人民代表大会审议，审议意见交由本级人民政府研究处理"⟩
theorem rule_f83da281729f_12 (e : Evidence) :
    favorable (review check_f83da281729f_12 e) ↔ supported check_f83da281729f_12 e :=
  review_iff check_f83da281729f_12 e
example : tests check_f83da281729f_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四十七条（节选）　建设项目开工前，建设单位应当按照城乡规划主管部门的规定，在施工现场设置建设项目工程规划许可公告牌。
事前履责分支核对
-/
def check_f83da281729f_47 : Rule := ⟨"建设项目开工前", .before, "建设单位", .duty, "按照城乡规划主管部门的规定，在施工现场设置建设项目工程规划许可公告牌"⟩
theorem rule_f83da281729f_47 (e : Evidence) :
    favorable (review check_f83da281729f_47 e) ↔ supported check_f83da281729f_47 e :=
  review_iff check_f83da281729f_47 e
example : tests check_f83da281729f_47 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第九条（节选）　自然资源、生态环境、林业和草原等其他行业规划涉及河道的，应当遵循河道自然规律，满足河道行洪安全和堤防安全。
条件履责分支核对
-/
def check_b1c99735ff53_9 : Rule := ⟨"自然资源、生态环境、林业和草原等其他行业规划涉及河道的", .caseFact, "", .duty, "遵循河道自然规律，满足河道行洪安全和堤防安全"⟩
theorem rule_b1c99735ff53_9 (e : Evidence) :
    favorable (review check_b1c99735ff53_9 e) ↔ supported check_b1c99735ff53_9 e :=
  review_iff check_b1c99735ff53_9 e
example : tests check_b1c99735ff53_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
