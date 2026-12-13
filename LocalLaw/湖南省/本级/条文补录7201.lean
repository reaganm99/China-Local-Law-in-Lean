import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第九条（节选）　乡村公路建设项目实行质量缺陷责任期和质量保证金制度。
制度运行与推行核对
-/
def check_d40ee9839b61_9 : Rule :=
  ⟨"乡村公路建设项目", .stated, "", .operate, none, "质量缺陷责任期和质量保证金制度"⟩
theorem rule_d40ee9839b61_9 (e : Evidence) :
    review check_d40ee9839b61_9 e = .matched ↔ confirmed check_d40ee9839b61_9 e :=
  matched_iff check_d40ee9839b61_9 e
example : tests check_d40ee9839b61_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十九条（节选）　县级以上人民政府依法建立重要商品储备制度，
制度建设动作核对
-/
def check_44b241a4025d_29 : Rule :=
  ⟨"县级以上人民政府", .stated, "依法", .establish, none, "重要商品储备制度"⟩
theorem rule_44b241a4025d_29 (e : Evidence) :
    review check_44b241a4025d_29 e = .matched ↔ confirmed check_44b241a4025d_29 e :=
  matched_iff check_44b241a4025d_29 e
example : tests check_44b241a4025d_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第八条（节选）　土地开发整理实行项目管理。
制度运行与推行核对
-/
def check_1cfac0445d67_8 : Rule :=
  ⟨"土地开发整理", .stated, "", .operate, none, "项目管理"⟩
theorem rule_1cfac0445d67_8 (e : Evidence) :
    review check_1cfac0445d67_8 e = .matched ↔ confirmed check_1cfac0445d67_8 e :=
  matched_iff check_1cfac0445d67_8 e
example : tests check_1cfac0445d67_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十五条（节选）　土地开发整理项目资金实行国库集中支付制度，
制度运行与推行核对
-/
def check_1cfac0445d67_25 : Rule :=
  ⟨"土地开发整理项目资金", .stated, "", .operate, none, "国库集中支付制度"⟩
theorem rule_1cfac0445d67_25 (e : Evidence) :
    review check_1cfac0445d67_25 e = .matched ↔ confirmed check_1cfac0445d67_25 e :=
  matched_iff check_1cfac0445d67_25 e
example : tests check_1cfac0445d67_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第三条（节选）　生态环境主管部门对本行政区域土壤污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_08778ddacb4f_3 : Rule :=
  ⟨"生态环境主管部门对本行政区域土壤污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_08778ddacb4f_3 (e : Evidence) :
    review check_08778ddacb4f_3 e = .matched ↔ confirmed check_08778ddacb4f_3 e :=
  matched_iff check_08778ddacb4f_3 e
example : tests check_08778ddacb4f_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三十条（节选）　崀山风景名胜区实行风景名胜资源有偿使用制度，
制度运行与推行核对
-/
def check_a7a7aa1d3ac1_30 : Rule :=
  ⟨"崀山风景名胜区", .stated, "", .operate, none, "风景名胜资源有偿使用制度"⟩
theorem rule_a7a7aa1d3ac1_30 (e : Evidence) :
    review check_a7a7aa1d3ac1_30 e = .matched ↔ confirmed check_a7a7aa1d3ac1_30 e :=
  matched_iff check_a7a7aa1d3ac1_30 e
example : tests check_a7a7aa1d3ac1_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十条（节选）　对设计文件实行审查制度。
制度运行与推行核对
-/
def check_3a45e4edce13_30 : Rule :=
  ⟨"对设计文件", .stated, "", .operate, none, "审查制度"⟩
theorem rule_3a45e4edce13_30 (e : Evidence) :
    review check_3a45e4edce13_30 e = .matched ↔ confirmed check_3a45e4edce13_30 e :=
  matched_iff check_3a45e4edce13_30 e
example : tests check_3a45e4edce13_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十四条（节选）　省人民政府有关部门建立进出口企业信用评价体系和跨境信用保障机制，
制度建设动作核对
-/
def check_30369ea3c088_34 : Rule :=
  ⟨"省人民政府有关部门", .stated, "", .establish, none, "进出口企业信用评价体系和跨境信用保障机制"⟩
theorem rule_30369ea3c088_34 (e : Evidence) :
    review check_30369ea3c088_34 e = .matched ↔ confirmed check_30369ea3c088_34 e :=
  matched_iff check_30369ea3c088_34 e
example : tests check_30369ea3c088_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第二十九条（节选）　省人民政府财政部门会同有关部门建立健全数据资产管理制度，
制度建立和完善分项核对
-/
def check_466adab482f1_29 : Rule :=
  ⟨"省人民政府财政部门会同有关部门", .stated, "", .establish, (some .strengthen), "数据资产管理制度"⟩
theorem rule_466adab482f1_29 (e : Evidence) :
    review check_466adab482f1_29 e = .matched ↔ confirmed check_466adab482f1_29 e :=
  matched_iff check_466adab482f1_29 e
example : tests check_466adab482f1_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第四条（节选）　县级以上人民政府水行政主管部门对本行政区域内水利工程实施统一监督管理，
制度运行与推行核对
-/
def check_d4af416641b6_4 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对本行政区域内水利工程", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_d4af416641b6_4 (e : Evidence) :
    review check_d4af416641b6_4 e = .matched ↔ confirmed check_d4af416641b6_4 e :=
  matched_iff check_d4af416641b6_4 e
example : tests check_d4af416641b6_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第四条（节选）　生态环境主管部门对水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_dae270e2313d_4 : Rule :=
  ⟨"生态环境主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_dae270e2313d_4 (e : Evidence) :
    review check_dae270e2313d_4 e = .matched ↔ confirmed check_dae270e2313d_4 e :=
  matched_iff check_dae270e2313d_4 e
example : tests check_dae270e2313d_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第七条（节选）　岳阳市、常德市、益阳市人民政府建立洞庭湖生态环境保护综合行政执法机制，
制度建设动作核对
-/
def check_d5d34d1941fb_7 : Rule :=
  ⟨"岳阳市、常德市、益阳市人民政府", .stated, "", .establish, none, "洞庭湖生态环境保护综合行政执法机制"⟩
theorem rule_d5d34d1941fb_7 (e : Evidence) :
    review check_d5d34d1941fb_7 e = .matched ↔ confirmed check_d5d34d1941fb_7 e :=
  matched_iff check_d5d34d1941fb_7 e
example : tests check_d5d34d1941fb_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第十八条（节选）　本省建立行政保护与司法保护、企业自治与行业自律、公众诚信守法与社会监督相结合的知识产权保护体系，
制度建设动作核对
-/
def check_e35dfb48d30c_18 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "行政保护与司法保护、企业自治与行业自律、公众诚信守法与社会监督相结合的知识产权保护体系"⟩
theorem rule_e35dfb48d30c_18 (e : Evidence) :
    review check_e35dfb48d30c_18 e = .matched ↔ confirmed check_e35dfb48d30c_18 e :=
  matched_iff check_e35dfb48d30c_18 e
example : tests check_e35dfb48d30c_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第七条（节选）　勘查矿产资源实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_f909db27834b_7 : Rule :=
  ⟨"勘查矿产资源", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_f909db27834b_7 (e : Evidence) :
    review check_f909db27834b_7 e = .matched ↔ confirmed check_f909db27834b_7 e :=
  matched_iff check_f909db27834b_7 e
example : tests check_f909db27834b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十二条（节选）　公共信用信息实行目录制管理。
制度运行与推行核对
-/
def check_891491d45673_12 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录制管理"⟩
theorem rule_891491d45673_12 (e : Evidence) :
    review check_891491d45673_12 e = .matched ↔ confirmed check_891491d45673_12 e :=
  matched_iff check_891491d45673_12 e
example : tests check_891491d45673_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第三条（节选）　居民委员会在基层党组织领导下健全基层群众自治机制，
制度建设动作核对
-/
def check_e4aae208fec7_3 : Rule :=
  ⟨"居民委员会在基层党组织领导下", .stated, "", .strengthen, none, "基层群众自治机制"⟩
theorem rule_e4aae208fec7_3 (e : Evidence) :
    review check_e4aae208fec7_3 e = .matched ↔ confirmed check_e4aae208fec7_3 e :=
  matched_iff check_e4aae208fec7_3 e
example : tests check_e4aae208fec7_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十七条（节选）　行政事业性收费实行行政事业性收费票据管理制度。
制度运行与推行核对
-/
def check_0e36a742b807_17 : Rule :=
  ⟨"行政事业性收费", .stated, "", .operate, none, "行政事业性收费票据管理制度"⟩
theorem rule_0e36a742b807_17 (e : Evidence) :
    review check_0e36a742b807_17 e = .matched ↔ confirmed check_0e36a742b807_17 e :=
  matched_iff check_0e36a742b807_17 e
example : tests check_0e36a742b807_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第四十八条（节选）　通信管理机构及其他行政机关实施监督管理，
制度运行与推行核对
-/
def check_7fc5fe70fe96_48 : Rule :=
  ⟨"通信管理机构及其他行政机关", .stated, "", .implement, none, "监督管理"⟩
theorem rule_7fc5fe70fe96_48 (e : Evidence) :
    review check_7fc5fe70fe96_48 e = .matched ↔ confirmed check_7fc5fe70fe96_48 e :=
  matched_iff check_7fc5fe70fe96_48 e
example : tests check_7fc5fe70fe96_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四条（节选）　省人民政府与军航空管部门、民航主管部门建立协同运行管理机制，
制度建设动作核对
-/
def check_32d2c9be3bea_4 : Rule :=
  ⟨"省人民政府与军航空管部门、民航主管部门", .stated, "", .establish, none, "协同运行管理机制"⟩
theorem rule_32d2c9be3bea_4 (e : Evidence) :
    review check_32d2c9be3bea_4 e = .matched ↔ confirmed check_32d2c9be3bea_4 e :=
  matched_iff check_32d2c9be3bea_4 e
example : tests check_32d2c9be3bea_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
