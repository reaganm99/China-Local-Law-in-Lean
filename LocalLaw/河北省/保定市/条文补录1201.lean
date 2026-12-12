import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十八条（节选）　管委会应当会同市政府有关部门制定和完善人才服务的具体政策措施，
会同办理
-/
def check_06886133f445_28 : Rule := ⟨.joint, "管委会", "会同市政府有关部门", "制定和完善人才服务的具体政策措施"⟩
theorem rule_06886133f445_28 (e : Evidence) :
    review check_06886133f445_28 e = .complete ↔ fulfilled check_06886133f445_28 e :=
  complete_iff check_06886133f445_28 e
example : tests check_06886133f445_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十二条（节选）　县级人民政府确定的历史文化名城保护对象应当及时报市人民政府，
及时办理
-/
def check_58cdca8ade8f_12 : Rule := ⟨.time, "县级人民政府确定的历史文化名城保护对象", "及时", "报市人民政府"⟩
theorem rule_58cdca8ade8f_12 (e : Evidence) :
    review check_58cdca8ade8f_12 e = .complete ↔ fulfilled check_58cdca8ade8f_12 e :=
  complete_iff check_58cdca8ade8f_12 e
example : tests check_58cdca8ade8f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四十八条（节选）　市、县级人民政府交通运输主管部门应当会同有关部门制定城市公共汽车客运突发事件应急预案，
会同办理
-/
def check_5d78b5f33c4b_48 : Rule := ⟨.joint, "市、县级人民政府交通运输主管部门", "会同有关部门", "制定城市公共汽车客运突发事件应急预案"⟩
theorem rule_5d78b5f33c4b_48 (e : Evidence) :
    review check_5d78b5f33c4b_48 e = .complete ↔ fulfilled check_5d78b5f33c4b_48 e :=
  complete_iff check_5d78b5f33c4b_48 e
example : tests check_5d78b5f33c4b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第二十四条（节选）　出现井盖等设施丢失、破损、移位、堵塞、塌陷或者其他安全隐患的，应当立即设立警示标志、护栏或者采取其他临时安全防护措施，
立即办理
-/
def check_85481e54e05b_24 : Rule := ⟨.time, "出现井盖等设施丢失、破损、移位、堵塞、塌陷或者其他安全隐患的，", "立即", "设立警示标志、护栏或者采取其他临时安全防护措施"⟩
theorem rule_85481e54e05b_24 (e : Evidence) :
    review check_85481e54e05b_24 e = .complete ↔ fulfilled check_85481e54e05b_24 e :=
  complete_iff check_85481e54e05b_24 e
example : tests check_85481e54e05b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十七条（节选）　城市市容和环境卫生责任人对责任区内的积雪，应当及时清扫和铲除，
及时办理
-/
def check_85481e54e05b_37 : Rule := ⟨.time, "城市市容和环境卫生责任人对责任区内的积雪，", "及时", "清扫和铲除"⟩
theorem rule_85481e54e05b_37 (e : Evidence) :
    review check_85481e54e05b_37 e = .complete ↔ fulfilled check_85481e54e05b_37 e :=
  complete_iff check_85481e54e05b_37 e
example : tests check_85481e54e05b_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十七条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照有关规定设置永久性监测点位和采样监测平台，
依指定依据办理
-/
def check_a1c784951de7_17 : Rule := ⟨.basis, "实行排污许可管理的企业事业单位和其他生产经营者，", "按照有关规定", "设置永久性监测点位和采样监测平台"⟩
theorem rule_a1c784951de7_17 (e : Evidence) :
    review check_a1c784951de7_17 e = .complete ↔ fulfilled check_a1c784951de7_17 e :=
  complete_iff check_a1c784951de7_17 e
example : tests check_a1c784951de7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十八条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者发现大气污染物排放自动监测设备传输数据异常，应当及时报告生态环境主管部门，
及时办理
-/
def check_a1c784951de7_18 : Rule := ⟨.time, "实行排污许可重点管理的企业事业单位和其他生产经营者发现大气污染物排放自动监测设备传输数据异常，", "及时", "报告生态环境主管部门"⟩
theorem rule_a1c784951de7_18 (e : Evidence) :
    review check_a1c784951de7_18 e = .complete ↔ fulfilled check_a1c784951de7_18 e :=
  complete_iff check_a1c784951de7_18 e
example : tests check_a1c784951de7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十六条（节选）　其所有者或者使用者应当按照国家规定进行检测。
依指定依据办理
-/
def check_a1c784951de7_36 : Rule := ⟨.basis, "其所有者或者使用者", "按照国家规定", "进行检测"⟩
theorem rule_a1c784951de7_36 (e : Evidence) :
    review check_a1c784951de7_36 e = .complete ↔ fulfilled check_a1c784951de7_36 e :=
  complete_iff check_a1c784951de7_36 e
example : tests check_a1c784951de7_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十一条（节选）　在发生危及工业遗产安全的突发事件、自然灾害等情况下，市、县级人民政府以及工业遗产保护责任人应当及时采取相应处置措施。
及时办理
-/
def check_0f896e9abd33_31 : Rule := ⟨.time, "在发生危及工业遗产安全的突发事件、自然灾害等情况下，市、县级人民政府以及工业遗产保护责任人", "及时", "采取相应处置措施"⟩
theorem rule_0f896e9abd33_31 (e : Evidence) :
    review check_0f896e9abd33_31 e = .complete ↔ fulfilled check_0f896e9abd33_31 e :=
  complete_iff check_0f896e9abd33_31 e
example : tests check_0f896e9abd33_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三十九条（节选）　经营快递业务的企业应当定期销毁已经使用过的快递运单。
周期办理
-/
def check_21a3c99fbc5d_39 : Rule := ⟨.period, "经营快递业务的企业", "定期", "销毁已经使用过的快递运单"⟩
theorem rule_21a3c99fbc5d_39 (e : Evidence) :
    review check_21a3c99fbc5d_39 e = .complete ↔ fulfilled check_21a3c99fbc5d_39 e :=
  complete_iff check_21a3c99fbc5d_39 e
example : tests check_21a3c99fbc5d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十四条（节选）　诉求人应当如实表达诉求，
如实提供
-/
def check_4ef4e43f5313_14 : Rule := ⟨.truthful, "诉求人", "如实", "表达诉求"⟩
theorem rule_4ef4e43f5313_14 (e : Evidence) :
    review check_4ef4e43f5313_14 e = .complete ↔ fulfilled check_4ef4e43f5313_14 e :=
  complete_iff check_4ef4e43f5313_14 e
example : tests check_4ef4e43f5313_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第二十三条（节选）　接到报请的人民政府或者上级主管部门应当及时对诉求事项进行分析研判，
及时办理
-/
def check_4ef4e43f5313_23 : Rule := ⟨.time, "接到报请的人民政府或者上级主管部门", "及时", "对诉求事项进行分析研判"⟩
theorem rule_4ef4e43f5313_23 (e : Evidence) :
    review check_4ef4e43f5313_23 e = .complete ↔ fulfilled check_4ef4e43f5313_23 e :=
  complete_iff check_4ef4e43f5313_23 e
example : tests check_4ef4e43f5313_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十六条（节选）　属于违法行为的应当及时予以制止，
及时办理
-/
def check_2d968b67fcb9_26 : Rule := ⟨.time, "属于违法行为的", "及时", "予以制止"⟩
theorem rule_2d968b67fcb9_26 (e : Evidence) :
    review check_2d968b67fcb9_26 e = .complete ↔ fulfilled check_2d968b67fcb9_26 e :=
  complete_iff check_2d968b67fcb9_26 e
example : tests check_2d968b67fcb9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十一条（节选）　市、县级人民政府野生动植物保护主管部门应当会同有关部门开展野生动植物种群及生息地的调查、监测和评估，
会同办理
-/
def check_78435a9a53f3_31 : Rule := ⟨.joint, "市、县级人民政府野生动植物保护主管部门", "会同有关部门", "开展野生动植物种群及生息地的调查、监测和评估"⟩
theorem rule_78435a9a53f3_31 (e : Evidence) :
    review check_78435a9a53f3_31 e = .complete ↔ fulfilled check_78435a9a53f3_31 e :=
  complete_iff check_78435a9a53f3_31 e
example : tests check_78435a9a53f3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第九条（节选）　白石山景区内建设项目，应当依照有关法律法规的规定办理审批手续。
依指定依据办理
-/
def check_0fd1376cb0b7_9 : Rule := ⟨.basis, "白石山景区内建设项目，", "依照有关法律法规的规定", "办理审批手续"⟩
theorem rule_0fd1376cb0b7_9 (e : Evidence) :
    review check_0fd1376cb0b7_9 e = .complete ↔ fulfilled check_0fd1376cb0b7_9 e :=
  complete_iff check_0fd1376cb0b7_9 e
example : tests check_0fd1376cb0b7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第八条（节选）　鼓励企业采取独资、合资、合作等方式依法举办或者参与举办职业学校，市、县级人民政府应当按照有关规定给予相应支持。
依指定依据办理
-/
def check_47a37fefe171_8 : Rule := ⟨.basis, "鼓励企业采取独资、合资、合作等方式依法举办或者参与举办职业学校，市、县级人民政府", "按照有关规定", "给予相应支持"⟩
theorem rule_47a37fefe171_8 (e : Evidence) :
    review check_47a37fefe171_8 e = .complete ↔ fulfilled check_47a37fefe171_8 e :=
  complete_iff check_47a37fefe171_8 e
example : tests check_47a37fefe171_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
