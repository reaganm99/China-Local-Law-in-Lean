import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十条（节选）　省人民政府发展改革部门会同省人民政府有关部门，编制乌江流域保护综合规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_560d0390d2af_10 : Rule := ⟨"省人民政府发展改革部门会同省人民政府有关部门，编制乌江流域保护综合规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_560d0390d2af_10 (e : Evidence) : review check_560d0390d2af_10 e = .met ↔ inOrder check_560d0390d2af_10 e :=
  ordered_iff check_560d0390d2af_10 e
example : tests check_560d0390d2af_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第二十八条（节选）　公共图书馆应当制定与本馆馆藏发展需要相适应的纸质文献信息剔除规定，报文化主管部门批准后执行。
报批后单项程序核对
-/
def check_3b1abaed1961_28 : Rule := ⟨"公共图书馆应当制定与本馆馆藏发展需要相适应的纸质文献信息剔除规定，", "报", "文化主管部门", .approval, .execute, none⟩
theorem rule_3b1abaed1961_28 (e : Evidence) : review check_3b1abaed1961_28 e = .met ↔ inOrder check_3b1abaed1961_28 e :=
  ordered_iff check_3b1abaed1961_28 e
example : tests check_3b1abaed1961_28 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十九条（节选）　公路管理机构按照公路等级、里程、路况、交通量、养护工程预算定额及养护规范等组织编制公路养护计划，并报有管辖权的交通运输主管部门批准后组织实施。
报批后单项程序核对
-/
def check_fe13ece2359a_19 : Rule := ⟨"公路管理机构按照公路等级、里程、路况、交通量、养护工程预算定额及养护规范等组织编制公路养护计划，并", "报", "有管辖权的交通运输主管部门", .approval, .organize, none⟩
theorem rule_fe13ece2359a_19 (e : Evidence) : review check_fe13ece2359a_19 e = .met ↔ inOrder check_fe13ece2359a_19 e :=
  ordered_iff check_fe13ece2359a_19 e
example : tests check_fe13ece2359a_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十九条（节选）　县（市、区）江河水量分配方案和旱情紧急情况下的水量调度预案，由县级人民政府水行政主管部门根据流域规划和水中长期供求规划编制，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_76fa98a93921_19 : Rule := ⟨"县（市、区）江河水量分配方案和旱情紧急情况下的水量调度预案，由县级人民政府水行政主管部门根据流域规划和水中长期供求规划编制，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_76fa98a93921_19 (e : Evidence) : review check_76fa98a93921_19 e = .met ↔ inOrder check_76fa98a93921_19 e :=
  ordered_iff check_76fa98a93921_19 e
example : tests check_76fa98a93921_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十四条（节选）　乡镇行政区域界线的标准画法图，由省人民政府民政部门会同自然资源主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_67148e06e594_14 : Rule := ⟨"乡镇行政区域界线的标准画法图，由省人民政府民政部门会同自然资源主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_67148e06e594_14 (e : Evidence) : review check_67148e06e594_14 e = .met ↔ inOrder check_67148e06e594_14 e :=
  ordered_iff check_67148e06e594_14 e
example : tests check_67148e06e594_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十五条（节选）　省人民政府有关部门根据赤水河流域保护综合规划、产业发展规划，编制赤水河流域保护专项规划、产业发展专项规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_346715be7abf_15 : Rule := ⟨"省人民政府有关部门根据赤水河流域保护综合规划、产业发展规划，编制赤水河流域保护专项规划、产业发展专项规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_346715be7abf_15 (e : Evidence) : review check_346715be7abf_15 e = .met ↔ inOrder check_346715be7abf_15 e :=
  ordered_iff check_346715be7abf_15 e
example : tests check_346715be7abf_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
