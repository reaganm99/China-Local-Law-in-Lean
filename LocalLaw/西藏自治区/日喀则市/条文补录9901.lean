import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十四条（节选）　市人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_f515d6b96ae2_24 : Rule :=
  ⟨"市人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_f515d6b96ae2_24 (e : Evidence) :
    (review check_f515d6b96ae2_24 e = success check_f515d6b96ae2_24.mode ↔
      e.scope check_f515d6b96ae2_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f515d6b96ae2_24 e = .yes ∧ e.actionRecord check_f515d6b96ae2_24.action = .yes) ∧
    (review check_f515d6b96ae2_24 e = .unused ↔
      e.scope check_f515d6b96ae2_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f515d6b96ae2_24 e, unused_iff check_f515d6b96ae2_24 e⟩
example : tests check_f515d6b96ae2_24 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十九条（节选）　常务委员会表决任免案，一般逐人表决，也可以分项合并表决。
可选行为记录
-/
def check_f515d6b96ae2_39 : Rule :=
  ⟨"常务委员会表决任免案，一般逐人表决，也", "分项合并表决", .ordinary⟩
theorem rule_f515d6b96ae2_39 (e : Evidence) :
    (review check_f515d6b96ae2_39 e = success check_f515d6b96ae2_39.mode ↔
      e.scope check_f515d6b96ae2_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f515d6b96ae2_39 e = .yes ∧ e.actionRecord check_f515d6b96ae2_39.action = .yes) ∧
    (review check_f515d6b96ae2_39 e = .unused ↔
      e.scope check_f515d6b96ae2_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f515d6b96ae2_39 e, unused_iff check_f515d6b96ae2_39 e⟩
example : tests check_f515d6b96ae2_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第八条（节选）　必要时，可以在会议举行前组织代表研读讨论有关法规草案，征求市人民代表大会代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_64f67de40245_8 : Rule :=
  ⟨"必要时，", "在会议举行前组织代表研读讨论有关法规草案，征求市人民代表大会代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_64f67de40245_8 (e : Evidence) :
    (review check_64f67de40245_8 e = success check_64f67de40245_8.mode ↔
      e.scope check_64f67de40245_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64f67de40245_8 e = .yes ∧ e.actionRecord check_64f67de40245_8.action = .yes) ∧
    (review check_64f67de40245_8 e = .unused ↔
      e.scope check_64f67de40245_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64f67de40245_8 e, unused_iff check_64f67de40245_8 e⟩
example : tests check_64f67de40245_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十条（节选）　市人民代表大会常务委员会主任会议根据各代表团的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_64f67de40245_10 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团的意见，", "对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_64f67de40245_10 (e : Evidence) :
    (review check_64f67de40245_10 e = success check_64f67de40245_10.mode ↔
      e.scope check_64f67de40245_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64f67de40245_10 e = .yes ∧ e.actionRecord check_64f67de40245_10.action = .yes) ∧
    (review check_64f67de40245_10 e = .unused ↔
      e.scope check_64f67de40245_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64f67de40245_10 e, unused_iff check_64f67de40245_10 e⟩
example : tests check_64f67de40245_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十六条（节选）　秘书处由秘书长和副秘书长若干人组成，可以下设若干工作机构。
可选行为记录
-/
def check_64f67de40245_16 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，", "下设若干工作机构", .ordinary⟩
theorem rule_64f67de40245_16 (e : Evidence) :
    (review check_64f67de40245_16 e = success check_64f67de40245_16.mode ↔
      e.scope check_64f67de40245_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64f67de40245_16 e = .yes ∧ e.actionRecord check_64f67de40245_16.action = .yes) ∧
    (review check_64f67de40245_16 e = .unused ↔
      e.scope check_64f67de40245_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64f67de40245_16 e, unused_iff check_64f67de40245_16 e⟩
example : tests check_64f67de40245_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第四十条（节选）　收容中心可以对外提供犬只寄养服务，并办理寄养手续。
可选行为记录
-/
def check_9595ac088bfd_40 : Rule :=
  ⟨"收容中心", "对外提供犬只寄养服务，并办理寄养手续", .ordinary⟩
theorem rule_9595ac088bfd_40 (e : Evidence) :
    (review check_9595ac088bfd_40 e = success check_9595ac088bfd_40.mode ↔
      e.scope check_9595ac088bfd_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9595ac088bfd_40 e = .yes ∧ e.actionRecord check_9595ac088bfd_40.action = .yes) ∧
    (review check_9595ac088bfd_40 e = .unused ↔
      e.scope check_9595ac088bfd_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9595ac088bfd_40 e, unused_iff check_9595ac088bfd_40 e⟩
example : tests check_9595ac088bfd_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
