import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十九条（节选）　专利服务中介机构及其工作人员应当依法开展中介服务，
行动合法性核对
-/
def check_d78400280e99_19 : Rule := ⟨"专利服务中介机构及其工作人员", .lawful, "依法", "开展中介服务"⟩
theorem rule_d78400280e99_19 (e : Evidence) :
    review check_d78400280e99_19 e = .met ↔ fulfilled check_d78400280e99_19 e :=
  met_iff check_d78400280e99_19 e
example : tests check_d78400280e99_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十条（节选）　人才引进应当充分发挥市场在人才资源配置中的决定性作用，
办理程度核对
-/
def check_fd0676113048_10 : Rule := ⟨"人才引进", .quality, "充分", "发挥市场在人才资源配置中的决定性作用"⟩
theorem rule_fd0676113048_10 (e : Evidence) :
    review check_fd0676113048_10 e = .met ↔ fulfilled check_fd0676113048_10 e :=
  met_iff check_fd0676113048_10 e
example : tests check_fd0676113048_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第六条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_9873515ea450_6 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_9873515ea450_6 (e : Evidence) :
    review check_9873515ea450_6 e = .met ↔ fulfilled check_9873515ea450_6 e :=
  met_iff check_9873515ea450_6 e
example : tests check_9873515ea450_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十三条（节选）　市、县（市）区人民政府及其有关部门制定惠企惠民政策应当充分听取相关领域企业等经营主体、行业协会、商会及社会公众意见，
办理程度核对
-/
def check_45549668c7df_33 : Rule := ⟨"市、县（市）区人民政府及其有关部门制定惠企惠民政策", .quality, "充分", "听取相关领域企业等经营主体、行业协会、商会及社会公众意见"⟩
theorem rule_45549668c7df_33 (e : Evidence) :
    review check_45549668c7df_33 e = .met ↔ fulfilled check_45549668c7df_33 e :=
  met_iff check_45549668c7df_33 e
example : tests check_45549668c7df_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十四条（节选）　市住房公积金管理中心应当依法接受审计部门的审计监督。
行动合法性核对
-/
def check_d5befb561a8b_34 : Rule := ⟨"市住房公积金管理中心", .lawful, "依法", "接受审计部门的审计监督"⟩
theorem rule_d5befb561a8b_34 (e : Evidence) :
    review check_d5befb561a8b_34 e = .met ↔ fulfilled check_d5befb561a8b_34 e :=
  met_iff check_d5befb561a8b_34 e
example : tests check_d5befb561a8b_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十三条（节选）　城市新建、扩建、改建工程项目应当依法缴纳供水设施配套费，
行动合法性核对
-/
def check_7b8391d0e3f8_13 : Rule := ⟨"城市新建、扩建、改建工程项目", .lawful, "依法", "缴纳供水设施配套费"⟩
theorem rule_7b8391d0e3f8_13 (e : Evidence) :
    review check_7b8391d0e3f8_13 e = .met ↔ fulfilled check_7b8391d0e3f8_13 e :=
  met_iff check_7b8391d0e3f8_13 e
example : tests check_7b8391d0e3f8_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十三条（节选）　文化、教育、体育部门应当积极发展老年人的文化、教育、体育事业，
办理程度核对
-/
def check_80470668d3a0_23 : Rule := ⟨"文化、教育、体育部门", .quality, "积极", "发展老年人的文化、教育、体育事业"⟩
theorem rule_80470668d3a0_23 (e : Evidence) :
    review check_80470668d3a0_23 e = .met ↔ fulfilled check_80470668d3a0_23 e :=
  met_iff check_80470668d3a0_23 e
example : tests check_80470668d3a0_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第三条（节选）　农村供水应当优先保障生活用水，
行动优先性核对
-/
def check_6c3174938729_3 : Rule := ⟨"农村供水", .priority, "优先", "保障生活用水"⟩
theorem rule_6c3174938729_3 (e : Evidence) :
    review check_6c3174938729_3 e = .met ↔ fulfilled check_6c3174938729_3 e :=
  met_iff check_6c3174938729_3 e
example : tests check_6c3174938729_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十四条（节选）　农村饮用水水源选址应当充分考虑水源水质、水量和水源地污染源、风险源等因素。
办理程度核对
-/
def check_6c3174938729_14 : Rule := ⟨"农村饮用水水源选址", .quality, "充分", "考虑水源水质、水量和水源地污染源、风险源等因素"⟩
theorem rule_6c3174938729_14 (e : Evidence) :
    review check_6c3174938729_14 e = .met ↔ fulfilled check_6c3174938729_14 e :=
  met_iff check_6c3174938729_14 e
example : tests check_6c3174938729_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第八条（节选）　国家机关、事业单位、国有企业、人民团体应当严格执行相关公务活动的用餐管理规定，
办理程度核对
-/
def check_30883d445a01_8 : Rule := ⟨"国家机关、事业单位、国有企业、人民团体", .quality, "严格", "执行相关公务活动的用餐管理规定"⟩
theorem rule_30883d445a01_8 (e : Evidence) :
    review check_30883d445a01_8 e = .met ↔ fulfilled check_30883d445a01_8 e :=
  met_iff check_30883d445a01_8 e
example : tests check_30883d445a01_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第九条（节选）　市、县（市）、双阳区、九台区人民政府应当依法保障城市公共汽电车客运设施用地。
行动合法性核对
-/
def check_73c706626289_9 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", .lawful, "依法", "保障城市公共汽电车客运设施用地"⟩
theorem rule_73c706626289_9 (e : Evidence) :
    review check_73c706626289_9 e = .met ↔ fulfilled check_73c706626289_9 e :=
  met_iff check_73c706626289_9 e
example : tests check_73c706626289_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十八条（节选）　出租人和承租人应当依法签订房屋租赁合同，
行动合法性核对
-/
def check_264a0976f5e9_28 : Rule := ⟨"出租人和承租人", .lawful, "依法", "签订房屋租赁合同"⟩
theorem rule_264a0976f5e9_28 (e : Evidence) :
    review check_264a0976f5e9_28 e = .met ↔ fulfilled check_264a0976f5e9_28 e :=
  met_iff check_264a0976f5e9_28 e
example : tests check_264a0976f5e9_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第十四条（节选）　编制房地产开发规划和制定房地产开发年度计划，应当优先安排保障性住房、城市基础设施建设中征收补偿安置用房的开发项目。
行动优先性核对
-/
def check_f1305c0c50b3_14 : Rule := ⟨"编制房地产开发规划和制定房地产开发年度计划，", .priority, "优先", "安排保障性住房、城市基础设施建设中征收补偿安置用房的开发项目"⟩
theorem rule_f1305c0c50b3_14 (e : Evidence) :
    review check_f1305c0c50b3_14 e = .met ↔ fulfilled check_f1305c0c50b3_14 e :=
  met_iff check_f1305c0c50b3_14 e
example : tests check_f1305c0c50b3_14 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十三条（节选）　企事业单位、社会组织和公众应当积极配合做好城市管理有关工作。
办理程度核对
-/
def check_0b4d06f02c98_13 : Rule := ⟨"企事业单位、社会组织和公众", .quality, "积极", "配合做好城市管理有关工作"⟩
theorem rule_0b4d06f02c98_13 (e : Evidence) :
    review check_0b4d06f02c98_13 e = .met ↔ fulfilled check_0b4d06f02c98_13 e :=
  met_iff check_0b4d06f02c98_13 e
example : tests check_0b4d06f02c98_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十五条（节选）　用人单位应当严格执行国家关于女职工劳动保护的规定，
办理程度核对
-/
def check_9f45e7c83c59_25 : Rule := ⟨"用人单位", .quality, "严格", "执行国家关于女职工劳动保护的规定"⟩
theorem rule_9f45e7c83c59_25 (e : Evidence) :
    review check_9f45e7c83c59_25 e = .met ↔ fulfilled check_9f45e7c83c59_25 e :=
  met_iff check_9f45e7c83c59_25 e
example : tests check_9f45e7c83c59_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第四十条（节选）　市、县（市）区人民政府和有关部门在突发事件应对工作中，应当依法给予女性未成年人、老年人、残疾人和孕期、产期、哺乳期妇女特殊、优先保护。
行动合法性核对
-/
def check_9f45e7c83c59_40 : Rule := ⟨"市、县（市）区人民政府和有关部门在突发事件应对工作中，", .lawful, "依法", "给予女性未成年人、老年人、残疾人和孕期、产期、哺乳期妇女特殊、优先保护"⟩
theorem rule_9f45e7c83c59_40 (e : Evidence) :
    review check_9f45e7c83c59_40 e = .met ↔ fulfilled check_9f45e7c83c59_40 e :=
  met_iff check_9f45e7c83c59_40 e
example : tests check_9f45e7c83c59_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十二条（节选）　经批准临时占用道路的单位和个人，应当按照国家、省有关规定交纳占道费。
行动与明示依据核对
-/
def check_19bd959a2791_22 : Rule := ⟨"经批准临时占用道路的单位和个人，", .reference, "按照国家、省有关规定", "交纳占道费"⟩
theorem rule_19bd959a2791_22 (e : Evidence) :
    review check_19bd959a2791_22 e = .met ↔ fulfilled check_19bd959a2791_22 e :=
  met_iff check_19bd959a2791_22 e
example : tests check_19bd959a2791_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十五条（节选）　档案馆应当依法予以收购。
行动合法性核对
-/
def check_7edb59493f97_15 : Rule := ⟨"档案馆", .lawful, "依法", "予以收购"⟩
theorem rule_7edb59493f97_15 (e : Evidence) :
    review check_7edb59493f97_15 e = .met ↔ fulfilled check_7edb59493f97_15 e :=
  met_iff check_7edb59493f97_15 e
example : tests check_7edb59493f97_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十条（节选）　对符合廉租住房保障条件的重度肢体残疾人和盲人，在分配保障性住房时，应当优先予以保障。
行动优先性核对
-/
def check_173809891173_10 : Rule := ⟨"对符合廉租住房保障条件的重度肢体残疾人和盲人，在分配保障性住房时，", .priority, "优先", "予以保障"⟩
theorem rule_173809891173_10 (e : Evidence) :
    review check_173809891173_10 e = .met ↔ fulfilled check_173809891173_10 e :=
  met_iff check_173809891173_10 e
example : tests check_173809891173_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十二条（节选）　凡开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目（含城镇基础设施建设、公共服务设施建设、房地产开发等），在项目立项审批时应当依法组织编制水土保持方案，
行动合法性核对
-/
def check_1bdda1a1df97_12 : Rule := ⟨"凡开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目（含城镇基础设施建设、公共服务设施建设、房地产开发等），在项目立项审批时", .lawful, "依法", "组织编制水土保持方案"⟩
theorem rule_1bdda1a1df97_12 (e : Evidence) :
    review check_1bdda1a1df97_12 e = .met ↔ fulfilled check_1bdda1a1df97_12 e :=
  met_iff check_1bdda1a1df97_12 e
example : tests check_1bdda1a1df97_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十八条（节选）　取水人应当依法缴纳水资源费。
行动合法性核对
-/
def check_16ca5008cc00_28 : Rule := ⟨"取水人", .lawful, "依法", "缴纳水资源费"⟩
theorem rule_16ca5008cc00_28 (e : Evidence) :
    review check_16ca5008cc00_28 e = .met ↔ fulfilled check_16ca5008cc00_28 e :=
  met_iff check_16ca5008cc00_28 e
example : tests check_16ca5008cc00_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第九条（节选）　城市新建区域应当全面落实海绵城市建设理念，
办理程度核对
-/
def check_8538a111b5d9_9 : Rule := ⟨"城市新建区域", .quality, "全面", "落实海绵城市建设理念"⟩
theorem rule_8538a111b5d9_9 (e : Evidence) :
    review check_8538a111b5d9_9 e = .met ↔ fulfilled check_8538a111b5d9_9 e :=
  met_iff check_8538a111b5d9_9 e
example : tests check_8538a111b5d9_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十九条（节选）　现有的果蔬批发市场、集贸市场，应当逐步建设果蔬垃圾就地处置设施。
办理程度核对
-/
def check_37a5d2476fb6_19 : Rule := ⟨"现有的果蔬批发市场、集贸市场，", .quality, "逐步", "建设果蔬垃圾就地处置设施"⟩
theorem rule_37a5d2476fb6_19 (e : Evidence) :
    review check_37a5d2476fb6_19 e = .met ↔ fulfilled check_37a5d2476fb6_19 e :=
  met_iff check_37a5d2476fb6_19 e
example : tests check_37a5d2476fb6_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四十七条（节选）　大型文化、体育活动的主办方、承办方，应当依法加强知识产权保护，
行动合法性核对
-/
def check_1aab154be14b_47 : Rule := ⟨"大型文化、体育活动的主办方、承办方，", .lawful, "依法", "加强知识产权保护"⟩
theorem rule_1aab154be14b_47 (e : Evidence) :
    review check_1aab154be14b_47 e = .met ↔ fulfilled check_1aab154be14b_47 e :=
  met_iff check_1aab154be14b_47 e
example : tests check_1aab154be14b_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十条（节选）　急救站（点）应当按照规定配备相应的院前医疗急救人员、急救医疗设备、设施和车辆。
行动与明示依据核对
-/
def check_ce4d30c74586_20 : Rule := ⟨"急救站（点）", .reference, "按照规定", "配备相应的院前医疗急救人员、急救医疗设备、设施和车辆"⟩
theorem rule_ce4d30c74586_20 (e : Evidence) :
    review check_ce4d30c74586_20 e = .met ↔ fulfilled check_ce4d30c74586_20 e :=
  met_iff check_ce4d30c74586_20 e
example : tests check_ce4d30c74586_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第八条（节选）　老年人的成年子女以及其他依法负有赡养、扶养义务的人应当依法履行赡养、扶养、保护义务。
行动合法性核对
-/
def check_9463d9cc8fa7_8 : Rule := ⟨"老年人的成年子女以及其他依法负有赡养、扶养义务的人", .lawful, "依法", "履行赡养、扶养、保护义务"⟩
theorem rule_9463d9cc8fa7_8 (e : Evidence) :
    review check_9463d9cc8fa7_8 e = .met ↔ fulfilled check_9463d9cc8fa7_8 e :=
  met_iff check_9463d9cc8fa7_8 e
example : tests check_9463d9cc8fa7_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十条（节选）　在农村进行危旧房屋改造时，对经济困难、家庭成员均为老年人且符合条件的，应当优先安排房屋改造。
行动优先性核对
-/
def check_9463d9cc8fa7_20 : Rule := ⟨"在农村进行危旧房屋改造时，对经济困难、家庭成员均为老年人且符合条件的，", .priority, "优先", "安排房屋改造"⟩
theorem rule_9463d9cc8fa7_20 (e : Evidence) :
    review check_9463d9cc8fa7_20 e = .met ↔ fulfilled check_9463d9cc8fa7_20 e :=
  met_iff check_9463d9cc8fa7_20 e
example : tests check_9463d9cc8fa7_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十八条（节选）　绿化、景观、环卫、消防等用水，应当优先使用再生水、雨水。
行动优先性核对
-/
def check_3cc866b87cd9_38 : Rule := ⟨"绿化、景观、环卫、消防等用水，", .priority, "优先", "使用再生水、雨水"⟩
theorem rule_3cc866b87cd9_38 (e : Evidence) :
    review check_3cc866b87cd9_38 e = .met ↔ fulfilled check_3cc866b87cd9_38 e :=
  met_iff check_3cc866b87cd9_38 e
example : tests check_3cc866b87cd9_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十二条（节选）　街道办事处在履行城市管理有关职责时，应当充分吸纳辖区居民、企事业单位和其他社会组织的合理意见，
办理程度核对
-/
def check_f05c7bb461dc_32 : Rule := ⟨"街道办事处在履行城市管理有关职责时，", .quality, "充分", "吸纳辖区居民、企事业单位和其他社会组织的合理意见"⟩
theorem rule_f05c7bb461dc_32 (e : Evidence) :
    review check_f05c7bb461dc_32 e = .met ↔ fulfilled check_f05c7bb461dc_32 e :=
  met_iff check_f05c7bb461dc_32 e
example : tests check_f05c7bb461dc_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十五条（节选）　负责轨道交通勘察、设计、施工、监理、施工图审查、监测、质量检测等工作的单位应当依法承担质量、安全等相应责任。
行动合法性核对
-/
def check_2ed894ca30c5_15 : Rule := ⟨"负责轨道交通勘察、设计、施工、监理、施工图审查、监测、质量检测等工作的单位", .lawful, "依法", "承担质量、安全等相应责任"⟩
theorem rule_2ed894ca30c5_15 (e : Evidence) :
    review check_2ed894ca30c5_15 e = .met ↔ fulfilled check_2ed894ca30c5_15 e :=
  met_iff check_2ed894ca30c5_15 e
example : tests check_2ed894ca30c5_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第二十条（节选）　公主岭市人民政府应当严格执行流域生态环境分区管控方案和准入清单，
办理程度核对
-/
def check_a5f58f2ad871_20 : Rule := ⟨"公主岭市人民政府", .quality, "严格", "执行流域生态环境分区管控方案和准入清单"⟩
theorem rule_a5f58f2ad871_20 (e : Evidence) :
    review check_a5f58f2ad871_20 e = .met ↔ fulfilled check_a5f58f2ad871_20 e :=
  met_iff check_a5f58f2ad871_20 e
example : tests check_a5f58f2ad871_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十六条（节选）　对入区建设的重大汽车及零部件项目，应当优先提供用地需求。
行动优先性核对
-/
def check_9a4f77c01dfc_26 : Rule := ⟨"对入区建设的重大汽车及零部件项目，", .priority, "优先", "提供用地需求"⟩
theorem rule_9a4f77c01dfc_26 (e : Evidence) :
    review check_9a4f77c01dfc_26 e = .met ↔ fulfilled check_9a4f77c01dfc_26 e :=
  met_iff check_9a4f77c01dfc_26 e
example : tests check_9a4f77c01dfc_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第六条（节选）　度假区管委会应当按照精简、统一、效能的原则设立工作部门，
行动与明示依据核对
-/
def check_1be11c7ab170_6 : Rule := ⟨"度假区管委会", .reference, "按照精简、统一、效能的原则", "设立工作部门"⟩
theorem rule_1be11c7ab170_6 (e : Evidence) :
    review check_1be11c7ab170_6 e = .met ↔ fulfilled check_1be11c7ab170_6 e :=
  met_iff check_1be11c7ab170_6 e
example : tests check_1be11c7ab170_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十九条（节选）　高新区急需的各类人才及其家属，需要在本市落户的，市有关部门应当优先予以落户。
行动优先性核对
-/
def check_4604e8b75234_39 : Rule := ⟨"高新区急需的各类人才及其家属，需要在本市落户的，市有关部门", .priority, "优先", "予以落户"⟩
theorem rule_4604e8b75234_39 (e : Evidence) :
    review check_4604e8b75234_39 e = .met ↔ fulfilled check_4604e8b75234_39 e :=
  met_iff check_4604e8b75234_39 e
example : tests check_4604e8b75234_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
