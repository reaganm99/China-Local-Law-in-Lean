import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十二条（节选）　市、县级人民政府城乡规划主管部门依法对养老服务设施配套建设是否符合规划条件予以核实，未经核实或者经核实不符合规划条件的，建设单位不得组织竣工验收。
条件禁令分支核对
-/
def check_43f60a68e5f4_12 : Rule := ⟨"市、县级人民政府城乡规划主管部门依法对养老服务设施配套建设是否符合规划条件予以核实，未经核实或者经核实不符合规划条件的", .caseFact, "建设单位", .ban, "组织竣工验收"⟩
theorem rule_43f60a68e5f4_12 (e : Evidence) :
    favorable (review check_43f60a68e5f4_12 e) ↔ supported check_43f60a68e5f4_12 e :=
  review_iff check_43f60a68e5f4_12 e
example : tests check_43f60a68e5f4_12 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十条（节选）　已审批的相关规划和重大建设项目布局，内容有重大调整的，应当重新依法开展水资源论证。
条件履责分支核对
-/
def check_c03a27a1bde6_10 : Rule := ⟨"已审批的相关规划和重大建设项目布局，内容有重大调整的", .caseFact, "", .duty, "重新依法开展水资源论证"⟩
theorem rule_c03a27a1bde6_10 (e : Evidence) :
    favorable (review check_c03a27a1bde6_10 e) ↔ supported check_c03a27a1bde6_10 e :=
  review_iff check_c03a27a1bde6_10 e
example : tests check_c03a27a1bde6_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四十二条（节选）　用户需要改变用水性质、更名、转户以及中止或者终止用水的，应当到供水单位办理相关手续，结清所欠水费等费用。
条件履责分支核对
-/
def check_08883c70dd4b_42 : Rule := ⟨"用户需要改变用水性质、更名、转户以及中止或者终止用水的", .caseFact, "", .duty, "到供水单位办理相关手续，结清所欠水费等费用"⟩
theorem rule_08883c70dd4b_42 (e : Evidence) :
    favorable (review check_08883c70dd4b_42 e) ↔ supported check_08883c70dd4b_42 e :=
  review_iff check_08883c70dd4b_42 e
example : tests check_08883c70dd4b_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十八条（节选）　经批准临时占用公共场地、城市道路举办文化、体育、公益或者商业活动的，应当设置临时环境卫生设施，在活动结束后及时清除临时设施和废弃物。
条件履责分支核对
-/
def check_9967c2792ecc_28 : Rule := ⟨"经批准临时占用公共场地、城市道路举办文化、体育、公益或者商业活动的", .caseFact, "", .duty, "设置临时环境卫生设施，在活动结束后及时清除临时设施和废弃物"⟩
theorem rule_9967c2792ecc_28 (e : Evidence) :
    favorable (review check_9967c2792ecc_28 e) ↔ supported check_9967c2792ecc_28 e :=
  review_iff check_9967c2792ecc_28 e
example : tests check_9967c2792ecc_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十九条（节选）　城镇公共供水单位的地下水热备水源，以及新建、改建、扩建项目用水单位年取用地下水一万立方米以上的，应当安装自动计量设施。
条件履责分支核对
-/
def check_3c866d3e024b_19 : Rule := ⟨"城镇公共供水单位的地下水热备水源，以及新建、改建、扩建项目用水单位年取用地下水一万立方米以上的", .caseFact, "", .duty, "安装自动计量设施"⟩
theorem rule_3c866d3e024b_19 (e : Evidence) :
    favorable (review check_3c866d3e024b_19 e) ↔ supported check_3c866d3e024b_19 e :=
  review_iff check_3c866d3e024b_19 e
example : tests check_3c866d3e024b_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
