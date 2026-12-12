import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_2b25cd94db11_36 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_2b25cd94db11_36 (e : Evidence) :
    favorable (review check_2b25cd94db11_36 e) ↔ supported check_2b25cd94db11_36 e :=
  review_iff check_2b25cd94db11_36 e
example : tests check_2b25cd94db11_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_2b25cd94db11_45 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_2b25cd94db11_45 (e : Evidence) :
    favorable (review check_2b25cd94db11_45 e) ↔ supported check_2b25cd94db11_45 e :=
  review_iff check_2b25cd94db11_45 e
example : tests check_2b25cd94db11_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十六条（节选）　市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规相抵触的，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；
条件授权分支核对
-/
def check_2b25cd94db11_56 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规相抵触的，或者存在其他合法性问题的", .caseFact, "", .permission, "向制定机关提出书面审查意见"⟩
theorem rule_2b25cd94db11_56 (e : Evidence) :
    favorable (review check_2b25cd94db11_56 e) ↔ supported check_2b25cd94db11_56 e :=
  review_iff check_2b25cd94db11_56 e
example : tests check_2b25cd94db11_56 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处根据相关职责做好辖区内集中式饮用水水源保护工作，加强隐患排查，发现存在环境问题的，应当及时处理或者向有关部门报告。
条件履责分支核对
-/
def check_8b097fe53623_4 : Rule := ⟨"乡（镇）人民政府、街道办事处根据相关职责做好辖区内集中式饮用水水源保护工作，加强隐患排查，发现存在环境问题的", .caseFact, "", .duty, "及时处理或者向有关部门报告"⟩
theorem rule_8b097fe53623_4 (e : Evidence) :
    favorable (review check_8b097fe53623_4 e) ↔ supported check_8b097fe53623_4 e :=
  review_iff check_8b097fe53623_4 e
example : tests check_8b097fe53623_4 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
