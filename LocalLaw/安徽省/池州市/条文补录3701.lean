import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_1f3ec6511c3a_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_1f3ec6511c3a_6 (e : Evidence) :
    favorable (review check_1f3ec6511c3a_6 e) ↔ supported check_1f3ec6511c3a_6 e :=
  review_iff check_1f3ec6511c3a_6 e
example : tests check_1f3ec6511c3a_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第二十七条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_1f3ec6511c3a_27 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_1f3ec6511c3a_27 (e : Evidence) :
    favorable (review check_1f3ec6511c3a_27 e) ↔ supported check_1f3ec6511c3a_27 e :=
  review_iff check_1f3ec6511c3a_27 e
example : tests check_1f3ec6511c3a_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十六条（节选）　有关部门发现承诺人故意隐瞒真实情况，提供虚假承诺的，应当依法处理。
条件履责分支核对
-/
def check_61756dabb70e_16 : Rule := ⟨"有关部门发现承诺人故意隐瞒真实情况，提供虚假承诺的", .caseFact, "", .duty, "依法处理"⟩
theorem rule_61756dabb70e_16 (e : Evidence) :
    favorable (review check_61756dabb70e_16 e) ↔ supported check_61756dabb70e_16 e :=
  review_iff check_61756dabb70e_16 e
example : tests check_61756dabb70e_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第十五条（节选）　住宅电梯使用年限超过十五年且运行故障率高，需要继续使用的，使用单位应当委托检验、检测机构按照安全技术规范的要求开展安全评估，并根据评估结论确定是否继续使用或者进行修理、改造、更新。
条件履责分支核对
-/
def check_2f5904455293_15 : Rule := ⟨"住宅电梯使用年限超过十五年且运行故障率高，需要继续使用的", .caseFact, "使用单位", .duty, "委托检验、检测机构按照安全技术规范的要求开展安全评估，并根据评估结论确定是否继续使用或者进行修理、改造、更新"⟩
theorem rule_2f5904455293_15 (e : Evidence) :
    favorable (review check_2f5904455293_15 e) ↔ supported check_2f5904455293_15 e :=
  review_iff check_2f5904455293_15 e
example : tests check_2f5904455293_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第十九条（节选）　住宅电梯保修期满后的改造、更新和大修、中修等费用，有物业专项维修资金的，可以按照规定申请使用；
条件授权分支核对
-/
def check_2f5904455293_19 : Rule := ⟨"住宅电梯保修期满后的改造、更新和大修、中修等费用，有物业专项维修资金的", .caseFact, "", .permission, "按照规定申请使用"⟩
theorem rule_2f5904455293_19 (e : Evidence) :
    favorable (review check_2f5904455293_19 e) ↔ supported check_2f5904455293_19 e :=
  review_iff check_2f5904455293_19 e
example : tests check_2f5904455293_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第十四条（节选）　公共资源交易项目涉及木质制品以及木制包装材料的，项目采购单位应当将本条例第十一条、第十二条、第十三条的规定列入招标文件、采购合同。
条件履责分支核对
-/
def check_18ad8f5e61a1_14 : Rule := ⟨"公共资源交易项目涉及木质制品以及木制包装材料的", .caseFact, "项目采购单位", .duty, "将本条例第十一条、第十二条、第十三条的规定列入招标文件、采购合同"⟩
theorem rule_18ad8f5e61a1_14 (e : Evidence) :
    favorable (review check_18ad8f5e61a1_14 e) ↔ supported check_18ad8f5e61a1_14 e :=
  review_iff check_18ad8f5e61a1_14 e
example : tests check_18ad8f5e61a1_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
