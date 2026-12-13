import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八十二条（节选）　有关专门委员会、常务委员会工作机构可以对报送备案的规章和其他规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_52bf21deac90_82 : Rule :=
  ⟨⟨"有关专门委员会、常务委员会工作机构", .option, "对报送备案的规章和其他规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_52bf21deac90_82 (a b : Evidence) :
    verified check_52bf21deac90_82.first a (review check_52bf21deac90_82 a b).1 ∧
    verified check_52bf21deac90_82.second b (review check_52bf21deac90_82 a b).2 :=
  verified_pair check_52bf21deac90_82 a b
example : tests check_52bf21deac90_82 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十五条（节选）　国家出资企业应当依照国家有关法律法规和企业章程分配利润，履行出资人职责的机构应当监督国家出资企业及时、足额上缴国有资本收入。
义务和义务分句分别核对
-/
def check_1607f82761db_35 : Rule :=
  ⟨⟨"国家出资企业", .duty, "依照国家有关法律法规和企业章程分配利润"⟩, ⟨"履行出资人职责的机构", .duty, "监督国家出资企业及时、足额上缴国有资本收入"⟩⟩
theorem rule_1607f82761db_35 (a b : Evidence) :
    verified check_1607f82761db_35.first a (review check_1607f82761db_35 a b).1 ∧
    verified check_1607f82761db_35.second b (review check_1607f82761db_35 a b).2 :=
  verified_pair check_1607f82761db_35 a b
example : tests check_1607f82761db_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十八条（节选）　新任职的企业工会主席、副主席，应当在一年内参加上级工会组织的岗位业务培训，企业应当予以支持。
义务和义务分句分别核对
-/
def check_a5e0560f81e7_18 : Rule :=
  ⟨⟨"新任职的企业工会主席、副主席，", .duty, "在一年内参加上级工会组织的岗位业务培训"⟩, ⟨"企业", .duty, "予以支持"⟩⟩
theorem rule_a5e0560f81e7_18 (a b : Evidence) :
    verified check_a5e0560f81e7_18.first a (review check_a5e0560f81e7_18 a b).1 ∧
    verified check_a5e0560f81e7_18.second b (review check_a5e0560f81e7_18 a b).2 :=
  verified_pair check_a5e0560f81e7_18 a b
example : tests check_a5e0560f81e7_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十七条（节选）　财政预算单位开展改革创新所需要的工作经费应当纳入部门预算，其他单位应当保障必要的改革工作经费。
义务和义务分句分别核对
-/
def check_48e33b1633c8_27 : Rule :=
  ⟨⟨"财政预算单位开展改革创新所需要的工作经费", .duty, "纳入部门预算"⟩, ⟨"其他单位", .duty, "保障必要的改革工作经费"⟩⟩
theorem rule_48e33b1633c8_27 (a b : Evidence) :
    verified check_48e33b1633c8_27.first a (review check_48e33b1633c8_27 a b).1 ∧
    verified check_48e33b1633c8_27.second b (review check_48e33b1633c8_27 a b).2 :=
  verified_pair check_48e33b1633c8_27 a b
example : tests check_48e33b1633c8_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第三十四条（节选）　供养资金应当全部用于供养对象的生活，任何单位和个人不得贪污、挪用、截留或者私分。
义务和禁令分句分别核对
-/
def check_d1ef06c1e5ea_34 : Rule :=
  ⟨⟨"供养资金", .duty, "全部用于供养对象的生活"⟩, ⟨"任何单位和个人", .ban, "贪污、挪用、截留或者私分"⟩⟩
theorem rule_d1ef06c1e5ea_34 (a b : Evidence) :
    verified check_d1ef06c1e5ea_34.first a (review check_d1ef06c1e5ea_34 a b).1 ∧
    verified check_d1ef06c1e5ea_34.second b (review check_d1ef06c1e5ea_34 a b).2 :=
  verified_pair check_d1ef06c1e5ea_34 a b
example : tests check_d1ef06c1e5ea_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第五十条（节选）　发证机关办理变更手续时，对于发生本条例第四十八条中（一）、（二）、（五）类情形的，应当依据变更后的承包合同分别在土地承包经营权证及土地承包经营权证登记簿中作变更登记；发生（三）、（四）类情形的，应当收回原承包合同及土地承包经营权证，依据变更后的合同颁发权证，重新登记。
义务和义务分句分别核对
-/
def check_5f82e110aae9_50 : Rule :=
  ⟨⟨"发证机关办理变更手续时，对于发生本条例第四十八条中（一）、（二）、（五）类情形的，", .duty, "依据变更后的承包合同分别在土地承包经营权证及土地承包经营权证登记簿中作变更登记"⟩, ⟨"发生（三）、（四）类情形的，", .duty, "收回原承包合同及土地承包经营权证，依据变更后的合同颁发权证，重新登记"⟩⟩
theorem rule_5f82e110aae9_50 (a b : Evidence) :
    verified check_5f82e110aae9_50.first a (review check_5f82e110aae9_50 a b).1 ∧
    verified check_5f82e110aae9_50.second b (review check_5f82e110aae9_50 a b).2 :=
  verified_pair check_5f82e110aae9_50 a b
example : tests check_5f82e110aae9_50 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十八条（节选）　国家投资兴建的避水楼、转移安置房属国家所有，任何单位和个人不得侵占、破坏，禁止擅自改建、拆毁、转让或变卖。
禁令和禁令分句分别核对
-/
def check_65e679f0a48d_18 : Rule :=
  ⟨⟨"国家投资兴建的避水楼、转移安置房属国家所有，任何单位和个人", .ban, "侵占、破坏"⟩, ⟨"", .ban, "擅自改建、拆毁、转让或变卖"⟩⟩
theorem rule_65e679f0a48d_18 (a b : Evidence) :
    verified check_65e679f0a48d_18.first a (review check_65e679f0a48d_18 a b).1 ∧
    verified check_65e679f0a48d_18.second b (review check_65e679f0a48d_18 a b).2 :=
  verified_pair check_65e679f0a48d_18 a b
example : tests check_65e679f0a48d_18 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四条（节选）　设区的市土地行政主管部门可以在所辖区设立派出机构，县土地行政主管部门可以在所辖乡（镇）设立派出机构，负责相应区域的土地管理工作。
选项和选项分句分别核对
-/
def check_4631bcea6ac5_4 : Rule :=
  ⟨⟨"设区的市土地行政主管部门", .option, "在所辖区设立派出机构"⟩, ⟨"县土地行政主管部门", .option, "在所辖乡（镇）设立派出机构，负责相应区域的土地管理工作"⟩⟩
theorem rule_4631bcea6ac5_4 (a b : Evidence) :
    verified check_4631bcea6ac5_4.first a (review check_4631bcea6ac5_4 a b).1 ∧
    verified check_4631bcea6ac5_4.second b (review check_4631bcea6ac5_4 a b).2 :=
  verified_pair check_4631bcea6ac5_4 a b
example : tests check_4631bcea6ac5_4 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十三条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，出让人在出让前应当持相关文件向项目所在地市（县）人民政府城乡规划主管部门申请规划条件，城乡规划主管部门应当依据控制性详细规划，提出规划条件。
义务和义务分句分别核对
-/
def check_8182a9dcd187_33 : Rule :=
  ⟨⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，出让人在出让前", .duty, "持相关文件向项目所在地市（县）人民政府城乡规划主管部门申请规划条件"⟩, ⟨"城乡规划主管部门", .duty, "依据控制性详细规划，提出规划条件"⟩⟩
theorem rule_8182a9dcd187_33 (a b : Evidence) :
    verified check_8182a9dcd187_33.first a (review check_8182a9dcd187_33 a b).1 ∧
    verified check_8182a9dcd187_33.second b (review check_8182a9dcd187_33 a b).2 :=
  verified_pair check_8182a9dcd187_33 a b
example : tests check_8182a9dcd187_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第六十一条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_8ce4bcdbcd26_61 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_8ce4bcdbcd26_61 (a b : Evidence) :
    verified check_8ce4bcdbcd26_61.first a (review check_8ce4bcdbcd26_61 a b).1 ∧
    verified check_8ce4bcdbcd26_61.second b (review check_8ce4bcdbcd26_61 a b).2 :=
  verified_pair check_8ce4bcdbcd26_61 a b
example : tests check_8ce4bcdbcd26_61 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十二条（节选）　财政经济委员会或者常务委员会有关工作机构应当围绕相关审查工作组织开展调查研究，可以委托有关专业机构和人员协助初审或者提出审计意见。
义务和选项分句分别核对
-/
def check_7398f4c8ec8c_22 : Rule :=
  ⟨⟨"财政经济委员会或者常务委员会有关工作机构", .duty, "围绕相关审查工作组织开展调查研究"⟩, ⟨"", .option, "委托有关专业机构和人员协助初审或者提出审计意见"⟩⟩
theorem rule_7398f4c8ec8c_22 (a b : Evidence) :
    verified check_7398f4c8ec8c_22.first a (review check_7398f4c8ec8c_22 a b).1 ∧
    verified check_7398f4c8ec8c_22.second b (review check_7398f4c8ec8c_22 a b).2 :=
  verified_pair check_7398f4c8ec8c_22 a b
example : tests check_7398f4c8ec8c_22 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第二十五条（节选）　学校、幼儿园、托儿所除按国家和省规定收取费用外，不得另立收费项目或者提高收费标准；不得强迫或者变相强迫学生购买商品、教学辅助材料或者捐款捐物。
禁令和禁令分句分别核对
-/
def check_e363feb4d1f9_25 : Rule :=
  ⟨⟨"学校、幼儿园、托儿所除按国家和省规定收取费用外，", .ban, "另立收费项目或者提高收费标准"⟩, ⟨"", .ban, "强迫或者变相强迫学生购买商品、教学辅助材料或者捐款捐物"⟩⟩
theorem rule_e363feb4d1f9_25 (a b : Evidence) :
    verified check_e363feb4d1f9_25.first a (review check_e363feb4d1f9_25 a b).1 ∧
    verified check_e363feb4d1f9_25.second b (review check_e363feb4d1f9_25 a b).2 :=
  verified_pair check_e363feb4d1f9_25 a b
example : tests check_e363feb4d1f9_25 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十条（节选）　分次投票的，主任候选人未当选时，可以作为副主任的候选人；副主任候选人未当选时，可以作为委员的候选人。
选项和选项分句分别核对
-/
def check_a588f2b4c5d3_30 : Rule :=
  ⟨⟨"分次投票的，主任候选人未当选时，", .option, "作为副主任的候选人"⟩, ⟨"副主任候选人未当选时，", .option, "作为委员的候选人"⟩⟩
theorem rule_a588f2b4c5d3_30 (a b : Evidence) :
    verified check_a588f2b4c5d3_30.first a (review check_a588f2b4c5d3_30 a b).1 ∧
    verified check_a588f2b4c5d3_30.second b (review check_a588f2b4c5d3_30 a b).2 :=
  verified_pair check_a588f2b4c5d3_30 a b
example : tests check_a588f2b4c5d3_30 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十五条（节选）　慈善组织通过互联网开展公开募捐活动的，应当在国务院民政部门统一或者指定的慈善信息平台发布公开募捐信息，并可以同时在以本慈善组织名义开通的网络平台发布公开募捐信息。
义务和选项分句分别核对
-/
def check_43035e93b678_15 : Rule :=
  ⟨⟨"慈善组织通过互联网开展公开募捐活动的，", .duty, "在国务院民政部门统一或者指定的慈善信息平台发布公开募捐信息"⟩, ⟨"并", .option, "同时在以本慈善组织名义开通的网络平台发布公开募捐信息"⟩⟩
theorem rule_43035e93b678_15 (a b : Evidence) :
    verified check_43035e93b678_15.first a (review check_43035e93b678_15 a b).1 ∧
    verified check_43035e93b678_15.second b (review check_43035e93b678_15 a b).2 :=
  verified_pair check_43035e93b678_15 a b
example : tests check_43035e93b678_15 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十七条（节选）　分次投票的，主任候选人未当选时，可以作为副主任的候选人；副主任候选人未当选时，可以作为委员的候选人。
选项和选项分句分别核对
-/
def check_1fce0984abe0_27 : Rule :=
  ⟨⟨"分次投票的，主任候选人未当选时，", .option, "作为副主任的候选人"⟩, ⟨"副主任候选人未当选时，", .option, "作为委员的候选人"⟩⟩
theorem rule_1fce0984abe0_27 (a b : Evidence) :
    verified check_1fce0984abe0_27.first a (review check_1fce0984abe0_27 a b).1 ∧
    verified check_1fce0984abe0_27.second b (review check_1fce0984abe0_27 a b).2 :=
  verified_pair check_1fce0984abe0_27 a b
example : tests check_1fce0984abe0_27 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十七条（节选）　通过第三方平台进行交易的食品生产经营者应当在其经营活动主页面显著位置公示其许可证；通过自建网站交易的食品生产经营者应当在其网站首页显著位置公示营业执照、食品生产经营许可证等信息。
义务和义务分句分别核对
-/
def check_73230c315ebb_17 : Rule :=
  ⟨⟨"通过第三方平台进行交易的食品生产经营者", .duty, "在其经营活动主页面显著位置公示其许可证"⟩, ⟨"通过自建网站交易的食品生产经营者", .duty, "在其网站首页显著位置公示营业执照、食品生产经营许可证等信息"⟩⟩
theorem rule_73230c315ebb_17 (a b : Evidence) :
    verified check_73230c315ebb_17.first a (review check_73230c315ebb_17 a b).1 ∧
    verified check_73230c315ebb_17.second b (review check_73230c315ebb_17 a b).2 :=
  verified_pair check_73230c315ebb_17 a b
example : tests check_73230c315ebb_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
