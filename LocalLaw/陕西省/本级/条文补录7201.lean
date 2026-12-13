import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第五条（节选）　延安市文物行政管理机构对延安革命遗址保护工作实行统一管理。
制度运行与推行核对
-/
def check_da67c7d32c61_5 : Rule :=
  ⟨"延安市文物行政管理机构对延安革命遗址保护工作", .stated, "", .operate, none, "统一管理"⟩
theorem rule_da67c7d32c61_5 (e : Evidence) :
    review check_da67c7d32c61_5 e = .matched ↔ confirmed check_da67c7d32c61_5 e :=
  matched_iff check_da67c7d32c61_5 e
example : tests check_da67c7d32c61_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十五条（节选）　继续教育实行评估制度。
制度运行与推行核对
-/
def check_83f1a18ed8b6_15 : Rule :=
  ⟨"继续教育", .stated, "", .operate, none, "评估制度"⟩
theorem rule_83f1a18ed8b6_15 (e : Evidence) :
    review check_83f1a18ed8b6_15 e = .matched ↔ confirmed check_83f1a18ed8b6_15 e :=
  matched_iff check_83f1a18ed8b6_15 e
example : tests check_83f1a18ed8b6_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门建立专利审议机制，
制度建设动作核对
-/
def check_f7f5119d8a14_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .stated, "", .establish, none, "专利审议机制"⟩
theorem rule_f7f5119d8a14_36 (e : Evidence) :
    review check_f7f5119d8a14_36 e = .matched ↔ confirmed check_f7f5119d8a14_36 e :=
  matched_iff check_f7f5119d8a14_36 e
example : tests check_f7f5119d8a14_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十七条（节选）　管理专利工作的部门建立专利预警机制，
制度建设动作核对
-/
def check_f7f5119d8a14_37 : Rule :=
  ⟨"管理专利工作的部门", .stated, "", .establish, none, "专利预警机制"⟩
theorem rule_f7f5119d8a14_37 (e : Evidence) :
    review check_f7f5119d8a14_37 e = .matched ↔ confirmed check_f7f5119d8a14_37 e :=
  matched_iff check_f7f5119d8a14_37 e
example : tests check_f7f5119d8a14_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十一条（节选）　县级以上人民政府建立粮食、食用油、肉类、蔬菜以及主要农业生产资料等重要商品储备制度，
制度建设动作核对
-/
def check_1a4f310e09fc_31 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "粮食、食用油、肉类、蔬菜以及主要农业生产资料等重要商品储备制度"⟩
theorem rule_1a4f310e09fc_31 (e : Evidence) :
    review check_1a4f310e09fc_31 e = .matched ↔ confirmed check_1a4f310e09fc_31 e :=
  matched_iff check_1a4f310e09fc_31 e
example : tests check_1a4f310e09fc_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第四条（节选）　〔制度与形式〕企业实行民主管理制度，
制度运行与推行核对
-/
def check_e69b71c6de7d_4 : Rule :=
  ⟨"〔制度与形式〕企业", .stated, "", .operate, none, "民主管理制度"⟩
theorem rule_e69b71c6de7d_4 (e : Evidence) :
    review check_e69b71c6de7d_4 e = .matched ↔ confirmed check_e69b71c6de7d_4 e :=
  matched_iff check_e69b71c6de7d_4 e
example : tests check_e69b71c6de7d_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第十九条（节选）　外商投资实施准入前国民待遇加负面清单管理制度，
制度运行与推行核对
-/
def check_7d5f79c19065_19 : Rule :=
  ⟨"外商投资", .stated, "", .implement, none, "准入前国民待遇加负面清单管理制度"⟩
theorem rule_7d5f79c19065_19 (e : Evidence) :
    review check_7d5f79c19065_19 e = .matched ↔ confirmed check_7d5f79c19065_19 e :=
  matched_iff check_7d5f79c19065_19 e
example : tests check_7d5f79c19065_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第六条（节选）　本省实行保健用品批准注册管理制度和类别目录管理制度。
制度运行与推行核对
-/
def check_96f5d98f296a_6 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "保健用品批准注册管理制度和类别目录管理制度"⟩
theorem rule_96f5d98f296a_6 (e : Evidence) :
    review check_96f5d98f296a_6 e = .matched ↔ confirmed check_96f5d98f296a_6 e :=
  matched_iff check_96f5d98f296a_6 e
example : tests check_96f5d98f296a_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第七条（节选）　审计机关建立举报制度，
制度建设动作核对
-/
def check_17f1625481ff_7 : Rule :=
  ⟨"审计机关", .stated, "", .establish, none, "举报制度"⟩
theorem rule_17f1625481ff_7 (e : Evidence) :
    review check_17f1625481ff_7 e = .matched ↔ confirmed check_17f1625481ff_7 e :=
  matched_iff check_17f1625481ff_7 e
example : tests check_17f1625481ff_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第四条（节选）　县级以上人民政府对土地使用权的出让实行统一规划、统一出让、统一管理。
制度运行与推行核对
-/
def check_550fe6edd2e0_4 : Rule :=
  ⟨"县级以上人民政府对土地使用权的出让", .stated, "", .operate, none, "统一规划、统一出让、统一管理"⟩
theorem rule_550fe6edd2e0_4 (e : Evidence) :
    review check_550fe6edd2e0_4 e = .matched ↔ confirmed check_550fe6edd2e0_4 e :=
  matched_iff check_550fe6edd2e0_4 e
example : tests check_550fe6edd2e0_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四条（节选）　本省实行地下水取水总量控制和水位控制制度，
制度运行与推行核对
-/
def check_5cbe3c1717c0_4 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "地下水取水总量控制和水位控制制度"⟩
theorem rule_5cbe3c1717c0_4 (e : Evidence) :
    review check_5cbe3c1717c0_4 e = .matched ↔ confirmed check_5cbe3c1717c0_4 e :=
  matched_iff check_5cbe3c1717c0_4 e
example : tests check_5cbe3c1717c0_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十二条（节选）　市容环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_2e08932e9c88_12 : Rule :=
  ⟨"市容环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_2e08932e9c88_12 (e : Evidence) :
    review check_2e08932e9c88_12 e = .matched ↔ confirmed check_2e08932e9c88_12 e :=
  matched_iff check_2e08932e9c88_12 e
example : tests check_2e08932e9c88_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十四条（节选）　城市管理综合执法实行日常巡查制度。
制度运行与推行核对
-/
def check_472d861e4bd9_14 : Rule :=
  ⟨"城市管理综合执法", .stated, "", .operate, none, "日常巡查制度"⟩
theorem rule_472d861e4bd9_14 (e : Evidence) :
    review check_472d861e4bd9_14 e = .matched ↔ confirmed check_472d861e4bd9_14 e :=
  matched_iff check_472d861e4bd9_14 e
example : tests check_472d861e4bd9_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五条（节选）　县级以上生态环境主管部门对大气污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_580eaeaf8397_5 : Rule :=
  ⟨"县级以上生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_580eaeaf8397_5 (e : Evidence) :
    review check_580eaeaf8397_5 e = .matched ↔ confirmed check_580eaeaf8397_5 e :=
  matched_iff check_580eaeaf8397_5 e
example : tests check_580eaeaf8397_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十八条（节选）　本省依法实施机动车、非道路移动机械强制报废制度，
制度运行与推行核对
-/
def check_580eaeaf8397_48 : Rule :=
  ⟨"本省", .stated, "依法", .implement, none, "机动车、非道路移动机械强制报废制度"⟩
theorem rule_580eaeaf8397_48 (e : Evidence) :
    review check_580eaeaf8397_48 e = .matched ↔ confirmed check_580eaeaf8397_48 e :=
  matched_iff check_580eaeaf8397_48 e
example : tests check_580eaeaf8397_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三条（节选）　本省实施国家九年义务教育制度。
制度运行与推行核对
-/
def check_d267e6151080_3 : Rule :=
  ⟨"本省", .stated, "", .implement, none, "国家九年义务教育制度"⟩
theorem rule_d267e6151080_3 (e : Evidence) :
    review check_d267e6151080_3 e = .matched ↔ confirmed check_d267e6151080_3 e :=
  matched_iff check_d267e6151080_3 e
example : tests check_d267e6151080_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十二条（节选）　各级人民政府建立健全残疾人统计调查制度，
制度建立和完善分项核对
-/
def check_bed25dc007e5_12 : Rule :=
  ⟨"各级人民政府", .stated, "", .establish, (some .strengthen), "残疾人统计调查制度"⟩
theorem rule_bed25dc007e5_12 (e : Evidence) :
    review check_bed25dc007e5_12 e = .matched ↔ confirmed check_bed25dc007e5_12 e :=
  matched_iff check_bed25dc007e5_12 e
example : tests check_bed25dc007e5_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十条（节选）　设区的市人民政府建立残疾人生活补贴制度，
制度建设动作核对
-/
def check_bed25dc007e5_40 : Rule :=
  ⟨"设区的市人民政府", .stated, "", .establish, none, "残疾人生活补贴制度"⟩
theorem rule_bed25dc007e5_40 (e : Evidence) :
    review check_bed25dc007e5_40 e = .matched ↔ confirmed check_bed25dc007e5_40 e :=
  matched_iff check_bed25dc007e5_40 e
example : tests check_bed25dc007e5_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十三条（节选）　本省建立健全统一规范、信息共享的招标投标和政府、事业单位、国有企业采购等公共资源交易平台体系，
制度建立和完善分项核对
-/
def check_5824505e4a11_13 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "统一规范、信息共享的招标投标和政府、事业单位、国有企业采购等公共资源交易平台体系"⟩
theorem rule_5824505e4a11_13 (e : Evidence) :
    review check_5824505e4a11_13 e = .matched ↔ confirmed check_5824505e4a11_13 e :=
  matched_iff check_5824505e4a11_13 e
example : tests check_5824505e4a11_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十二条（节选）　〔信息公开〕县级以上人民政府建立健全突发事件信息公开制度，
制度建立和完善分项核对
-/
def check_8aee92e0b832_12 : Rule :=
  ⟨"〔信息公开〕县级以上人民政府", .stated, "", .establish, (some .strengthen), "突发事件信息公开制度"⟩
theorem rule_8aee92e0b832_12 (e : Evidence) :
    review check_8aee92e0b832_12 e = .matched ↔ confirmed check_8aee92e0b832_12 e :=
  matched_iff check_8aee92e0b832_12 e
example : tests check_8aee92e0b832_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十三条（节选）　〔社会动员机制〕县级以上人民政府建立社会动员机制，
制度建设动作核对
-/
def check_8aee92e0b832_13 : Rule :=
  ⟨"〔社会动员机制〕县级以上人民政府", .stated, "", .establish, none, "社会动员机制"⟩
theorem rule_8aee92e0b832_13 (e : Evidence) :
    review check_8aee92e0b832_13 e = .matched ↔ confirmed check_8aee92e0b832_13 e :=
  matched_iff check_8aee92e0b832_13 e
example : tests check_8aee92e0b832_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十六条（节选）　主要草种的商品生产和草种的经营实行许可制度。
制度运行与推行核对
-/
def check_f7d01ea47b07_26 : Rule :=
  ⟨"主要草种的商品生产和草种的经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_f7d01ea47b07_26 (e : Evidence) :
    review check_f7d01ea47b07_26 e = .matched ↔ confirmed check_f7d01ea47b07_26 e :=
  matched_iff check_f7d01ea47b07_26 e
example : tests check_f7d01ea47b07_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十一条（节选）　各有关部门实行防汛岗位责任制。
制度运行与推行核对
-/
def check_0fe6b905fee2_21 : Rule :=
  ⟨"各有关部门", .stated, "", .operate, none, "防汛岗位责任制"⟩
theorem rule_0fe6b905fee2_21 (e : Evidence) :
    review check_0fe6b905fee2_21 e = .matched ↔ confirmed check_0fe6b905fee2_21 e :=
  matched_iff check_0fe6b905fee2_21 e
example : tests check_0fe6b905fee2_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十四条（节选）　建设工程造价实行统一管理。
制度运行与推行核对
-/
def check_7e62a9b07b49_24 : Rule :=
  ⟨"建设工程造价", .stated, "", .operate, none, "统一管理"⟩
theorem rule_7e62a9b07b49_24 (e : Evidence) :
    review check_7e62a9b07b49_24 e = .matched ↔ confirmed check_7e62a9b07b49_24 e :=
  matched_iff check_7e62a9b07b49_24 e
example : tests check_7e62a9b07b49_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十一条（节选）　建设工程实行质量安全监督制度。
制度运行与推行核对
-/
def check_7e62a9b07b49_31 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量安全监督制度"⟩
theorem rule_7e62a9b07b49_31 (e : Evidence) :
    review check_7e62a9b07b49_31 e = .matched ↔ confirmed check_7e62a9b07b49_31 e :=
  matched_iff check_7e62a9b07b49_31 e
example : tests check_7e62a9b07b49_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十八条（节选）　建设工程实行建设监理制度。
制度运行与推行核对
-/
def check_7e62a9b07b49_38 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "建设监理制度"⟩
theorem rule_7e62a9b07b49_38 (e : Evidence) :
    review check_7e62a9b07b49_38 e = .matched ↔ confirmed check_7e62a9b07b49_38 e :=
  matched_iff check_7e62a9b07b49_38 e
example : tests check_7e62a9b07b49_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四条（节选）　县级以上人民政府应急管理行政主管部门依法对建设工程安全生产实施综合监督管理。
制度运行与推行核对
-/
def check_942a65b11222_4 : Rule :=
  ⟨"县级以上人民政府应急管理行政主管部门依法对建设工程安全生产", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_942a65b11222_4 (e : Evidence) :
    review check_942a65b11222_4 e = .matched ↔ confirmed check_942a65b11222_4 e :=
  matched_iff check_942a65b11222_4 e
example : tests check_942a65b11222_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十八条（节选）　本省实施水土保持生态效益补偿制度。
制度运行与推行核对
-/
def check_882d21ad74e2_38 : Rule :=
  ⟨"本省", .stated, "", .implement, none, "水土保持生态效益补偿制度"⟩
theorem rule_882d21ad74e2_38 (e : Evidence) :
    review check_882d21ad74e2_38 e = .matched ↔ confirmed check_882d21ad74e2_38 e :=
  matched_iff check_882d21ad74e2_38 e
example : tests check_882d21ad74e2_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十二条（节选）　省水土保持监测机构建立水土保持监测评价体系，
制度建设动作核对
-/
def check_882d21ad74e2_42 : Rule :=
  ⟨"省水土保持监测机构", .stated, "", .establish, none, "水土保持监测评价体系"⟩
theorem rule_882d21ad74e2_42 (e : Evidence) :
    review check_882d21ad74e2_42 e = .matched ↔ confirmed check_882d21ad74e2_42 e :=
  matched_iff check_882d21ad74e2_42 e
example : tests check_882d21ad74e2_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二十二条（节选）　供水经营应当实行合同管理，
制度运行与推行核对
-/
def check_7b5cea3799a4_22 : Rule :=
  ⟨"供水经营", .duty, "", .operate, none, "合同管理"⟩
theorem rule_7b5cea3799a4_22 (e : Evidence) :
    review check_7b5cea3799a4_22 e = .matched ↔ confirmed check_7b5cea3799a4_22 e :=
  matched_iff check_7b5cea3799a4_22 e
example : tests check_7b5cea3799a4_22 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第五条（节选）　本省建立省、市、县、乡四级河湖长体系。
制度建设动作核对
-/
def check_5ad3c0fecc48_5 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "省、市、县、乡四级河湖长体系"⟩
theorem rule_5ad3c0fecc48_5 (e : Evidence) :
    review check_5ad3c0fecc48_5 e = .matched ↔ confirmed check_5ad3c0fecc48_5 e :=
  matched_iff check_5ad3c0fecc48_5 e
example : tests check_5ad3c0fecc48_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十一条（节选）　对节水潜力大、使用面广的用水产品实行水效标识管理，
制度运行与推行核对
-/
def check_872bf1468634_41 : Rule :=
  ⟨"对节水潜力大、使用面广的用水产品", .stated, "", .operate, none, "水效标识管理"⟩
theorem rule_872bf1468634_41 (e : Evidence) :
    review check_872bf1468634_41 e = .matched ↔ confirmed check_872bf1468634_41 e :=
  matched_iff check_872bf1468634_41 e
example : tests check_872bf1468634_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第八条（节选）　本省建立健全社会信用体系，
制度建立和完善分项核对
-/
def check_4f2315f8572f_8 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "社会信用体系"⟩
theorem rule_4f2315f8572f_8 (e : Evidence) :
    review check_4f2315f8572f_8 e = .matched ↔ confirmed check_4f2315f8572f_8 e :=
  matched_iff check_4f2315f8572f_8 e
example : tests check_4f2315f8572f_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十八条（节选）　本省建立以企业为主体、市场为导向、产学研深度融合的技术创新体系，
制度建设动作核对
-/
def check_44af9bd304ee_18 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研深度融合的技术创新体系"⟩
theorem rule_44af9bd304ee_18 (e : Evidence) :
    review check_44af9bd304ee_18 e = .matched ↔ confirmed check_44af9bd304ee_18 e :=
  matched_iff check_44af9bd304ee_18 e
example : tests check_44af9bd304ee_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十条（节选）　本省建立健全区域科技创新体系，
制度建立和完善分项核对
-/
def check_44af9bd304ee_40 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "区域科技创新体系"⟩
theorem rule_44af9bd304ee_40 (e : Evidence) :
    review check_44af9bd304ee_40 e = .matched ↔ confirmed check_44af9bd304ee_40 e :=
  matched_iff check_44af9bd304ee_40 e
example : tests check_44af9bd304ee_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第十二条（节选）　县级以上发展改革行政主管部门建立能源消费总量预测预警机制。
制度建设动作核对
-/
def check_4c1341e9c87e_12 : Rule :=
  ⟨"县级以上发展改革行政主管部门", .stated, "", .establish, none, "能源消费总量预测预警机制"⟩
theorem rule_4c1341e9c87e_12 (e : Evidence) :
    review check_4c1341e9c87e_12 e = .matched ↔ confirmed check_4c1341e9c87e_12 e :=
  matched_iff check_4c1341e9c87e_12 e
example : tests check_4c1341e9c87e_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三十四条（节选）　公共机构的节能工作实行目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_4c1341e9c87e_34 : Rule :=
  ⟨"公共机构的节能工作", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_4c1341e9c87e_34 (e : Evidence) :
    review check_4c1341e9c87e_34 e = .matched ↔ confirmed check_4c1341e9c87e_34 e :=
  matched_iff check_4c1341e9c87e_34 e
example : tests check_4c1341e9c87e_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第六条（节选）　行政事业性收费实行年度统计报告制度和统一收费票据制度。
制度运行与推行核对
-/
def check_3a6329e2eed0_6 : Rule :=
  ⟨"行政事业性收费", .stated, "", .operate, none, "年度统计报告制度和统一收费票据制度"⟩
theorem rule_3a6329e2eed0_6 (e : Evidence) :
    review check_3a6329e2eed0_6 e = .matched ↔ confirmed check_3a6329e2eed0_6 e :=
  matched_iff check_3a6329e2eed0_6 e
example : tests check_3a6329e2eed0_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十五条（节选）　本省对集中式饮用水水源实施饮用水水源保护区制度。
制度运行与推行核对
-/
def check_0d6822fc71dd_15 : Rule :=
  ⟨"本省对集中式饮用水水源", .stated, "", .implement, none, "饮用水水源保护区制度"⟩
theorem rule_0d6822fc71dd_15 (e : Evidence) :
    review check_0d6822fc71dd_15 e = .matched ↔ confirmed check_0d6822fc71dd_15 e :=
  matched_iff check_0d6822fc71dd_15 e
example : tests check_0d6822fc71dd_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
