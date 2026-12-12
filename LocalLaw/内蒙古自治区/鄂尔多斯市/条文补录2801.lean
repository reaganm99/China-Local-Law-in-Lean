import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十二条（节选）　市、旗区人民政府应当加强不可移动革命文物的保护管理。
加强工作力度核对
-/
def check_d45f46b5e009_22 : Rule := ⟨"市、旗区人民政府", .strengthen, "加强", "不可移动革命文物的保护管理"⟩
theorem rule_d45f46b5e009_22 (e : Evidence) :
    review check_d45f46b5e009_22 e = .met ↔ fulfilled check_d45f46b5e009_22 e :=
  met_iff check_d45f46b5e009_22 e
example : tests check_d45f46b5e009_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十条（节选）　市人民政府向市人民代表大会及其常务委员会提出的地方性法规案，在提请审议前，应当协调解决地方性法规草案中存在的意见分歧。
协调职责核对
-/
def check_9a8ce6c14dde_20 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出的地方性法规案，在提请审议前，", .coordination, "协调", "解决地方性法规草案中存在的意见分歧"⟩
theorem rule_9a8ce6c14dde_20 (e : Evidence) :
    review check_9a8ce6c14dde_20 e = .met ↔ fulfilled check_9a8ce6c14dde_20 e :=
  met_iff check_9a8ce6c14dde_20 e
example : tests check_9a8ce6c14dde_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9a8ce6c14dde_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9a8ce6c14dde_24 (e : Evidence) :
    review check_9a8ce6c14dde_24 e = .met ↔ fulfilled check_9a8ce6c14dde_24 e :=
  met_iff check_9a8ce6c14dde_24 e
example : tests check_9a8ce6c14dde_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9a8ce6c14dde_40 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9a8ce6c14dde_40 (e : Evidence) :
    review check_9a8ce6c14dde_40 e = .met ↔ fulfilled check_9a8ce6c14dde_40 e :=
  met_iff check_9a8ce6c14dde_40 e
example : tests check_9a8ce6c14dde_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第十二条（节选）　嘎查村（居）民委员会应当协助有关部门做好养犬管理工作。
协助职责核对
-/
def check_aa6199ec458d_12 : Rule := ⟨"嘎查村（居）民委员会", .assistance, "协助", "有关部门做好养犬管理工作"⟩
theorem rule_aa6199ec458d_12 (e : Evidence) :
    review check_aa6199ec458d_12 e = .met ↔ fulfilled check_aa6199ec458d_12 e :=
  met_iff check_aa6199ec458d_12 e
example : tests check_aa6199ec458d_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当加强养老服务的公益宣传，
加强工作力度核对
-/
def check_9f28d338bd12_7 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "养老服务的公益宣传"⟩
theorem rule_9f28d338bd12_7 (e : Evidence) :
    review check_9f28d338bd12_7 e = .met ↔ fulfilled check_9f28d338bd12_7 e :=
  met_iff check_9f28d338bd12_7 e
example : tests check_9f28d338bd12_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十条（节选）　旗区以上人民政府有关部门、苏木乡镇人民政府和街道办事处应当组织在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动，
组织职责核对
-/
def check_1a31f5ffe9b1_40 : Rule := ⟨"旗区以上人民政府有关部门、苏木乡镇人民政府和街道办事处", .coordination, "组织", "在村庄内部和周边、道路两旁、房前屋后开展植树绿化活动"⟩
theorem rule_1a31f5ffe9b1_40 (e : Evidence) :
    review check_1a31f5ffe9b1_40 e = .met ↔ fulfilled check_1a31f5ffe9b1_40 e :=
  met_iff check_1a31f5ffe9b1_40 e
example : tests check_1a31f5ffe9b1_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第九条（节选）　市、旗区、苏木乡镇人民政府应当引导全社会树立绿色消费理念，
引导职责核对
-/
def check_b092dfed780c_9 : Rule := ⟨"市、旗区、苏木乡镇人民政府", .promotion, "引导", "全社会树立绿色消费理念"⟩
theorem rule_b092dfed780c_9 (e : Evidence) :
    review check_b092dfed780c_9 e = .met ↔ fulfilled check_b092dfed780c_9 e :=
  met_iff check_b092dfed780c_9 e
example : tests check_b092dfed780c_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第三十二条（节选）　市、旗区人民政府及其有关部门应当推进智慧消防建设和管理，
推进职责核对
-/
def check_15495d608bd7_32 : Rule := ⟨"市、旗区人民政府及其有关部门", .promotion, "推进", "智慧消防建设和管理"⟩
theorem rule_15495d608bd7_32 (e : Evidence) :
    review check_15495d608bd7_32 e = .met ↔ fulfilled check_15495d608bd7_32 e :=
  met_iff check_15495d608bd7_32 e
example : tests check_15495d608bd7_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十八条（节选）　市、旗区人民政府信访部门应当推进信访工作法治化建设，
推进职责核对
-/
def check_3d709e33ad1e_38 : Rule := ⟨"市、旗区人民政府信访部门", .promotion, "推进", "信访工作法治化建设"⟩
theorem rule_3d709e33ad1e_38 (e : Evidence) :
    review check_3d709e33ad1e_38 e = .met ↔ fulfilled check_3d709e33ad1e_38 e :=
  met_iff check_3d709e33ad1e_38 e
example : tests check_3d709e33ad1e_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第七条（节选）　市、旗区人民政府应当组织有关部门宣传鄂尔多斯治沙经验和成果，
组织职责核对
-/
def check_d1405020d9d6_7 : Rule := ⟨"市、旗区人民政府", .coordination, "组织", "有关部门宣传鄂尔多斯治沙经验和成果"⟩
theorem rule_d1405020d9d6_7 (e : Evidence) :
    review check_d1405020d9d6_7 e = .met ↔ fulfilled check_d1405020d9d6_7 e :=
  met_iff check_d1405020d9d6_7 e
example : tests check_d1405020d9d6_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十三条（节选）　市、旗区人民政府应当推进智能网联重型载货汽车规模化应用和商业化运营，
推进职责核对
-/
def check_f34818534d4b_13 : Rule := ⟨"市、旗区人民政府", .promotion, "推进", "智能网联重型载货汽车规模化应用和商业化运营"⟩
theorem rule_f34818534d4b_13 (e : Evidence) :
    review check_f34818534d4b_13 e = .met ↔ fulfilled check_f34818534d4b_13 e :=
  met_iff check_f34818534d4b_13 e
example : tests check_f34818534d4b_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第七条（节选）　行业协会、商会应当加强行业自律，
加强工作力度核对
-/
def check_031a5ec38e46_7 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "行业自律"⟩
theorem rule_031a5ec38e46_7 (e : Evidence) :
    review check_031a5ec38e46_7 e = .met ↔ fulfilled check_031a5ec38e46_7 e :=
  met_iff check_031a5ec38e46_7 e
example : tests check_031a5ec38e46_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十九条（节选）　未达到自治区行业用水定额先进值标准的已建工业项目，应当推进节水工艺改造，
推进职责核对
-/
def check_50b22565abb8_39 : Rule := ⟨"未达到自治区行业用水定额先进值标准的已建工业项目，", .promotion, "推进", "节水工艺改造"⟩
theorem rule_50b22565abb8_39 (e : Evidence) :
    review check_50b22565abb8_39 e = .met ↔ fulfilled check_50b22565abb8_39 e :=
  met_iff check_50b22565abb8_39 e
example : tests check_50b22565abb8_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十五条（节选）　市、有关旗区人民政府应当加大政策和资金扶持力度，
加强工作力度核对
-/
def check_64b1d751ff19_15 : Rule := ⟨"市、有关旗区人民政府", .strengthen, "加大", "政策和资金扶持力度"⟩
theorem rule_64b1d751ff19_15 (e : Evidence) :
    review check_64b1d751ff19_15 e = .met ↔ fulfilled check_64b1d751ff19_15 e :=
  met_iff check_64b1d751ff19_15 e
example : tests check_64b1d751ff19_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第六条（节选）　市、旗区人民政府及其有关部门和新闻媒体应当加强黄河河道管理保护的宣传教育，
加强工作力度核对
-/
def check_149fc2916d13_6 : Rule := ⟨"市、旗区人民政府及其有关部门和新闻媒体", .strengthen, "加强", "黄河河道管理保护的宣传教育"⟩
theorem rule_149fc2916d13_6 (e : Evidence) :
    review check_149fc2916d13_6 e = .met ↔ fulfilled check_149fc2916d13_6 e :=
  met_iff check_149fc2916d13_6 e
example : tests check_149fc2916d13_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十四条（节选）　市、旗区人民政府应当组织有关部门定期对责任河段非法设障、养殖、采砂、采矿、围垦以及侵占河道水域岸线的建筑物、构筑物等乱占、乱建、乱采、乱堆问题开展排查、清理和整治，
组织职责核对
-/
def check_149fc2916d13_14 : Rule := ⟨"市、旗区人民政府", .coordination, "组织", "有关部门定期对责任河段非法设障、养殖、采砂、采矿、围垦以及侵占河道水域岸线的建筑物、构筑物等乱占、乱建、乱采、乱堆问题开展排查、清理和整治"⟩
theorem rule_149fc2916d13_14 (e : Evidence) :
    review check_149fc2916d13_14 e = .met ↔ fulfilled check_149fc2916d13_14 e :=
  met_iff check_149fc2916d13_14 e
example : tests check_149fc2916d13_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
