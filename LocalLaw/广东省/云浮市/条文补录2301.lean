import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十二条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_2a8025cadf57_62 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_2a8025cadf57_62 (e : Evidence) :
    review check_2a8025cadf57_62 e = .met ↔ fulfilled check_2a8025cadf57_62 e :=
  met_iff check_2a8025cadf57_62 e
example : tests check_2a8025cadf57_62 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第十一条（节选）　镇人民政府、街道办事处应当将市容和环境卫生责任区具体范围和责任要求书面告知责任人，与责任人签订市容和环境卫生管理责任书，并将责任人、责任要求、监督电话等内容在责任区范围内显著位置张贴公示。
并列行为核对
-/
def check_00aef399f7f7_11 : Rule := ⟨"镇人民政府、街道办事处", "将市容和环境卫生责任区具体范围和责任要求书面告知责任人，与责任人签订市容和环境卫生管理责任书", .none, "将责任人、责任要求、监督电话等内容在责任区范围内显著位置张贴公示"⟩
theorem rule_00aef399f7f7_11 (e : Evidence) :
    review check_00aef399f7f7_11 e = .met ↔ fulfilled check_00aef399f7f7_11 e :=
  met_iff check_00aef399f7f7_11 e
example : tests check_00aef399f7f7_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第八条（节选）　工业园区的规划、建设和发展应当符合生态环境分区管控要求，全面落实环境影响评价制度，严格生态环境准入条件，并采取生态保护和污染控制措施，
并列行为核对
-/
def check_116f64bd05ae_8 : Rule := ⟨"工业园区的规划、建设和发展", "符合生态环境分区管控要求，全面落实环境影响评价制度，严格生态环境准入条件", .none, "采取生态保护和污染控制措施"⟩
theorem rule_116f64bd05ae_8 (e : Evidence) :
    review check_116f64bd05ae_8 e = .met ↔ fulfilled check_116f64bd05ae_8 e :=
  met_iff check_116f64bd05ae_8 e
example : tests check_116f64bd05ae_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十二条（节选）　城镇排水主管部门应当组织有关部门对城镇排水与污水处理规划的执行情况进行监督检查，定期对规划实施情况进行评估，并将评估结果向本级人民政府报告。
并列行为核对
-/
def check_a17d194bf51c_12 : Rule := ⟨"城镇排水主管部门", "组织有关部门对城镇排水与污水处理规划的执行情况进行监督检查，定期对规划实施情况进行评估", .none, "将评估结果向本级人民政府报告"⟩
theorem rule_a17d194bf51c_12 (e : Evidence) :
    review check_a17d194bf51c_12 e = .met ↔ fulfilled check_a17d194bf51c_12 e :=
  met_iff check_a17d194bf51c_12 e
example : tests check_a17d194bf51c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十九条（节选）　暴雨灾害应急处置工作结束后，市、县（市、区）人民政府应当组织应急管理等有关部门和单位及时查明暴雨灾害的发生经过和原因，从预报预警、应急响应、救援保障和工程防御等方面进行总结，制定改进措施，并向上一级人民政府报告。
并列行为核对
-/
def check_a3bfdf7b4694_29 : Rule := ⟨"暴雨灾害应急处置工作结束后，市、县（市、区）人民政府", "组织应急管理等有关部门和单位及时查明暴雨灾害的发生经过和原因，从预报预警、应急响应、救援保障和工程防御等方面进行总结，制定改进措施", .none, "向上一级人民政府报告"⟩
theorem rule_a3bfdf7b4694_29 (e : Evidence) :
    review check_a3bfdf7b4694_29 e = .met ↔ fulfilled check_a3bfdf7b4694_29 e :=
  met_iff check_a3bfdf7b4694_29 e
example : tests check_a3bfdf7b4694_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十七条（节选）　运输生活垃圾的单位应当建立台账，记录每日运输的生活垃圾的种类、数量、去向等信息，并定期向所在地的县级人民政府环境卫生主管部门报送数据。
并列时效核对
-/
def check_00da94801d25_17 : Rule := ⟨"运输生活垃圾的单位", "建立台账，记录每日运输的生活垃圾的种类、数量、去向等信息", .timing "定期", "向所在地的县级人民政府环境卫生主管部门报送数据"⟩
theorem rule_00da94801d25_17 (e : Evidence) :
    review check_00da94801d25_17 e = .met ↔ fulfilled check_00da94801d25_17 e :=
  met_iff check_00da94801d25_17 e
example : tests check_00da94801d25_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十七条（节选）　市、县（市、区）人民政府自然资源主管部门应当把生活垃圾处理专项规划中确定的生活垃圾处理设施用地，纳入详细规划，并依法向社会公布。
并列依据核对
-/
def check_00da94801d25_27 : Rule := ⟨"市、县（市、区）人民政府自然资源主管部门", "把生活垃圾处理专项规划中确定的生活垃圾处理设施用地，纳入详细规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_00da94801d25_27 (e : Evidence) :
    review check_00da94801d25_27 e = .met ↔ fulfilled check_00da94801d25_27 e :=
  met_iff check_00da94801d25_27 e
example : tests check_00da94801d25_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十五条（节选）　畜禽养殖场应当保证其污染防治设施正常运行，建立设施运行管理台账，记载设施运行和污染物的处理、排放、综合利用等事项，并且保存记载事项的原始记录。
并列行为核对
-/
def check_212ff0d5ddb7_15 : Rule := ⟨"畜禽养殖场", "保证其污染防治设施正常运行，建立设施运行管理台账，记载设施运行和污染物的处理、排放、综合利用等事项", .none, "保存记载事项的原始记录"⟩
theorem rule_212ff0d5ddb7_15 (e : Evidence) :
    review check_212ff0d5ddb7_15 e = .met ↔ fulfilled check_212ff0d5ddb7_15 e :=
  met_iff check_212ff0d5ddb7_15 e
example : tests check_212ff0d5ddb7_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十六条（节选）　畜禽养殖户应当保证其污染防治设施正常运行，建立畜禽养殖污染物处理台账，记载污染物的处理、排放、综合利用等事项，并且保存记载事项的原始记录。
并列行为核对
-/
def check_212ff0d5ddb7_16 : Rule := ⟨"畜禽养殖户", "保证其污染防治设施正常运行，建立畜禽养殖污染物处理台账，记载污染物的处理、排放、综合利用等事项", .none, "保存记载事项的原始记录"⟩
theorem rule_212ff0d5ddb7_16 (e : Evidence) :
    review check_212ff0d5ddb7_16 e = .met ↔ fulfilled check_212ff0d5ddb7_16 e :=
  met_iff check_212ff0d5ddb7_16 e
example : tests check_212ff0d5ddb7_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十六条（节选）　在磨刀山遗址保护范围和建设控制地带内进行绿化、美化活动，应当按照不破坏遗址本体、保护地形地貌、改善生态环境的原则进行，并符合磨刀山遗址保护规划的规定。
并列行为核对
-/
def check_ff5339fdfd24_16 : Rule := ⟨"在磨刀山遗址保护范围和建设控制地带内进行绿化、美化活动，", "按照不破坏遗址本体、保护地形地貌、改善生态环境的原则进行", .none, "符合磨刀山遗址保护规划的规定"⟩
theorem rule_ff5339fdfd24_16 (e : Evidence) :
    review check_ff5339fdfd24_16 e = .met ↔ fulfilled check_ff5339fdfd24_16 e :=
  met_iff check_ff5339fdfd24_16 e
example : tests check_ff5339fdfd24_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
