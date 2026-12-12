import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第四十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_27c17fb32b75_46 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_27c17fb32b75_46 (e : Evidence) :
    favorable (review check_27c17fb32b75_46 e) ↔ supported check_27c17fb32b75_46 e :=
  review_iff check_27c17fb32b75_46 e
example : tests check_27c17fb32b75_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_27c17fb32b75_55 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_27c17fb32b75_55 (e : Evidence) :
    favorable (review check_27c17fb32b75_55 e) ↔ supported check_27c17fb32b75_55 e :=
  review_iff check_27c17fb32b75_55 e
example : tests check_27c17fb32b75_55 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十一条（节选）　因保护对象严重损毁、灭失，或者保护层级和类型发生变化，或者因情况发生重大变化需要调整、撤销的，市人民政府应当按照本条例第十九条和第二十条规定的程序及时更新调整，并向社会公布。
条件履责分支核对
-/
def check_05671ee0ffd9_21 : Rule := ⟨"因保护对象严重损毁、灭失，或者保护层级和类型发生变化，或者因情况发生重大变化需要调整、撤销的", .caseFact, "市人民政府", .duty, "按照本条例第十九条和第二十条规定的程序及时更新调整，并向社会公布"⟩
theorem rule_05671ee0ffd9_21 (e : Evidence) :
    favorable (review check_05671ee0ffd9_21 e) ↔ supported check_05671ee0ffd9_21 e :=
  review_iff check_05671ee0ffd9_21 e
example : tests check_05671ee0ffd9_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十四条（节选）　市、县（区）人民政府市容环境卫生行政主管部门以及有关行政执法机关查处违反本条例规定的行为时，可以扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理扣押的工具和物品。
当时授权分支核对
-/
def check_e4c724de63d9_44 : Rule := ⟨"市、县（区）人民政府市容环境卫生行政主管部门以及有关行政执法机关查处违反本条例规定的行为时", .atEvent, "", .permission, "扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理扣押的工具和物品"⟩
theorem rule_e4c724de63d9_44 (e : Evidence) :
    favorable (review check_e4c724de63d9_44 e) ↔ supported check_e4c724de63d9_44 e :=
  review_iff check_e4c724de63d9_44 e
example : tests check_e4c724de63d9_44 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
