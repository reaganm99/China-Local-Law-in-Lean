import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十三条（节选）　因实施传统村落保护发展规划需要，给单位或者个人合法权益造成损失的，应当按照有关规定给予公平合理补偿；
依指定依据办理
-/
def check_26db3c0682d0_33 : Rule := ⟨.basis, "因实施传统村落保护发展规划需要，给单位或者个人合法权益造成损失的，", "按照有关规定", "给予公平合理补偿"⟩
theorem rule_26db3c0682d0_33 (e : Evidence) :
    review check_26db3c0682d0_33 e = .complete ↔ fulfilled check_26db3c0682d0_33 e :=
  complete_iff check_26db3c0682d0_33 e
example : tests check_26db3c0682d0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十六条（节选）　传统村落所在地乡（镇）人民政府、村（居）民委员会应当定期组织开展防火巡查和检查、火灾隐患整改、消防安全宣传教育培训、灭火和应急疏散演练等。
周期办理
-/
def check_26db3c0682d0_36 : Rule := ⟨.period, "传统村落所在地乡（镇）人民政府、村（居）民委员会", "定期", "组织开展防火巡查和检查、火灾隐患整改、消防安全宣传教育培训、灭火和应急疏散演练等"⟩
theorem rule_26db3c0682d0_36 (e : Evidence) :
    review check_26db3c0682d0_36 e = .complete ↔ fulfilled check_26db3c0682d0_36 e :=
  complete_iff check_26db3c0682d0_36 e
example : tests check_26db3c0682d0_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四十二条（节选）　市住房和城乡建设主管部门应当会同自然资源和规划、文化广电和旅游等部门对传统村落保护状况、保护发展规划编制和实施情况进行动态检查与监测、评估。
会同办理
-/
def check_26db3c0682d0_42 : Rule := ⟨.joint, "市住房和城乡建设主管部门", "会同自然资源和规划、文化广电和旅游等部门", "对传统村落保护状况、保护发展规划编制和实施情况进行动态检查与监测、评估"⟩
theorem rule_26db3c0682d0_42 (e : Evidence) :
    review check_26db3c0682d0_42 e = .complete ↔ fulfilled check_26db3c0682d0_42 e :=
  complete_iff check_26db3c0682d0_42 e
example : tests check_26db3c0682d0_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十九条（节选）　政府管理的公园应当免费向社会开放，
免费办理
-/
def check_fdcc39418e9d_19 : Rule := ⟨.free, "政府管理的公园", "免费", "向社会开放"⟩
theorem rule_fdcc39418e9d_19 (e : Evidence) :
    review check_fdcc39418e9d_19 e = .complete ↔ fulfilled check_fdcc39418e9d_19 e :=
  complete_iff check_fdcc39418e9d_19 e
example : tests check_fdcc39418e9d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第十八条（节选）　农贸市场开办者应当按照有关法律、法规的规定申请办理登记注册，
依指定依据办理
-/
def check_6182c57cd7c0_18 : Rule := ⟨.basis, "农贸市场开办者", "按照有关法律、法规的规定", "申请办理登记注册"⟩
theorem rule_6182c57cd7c0_18 (e : Evidence) :
    review check_6182c57cd7c0_18 e = .complete ↔ fulfilled check_6182c57cd7c0_18 e :=
  complete_iff check_6182c57cd7c0_18 e
example : tests check_6182c57cd7c0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十四条（节选）　新建住宅小区停车泊位应当按照国家、自治区以及本市的相关规定建设充电基础设施或者预留安装条件，
依指定依据办理
-/
def check_3d6189a46710_14 : Rule := ⟨.basis, "新建住宅小区停车泊位", "按照国家、自治区以及本市的相关规定", "建设充电基础设施或者预留安装条件"⟩
theorem rule_3d6189a46710_14 (e : Evidence) :
    review check_3d6189a46710_14 e = .complete ↔ fulfilled check_3d6189a46710_14 e :=
  complete_iff check_3d6189a46710_14 e
example : tests check_3d6189a46710_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第二十条（节选）　火灾发生地毗邻的乡镇人民政府、乡镇专职消防队、村民委员会、志愿消防队接到火警求助或者发现火灾时，应当立即组织人员赶赴火灾现场，
立即办理
-/
def check_adef084d0f67_20 : Rule := ⟨.time, "火灾发生地毗邻的乡镇人民政府、乡镇专职消防队、村民委员会、志愿消防队接到火警求助或者发现火灾时，", "立即", "组织人员赶赴火灾现场"⟩
theorem rule_adef084d0f67_20 (e : Evidence) :
    review check_adef084d0f67_20 e = .complete ↔ fulfilled check_adef084d0f67_20 e :=
  complete_iff check_adef084d0f67_20 e
example : tests check_adef084d0f67_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第八条（节选）　对做出突出贡献的单位和个人，市、县（区）人民政府应当按照国家有关规定予以表彰和奖励。
依指定依据办理
-/
def check_ced97e37df00_8 : Rule := ⟨.basis, "对做出突出贡献的单位和个人，市、县（区）人民政府", "按照国家有关规定", "予以表彰和奖励"⟩
theorem rule_ced97e37df00_8 (e : Evidence) :
    review check_ced97e37df00_8 e = .complete ↔ fulfilled check_ced97e37df00_8 e :=
  complete_iff check_ced97e37df00_8 e
example : tests check_ced97e37df00_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十七条（节选）　柳江流域生态环境保护范围内河流沿岸餐饮单位和个人应当根据法律、法规和规章有关规定处置餐厨废弃物，
依指定依据办理
-/
def check_ced97e37df00_47 : Rule := ⟨.basis, "柳江流域生态环境保护范围内河流沿岸餐饮单位和个人", "根据法律、法规和规章有关规定", "处置餐厨废弃物"⟩
theorem rule_ced97e37df00_47 (e : Evidence) :
    review check_ced97e37df00_47 e = .complete ↔ fulfilled check_ced97e37df00_47 e :=
  complete_iff check_ced97e37df00_47 e
example : tests check_ced97e37df00_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第四条（节选）　对不按规定停放、充电的行为应当及时依法劝阻、制止，
及时办理
-/
def check_75b5ee52b50e_4 : Rule := ⟨.time, "对不按规定停放、充电的行为", "及时", "依法劝阻、制止"⟩
theorem rule_75b5ee52b50e_4 (e : Evidence) :
    review check_75b5ee52b50e_4 e = .complete ↔ fulfilled check_75b5ee52b50e_4 e :=
  complete_iff check_75b5ee52b50e_4 e
example : tests check_75b5ee52b50e_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六十五条（节选）　地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、市人民代表大会网站以及《柳州日报》上刊载。
及时办理
-/
def check_625dff11d637_65 : Rule := ⟨.time, "地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、市人民代表大会网站以及《柳州日报》上刊载"⟩
theorem rule_625dff11d637_65 (e : Evidence) :
    review check_625dff11d637_65 e = .complete ↔ fulfilled check_625dff11d637_65 e :=
  complete_iff check_625dff11d637_65 e
example : tests check_625dff11d637_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第三十条（节选）　市人民政府教育、人力资源社会保障行政部门应当会同有关部门建立职业学校学生实习管理工作协调落实机制，
会同办理
-/
def check_e7f245f3fbe7_30 : Rule := ⟨.joint, "市人民政府教育、人力资源社会保障行政部门", "会同有关部门", "建立职业学校学生实习管理工作协调落实机制"⟩
theorem rule_e7f245f3fbe7_30 (e : Evidence) :
    review check_e7f245f3fbe7_30 e = .complete ↔ fulfilled check_e7f245f3fbe7_30 e :=
  complete_iff check_e7f245f3fbe7_30 e
example : tests check_e7f245f3fbe7_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十五条（节选）　工程竣工后，应当及时清理施工场地，
及时办理
-/
def check_eea38aadb2d2_15 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工场地"⟩
theorem rule_eea38aadb2d2_15 (e : Evidence) :
    review check_eea38aadb2d2_15 e = .complete ↔ fulfilled check_eea38aadb2d2_15 e :=
  complete_iff check_eea38aadb2d2_15 e
example : tests check_eea38aadb2d2_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第三十七条（节选）　有关主管部门应当及时将处理情况抄告莲花山保护管理机构。
及时办理
-/
def check_eea38aadb2d2_37 : Rule := ⟨.time, "有关主管部门", "及时", "将处理情况抄告莲花山保护管理机构"⟩
theorem rule_eea38aadb2d2_37 (e : Evidence) :
    review check_eea38aadb2d2_37 e = .complete ↔ fulfilled check_eea38aadb2d2_37 e :=
  complete_iff check_eea38aadb2d2_37 e
example : tests check_eea38aadb2d2_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
