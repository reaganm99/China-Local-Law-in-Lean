import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十三条（节选）　对岳麓书院、爱晚亭、黄兴墓、蔡锷墓、禹王碑、新民学会旧址、麓山寺、七十三军抗日阵亡将士墓、云麓宫、橘子洲头诗词碑、飞来石等国家、省、市文物保护单位和古迹应当划定具体保护范围，
同一记录办理事项核对
-/
def check_b07c18552faf_13 : Rule :=
  ⟨"对岳麓书院、爱晚亭、黄兴墓、蔡锷墓、禹王碑、新民学会旧址、麓山寺、七十三军抗日阵亡将士墓、云麓宫、橘子洲头诗词碑、飞来石等国家、省、市文物保护单位和古迹应当", false, .actDemarcate, "具体保护范围"⟩
theorem rule_b07c18552faf_13 (e : Evidence) :
    review check_b07c18552faf_13 e = .matched ↔ backed check_b07c18552faf_13 e :=
  matched_iff check_b07c18552faf_13 e
example : tests check_b07c18552faf_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十六条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_d3f3ca786257_26 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_d3f3ca786257_26 (e : Evidence) :
    review check_d3f3ca786257_26 e = .matched ↔ backed check_d3f3ca786257_26 e :=
  matched_iff check_d3f3ca786257_26 e
example : tests check_d3f3ca786257_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十三条（节选）　管委会、管理中心及受委托银行应当接受人民银行驻本市分支机构、银行监管部门对住房公积金账户设立、利率政策执行等相关情况的监督。
同一记录办理事项核对
-/
def check_1d3b17c1168b_43 : Rule :=
  ⟨"管委会、管理中心及受委托银行应当", false, .actUndergo, "人民银行驻本市分支机构、银行监管部门对住房公积金账户设立、利率政策执行等相关情况的监督"⟩
theorem rule_1d3b17c1168b_43 (e : Evidence) :
    review check_1d3b17c1168b_43 e = .matched ↔ backed check_1d3b17c1168b_43 e :=
  matched_iff check_1d3b17c1168b_43 e
example : tests check_1d3b17c1168b_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十三条（节选）　区县（市）人民政府根据有关法律、法规规定和本地实际，可以明确村民住宅建设层数和建筑高度等要求。
同一记录可选事项核对
-/
def check_3b7e8ad42dc8_13 : Rule :=
  ⟨"区县（市）人民政府根据有关法律、法规规定和本地实际，可以", true, .actSpecify, "村民住宅建设层数和建筑高度等要求"⟩
theorem rule_3b7e8ad42dc8_13 (e : Evidence) :
    review check_3b7e8ad42dc8_13 e = .matched ↔ backed check_3b7e8ad42dc8_13 e :=
  matched_iff check_3b7e8ad42dc8_13 e
example : tests check_3b7e8ad42dc8_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十条（节选）　市人民政府应当组织对历史建筑的安全使用等级进行鉴定，
同一记录办理事项核对
-/
def check_8cd18d6a2722_30 : Rule :=
  ⟨"市人民政府应当", false, .actOrganize, "对历史建筑的安全使用等级进行鉴定"⟩
theorem rule_8cd18d6a2722_30 (e : Evidence) :
    review check_8cd18d6a2722_30 e = .matched ↔ backed check_8cd18d6a2722_30 e :=
  matched_iff check_8cd18d6a2722_30 e
example : tests check_8cd18d6a2722_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十一条（节选）　城市建设档案馆应当采取多种方式定期向社会公布开放档案目录,编制必要的参考资料,为利用档案的单位和个人提供便利条件。
同一记录办理事项核对
-/
def check_f9d79e449f34_21 : Rule :=
  ⟨"城市建设档案馆应当", false, .actTake, "多种方式定期向社会公布开放档案目录,编制必要的参考资料,为利用档案的单位和个人提供便利条件"⟩
theorem rule_f9d79e449f34_21 (e : Evidence) :
    review check_f9d79e449f34_21 e = .matched ↔ backed check_f9d79e449f34_21 e :=
  matched_iff check_f9d79e449f34_21 e
example : tests check_f9d79e449f34_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十条（节选）　新建、改建、扩建的地下管线工程应当履行基本建设程序，
同一记录办理事项核对
-/
def check_526bc4b7236d_10 : Rule :=
  ⟨"新建、改建、扩建的地下管线工程应当", false, .actFulfill, "基本建设程序"⟩
theorem rule_526bc4b7236d_10 (e : Evidence) :
    review check_526bc4b7236d_10 e = .matched ↔ backed check_526bc4b7236d_10 e :=
  matched_iff check_526bc4b7236d_10 e
example : tests check_526bc4b7236d_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第三十七条（节选）　集贸市场、车站、港口码头、机场、商场、公园、体育文化娱乐等公共场所，应当设置对外开放的公用厕所和垃圾容器，
同一记录办理事项核对
-/
def check_010ccf4d1ae8_37 : Rule :=
  ⟨"集贸市场、车站、港口码头、机场、商场、公园、体育文化娱乐等公共场所，应当", false, .actSetUp, "对外开放的公用厕所和垃圾容器"⟩
theorem rule_010ccf4d1ae8_37 (e : Evidence) :
    review check_010ccf4d1ae8_37 e = .matched ↔ backed check_010ccf4d1ae8_37 e :=
  matched_iff check_010ccf4d1ae8_37 e
example : tests check_010ccf4d1ae8_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第四十条（节选）　对城市道路进行改造时应当制定对原有行道树妥善保留的实施方案，
同一记录办理事项核对
-/
def check_d1bb891ad64f_40 : Rule :=
  ⟨"对城市道路进行改造时应当", false, .actMake, "对原有行道树妥善保留的实施方案"⟩
theorem rule_d1bb891ad64f_40 (e : Evidence) :
    review check_d1bb891ad64f_40 e = .matched ↔ backed check_d1bb891ad64f_40 e :=
  matched_iff check_d1bb891ad64f_40 e
example : tests check_d1bb891ad64f_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第五十四条（节选）　大围山区域内涉及国家、省批准的森林公园、自然保护区、风景名胜区等管理事项的，还应当执行《中华人民共和国自然保护区条例》、《风景名胜区条例》、《湖南省风景名胜区条例》、《湖南省森林公园管理条例》等相关规定。
同一记录办理事项核对
-/
def check_23dc8af0ed94_54 : Rule :=
  ⟨"大围山区域内涉及国家、省批准的森林公园、自然保护区、风景名胜区等管理事项的，还应当", false, .actExecute, "《中华人民共和国自然保护区条例》、《风景名胜区条例》、《湖南省风景名胜区条例》、《湖南省森林公园管理条例》等相关规定"⟩
theorem rule_23dc8af0ed94_54 (e : Evidence) :
    review check_23dc8af0ed94_54 e = .matched ↔ backed check_23dc8af0ed94_54 e :=
  matched_iff check_23dc8af0ed94_54 e
example : tests check_23dc8af0ed94_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十九条（节选）　区县（市）人民政府、街道办事处、乡镇人民政府应当建立经济困难独居老年人定期巡访制度，
同一记录办理事项核对
-/
def check_74641ee329ee_19 : Rule :=
  ⟨"区县（市）人民政府、街道办事处、乡镇人民政府应当", false, .actBuild, "经济困难独居老年人定期巡访制度"⟩
theorem rule_74641ee329ee_19 (e : Evidence) :
    review check_74641ee329ee_19 e = .matched ↔ backed check_74641ee329ee_19 e :=
  matched_iff check_74641ee329ee_19 e
example : tests check_74641ee329ee_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第五十条（节选）　市、区县（市）平安建设组织协调机构应当落实平安建设责任制，
同一记录办理事项核对
-/
def check_0031ec4127a1_50 : Rule :=
  ⟨"市、区县（市）平安建设组织协调机构应当", false, .actImplement, "平安建设责任制"⟩
theorem rule_0031ec4127a1_50 (e : Evidence) :
    review check_0031ec4127a1_50 e = .matched ↔ backed check_0031ec4127a1_50 e :=
  matched_iff check_0031ec4127a1_50 e
example : tests check_0031ec4127a1_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第六条（节选）　市、区县（市）人民政府应当建立健全基本殡葬服务制度，
同一记录办理事项核对
-/
def check_7017398b2769_6 : Rule :=
  ⟨"市、区县（市）人民政府应当", false, .actBuildAndImprove, "基本殡葬服务制度"⟩
theorem rule_7017398b2769_6 (e : Evidence) :
    review check_7017398b2769_6 e = .matched ↔ backed check_7017398b2769_6 e :=
  matched_iff check_7017398b2769_6 e
example : tests check_7017398b2769_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十八条（节选）　自动驾驶汽车生产者、销售者应当落实产品质量安全责任，
同一记录办理事项核对
-/
def check_4f34282a3343_28 : Rule :=
  ⟨"自动驾驶汽车生产者、销售者应当", false, .actImplement, "产品质量安全责任"⟩
theorem rule_4f34282a3343_28 (e : Evidence) :
    review check_4f34282a3343_28 e = .matched ↔ backed check_4f34282a3343_28 e :=
  matched_iff check_4f34282a3343_28 e
example : tests check_4f34282a3343_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十三条（节选）　新菜地开发建设基金的收取应当接受同级蔬菜、财政等行政主管部门的监督。
同一记录办理事项核对
-/
def check_3da03c6a3dc5_13 : Rule :=
  ⟨"新菜地开发建设基金的收取应当", false, .actUndergo, "同级蔬菜、财政等行政主管部门的监督"⟩
theorem rule_3da03c6a3dc5_13 (e : Evidence) :
    review check_3da03c6a3dc5_13 e = .matched ↔ backed check_3da03c6a3dc5_13 e :=
  matched_iff check_3da03c6a3dc5_13 e
example : tests check_3da03c6a3dc5_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第十四条（节选）　根据蔬菜基地的建设发展需要，市、区、县（市）人民政府应当安排蔬菜基地扶持资金。
同一记录办理事项核对
-/
def check_3da03c6a3dc5_14 : Rule :=
  ⟨"根据蔬菜基地的建设发展需要，市、区、县（市）人民政府应当", false, .actArrange, "蔬菜基地扶持资金"⟩
theorem rule_3da03c6a3dc5_14 (e : Evidence) :
    review check_3da03c6a3dc5_14 e = .matched ↔ backed check_3da03c6a3dc5_14 e :=
  matched_iff check_3da03c6a3dc5_14 e
example : tests check_3da03c6a3dc5_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
