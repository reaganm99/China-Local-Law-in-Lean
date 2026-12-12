import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_6debdb6cee23_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_6debdb6cee23_41 (e : Evidence) :
    favorable (review check_6debdb6cee23_41 e) ↔ supported check_6debdb6cee23_41 e :=
  review_iff check_6debdb6cee23_41 e
example : tests check_6debdb6cee23_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_6debdb6cee23_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6debdb6cee23_51 (e : Evidence) :
    favorable (review check_6debdb6cee23_51 e) ↔ supported check_6debdb6cee23_51 e :=
  review_iff check_6debdb6cee23_51 e
example : tests check_6debdb6cee23_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六十七条（节选）　省人民代表大会常务委员会会议审议报请批准的地方性法规时，市人民代表大会常务委员会应当派员参加，听取意见，回答询问。
当时履责分支核对
-/
def check_6debdb6cee23_67 : Rule := ⟨"省人民代表大会常务委员会会议审议报请批准的地方性法规时", .atEvent, "市人民代表大会常务委员会", .duty, "派员参加，听取意见，回答询问"⟩
theorem rule_6debdb6cee23_67 (e : Evidence) :
    favorable (review check_6debdb6cee23_67 e) ↔ supported check_6debdb6cee23_67 e :=
  review_iff check_6debdb6cee23_67 e
example : tests check_6debdb6cee23_67 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十五条（节选）　地下管线工程覆土前，建设单位应当委托具备资质的工程测量单位进行竣工测量，将竣工测量成果提交地下管线所在地县级以上人民政府城乡规划主管部门申请规划核实，并提交城建档案管理机构进行地下管线综合管理系统更新。
事前履责分支核对
-/
def check_5791222809b9_15 : Rule := ⟨"地下管线工程覆土前", .before, "建设单位", .duty, "委托具备资质的工程测量单位进行竣工测量，将竣工测量成果提交地下管线所在地县级以上人民政府城乡规划主管部门申请规划核实，并提交城建档案管理机构进行地下管线综合管理系统更新"⟩
theorem rule_5791222809b9_15 (e : Evidence) :
    favorable (review check_5791222809b9_15 e) ↔ supported check_5791222809b9_15 e :=
  review_iff check_5791222809b9_15 e
example : tests check_5791222809b9_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
