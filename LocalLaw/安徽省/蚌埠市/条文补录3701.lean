import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第七条（节选）　由市政府法制工作机构或者市政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作委员会应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_8ec3d3110e81_7 : Rule := ⟨"由市政府法制工作机构或者市政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作委员会", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_8ec3d3110e81_7 (e : Evidence) :
    favorable (review check_8ec3d3110e81_7 e) ↔ supported check_8ec3d3110e81_7 e :=
  review_iff check_8ec3d3110e81_7 e
example : tests check_8ec3d3110e81_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第三十三条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_8ec3d3110e81_33 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_8ec3d3110e81_33 (e : Evidence) :
    favorable (review check_8ec3d3110e81_33 e) ↔ supported check_8ec3d3110e81_33 e :=
  review_iff check_8ec3d3110e81_33 e
example : tests check_8ec3d3110e81_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十六条（节选）　有关行政管理部门发现城市管理行政执法部门不履行法定职责的，城市管理行政执法部门发现有关行政管理部门不履行法定职责或者不提供协助的，可以直接向其提出书面建议，或者报请其上级主管部门、同级人民政府处理。
条件授权分支核对
-/
def check_4f39c0c07268_26 : Rule := ⟨"有关行政管理部门发现城市管理行政执法部门不履行法定职责的，城市管理行政执法部门发现有关行政管理部门不履行法定职责或者不提供协助的", .caseFact, "", .permission, "直接向其提出书面建议，或者报请其上级主管部门、同级人民政府处理"⟩
theorem rule_4f39c0c07268_26 (e : Evidence) :
    favorable (review check_4f39c0c07268_26 e) ↔ supported check_4f39c0c07268_26 e :=
  review_iff check_4f39c0c07268_26 e
example : tests check_4f39c0c07268_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十四条（节选）　符合文化产业、旅游业发展专项资金支持方向的，在申报文化产业、旅游业发展专项资金时，市、县、区人民政府文化行政主管部门应当予以支持。
当时履责分支核对
-/
def check_c1217b4f2188_24 : Rule := ⟨"符合文化产业、旅游业发展专项资金支持方向的，在申报文化产业、旅游业发展专项资金时", .atEvent, "市、县、区人民政府文化行政主管部门", .duty, "予以支持"⟩
theorem rule_c1217b4f2188_24 (e : Evidence) :
    favorable (review check_c1217b4f2188_24 e) ↔ supported check_c1217b4f2188_24 e :=
  review_iff check_c1217b4f2188_24 e
example : tests check_c1217b4f2188_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第十一条（节选）　对电梯进行改造的，应当更换电梯产品铭牌，承担电梯制造单位的义务。
条件履责分支核对
-/
def check_ec22b26bd359_11 : Rule := ⟨"对电梯进行改造的", .caseFact, "", .duty, "更换电梯产品铭牌，承担电梯制造单位的义务"⟩
theorem rule_ec22b26bd359_11 (e : Evidence) :
    favorable (review check_ec22b26bd359_11 e) ↔ supported check_ec22b26bd359_11 e :=
  review_iff check_ec22b26bd359_11 e
example : tests check_ec22b26bd359_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
