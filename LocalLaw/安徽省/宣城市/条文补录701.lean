import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第十四条（节选）　任何组织或者个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_e9ff96859dd0_14 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_e9ff96859dd0_14 (xs : List Entry) :
    review check_e9ff96859dd0_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9ff96859dd0_14 x :=
  witness _ _
example : tests check_e9ff96859dd0_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好养犬管理相关工作。
乡镇和街道职责
-/
def check_0785eb40962d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好养犬管理相关工作", false⟩
theorem rule_0785eb40962d_5 (xs : List Entry) :
    review check_0785eb40962d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0785eb40962d_5 x :=
  witness _ _
example : tests check_0785eb40962d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第五条（节选）　居（村）民委员会应当协助乡（镇）人民政府、街道办事处做好城市管理工作，及时报告本区域内城市管理中存在的问题。
村居委员会职责
-/
def check_48202f8019e7_5 : Rule := ⟨.committees, "居（村）民委员会", "协助乡（镇）人民政府、街道办事处做好城市管理工作，及时报告本区域内城市管理中存在的问题", false⟩
theorem rule_48202f8019e7_5 (xs : List Entry) :
    review check_48202f8019e7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48202f8019e7_5 x :=
  witness _ _
example : tests check_48202f8019e7_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第十六条（节选）　任何单位和个人不得损坏、盗取设在城市道路上的井（箱）盖、沟盖、管线、消火栓等城市道路附属设施。
普遍禁止
-/
def check_48202f8019e7_16 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、盗取设在城市道路上的井（箱）盖、沟盖、管线、消火栓等城市道路附属设施", true⟩
theorem rule_48202f8019e7_16 (xs : List Entry) :
    review check_48202f8019e7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48202f8019e7_16 x :=
  witness _ _
example : tests check_48202f8019e7_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十八条（节选）　各级人民政府和相关部门应当通过多种形式，开展依法养犬、文明养犬、防治狂犬病和人与动物和谐相处的宣传教育。
各级职责
-/
def check_48202f8019e7_38 : Rule := ⟨.localLevels, "各级人民政府和相关部门", "通过多种形式，开展依法养犬、文明养犬、防治狂犬病和人与动物和谐相处的宣传教育", false⟩
theorem rule_48202f8019e7_38 (xs : List Entry) :
    review check_48202f8019e7_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48202f8019e7_38 x :=
  witness _ _
example : tests check_48202f8019e7_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十六条（节选）　任何单位和个人不得擅自在风景区内采伐林木、采挖苗木及药材。
普遍禁止
-/
def check_44669932dc69_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在风景区内采伐林木、采挖苗木及药材", true⟩
theorem rule_44669932dc69_16 (xs : List Entry) :
    review check_44669932dc69_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44669932dc69_16 x :=
  witness _ _
example : tests check_44669932dc69_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当履行属地管理职责，负责做好本辖区民宿促进和管理的相关工作。
乡镇和街道职责
-/
def check_ceaa559ef4f6_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行属地管理职责，负责做好本辖区民宿促进和管理的相关工作", false⟩
theorem rule_ceaa559ef4f6_5 (xs : List Entry) :
    review check_ceaa559ef4f6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ceaa559ef4f6_5 x :=
  witness _ _
example : tests check_ceaa559ef4f6_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文节选
第九条（节选）　乡镇人民政府和街道办事处应当将烟花爆竹燃放安全管理纳入基层社会治理工作，加强组织协调和监督指导。
乡镇和街道职责
-/
def check_28623019e2ca_9 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "将烟花爆竹燃放安全管理纳入基层社会治理工作，加强组织协调和监督指导", false⟩
theorem rule_28623019e2ca_9 (xs : List Entry) :
    review check_28623019e2ca_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28623019e2ca_9 x :=
  witness _ _
example : tests check_28623019e2ca_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好本辖区电梯安全管理相关工作，及时协调处理电梯安全管理中出现的矛盾和纠纷，组织和协调业主委员会等筹措电梯改造、修理、更新等资金。
乡镇和街道职责
-/
def check_4bb4480c8135_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好本辖区电梯安全管理相关工作，及时协调处理电梯安全管理中出现的矛盾和纠纷，组织和协调业主委员会等筹措电梯改造、修理、更新等资金", false⟩
theorem rule_4bb4480c8135_3 (xs : List Entry) :
    review check_4bb4480c8135_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bb4480c8135_3 x :=
  witness _ _
example : tests check_4bb4480c8135_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
