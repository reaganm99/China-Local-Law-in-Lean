import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十六条（节选）　市、县（市、区）人民政府规划建设公共停车场时，应当为电动汽车等新能源车辆的普及和推广提供便利，设置新能源车辆充电设施，与主体工程同步规划、建设、验收并投入使用。
当时履责分支核对
-/
def check_d8bfaac483b1_16 : Rule := ⟨"市、县（市、区）人民政府规划建设公共停车场时", .atEvent, "", .duty, "为电动汽车等新能源车辆的普及和推广提供便利，设置新能源车辆充电设施，与主体工程同步规划、建设、验收并投入使用"⟩
theorem rule_d8bfaac483b1_16 (e : Evidence) :
    favorable (review check_d8bfaac483b1_16 e) ↔ supported check_d8bfaac483b1_16 e :=
  review_iff check_d8bfaac483b1_16 e
example : tests check_d8bfaac483b1_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二十八条（节选）　发生自然灾害或者突发事件等致使树木危及人身财产和公共设施安全的，有关单位和个人可以先行采取修剪、移植、砍伐树木或者临时占用城市绿化用地等措施，并及时报告城市绿化行政主管部门和城市绿化养护管理责任人。
条件授权分支核对
-/
def check_b254d3e25eaa_28 : Rule := ⟨"发生自然灾害或者突发事件等致使树木危及人身财产和公共设施安全的", .caseFact, "有关单位和个人", .permission, "先行采取修剪、移植、砍伐树木或者临时占用城市绿化用地等措施，并及时报告城市绿化行政主管部门和城市绿化养护管理责任人"⟩
theorem rule_b254d3e25eaa_28 (e : Evidence) :
    favorable (review check_b254d3e25eaa_28 e) ↔ supported check_b254d3e25eaa_28 e :=
  review_iff check_b254d3e25eaa_28 e
example : tests check_b254d3e25eaa_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十条（节选）　起草单位在起草地方性法规草案时，应当深入调查研究，广泛听取各方面的意见。
当时履责分支核对
-/
def check_a34a827487c2_20 : Rule := ⟨"起草单位在起草地方性法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见"⟩
theorem rule_a34a827487c2_20 (e : Evidence) :
    favorable (review check_a34a827487c2_20 e) ↔ supported check_a34a827487c2_20 e :=
  review_iff check_a34a827487c2_20 e
example : tests check_a34a827487c2_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十三条（节选）　向市人民代表大会及其常务委员会提请审议法规案的机关，在提请审议前，应当对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好论证工作。
事前履责分支核对
-/
def check_a34a827487c2_23 : Rule := ⟨"向市人民代表大会及其常务委员会提请审议法规案的机关，在提请审议前", .before, "", .duty, "对法规草案中有关执法主体的职责和权限划分等问题做好协调工作，对与部门规章、自治区人民政府规章不一致的规定等重大问题做好论证工作"⟩
theorem rule_a34a827487c2_23 (e : Evidence) :
    favorable (review check_a34a827487c2_23 e) ↔ supported check_a34a827487c2_23 e :=
  review_iff check_a34a827487c2_23 e
example : tests check_a34a827487c2_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十条（节选）　向常务委员会提出的法规案，先交有关的专门委员会审议的，有关的专门委员会应当在交办之日起三个月内完成审议，并提出报告。
条件履责分支核对
-/
def check_a34a827487c2_40 : Rule := ⟨"向常务委员会提出的法规案，先交有关的专门委员会审议的", .caseFact, "有关的专门委员会", .duty, "在交办之日起三个月内完成审议，并提出报告"⟩
theorem rule_a34a827487c2_40 (e : Evidence) :
    favorable (review check_a34a827487c2_40 e) ↔ supported check_a34a827487c2_40 e :=
  review_iff check_a34a827487c2_40 e
example : tests check_a34a827487c2_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_a34a827487c2_43 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a34a827487c2_43 (e : Evidence) :
    favorable (review check_a34a827487c2_43 e) ↔ supported check_a34a827487c2_43 e :=
  review_iff check_a34a827487c2_43 e
example : tests check_a34a827487c2_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a34a827487c2_49 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a34a827487c2_49 (e : Evidence) :
    favorable (review check_a34a827487c2_49 e) ↔ supported check_a34a827487c2_49 e :=
  review_iff check_a34a827487c2_49 e
example : tests check_a34a827487c2_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
