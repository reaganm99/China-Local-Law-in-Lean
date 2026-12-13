import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十八条（节选）　本条例所称工作人员，是指代表本部门、本单位履行公职的公务员、事业单位人员以及雇员、聘用人员。
本法规术语与完整定义的双向比对
-/
def check_d525f3e32ae3_98 : Rule :=
  ⟨"工作人员", "代表本部门、本单位履行公职的公务员、事业单位人员以及雇员、聘用人员"⟩
theorem rule_d525f3e32ae3_98 (e : Review) :
    assess check_d525f3e32ae3_98 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d525f3e32ae3_98.term = .yes ∧
      ((e.description check_d525f3e32ae3_98.meaning = .yes ∧ e.usage check_d525f3e32ae3_98.term = .no) ∨
       (e.description check_d525f3e32ae3_98.meaning = .no ∧ e.usage check_d525f3e32ae3_98.term = .yes)) :=
  conflict_iff check_d525f3e32ae3_98 e
example : tests check_d525f3e32ae3_98 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二条（节选）　本条例所称体育经营活动是指以营利为目的，以体育项目为内容的经营活动。
本法规术语与完整定义的双向比对
-/
def check_cb96892ab8e8_2 : Rule :=
  ⟨"体育经营活动", "以营利为目的，以体育项目为内容的经营活动"⟩
theorem rule_cb96892ab8e8_2 (e : Review) :
    assess check_cb96892ab8e8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cb96892ab8e8_2.term = .yes ∧
      ((e.description check_cb96892ab8e8_2.meaning = .yes ∧ e.usage check_cb96892ab8e8_2.term = .no) ∨
       (e.description check_cb96892ab8e8_2.meaning = .no ∧ e.usage check_cb96892ab8e8_2.term = .yes)) :=
  conflict_iff check_cb96892ab8e8_2 e
example : tests check_cb96892ab8e8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第二条（节选）　本条例所称格式条款是指经营者为了重复使用而预先拟定，并在订立合同时未与消费者协商的条款。
本法规术语与完整定义的双向比对
-/
def check_89e90b813dbc_2 : Rule :=
  ⟨"格式条款", "经营者为了重复使用而预先拟定，并在订立合同时未与消费者协商的条款"⟩
theorem rule_89e90b813dbc_2 (e : Review) :
    assess check_89e90b813dbc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89e90b813dbc_2.term = .yes ∧
      ((e.description check_89e90b813dbc_2.meaning = .yes ∧ e.usage check_89e90b813dbc_2.term = .no) ∨
       (e.description check_89e90b813dbc_2.meaning = .no ∧ e.usage check_89e90b813dbc_2.term = .yes)) :=
  conflict_iff check_89e90b813dbc_2 e
example : tests check_89e90b813dbc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第四十五条（节选）　本条例所称民用建筑是指供人们居住和进行公共活动的建筑的总称。
本法规术语与完整定义的双向比对
-/
def check_dd381af9db56_45 : Rule :=
  ⟨"民用建筑", "供人们居住和进行公共活动的建筑的总称"⟩
theorem rule_dd381af9db56_45 (e : Review) :
    assess check_dd381af9db56_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dd381af9db56_45.term = .yes ∧
      ((e.description check_dd381af9db56_45.meaning = .yes ∧ e.usage check_dd381af9db56_45.term = .no) ∨
       (e.description check_dd381af9db56_45.meaning = .no ∧ e.usage check_dd381af9db56_45.term = .yes)) :=
  conflict_iff check_dd381af9db56_45 e
example : tests check_dd381af9db56_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十四条（节选）　本条例所称行政许可平台，是指县级以上人民政府集中办理、网上办理行政许可的载体，包括实体政务中心和网上办事大厅。
本法规术语与完整定义的双向比对
-/
def check_5c0b07f7e66c_74 : Rule :=
  ⟨"行政许可平台", "县级以上人民政府集中办理、网上办理行政许可的载体，包括实体政务中心和网上办事大厅"⟩
theorem rule_5c0b07f7e66c_74 (e : Review) :
    assess check_5c0b07f7e66c_74 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c0b07f7e66c_74.term = .yes ∧
      ((e.description check_5c0b07f7e66c_74.meaning = .yes ∧ e.usage check_5c0b07f7e66c_74.term = .no) ∨
       (e.description check_5c0b07f7e66c_74.meaning = .no ∧ e.usage check_5c0b07f7e66c_74.term = .yes)) :=
  conflict_iff check_5c0b07f7e66c_74 e
example : tests check_5c0b07f7e66c_74 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三条（节选）　本条例所称的集体合同（包括专项集体合同）是指职工一方和用人单位通过平等协商，就劳动报酬、工作时间、休息休假、劳动安全与卫生、职业技能培训、补充保险和福利等事项签订的书面协议。
本法规术语与完整定义的双向比对
-/
def check_13379cd1c1cf_3 : Rule :=
  ⟨"集体合同（包括专项集体合同）", "职工一方和用人单位通过平等协商，就劳动报酬、工作时间、休息休假、劳动安全与卫生、职业技能培训、补充保险和福利等事项签订的书面协议"⟩
theorem rule_13379cd1c1cf_3 (e : Review) :
    assess check_13379cd1c1cf_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_13379cd1c1cf_3.term = .yes ∧
      ((e.description check_13379cd1c1cf_3.meaning = .yes ∧ e.usage check_13379cd1c1cf_3.term = .no) ∨
       (e.description check_13379cd1c1cf_3.meaning = .no ∧ e.usage check_13379cd1c1cf_3.term = .yes)) :=
  conflict_iff check_13379cd1c1cf_3 e
example : tests check_13379cd1c1cf_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
