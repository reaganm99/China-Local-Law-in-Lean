import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十七条（节选）　任何单位和个人可以就规划制定、实施中的重要问题向规划编制部门或者其他有关部门提出意见建议，有关部门应当及时处理。
选项和义务分句分别核对
-/
def check_0cdb7b1f3301_37 : Rule :=
  ⟨⟨"任何单位和个人", .option, "就规划制定、实施中的重要问题向规划编制部门或者其他有关部门提出意见建议"⟩, ⟨"有关部门", .duty, "及时处理"⟩⟩
theorem rule_0cdb7b1f3301_37 (a b : Evidence) :
    verified check_0cdb7b1f3301_37.first a (review check_0cdb7b1f3301_37 a b).1 ∧
    verified check_0cdb7b1f3301_37.second b (review check_0cdb7b1f3301_37 a b).2 :=
  verified_pair check_0cdb7b1f3301_37 a b
example : tests check_0cdb7b1f3301_37 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第九条（节选）　食用农产品等批发市场交易的商品需要现场检测的，有关行政管理部门应当在场内派驻检测人员，配备相应的检测仪器和试剂，或者委托具有检测条件的批发市场经营管理者进行检测，从事检测的工作人员应当培训合格。
义务和义务分句分别核对
-/
def check_4f1af66b8aff_9 : Rule :=
  ⟨⟨"食用农产品等批发市场交易的商品需要现场检测的，有关行政管理部门", .duty, "在场内派驻检测人员，配备相应的检测仪器和试剂，或者委托具有检测条件的批发市场经营管理者进行检测"⟩, ⟨"从事检测的工作人员", .duty, "培训合格"⟩⟩
theorem rule_4f1af66b8aff_9 (a b : Evidence) :
    verified check_4f1af66b8aff_9.first a (review check_4f1af66b8aff_9 a b).1 ∧
    verified check_4f1af66b8aff_9.second b (review check_4f1af66b8aff_9 a b).2 :=
  verified_pair check_4f1af66b8aff_9 a b
example : tests check_4f1af66b8aff_9 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十条（节选）　离婚诉讼期间，夫妻一方申请查询登记在对方名下财产状况且确因客观原因不能自行收集的，人民法院应当进行调查取证，有关部门和单位应当予以协助。
义务和义务分句分别核对
-/
def check_60170d42a2fb_60 : Rule :=
  ⟨⟨"离婚诉讼期间，夫妻一方申请查询登记在对方名下财产状况且确因客观原因不能自行收集的，人民法院", .duty, "进行调查取证"⟩, ⟨"有关部门和单位", .duty, "予以协助"⟩⟩
theorem rule_60170d42a2fb_60 (a b : Evidence) :
    verified check_60170d42a2fb_60.first a (review check_60170d42a2fb_60 a b).1 ∧
    verified check_60170d42a2fb_60.second b (review check_60170d42a2fb_60 a b).2 :=
  verified_pair check_60170d42a2fb_60 a b
example : tests check_60170d42a2fb_60 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十九条（节选）　宗教团体、宗教院校、宗教活动场所收藏、使用的文物以及受国家委托代管、使用的文物，不得擅自馈赠或者转让，其他单位和个人不得擅自占用。
禁令和禁令分句分别核对
-/
def check_d24e8c610dab_39 : Rule :=
  ⟨⟨"宗教团体、宗教院校、宗教活动场所收藏、使用的文物以及受国家委托代管、使用的文物，", .ban, "擅自馈赠或者转让"⟩, ⟨"其他单位和个人", .ban, "擅自占用"⟩⟩
theorem rule_d24e8c610dab_39 (a b : Evidence) :
    verified check_d24e8c610dab_39.first a (review check_d24e8c610dab_39 a b).1 ∧
    verified check_d24e8c610dab_39.second b (review check_d24e8c610dab_39 a b).2 :=
  verified_pair check_d24e8c610dab_39 a b
example : tests check_d24e8c610dab_39 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十五条（节选）　在不影响国家安全、国家利益、社会公共利益以及他人合法权益的前提下，科研事业单位可以将其依法取得的职务科技成果的知识产权或者知识产权的长期使用权给予成果完成人；职务科技成果未形成知识产权的，可以决定由成果完成人使用、转让该职务科技成果或者以该职务科技成果作价投资。
选项和选项分句分别核对
-/
def check_4201e9beaee2_25 : Rule :=
  ⟨⟨"在不影响国家安全、国家利益、社会公共利益以及他人合法权益的前提下，科研事业单位", .option, "将其依法取得的职务科技成果的知识产权或者知识产权的长期使用权给予成果完成人"⟩, ⟨"职务科技成果未形成知识产权的，", .option, "决定由成果完成人使用、转让该职务科技成果或者以该职务科技成果作价投资"⟩⟩
theorem rule_4201e9beaee2_25 (a b : Evidence) :
    verified check_4201e9beaee2_25.first a (review check_4201e9beaee2_25 a b).1 ∧
    verified check_4201e9beaee2_25.second b (review check_4201e9beaee2_25 a b).2 :=
  verified_pair check_4201e9beaee2_25 a b
example : tests check_4201e9beaee2_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十八条（节选）　营业性文化娱乐场所发布的演出广告内容必须真实、合法、健康，禁止弄虚作假欺骗消费者。
义务和禁令分句分别核对
-/
def check_108575d75441_28 : Rule :=
  ⟨⟨"营业性文化娱乐场所发布的演出广告内容", .duty, "真实、合法、健康"⟩, ⟨"", .ban, "弄虚作假欺骗消费者"⟩⟩
theorem rule_108575d75441_28 (a b : Evidence) :
    verified check_108575d75441_28.first a (review check_108575d75441_28 a b).1 ∧
    verified check_108575d75441_28.second b (review check_108575d75441_28 a b).2 :=
  verified_pair check_108575d75441_28 a b
example : tests check_108575d75441_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十四条（节选）　市人民政府及其部门可以根据履行市场监管、社会治理和公共服务等职责的需要，按照规定的程序确定严重失信行为的认定标准，并应当征求社会公众意见。
选项和义务分句分别核对
-/
def check_a75a1106ebe2_24 : Rule :=
  ⟨⟨"市人民政府及其部门", .option, "根据履行市场监管、社会治理和公共服务等职责的需要，按照规定的程序确定严重失信行为的认定标准"⟩, ⟨"并", .duty, "征求社会公众意见"⟩⟩
theorem rule_a75a1106ebe2_24 (a b : Evidence) :
    verified check_a75a1106ebe2_24.first a (review check_a75a1106ebe2_24 a b).1 ∧
    verified check_a75a1106ebe2_24.second b (review check_a75a1106ebe2_24 a b).2 :=
  verified_pair check_a75a1106ebe2_24 a b
example : tests check_a75a1106ebe2_24 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十条（节选）　经批准在开发区内设立的国内企业，除减免税优惠必须由国家批准外，可以享受本条例规定的优惠待遇。
义务和选项分句分别核对
-/
def check_7e9c7fa3b794_20 : Rule :=
  ⟨⟨"经批准在开发区内设立的国内企业，除减免税优惠", .duty, "由国家批准外"⟩, ⟨"", .option, "享受本条例规定的优惠待遇"⟩⟩
theorem rule_7e9c7fa3b794_20 (a b : Evidence) :
    verified check_7e9c7fa3b794_20.first a (review check_7e9c7fa3b794_20 a b).1 ∧
    verified check_7e9c7fa3b794_20.second b (review check_7e9c7fa3b794_20 a b).2 :=
  verified_pair check_7e9c7fa3b794_20 a b
example : tests check_7e9c7fa3b794_20 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十六条（节选）　市和区人民政府统计机构可以根据统计调查、国民经济核算、统计分析、数据评估等工作需要，向有关部门调用与统计工作有关的行政记录资料、财务资料、财政资料及其他资料，有关部门应当按照统计机构的要求及时提供。
选项和义务分句分别核对
-/
def check_09241ef1afe9_26 : Rule :=
  ⟨⟨"市和区人民政府统计机构", .option, "根据统计调查、国民经济核算、统计分析、数据评估等工作需要，向有关部门调用与统计工作有关的行政记录资料、财务资料、财政资料及其他资料"⟩, ⟨"有关部门", .duty, "按照统计机构的要求及时提供"⟩⟩
theorem rule_09241ef1afe9_26 (a b : Evidence) :
    verified check_09241ef1afe9_26.first a (review check_09241ef1afe9_26 a b).1 ∧
    verified check_09241ef1afe9_26.second b (review check_09241ef1afe9_26 a b).2 :=
  verified_pair check_09241ef1afe9_26 a b
example : tests check_09241ef1afe9_26 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十七条（节选）　补选区和乡镇人民代表大会代表，各政党、各人民团体可以联合或者单独分别向区人民代表大会常务委员会和乡镇人民代表大会主席团推荐代表候选人；本选区选民十人以上联名也可以向区人民代表大会常务委员会或者乡镇人民代表大会主席团推荐代表候选人。
选项和选项分句分别核对
-/
def check_a0cea540447a_17 : Rule :=
  ⟨⟨"补选区和乡镇人民代表大会代表，各政党、各人民团体", .option, "联合或者单独分别向区人民代表大会常务委员会和乡镇人民代表大会主席团推荐代表候选人"⟩, ⟨"本选区选民十人以上联名也", .option, "向区人民代表大会常务委员会或者乡镇人民代表大会主席团推荐代表候选人"⟩⟩
theorem rule_a0cea540447a_17 (a b : Evidence) :
    verified check_a0cea540447a_17.first a (review check_a0cea540447a_17 a b).1 ∧
    verified check_a0cea540447a_17.second b (review check_a0cea540447a_17 a b).2 :=
  verified_pair check_a0cea540447a_17 a b
example : tests check_a0cea540447a_17 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十七条（节选）　禁止船舶向黄浦江、苏州河排放生活污水、含油污水，禁止船舶向其他内河通航水域排放含油污水。
禁令和禁令分句分别核对
-/
def check_9a97b3fe4cc8_17 : Rule :=
  ⟨⟨"", .ban, "船舶向黄浦江、苏州河排放生活污水、含油污水"⟩, ⟨"", .ban, "船舶向其他内河通航水域排放含油污水"⟩⟩
theorem rule_9a97b3fe4cc8_17 (a b : Evidence) :
    verified check_9a97b3fe4cc8_17.first a (review check_9a97b3fe4cc8_17 a b).1 ∧
    verified check_9a97b3fe4cc8_17.second b (review check_9a97b3fe4cc8_17 a b).2 :=
  verified_pair check_9a97b3fe4cc8_17 a b
example : tests check_9a97b3fe4cc8_17 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第九条（节选）　防汛专项规划确定保留的防汛工程设施用地，应当予以公告；未经法定程序，不得改变其用途。
义务和禁令分句分别核对
-/
def check_80cb2a349fed_9 : Rule :=
  ⟨⟨"防汛专项规划确定保留的防汛工程设施用地，", .duty, "予以公告"⟩, ⟨"未经法定程序，", .ban, "改变其用途"⟩⟩
theorem rule_80cb2a349fed_9 (a b : Evidence) :
    verified check_80cb2a349fed_9.first a (review check_80cb2a349fed_9 a b).1 ∧
    verified check_80cb2a349fed_9.second b (review check_80cb2a349fed_9 a b).2 :=
  verified_pair check_80cb2a349fed_9 a b
example : tests check_80cb2a349fed_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十五条（节选）　在汛期，各级防汛指挥机构应当安排专人值班，负责协调、指导、监督本辖区内的防汛工作；有防汛任务的部门和单位应当安排专人值班，负责本部门、本单位的防汛工作。
义务和义务分句分别核对
-/
def check_80cb2a349fed_35 : Rule :=
  ⟨⟨"在汛期，各级防汛指挥机构", .duty, "安排专人值班，负责协调、指导、监督本辖区内的防汛工作"⟩, ⟨"有防汛任务的部门和单位", .duty, "安排专人值班，负责本部门、本单位的防汛工作"⟩⟩
theorem rule_80cb2a349fed_35 (a b : Evidence) :
    verified check_80cb2a349fed_35.first a (review check_80cb2a349fed_35 a b).1 ∧
    verified check_80cb2a349fed_35.second b (review check_80cb2a349fed_35 a b).2 :=
  verified_pair check_80cb2a349fed_35 a b
example : tests check_80cb2a349fed_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
