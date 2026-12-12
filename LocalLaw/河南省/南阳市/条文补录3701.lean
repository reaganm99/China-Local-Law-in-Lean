import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十六条（节选）　城乡规划用地调整造成居住人口增加的，自然资源和规划主管部门、教育主管部门应当对增加学生人数和所属区域的中小学校、幼儿园资源进行评估，根据需要增加预留教育用地。
条件履责分支核对
-/
def check_190ef75e96d2_16 : Rule := ⟨"城乡规划用地调整造成居住人口增加的", .caseFact, "自然资源和规划主管部门、教育主管部门", .duty, "对增加学生人数和所属区域的中小学校、幼儿园资源进行评估，根据需要增加预留教育用地"⟩
theorem rule_190ef75e96d2_16 (e : Evidence) :
    favorable (review check_190ef75e96d2_16 e) ↔ supported check_190ef75e96d2_16 e :=
  review_iff check_190ef75e96d2_16 e
example : tests check_190ef75e96d2_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十九条（节选）　建设项目配建中小学校、幼儿园的，市、县（市）自然资源和规划主管部门应当在拟定该地块的出让方案前征求教育主管部门意见，将配建中小学校、幼儿园的建设规模、建设标准、产权国有、建成后政府回购或者无偿移交等内容纳入出让方案，出让方案报市、县（市）人民政府批准后依法实施。
条件履责分支核对
-/
def check_190ef75e96d2_29 : Rule := ⟨"建设项目配建中小学校、幼儿园的", .caseFact, "市、县（市）自然资源和规划主管部门", .duty, "在拟定该地块的出让方案前征求教育主管部门意见，将配建中小学校、幼儿园的建设规模、建设标准、产权国有、建成后政府回购或者无偿移交等内容纳入出让方案，出让方案报市、县（市）人民政府批准后依法实施"⟩
theorem rule_190ef75e96d2_29 (e : Evidence) :
    favorable (review check_190ef75e96d2_29 e) ↔ supported check_190ef75e96d2_29 e :=
  review_iff check_190ef75e96d2_29 e
example : tests check_190ef75e96d2_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三十八条（节选）　城市管理综合执法部门及其执法人员违法行使职权，对自然人、法人或者非法人组织的合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_510eb21a9bfa_38 : Rule := ⟨"城市管理综合执法部门及其执法人员违法行使职权，对自然人、法人或者非法人组织的合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_510eb21a9bfa_38 (e : Evidence) :
    favorable (review check_510eb21a9bfa_38 e) ↔ supported check_510eb21a9bfa_38 e :=
  review_iff check_510eb21a9bfa_38 e
example : tests check_510eb21a9bfa_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十一条（节选）　在用重型汽车、船舶、非道路移动机械等未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
条件履责分支核对
-/
def check_3c1549533e0f_21 : Rule := ⟨"在用重型汽车、船舶、非道路移动机械等未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的排放控制系统，或者采取其他有效措施"⟩
theorem rule_3c1549533e0f_21 (e : Evidence) :
    favorable (review check_3c1549533e0f_21 e) ↔ supported check_3c1549533e0f_21 e :=
  review_iff check_3c1549533e0f_21 e
example : tests check_3c1549533e0f_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十七条（节选）　市、县（市、区）人民政府及有关部门、服务行业在推行智能化服务时，应当保留、完善人工服务等传统服务方式，为运用智能化服务技术有困难的社会群体提供便利。
当时履责分支核对
-/
def check_8f3d0a0a6e65_37 : Rule := ⟨"市、县（市、区）人民政府及有关部门、服务行业在推行智能化服务时", .atEvent, "", .duty, "保留、完善人工服务等传统服务方式，为运用智能化服务技术有困难的社会群体提供便利"⟩
theorem rule_8f3d0a0a6e65_37 (e : Evidence) :
    favorable (review check_8f3d0a0a6e65_37 e) ↔ supported check_8f3d0a0a6e65_37 e :=
  review_iff check_8f3d0a0a6e65_37 e
example : tests check_8f3d0a0a6e65_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
