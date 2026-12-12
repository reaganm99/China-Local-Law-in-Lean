import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十一条（节选）　国家机关、社会团体、企事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、省本级地方性法规相抵触的，或者与本市相关地方性法规不协调的，或者与现实情况不适应的，可以向常务委员会提出修改或者废止的意见和建议。
条件授权分支核对
-/
def check_d1e809aaf680_61 : Rule := ⟨"国家机关、社会团体、企事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、省本级地方性法规相抵触的，或者与本市相关地方性法规不协调的，或者与现实情况不适应的", .caseFact, "", .permission, "向常务委员会提出修改或者废止的意见和建议"⟩
theorem rule_d1e809aaf680_61 (e : Evidence) :
    favorable (review check_d1e809aaf680_61 e) ↔ supported check_d1e809aaf680_61 e :=
  review_iff check_d1e809aaf680_61 e
example : tests check_d1e809aaf680_61 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十九条（节选）　经审查，认为规章及规范性文件同宪法、法律、法规相抵触的，应当向制定机关提出书面审查意见或者建议；
条件履责分支核对
-/
def check_d1e809aaf680_69 : Rule := ⟨"经审查，认为规章及规范性文件同宪法、法律、法规相抵触的", .caseFact, "", .duty, "向制定机关提出书面审查意见或者建议"⟩
theorem rule_d1e809aaf680_69 (e : Evidence) :
    favorable (review check_d1e809aaf680_69 e) ↔ supported check_d1e809aaf680_69 e :=
  review_iff check_d1e809aaf680_69 e
example : tests check_d1e809aaf680_69 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十二条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出；
期间授权分支核对
-/
def check_b1cd00625b3f_22 : Rule := ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间", .during, "", .permission, "先向常务委员会提出"⟩
theorem rule_b1cd00625b3f_22 (e : Evidence) :
    favorable (review check_b1cd00625b3f_22 e) ↔ supported check_b1cd00625b3f_22 e :=
  review_iff check_b1cd00625b3f_22 e
example : tests check_b1cd00625b3f_22 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十九条（节选）　常务委员会分组会议对议案或者有关的报告进行审议时，市人民政府或者有关部门、市监察委员会、市中级人民法院、市人民检察院应当派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_b1cd00625b3f_39 : Rule := ⟨"常务委员会分组会议对议案或者有关的报告进行审议时", .atEvent, "市人民政府或者有关部门、市监察委员会、市中级人民法院、市人民检察院", .duty, "派有关负责人到会，听取意见，回答询问"⟩
theorem rule_b1cd00625b3f_39 (e : Evidence) :
    favorable (review check_b1cd00625b3f_39 e) ↔ supported check_b1cd00625b3f_39 e :=
  review_iff check_b1cd00625b3f_39 e
example : tests check_b1cd00625b3f_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十二条（节选）　城市道路和公共场地维修养护，园林绿化和供水、排水、供电、供气等公共设施维修产生废弃物的，作业单位应当及时清除。
条件履责分支核对
-/
def check_0667f4dd3dec_22 : Rule := ⟨"城市道路和公共场地维修养护，园林绿化和供水、排水、供电、供气等公共设施维修产生废弃物的", .caseFact, "作业单位", .duty, "及时清除"⟩
theorem rule_0667f4dd3dec_22 (e : Evidence) :
    favorable (review check_0667f4dd3dec_22 e) ↔ supported check_0667f4dd3dec_22 e :=
  review_iff check_0667f4dd3dec_22 e
example : tests check_0667f4dd3dec_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
