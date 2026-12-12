import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十六条（节选）　确需变更的，应由农业资源区划行政主管部门会同农业资源有关的行政主管部门组织论证修改，并按第十六条规定履行审核、批准手续。
会同办理义务核对
-/
def check_fab2807a45f4_16 : Rule := ⟨"确需变更的，", "农业资源区划行政主管部门", .duty, .joint, "农业资源有关的行政主管部门", "组织论证修改，并按第十六条规定履行审核、批准手续"⟩
theorem rule_fab2807a45f4_16 (e : Evidence) :
    review check_fab2807a45f4_16 e = outcome .duty (e check_fab2807a45f4_16).performed ∧
      outcome .duty (e check_fab2807a45f4_16).performed ≠ .pending ↔
    corresponds check_fab2807a45f4_16 e ∧ outcome .duty (e check_fab2807a45f4_16).performed ≠ .pending :=
  review_iff check_fab2807a45f4_16 e
example : tests check_fab2807a45f4_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十条（节选）　全省和跨市的水长期供求计划，由省水行政主管部门会同有关部门制定，报省发展改革部门审批。
会同分工核对
-/
def check_4f3523a4c652_20 : Rule := ⟨"全省和跨市的水长期供求计划，", "省水行政主管部门", .assignment, .joint, "有关部门", "制定，报省发展改革部门审批"⟩
theorem rule_4f3523a4c652_20 (e : Evidence) :
    review check_4f3523a4c652_20 e = outcome .assignment (e check_4f3523a4c652_20).performed ∧
      outcome .assignment (e check_4f3523a4c652_20).performed ≠ .pending ↔
    corresponds check_4f3523a4c652_20 e ∧ outcome .assignment (e check_4f3523a4c652_20).performed ≠ .pending :=
  review_iff check_4f3523a4c652_20 e
example : tests check_4f3523a4c652_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十五条（节选）　没有国家标准、行业标准的，由旅游主管部门会同省质量技术监督部门制定旅游服务地方标准。
会同分工核对
-/
def check_590508e1bd80_15 : Rule := ⟨"没有国家标准、行业标准的，", "旅游主管部门", .assignment, .joint, "省质量技术监督部门", "制定旅游服务地方标准"⟩
theorem rule_590508e1bd80_15 (e : Evidence) :
    review check_590508e1bd80_15 e = outcome .assignment (e check_590508e1bd80_15).performed ∧
      outcome .assignment (e check_590508e1bd80_15).performed ≠ .pending ↔
    corresponds check_590508e1bd80_15 e ∧ outcome .assignment (e check_590508e1bd80_15).performed ≠ .pending :=
  review_iff check_590508e1bd80_15 e
example : tests check_590508e1bd80_15 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十七条（节选）　政府投资的水土流失治理工程，应当由水行政主管部门会同有关部门验收并建立技术档案，验收后及时移交给工程使用管理的单位和个人。
会同办理义务核对
-/
def check_f7223c0aa50d_27 : Rule := ⟨"政府投资的水土流失治理工程，", "水行政主管部门", .duty, .joint, "有关部门", "验收并建立技术档案，验收后及时移交给工程使用管理的单位和个人"⟩
theorem rule_f7223c0aa50d_27 (e : Evidence) :
    review check_f7223c0aa50d_27 e = outcome .duty (e check_f7223c0aa50d_27).performed ∧
      outcome .duty (e check_f7223c0aa50d_27).performed ≠ .pending ↔
    corresponds check_f7223c0aa50d_27 e ∧ outcome .duty (e check_f7223c0aa50d_27).performed ≠ .pending :=
  review_iff check_f7223c0aa50d_27 e
example : tests check_f7223c0aa50d_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十二条（节选）　住宅前期物业服务收费实行政府指导价，由市、县价格主管部门会同物业行政主管部门制定，并定期公布。
会同分工核对
-/
def check_c717c743a0b1_42 : Rule := ⟨"住宅前期物业服务收费实行政府指导价，", "市、县价格主管部门", .assignment, .joint, "物业行政主管部门", "制定，并定期公布"⟩
theorem rule_c717c743a0b1_42 (e : Evidence) :
    review check_c717c743a0b1_42 e = outcome .assignment (e check_c717c743a0b1_42).performed ∧
      outcome .assignment (e check_c717c743a0b1_42).performed ≠ .pending ↔
    corresponds check_c717c743a0b1_42 e ∧ outcome .assignment (e check_c717c743a0b1_42).performed ≠ .pending :=
  review_iff check_c717c743a0b1_42 e
example : tests check_c717c743a0b1_42 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
