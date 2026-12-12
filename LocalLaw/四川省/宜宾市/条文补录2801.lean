import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十六条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表、专家和社会公众等方面的意见。
听取职责核对
-/
def check_6debdb6cee23_16 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表、专家和社会公众等方面的意见"⟩
theorem rule_6debdb6cee23_16 (e : Evidence) :
    review check_6debdb6cee23_16 e = .met ↔ fulfilled check_6debdb6cee23_16 e :=
  met_iff check_6debdb6cee23_16 e
example : tests check_6debdb6cee23_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四条（节选）　市人民政府及珙县、兴文县、筠连县、高县、长宁县、翠屏区、叙州区人民政府（以下称南广河流域县级人民政府）应当加强对南广河流域生态环境保护工作的领导，
加强工作力度核对
-/
def check_3e0cae0666fa_4 : Rule := ⟨"市人民政府及珙县、兴文县、筠连县、高县、长宁县、翠屏区、叙州区人民政府（以下称南广河流域县级人民政府）", .strengthen, "加强", "对南广河流域生态环境保护工作的领导"⟩
theorem rule_3e0cae0666fa_4 (e : Evidence) :
    review check_3e0cae0666fa_4 e = .met ↔ fulfilled check_3e0cae0666fa_4 e :=
  met_iff check_3e0cae0666fa_4 e
example : tests check_3e0cae0666fa_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十三条（节选）　市人民政府、南广河流域县级人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_3e0cae0666fa_43 : Rule := ⟨"市人民政府、南广河流域县级人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_3e0cae0666fa_43 (e : Evidence) :
    review check_3e0cae0666fa_43 e = .met ↔ fulfilled check_3e0cae0666fa_43 e :=
  met_iff check_3e0cae0666fa_43 e
example : tests check_3e0cae0666fa_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十九条（节选）　市人民政府、南广河流域县级人民政府和乡（镇）人民政府、街道办事处应当组织开展绿色生产、绿色生活的宣传教育，
组织开展职责核对
-/
def check_3e0cae0666fa_49 : Rule := ⟨"市人民政府、南广河流域县级人民政府和乡（镇）人民政府、街道办事处", .combined, "组织开展", "绿色生产、绿色生活的宣传教育"⟩
theorem rule_3e0cae0666fa_49 (e : Evidence) :
    review check_3e0cae0666fa_49 e = .met ↔ fulfilled check_3e0cae0666fa_49 e :=
  met_iff check_3e0cae0666fa_49 e
example : tests check_3e0cae0666fa_49 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第六条（节选）　机关、企事业单位、居（村）民委员会、学校和新闻媒体等应当加强城镇绿化的宣传教育，
加强工作力度核对
-/
def check_861b96fa9ff0_6 : Rule := ⟨"机关、企事业单位、居（村）民委员会、学校和新闻媒体等", .strengthen, "加强", "城镇绿化的宣传教育"⟩
theorem rule_861b96fa9ff0_6 (e : Evidence) :
    review check_861b96fa9ff0_6 e = .met ↔ fulfilled check_861b96fa9ff0_6 e :=
  met_iff check_861b96fa9ff0_6 e
example : tests check_861b96fa9ff0_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十一条（节选）　市、县级精神文明建设工作指导机构以及有关单位应当组织开展文明宣传教育活动，
组织开展职责核对
-/
def check_614c6c0a2801_31 : Rule := ⟨"市、县级精神文明建设工作指导机构以及有关单位", .combined, "组织开展", "文明宣传教育活动"⟩
theorem rule_614c6c0a2801_31 (e : Evidence) :
    review check_614c6c0a2801_31 e = .met ↔ fulfilled check_614c6c0a2801_31 e :=
  met_iff check_614c6c0a2801_31 e
example : tests check_614c6c0a2801_31 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第八条（节选）　市、县级人民政府及其有关部门、镇人民政府和街道办事处应当加强文明停车宣传教育，
加强工作力度核对
-/
def check_2cebf5a3fb07_8 : Rule := ⟨"市、县级人民政府及其有关部门、镇人民政府和街道办事处", .strengthen, "加强", "文明停车宣传教育"⟩
theorem rule_2cebf5a3fb07_8 (e : Evidence) :
    review check_2cebf5a3fb07_8 e = .met ↔ fulfilled check_2cebf5a3fb07_8 e :=
  met_iff check_2cebf5a3fb07_8 e
example : tests check_2cebf5a3fb07_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第五条（节选）　市、县级人民政府应当统筹推进非机动车道等慢行交通系统建设。
统筹推进职责核对
-/
def check_9c7c73fd3ca0_5 : Rule := ⟨"市、县级人民政府", .combined, "统筹推进", "非机动车道等慢行交通系统建设"⟩
theorem rule_9c7c73fd3ca0_5 (e : Evidence) :
    review check_9c7c73fd3ca0_5 e = .met ↔ fulfilled check_9c7c73fd3ca0_5 e :=
  met_iff check_9c7c73fd3ca0_5 e
example : tests check_9c7c73fd3ca0_5 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第九条（节选）　蜀南竹海风景名胜区管理机构应当协助做好风景名胜区总体规划和详细规划编制工作。
协助职责核对
-/
def check_f07a1a038f03_9 : Rule := ⟨"蜀南竹海风景名胜区管理机构", .assistance, "协助", "做好风景名胜区总体规划和详细规划编制工作"⟩
theorem rule_f07a1a038f03_9 (e : Evidence) :
    review check_f07a1a038f03_9 e = .met ↔ fulfilled check_f07a1a038f03_9 e :=
  met_iff check_f07a1a038f03_9 e
example : tests check_f07a1a038f03_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第二十四条（节选）　蜀南竹海风景名胜区管理机构应当会同长宁县、江安县人民政府有关部门建立风景名胜区和毗邻区域城乡、森林消防联防联控机制，
会同职责核对
-/
def check_f07a1a038f03_24 : Rule := ⟨"蜀南竹海风景名胜区管理机构", .coordination, "会同", "长宁县、江安县人民政府有关部门建立风景名胜区和毗邻区域城乡、森林消防联防联控机制"⟩
theorem rule_f07a1a038f03_24 (e : Evidence) :
    review check_f07a1a038f03_24 e = .met ↔ fulfilled check_f07a1a038f03_24 e :=
  met_iff check_f07a1a038f03_24 e
example : tests check_f07a1a038f03_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第二十七条（节选）　在编制涉及风景名胜区的专项规划以及镇、村规划时，应当征求蜀南竹海风景名胜区管理机构意见，
征求职责核对
-/
def check_f07a1a038f03_27 : Rule := ⟨"在编制涉及风景名胜区的专项规划以及镇、村规划时，", .procedure, "征求", "蜀南竹海风景名胜区管理机构意见"⟩
theorem rule_f07a1a038f03_27 (e : Evidence) :
    review check_f07a1a038f03_27 e = .met ↔ fulfilled check_f07a1a038f03_27 e :=
  met_iff check_f07a1a038f03_27 e
example : tests check_f07a1a038f03_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
