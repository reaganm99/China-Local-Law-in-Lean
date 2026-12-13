import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
原文节选
第二条（节选）　保靖县农业农村行政主管部门的茶业管理机构负责古茶树资源的科普宣传、动态监测、科学研究、技术推广、品牌建设工作，落实保护措施和激励政策，拓展古茶树资源文化遗产功能等保护管理工作。
指定主体实际经办的核对
-/
def check_146111f2e3c5_2 : Rule :=
  ⟨"保靖县农业农村行政主管部门的茶业管理机构", "保靖县农业农村行政主管部门的茶业管理机构", "负责古茶树资源的科普宣传、动态监测、科学研究、技术推广、品牌建设工作，落实保护措施和激励政策，拓展古茶树资源文化遗产功能等保护管理工作", .routine⟩
theorem rule_146111f2e3c5_2 (e : Evidence) :
    completed check_146111f2e3c5_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_146111f2e3c5_2.scope = .yes ∧
    e.identity check_146111f2e3c5_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_146111f2e3c5_2.office check_146111f2e3c5_2.task = .yes ∧
    e.recorded check_146111f2e3c5_2.office check_146111f2e3c5_2.task = .yes ∧ routeCheck check_146111f2e3c5_2.route e = .yes :=
  completed_iff check_146111f2e3c5_2 e
example : tests check_146111f2e3c5_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第四条（节选）　州、县（市）人民政府自然资源和规划主管部门负责国土空间规划、土地利用计划、农用地转用审批、规划许可和权属登记等工作的管理监督和服务工作，并对村庄规划编制提供业务指导和技术服务。
指定主体实际经办的核对
-/
def check_26d9d4c6c0ea_4 : Rule :=
  ⟨"州、县（市）人民政府自然资源和规划主管部门", "州、县（市）人民政府自然资源和规划主管部门", "负责国土空间规划、土地利用计划、农用地转用审批、规划许可和权属登记等工作的管理监督和服务工作，并对村庄规划编制提供业务指导和技术服务", .routine⟩
theorem rule_26d9d4c6c0ea_4 (e : Evidence) :
    completed check_26d9d4c6c0ea_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_26d9d4c6c0ea_4.scope = .yes ∧
    e.identity check_26d9d4c6c0ea_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_26d9d4c6c0ea_4.office check_26d9d4c6c0ea_4.task = .yes ∧
    e.recorded check_26d9d4c6c0ea_4.office check_26d9d4c6c0ea_4.task = .yes ∧ routeCheck check_26d9d4c6c0ea_4.route e = .yes :=
  completed_iff check_26d9d4c6c0ea_4 e
example : tests check_26d9d4c6c0ea_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十一条（节选）　记录标准和程序由州精神文明建设指导委员会办事机构会同有关部门制定。
指定主体共同办理的核对
-/
def check_41ac4967feaa_21 : Rule :=
  ⟨"记录标准和程序由", "州精神文明建设指导委员会办事机构", "会同有关部门制定", .coordination⟩
theorem rule_41ac4967feaa_21 (e : Evidence) :
    completed check_41ac4967feaa_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_41ac4967feaa_21.scope = .yes ∧
    e.identity check_41ac4967feaa_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_41ac4967feaa_21.office check_41ac4967feaa_21.task = .yes ∧
    e.recorded check_41ac4967feaa_21.office check_41ac4967feaa_21.task = .yes ∧ routeCheck check_41ac4967feaa_21.route e = .yes :=
  completed_iff check_41ac4967feaa_21 e
example : tests check_41ac4967feaa_21 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第六条（节选）　州、县（市）人民政府有关部门和相关单位按照各自职责做好气象灾害防御工作。
指定主体实际经办的核对
-/
def check_3245bf218c37_6 : Rule :=
  ⟨"州、县（市）人民政府有关部门和相关单位", "州、县（市）人民政府有关部门和相关单位", "按照各自职责做好气象灾害防御工作", .routine⟩
theorem rule_3245bf218c37_6 (e : Evidence) :
    completed check_3245bf218c37_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_3245bf218c37_6.scope = .yes ∧
    e.identity check_3245bf218c37_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3245bf218c37_6.office check_3245bf218c37_6.task = .yes ∧
    e.recorded check_3245bf218c37_6.office check_3245bf218c37_6.task = .yes ∧ routeCheck check_3245bf218c37_6.route e = .yes :=
  completed_iff check_3245bf218c37_6 e
example : tests check_3245bf218c37_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十九条（节选）　【气象灾害保险】鼓励保险机构开展气象灾害风险保险业务。
指定主体实际经办的核对
-/
def check_3245bf218c37_29 : Rule :=
  ⟨"【气象灾害保险】鼓励保险机构", "【气象灾害保险】鼓励保险机构", "开展气象灾害风险保险业务", .routine⟩
theorem rule_3245bf218c37_29 (e : Evidence) :
    completed check_3245bf218c37_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_3245bf218c37_29.scope = .yes ∧
    e.identity check_3245bf218c37_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3245bf218c37_29.office check_3245bf218c37_29.task = .yes ∧
    e.recorded check_3245bf218c37_29.office check_3245bf218c37_29.task = .yes ∧ routeCheck check_3245bf218c37_29.route e = .yes :=
  completed_iff check_3245bf218c37_29 e
example : tests check_3245bf218c37_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十条（节选）　对在浦市历史文化名镇保护管理工作中做出显著成绩的单位和个人，由州人民政府、泸溪县人民政府给予表彰奖励。
指定主体实际经办的核对
-/
def check_e88c8f675ce4_10 : Rule :=
  ⟨"对在浦市历史文化名镇保护管理工作中做出显著成绩的单位和个人，由", "州人民政府、泸溪县人民政府", "给予表彰奖励", .routine⟩
theorem rule_e88c8f675ce4_10 (e : Evidence) :
    completed check_e88c8f675ce4_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_e88c8f675ce4_10.scope = .yes ∧
    e.identity check_e88c8f675ce4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e88c8f675ce4_10.office check_e88c8f675ce4_10.task = .yes ∧
    e.recorded check_e88c8f675ce4_10.office check_e88c8f675ce4_10.task = .yes ∧ routeCheck check_e88c8f675ce4_10.route e = .yes :=
  completed_iff check_e88c8f675ce4_10 e
example : tests check_e88c8f675ce4_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十五条（节选）　物业专项维修资金管理实行专户存储、专款专用、业主共同决策、政府监督。
指定主体共同办理的核对
-/
def check_e38925bb941b_15 : Rule :=
  ⟨"物业专项维修资金管理实行专户存储、专款专用、业主", "物业专项维修资金管理实行专户存储、专款专用、业主", "共同决策、政府监督", .coordination⟩
theorem rule_e38925bb941b_15 (e : Evidence) :
    completed check_e38925bb941b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_e38925bb941b_15.scope = .yes ∧
    e.identity check_e38925bb941b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e38925bb941b_15.office check_e38925bb941b_15.task = .yes ∧
    e.recorded check_e38925bb941b_15.office check_e38925bb941b_15.task = .yes ∧ routeCheck check_e38925bb941b_15.route e = .yes :=
  completed_iff check_e38925bb941b_15 e
example : tests check_e38925bb941b_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第二条（节选）　白云山保护区分为核心区、缓冲区、实验区，具体界限和面积以白云山保护区总体规划为准，由保靖县人民政府公告并设立界标。
指定主体实际经办的核对
-/
def check_2b25ea31b048_2 : Rule :=
  ⟨"白云山保护区分为核心区、缓冲区、实验区，具体界限和面积以白云山保护区总体规划为准，由", "保靖县人民政府", "公告并设立界标", .routine⟩
theorem rule_2b25ea31b048_2 (e : Evidence) :
    completed check_2b25ea31b048_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b25ea31b048_2.scope = .yes ∧
    e.identity check_2b25ea31b048_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b25ea31b048_2.office check_2b25ea31b048_2.task = .yes ∧
    e.recorded check_2b25ea31b048_2.office check_2b25ea31b048_2.task = .yes ∧ routeCheck check_2b25ea31b048_2.route e = .yes :=
  completed_iff check_2b25ea31b048_2 e
example : tests check_2b25ea31b048_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第七条（节选）　对保护管理白云山保护区作出显著成绩的单位和个人，由自治州人民政府、保靖县人民政府给予表彰、奖励。
指定主体实际经办的核对
-/
def check_2b25ea31b048_7 : Rule :=
  ⟨"对保护管理白云山保护区作出显著成绩的单位和个人，由", "自治州人民政府、保靖县人民政府", "给予表彰、奖励", .routine⟩
theorem rule_2b25ea31b048_7 (e : Evidence) :
    completed check_2b25ea31b048_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b25ea31b048_7.scope = .yes ∧
    e.identity check_2b25ea31b048_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b25ea31b048_7.office check_2b25ea31b048_7.task = .yes ∧
    e.recorded check_2b25ea31b048_7.office check_2b25ea31b048_7.task = .yes ∧ routeCheck check_2b25ea31b048_7.route e = .yes :=
  completed_iff check_2b25ea31b048_7 e
example : tests check_2b25ea31b048_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十六条（节选）　州人民政府根据本条例制定实施细则。
指定主体实际经办的核对
-/
def check_b671976286e9_16 : Rule :=
  ⟨"州人民政府", "州人民政府", "根据本条例制定实施细则", .routine⟩
theorem rule_b671976286e9_16 (e : Evidence) :
    completed check_b671976286e9_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_b671976286e9_16.scope = .yes ∧
    e.identity check_b671976286e9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b671976286e9_16.office check_b671976286e9_16.task = .yes ∧
    e.recorded check_b671976286e9_16.office check_b671976286e9_16.task = .yes ∧ routeCheck check_b671976286e9_16.route e = .yes :=
  completed_iff check_b671976286e9_16 e
example : tests check_b671976286e9_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十一条（节选）　闲置的国有土地，由花垣县人民政府按照相关法律法规处置。
指定主体实际经办的核对
-/
def check_175780ba3bc3_11 : Rule :=
  ⟨"闲置的国有土地，由", "花垣县人民政府", "按照相关法律法规处置", .routine⟩
theorem rule_175780ba3bc3_11 (e : Evidence) :
    completed check_175780ba3bc3_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_175780ba3bc3_11.scope = .yes ∧
    e.identity check_175780ba3bc3_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_175780ba3bc3_11.office check_175780ba3bc3_11.task = .yes ∧
    e.recorded check_175780ba3bc3_11.office check_175780ba3bc3_11.task = .yes ∧ routeCheck check_175780ba3bc3_11.route e = .yes :=
  completed_iff check_175780ba3bc3_11 e
example : tests check_175780ba3bc3_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十五条（节选）　花垣县人民政府对边城历史文化名镇的汉戏、三棒鼓等地方戏曲，银饰锻造等传统工艺，茶峒米豆腐等食品制作技艺，龙舟竞渡、茶峒舞龙等民俗活动进行发掘、整理和利用。
指定主体实际经办的核对
-/
def check_175780ba3bc3_25 : Rule :=
  ⟨"花垣县人民政府", "花垣县人民政府", "对边城历史文化名镇的汉戏、三棒鼓等地方戏曲，银饰锻造等传统工艺，茶峒米豆腐等食品制作技艺，龙舟竞渡、茶峒舞龙等民俗活动进行发掘、整理和利用", .routine⟩
theorem rule_175780ba3bc3_25 (e : Evidence) :
    completed check_175780ba3bc3_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_175780ba3bc3_25.scope = .yes ∧
    e.identity check_175780ba3bc3_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_175780ba3bc3_25.office check_175780ba3bc3_25.task = .yes ∧
    e.recorded check_175780ba3bc3_25.office check_175780ba3bc3_25.task = .yes ∧ routeCheck check_175780ba3bc3_25.route e = .yes :=
  completed_iff check_175780ba3bc3_25 e
example : tests check_175780ba3bc3_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
