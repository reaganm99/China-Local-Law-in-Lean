import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第八条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_22728c35aecf_8 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_22728c35aecf_8 (e : Evidence) :
    favorable (review check_22728c35aecf_8 e) ↔ supported check_22728c35aecf_8 e :=
  review_iff check_22728c35aecf_8 e
example : tests check_22728c35aecf_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第三十二条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_22728c35aecf_32 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_22728c35aecf_32 (e : Evidence) :
    favorable (review check_22728c35aecf_32 e) ↔ supported check_22728c35aecf_32 e :=
  review_iff check_22728c35aecf_32 e
example : tests check_22728c35aecf_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第十七条（节选）　公共资源交易项目涉及木质制品以及木制包装材料的，项目采购单位应当将本条例第十四条、第十五条的规定列入招标文件、采购合同。
条件履责分支核对
-/
def check_664bf67f0ee1_17 : Rule := ⟨"公共资源交易项目涉及木质制品以及木制包装材料的", .caseFact, "项目采购单位", .duty, "将本条例第十四条、第十五条的规定列入招标文件、采购合同"⟩
theorem rule_664bf67f0ee1_17 (e : Evidence) :
    favorable (review check_664bf67f0ee1_17 e) ↔ supported check_664bf67f0ee1_17 e :=
  review_iff check_664bf67f0ee1_17 e
example : tests check_664bf67f0ee1_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
