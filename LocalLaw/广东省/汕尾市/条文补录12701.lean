import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第三十条（节选）　本条例所称的“乡村绿美”是指通过乡村绿化、乡村自然生态系统的恢复与保护、绿色产业发展等实现乡村生态环境美和村民富足的生活美。
本法规术语与完整定义的双向比对
-/
def check_2e46446fe4ad_30 : Rule :=
  ⟨"“乡村绿美”", "通过乡村绿化、乡村自然生态系统的恢复与保护、绿色产业发展等实现乡村生态环境美和村民富足的生活美"⟩
theorem rule_2e46446fe4ad_30 (e : Review) :
    assess check_2e46446fe4ad_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2e46446fe4ad_30.term = .yes ∧
      ((e.description check_2e46446fe4ad_30.meaning = .yes ∧ e.usage check_2e46446fe4ad_30.term = .no) ∨
       (e.description check_2e46446fe4ad_30.meaning = .no ∧ e.usage check_2e46446fe4ad_30.term = .yes)) :=
  conflict_iff check_2e46446fe4ad_30 e
example : tests check_2e46446fe4ad_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第三十二条（节选）　本条例所称汕尾民情地图，是指按照“大数据+网格化+群众路线”的总体思路，以汕尾地图为载体，有机整合“人、事、地、物、组织”等民情信息，着力构建“镇、村、组”三级联动治理体系，实现数据整合共享、业务闭环协同、全面动态掌控、精准综合治理的基层社会治理信息化平台。
本法规术语与完整定义的双向比对
-/
def check_6bcbf1f710e4_32 : Rule :=
  ⟨"汕尾民情地图", "按照“大数据+网格化+群众路线”的总体思路，以汕尾地图为载体，有机整合“人、事、地、物、组织”等民情信息，着力构建“镇、村、组”三级联动治理体系，实现数据整合共享、业务闭环协同、全面动态掌控、精准综合治理的基层社会治理信息化平台"⟩
theorem rule_6bcbf1f710e4_32 (e : Review) :
    assess check_6bcbf1f710e4_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6bcbf1f710e4_32.term = .yes ∧
      ((e.description check_6bcbf1f710e4_32.meaning = .yes ∧ e.usage check_6bcbf1f710e4_32.term = .no) ∨
       (e.description check_6bcbf1f710e4_32.meaning = .no ∧ e.usage check_6bcbf1f710e4_32.term = .yes)) :=
  conflict_iff check_6bcbf1f710e4_32 e
example : tests check_6bcbf1f710e4_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
