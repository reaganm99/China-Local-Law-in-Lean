import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十七条（节选）　事故责任人应当依法承担损害赔偿责任。
行动合法性核对
-/
def check_77ce52110c66_27 : Rule := ⟨"事故责任人", .lawful, "依法", "承担损害赔偿责任"⟩
theorem rule_77ce52110c66_27 (e : Evidence) :
    review check_77ce52110c66_27 e = .met ↔ fulfilled check_77ce52110c66_27 e :=
  met_iff check_77ce52110c66_27 e
example : tests check_77ce52110c66_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十六条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_008ac7551bd8_36 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_008ac7551bd8_36 (e : Evidence) :
    review check_008ac7551bd8_36 e = .met ↔ fulfilled check_008ac7551bd8_36 e :=
  met_iff check_008ac7551bd8_36 e
example : tests check_008ac7551bd8_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十九条（节选）　有关专门委员会和常务委员会工作机构，应当提前参与有关部门法规草案的起草工作。
行动时效性核对
-/
def check_008ac7551bd8_39 : Rule := ⟨"有关专门委员会和常务委员会工作机构，", .timing, "提前", "参与有关部门法规草案的起草工作"⟩
theorem rule_008ac7551bd8_39 (e : Evidence) :
    review check_008ac7551bd8_39 e = .met ↔ fulfilled check_008ac7551bd8_39 e :=
  met_iff check_008ac7551bd8_39 e
example : tests check_008ac7551bd8_39 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第七条（节选）　建设监控报警系统，应当充分利用现有的网络资源，
办理程度核对
-/
def check_e87cadd6622b_7 : Rule := ⟨"建设监控报警系统，", .quality, "充分", "利用现有的网络资源"⟩
theorem rule_e87cadd6622b_7 (e : Evidence) :
    review check_e87cadd6622b_7 e = .met ↔ fulfilled check_e87cadd6622b_7 e :=
  met_iff check_e87cadd6622b_7 e
example : tests check_e87cadd6622b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十一条（节选）　新建、改建、扩建可能产生噪声污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_7ce56fcc2d7c_11 : Rule := ⟨"新建、改建、扩建可能产生噪声污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_7ce56fcc2d7c_11 (e : Evidence) :
    review check_7ce56fcc2d7c_11 e = .met ↔ fulfilled check_7ce56fcc2d7c_11 e :=
  met_iff check_7ce56fcc2d7c_11 e
example : tests check_7ce56fcc2d7c_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十五条（节选）　水价调整应当按照程序报请批准。
行动与明示依据核对
-/
def check_148f56f02fb0_25 : Rule := ⟨"水价调整", .reference, "按照程序", "报请批准"⟩
theorem rule_148f56f02fb0_25 (e : Evidence) :
    review check_148f56f02fb0_25 e = .met ↔ fulfilled check_148f56f02fb0_25 e :=
  met_iff check_148f56f02fb0_25 e
example : tests check_148f56f02fb0_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十六条（节选）　城市用水高峰期和城市供水紧缺时，应当优先保证居民生活用水，
行动优先性核对
-/
def check_148f56f02fb0_26 : Rule := ⟨"城市用水高峰期和城市供水紧缺时，", .priority, "优先", "保证居民生活用水"⟩
theorem rule_148f56f02fb0_26 (e : Evidence) :
    review check_148f56f02fb0_26 e = .met ↔ fulfilled check_148f56f02fb0_26 e :=
  met_iff check_148f56f02fb0_26 e
example : tests check_148f56f02fb0_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十七条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准的再生水。
行动优先性核对
-/
def check_148f56f02fb0_47 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准的再生水"⟩
theorem rule_148f56f02fb0_47 (e : Evidence) :
    review check_148f56f02fb0_47 e = .met ↔ fulfilled check_148f56f02fb0_47 e :=
  met_iff check_148f56f02fb0_47 e
example : tests check_148f56f02fb0_47 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五十一条（节选）　使用再生水实行计量收费，用户应当按照规定缴纳水费。
行动与明示依据核对
-/
def check_148f56f02fb0_51 : Rule := ⟨"使用再生水实行计量收费，用户", .reference, "按照规定", "缴纳水费"⟩
theorem rule_148f56f02fb0_51 (e : Evidence) :
    review check_148f56f02fb0_51 e = .met ↔ fulfilled check_148f56f02fb0_51 e :=
  met_iff check_148f56f02fb0_51 e
example : tests check_148f56f02fb0_51 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十六条（节选）　乘客应当按照规定的标准支付车费和过桥、过路等费用。
行动与明示依据核对
-/
def check_c8cff48f3701_16 : Rule := ⟨"乘客", .reference, "按照规定的标准", "支付车费和过桥、过路等费用"⟩
theorem rule_c8cff48f3701_16 (e : Evidence) :
    review check_c8cff48f3701_16 e = .met ↔ fulfilled check_c8cff48f3701_16 e :=
  met_iff check_c8cff48f3701_16 e
example : tests check_c8cff48f3701_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十三条（节选）　设计单位、施工单位、工程监理单位及其注册执业人员，应当按照建筑节能标准进行设计、施工、监理。
行动与明示依据核对
-/
def check_7a9044e63150_13 : Rule := ⟨"设计单位、施工单位、工程监理单位及其注册执业人员，", .reference, "按照建筑节能标准", "进行设计、施工、监理"⟩
theorem rule_7a9044e63150_13 (e : Evidence) :
    review check_7a9044e63150_13 e = .met ↔ fulfilled check_7a9044e63150_13 e :=
  met_iff check_7a9044e63150_13 e
example : tests check_7a9044e63150_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十二条（节选）　市、县（市）区人民政府应当充分运用大数据等新兴技术，
办理程度核对
-/
def check_92b08fe211a7_32 : Rule := ⟨"市、县（市）区人民政府", .quality, "充分", "运用大数据等新兴技术"⟩
theorem rule_92b08fe211a7_32 (e : Evidence) :
    review check_92b08fe211a7_32 e = .met ↔ fulfilled check_92b08fe211a7_32 e :=
  met_iff check_92b08fe211a7_32 e
example : tests check_92b08fe211a7_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三十条（节选）　餐饮等行业的生产经营单位使用燃气的，应当依法配备安全生产管理人员，
行动合法性核对
-/
def check_874ad26f884a_30 : Rule := ⟨"餐饮等行业的生产经营单位使用燃气的，", .lawful, "依法", "配备安全生产管理人员"⟩
theorem rule_874ad26f884a_30 (e : Evidence) :
    review check_874ad26f884a_30 e = .met ↔ fulfilled check_874ad26f884a_30 e :=
  met_iff check_874ad26f884a_30 e
example : tests check_874ad26f884a_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第九条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_2ca310dfe2c6_9 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_2ca310dfe2c6_9 (e : Evidence) :
    review check_2ca310dfe2c6_9 e = .met ↔ fulfilled check_2ca310dfe2c6_9 e :=
  met_iff check_2ca310dfe2c6_9 e
example : tests check_2ca310dfe2c6_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十八条（节选）　行政执法主体应当严格执行国家有关罚没收入的规定，
办理程度核对
-/
def check_2ce60144cea6_18 : Rule := ⟨"行政执法主体", .quality, "严格", "执行国家有关罚没收入的规定"⟩
theorem rule_2ce60144cea6_18 (e : Evidence) :
    review check_2ce60144cea6_18 e = .met ↔ fulfilled check_2ce60144cea6_18 e :=
  met_iff check_2ce60144cea6_18 e
example : tests check_2ce60144cea6_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第五条（节选）　发展改革、教育、民政、自然资源、生态环境、交通运输、文化和旅游、林草和园林管理等有关部门和银川经济技术开发区管理委员会，应当按照各自职责做好西夏陵保护相关工作。
行动与明示依据核对
-/
def check_0214f6837fd9_5 : Rule := ⟨"发展改革、教育、民政、自然资源、生态环境、交通运输、文化和旅游、林草和园林管理等有关部门和银川经济技术开发区管理委员会，", .reference, "按照各自职责", "做好西夏陵保护相关工作"⟩
theorem rule_0214f6837fd9_5 (e : Evidence) :
    review check_0214f6837fd9_5 e = .met ↔ fulfilled check_0214f6837fd9_5 e :=
  met_iff check_0214f6837fd9_5 e
example : tests check_0214f6837fd9_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十一条（节选）　广播、电视、报刊、网站等新闻媒体应当积极开展志愿服务活动的公益性宣传。
办理程度核对
-/
def check_c05034812ede_11 : Rule := ⟨"广播、电视、报刊、网站等新闻媒体", .quality, "积极", "开展志愿服务活动的公益性宣传"⟩
theorem rule_c05034812ede_11 (e : Evidence) :
    review check_c05034812ede_11 e = .met ↔ fulfilled check_c05034812ede_11 e :=
  met_iff check_c05034812ede_11 e
example : tests check_c05034812ede_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
