import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十三条（节选）　人民调解委员会在调解纠纷前，应当以口头或者书面的形式告知纠纷当事人人民调解的性质、原则、效力，以及纠纷当事人在调解活动中享有的权利和承担的义务。
事项发生阶段核对
-/
def check_dffff1f9936f_33 : Rule :=
  ⟨"人民调解委员会在调解纠纷", .before, "", .duty, "以口头或者书面的形式告知纠纷当事人人民调解的性质、原则、效力，以及纠纷当事人在调解活动中享有的权利和承担的义务"⟩
theorem rule_dffff1f9936f_33 (e : Evidence) :
    (review check_dffff1f9936f_33 e = .missing ∨ review check_dffff1f9936f_33 e = .prohibited) ↔
    conflict check_dffff1f9936f_33 e := conflict_iff check_dffff1f9936f_33 e
example : tests check_dffff1f9936f_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三十一条（节选）　经检测超限的货物运输车辆，未能提供超限运输车辆通行证的，收费公路经营企业应当拒绝其通行，并及时报告公路管理机构。
条件与规范方向核对
-/
def check_a731c7e7d414_31 : Rule :=
  ⟨"经检测超限的货物运输车辆，未能提供超限运输车辆通行证", .condition, "收费公路经营企业", .duty, "拒绝其通行，并及时报告公路管理机构"⟩
theorem rule_a731c7e7d414_31 (e : Evidence) :
    (review check_a731c7e7d414_31 e = .missing ∨ review check_a731c7e7d414_31 e = .prohibited) ↔
    conflict check_a731c7e7d414_31 e := conflict_iff check_a731c7e7d414_31 e
example : tests check_a731c7e7d414_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第五十四条（节选）　本条例施行前根据《杭州市历史文化街区和历史建筑保护条例》公布的市、县（市）历史文化街区，符合规定条件的，可以依照本条例相关规定确定并公布为历史风貌区。
条件与规范方向核对
-/
def check_f480ea87c881_54 : Rule :=
  ⟨"本条例施行前根据《杭州市历史文化街区和历史建筑保护条例》公布的市、县（市）历史文化街区，符合规定条件", .condition, "", .option, "依照本条例相关规定确定并公布为历史风貌区"⟩
theorem rule_f480ea87c881_54 (e : Evidence) :
    (review check_f480ea87c881_54 e = .missing ∨ review check_f480ea87c881_54 e = .prohibited) ↔
    conflict check_f480ea87c881_54 e := conflict_iff check_f480ea87c881_54 e
example : tests check_f480ea87c881_54 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第二十七条（节选）　驾驶员在载客途中无正当理由中断服务，或者未经乘客同意搭载其他人员的，乘客有权拒绝支付运费。
条件与规范方向核对
-/
def check_4aceeae286f2_27 : Rule :=
  ⟨"驾驶员在载客途中无正当理由中断服务，或者未经乘客同意搭载其他人员", .condition, "乘客", .right, "拒绝支付运费"⟩
theorem rule_4aceeae286f2_27 (e : Evidence) :
    (review check_4aceeae286f2_27 e = .missing ∨ review check_4aceeae286f2_27 e = .prohibited) ↔
    conflict check_4aceeae286f2_27 e := conflict_iff check_4aceeae286f2_27 e
example : tests check_4aceeae286f2_27 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十七条（节选）　逾期仍不腾退过渡房的，补偿人可以向人民法院提起诉讼。
条件与规范方向核对
-/
def check_ba0a3112b7a6_27 : Rule :=
  ⟨"逾期仍不腾退过渡房", .condition, "补偿人", .option, "向人民法院提起诉讼"⟩
theorem rule_ba0a3112b7a6_27 (e : Evidence) :
    (review check_ba0a3112b7a6_27 e = .missing ∨ review check_ba0a3112b7a6_27 e = .prohibited) ↔
    conflict check_ba0a3112b7a6_27 e := conflict_iff check_ba0a3112b7a6_27 e
example : tests check_ba0a3112b7a6_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二十条（节选）　编制城市防洪规划、城市内涝防治规划、防御洪水方案涉及向湿地公园泄洪排涝的，应当事先进行研究论证，减少对湿地公园生态系统的不利影响。
条件与规范方向核对
-/
def check_4a4ad3f009f2_20 : Rule :=
  ⟨"编制城市防洪规划、城市内涝防治规划、防御洪水方案涉及向湿地公园泄洪排涝", .condition, "", .duty, "事先进行研究论证，减少对湿地公园生态系统的不利影响"⟩
theorem rule_4a4ad3f009f2_20 (e : Evidence) :
    (review check_4a4ad3f009f2_20 e = .missing ∨ review check_4a4ad3f009f2_20 e = .prohibited) ↔
    conflict check_4a4ad3f009f2_20 e := conflict_iff check_4a4ad3f009f2_20 e
example : tests check_4a4ad3f009f2_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
