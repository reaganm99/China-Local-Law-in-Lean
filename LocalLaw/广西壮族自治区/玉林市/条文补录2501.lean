import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十六条（节选）　九洲江流域的畜禽养殖场、养殖小区和养殖专业户应当按照规定建设污染防治配套设施，
行动与明示依据核对
-/
def check_5958eb69a7e1_16 : Rule := ⟨"九洲江流域的畜禽养殖场、养殖小区和养殖专业户", .reference, "按照规定", "建设污染防治配套设施"⟩
theorem rule_5958eb69a7e1_16 (e : Evidence) :
    review check_5958eb69a7e1_16 e = .met ↔ fulfilled check_5958eb69a7e1_16 e :=
  met_iff check_5958eb69a7e1_16 e
example : tests check_5958eb69a7e1_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十二条（节选）　从事一切生产活动的单位和个人应当依法采取水土保持措施，
行动合法性核对
-/
def check_5958eb69a7e1_32 : Rule := ⟨"从事一切生产活动的单位和个人", .lawful, "依法", "采取水土保持措施"⟩
theorem rule_5958eb69a7e1_32 (e : Evidence) :
    review check_5958eb69a7e1_32 e = .met ↔ fulfilled check_5958eb69a7e1_32 e :=
  met_iff check_5958eb69a7e1_32 e
example : tests check_5958eb69a7e1_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第二十七条（节选）　镇人民政府、街道办事处应当根据传统村落保护发展规划和历史建筑修缮计划制定历史建筑修缮实施方案、传统村落风貌整治方案，
行动与明示依据核对
-/
def check_654e8fc2e62e_27 : Rule := ⟨"镇人民政府、街道办事处", .reference, "根据传统村落保护发展规划和历史建筑修缮计划", "制定历史建筑修缮实施方案、传统村落风貌整治方案"⟩
theorem rule_654e8fc2e62e_27 (e : Evidence) :
    review check_654e8fc2e62e_27 e = .met ↔ fulfilled check_654e8fc2e62e_27 e :=
  met_iff check_654e8fc2e62e_27 e
example : tests check_654e8fc2e62e_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第九条（节选）　村民委员会等村级组织应当按照村级小微权力清单以及运行程序办理相关村级事务。
行动与明示依据核对
-/
def check_64aa5dbb1016_9 : Rule := ⟨"村民委员会等村级组织", .reference, "按照村级小微权力清单以及运行程序", "办理相关村级事务"⟩
theorem rule_64aa5dbb1016_9 (e : Evidence) :
    review check_64aa5dbb1016_9 e = .met ↔ fulfilled check_64aa5dbb1016_9 e :=
  met_iff check_64aa5dbb1016_9 e
example : tests check_64aa5dbb1016_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十五条（节选）　市、县（市、区）人民政府应当积极推进秸秆综合利用示范项目建设，
办理程度核对
-/
def check_3d3bfb6d609e_15 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "推进秸秆综合利用示范项目建设"⟩
theorem rule_3d3bfb6d609e_15 (e : Evidence) :
    review check_3d3bfb6d609e_15 e = .met ↔ fulfilled check_3d3bfb6d609e_15 e :=
  met_iff check_3d3bfb6d609e_15 e
example : tests check_3d3bfb6d609e_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十九条（节选）　市、县（市、区）人民政府应当积极发展以秸秆为原料的加工业，
办理程度核对
-/
def check_3d3bfb6d609e_19 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "发展以秸秆为原料的加工业"⟩
theorem rule_3d3bfb6d609e_19 (e : Evidence) :
    review check_3d3bfb6d609e_19 e = .met ↔ fulfilled check_3d3bfb6d609e_19 e :=
  met_iff check_3d3bfb6d609e_19 e
example : tests check_3d3bfb6d609e_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第二十一条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_ff8c0b74d175_21 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的立法项目的调研、起草、论证等相关工作"⟩
theorem rule_ff8c0b74d175_21 (e : Evidence) :
    review check_ff8c0b74d175_21 e = .met ↔ fulfilled check_ff8c0b74d175_21 e :=
  met_iff check_ff8c0b74d175_21 e
example : tests check_ff8c0b74d175_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第八条（节选）　绩效管理考评单位、绩效责任单位应当依据党委和政府重大决策部署、本行政区域发展目标、人民群众重大关切诉求以及地方发展特色、部门职能职责设置年度绩效目标。
行动与明示依据核对
-/
def check_9e157b928472_8 : Rule := ⟨"绩效管理考评单位、绩效责任单位", .reference, "依据党委和政府重大决策部署、本行政区域发展目标、人民群众重大关切诉求以及地方发展特色、部门职能职责", "设置年度绩效目标"⟩
theorem rule_9e157b928472_8 (e : Evidence) :
    review check_9e157b928472_8 e = .met ↔ fulfilled check_9e157b928472_8 e :=
  met_iff check_9e157b928472_8 e
example : tests check_9e157b928472_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
