import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十二条（节选）　县（市）人民政府负责组织实施本行政区域的城镇管理工作，履行下列职责：（一）组织协调本级人民政府各部门和镇人民政府、街道办事处落实城镇管理责任；（二）组织协调社会力量、社会资本有序参与城镇管理和服务；（三）组织开展本行政区域内城镇管理综合治理活动；（四）负责本行政区域内城镇管理工作的监督考核。
职责清单中适用项目的记录
-/
def check_925c3ed63582_12 : Rule :=
  ⟨"县（市）人民政府负责组织实施本行政区域的城镇管理工作，履行下列职责：", .role, ["组织协调本级人民政府各部门和镇人民政府、街道办事处落实城镇管理责任", "组织协调社会力量、社会资本有序参与城镇管理和服务", "组织开展本行政区域内城镇管理综合治理活动", "负责本行政区域内城镇管理工作的监督考核"]⟩
theorem rule_925c3ed63582_12 (e : Evidence) :
    confirmed check_925c3ed63582_12 e = true ↔ e.sameCase = true ∧ e.common check_925c3ed63582_12.head = .yes ∧
      (∃ s ∈ check_925c3ed63582_12.items, matched check_925c3ed63582_12 e s = true) ∧
      (requiresAll check_925c3ed63582_12.mode = true → ∀ s ∈ check_925c3ed63582_12.items, accounted check_925c3ed63582_12 e s = true) :=
  confirmed_iff check_925c3ed63582_12 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十三条（节选）　镇人民政府、街道办事处在城镇管理工作中履行下列职责：（一）负责落实辖区内城镇管理具体工作，协调处理城镇管理具体事务；（二）组织开展辖区内城镇管理日常和专项治理活动；（三）督促、指导居（村）民委员会开展城镇管理相关工作；（四）组织辖区内的单位参与城镇管理活动。
职责清单中适用项目的记录
-/
def check_925c3ed63582_13 : Rule :=
  ⟨"镇人民政府、街道办事处在城镇管理工作中履行下列职责：", .role, ["负责落实辖区内城镇管理具体工作，协调处理城镇管理具体事务", "组织开展辖区内城镇管理日常和专项治理活动", "督促、指导居（村）民委员会开展城镇管理相关工作", "组织辖区内的单位参与城镇管理活动"]⟩
theorem rule_925c3ed63582_13 (e : Evidence) :
    confirmed check_925c3ed63582_13 e = true ↔ e.sameCase = true ∧ e.common check_925c3ed63582_13.head = .yes ∧
      (∃ s ∈ check_925c3ed63582_13.items, matched check_925c3ed63582_13 e s = true) ∧
      (requiresAll check_925c3ed63582_13.mode = true → ∀ s ∈ check_925c3ed63582_13.items, accounted check_925c3ed63582_13 e s = true) :=
  confirmed_iff check_925c3ed63582_13 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十二条（节选）　城镇公共区域内禁止下列行为：（一）随地吐痰、便溺；（二）乱扔瓜果皮核、饮料罐、塑料瓶（袋）、口香糖、烟头、纸屑、包装物等废弃物；（三）在街道、树坑、绿篱、花坛、草坪、雨水井、沟渠等公共区域倾倒垃圾、渣土、污水、粪便及其他污物；（四）堆放、焚烧垃圾及其他物品；（五）张贴、喷涂、散发各类小广告；（六）其他影响环境卫生的行为。
列举禁令的行为命中
-/
def check_925c3ed63582_32 : Rule :=
  ⟨"城镇公共区域内禁止下列行为：", .prohibited, ["随地吐痰、便溺", "乱扔瓜果皮核、饮料罐、塑料瓶（袋）、口香糖、烟头、纸屑、包装物等废弃物", "在街道、树坑、绿篱、花坛、草坪、雨水井、沟渠等公共区域倾倒垃圾、渣土、污水、粪便及其他污物", "堆放、焚烧垃圾及其他物品", "张贴、喷涂、散发各类小广告", "其他影响环境卫生的行为"]⟩
theorem rule_925c3ed63582_32 (e : Evidence) :
    confirmed check_925c3ed63582_32 e = true ↔ e.sameCase = true ∧ e.common check_925c3ed63582_32.head = .yes ∧
      (∃ s ∈ check_925c3ed63582_32.items, matched check_925c3ed63582_32 e s = true) ∧
      (requiresAll check_925c3ed63582_32.mode = true → ∀ s ∈ check_925c3ed63582_32.items, accounted check_925c3ed63582_32 e s = true) :=
  confirmed_iff check_925c3ed63582_32 e
set_option maxRecDepth 4096 in
example : tests check_925c3ed63582_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
