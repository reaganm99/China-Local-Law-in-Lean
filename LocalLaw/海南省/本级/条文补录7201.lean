import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十三条（节选）　对流域的重点水污染物实行排放总量控制制度。
制度运行与推行核对
-/
def check_d858a1088755_13 : Rule :=
  ⟨"对流域的重点水污染物", .stated, "", .operate, none, "排放总量控制制度"⟩
theorem rule_d858a1088755_13 (e : Evidence) :
    review check_d858a1088755_13 e = .matched ↔ confirmed check_d858a1088755_13 e :=
  matched_iff check_d858a1088755_13 e
example : tests check_d858a1088755_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第五条（节选）　古树名木保护实行属地管理。
制度运行与推行核对
-/
def check_615757c8efba_5 : Rule :=
  ⟨"古树名木保护", .stated, "", .operate, none, "属地管理"⟩
theorem rule_615757c8efba_5 (e : Evidence) :
    review check_615757c8efba_5 e = .matched ↔ confirmed check_615757c8efba_5 e :=
  matched_iff check_615757c8efba_5 e
example : tests check_615757c8efba_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十二条（节选）　生育保险基金实行收支两条线管理，
制度运行与推行核对
-/
def check_fb8c9920aa3f_12 : Rule :=
  ⟨"生育保险基金", .stated, "", .operate, none, "收支两条线管理"⟩
theorem rule_fb8c9920aa3f_12 (e : Evidence) :
    review check_fb8c9920aa3f_12 e = .matched ↔ confirmed check_fb8c9920aa3f_12 e :=
  matched_iff check_fb8c9920aa3f_12 e
example : tests check_fb8c9920aa3f_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十二条（节选）　省人民政府生态环境主管部门会同有关部门建立防治大气污染守信联合激励和失信联合惩戒机制，
制度建设动作核对
-/
def check_2d7c3fc23df0_12 : Rule :=
  ⟨"省人民政府生态环境主管部门会同有关部门", .stated, "", .establish, none, "防治大气污染守信联合激励和失信联合惩戒机制"⟩
theorem rule_2d7c3fc23df0_12 (e : Evidence) :
    review check_2d7c3fc23df0_12 e = .matched ↔ confirmed check_2d7c3fc23df0_12 e :=
  matched_iff check_2d7c3fc23df0_12 e
example : tests check_2d7c3fc23df0_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十五条（节选）　本省实行煤炭消费总量控制制度，
制度运行与推行核对
-/
def check_2d7c3fc23df0_15 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "煤炭消费总量控制制度"⟩
theorem rule_2d7c3fc23df0_15 (e : Evidence) :
    review check_2d7c3fc23df0_15 e = .matched ↔ confirmed check_2d7c3fc23df0_15 e :=
  matched_iff check_2d7c3fc23df0_15 e
example : tests check_2d7c3fc23df0_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十五条（节选）　校长任职实行任期制度和定期交流制度。
制度运行与推行核对
-/
def check_ad1ec645f7f7_25 : Rule :=
  ⟨"校长任职", .stated, "", .operate, none, "任期制度和定期交流制度"⟩
theorem rule_ad1ec645f7f7_25 (e : Evidence) :
    review check_ad1ec645f7f7_25 e = .matched ↔ confirmed check_ad1ec645f7f7_25 e :=
  matched_iff check_ad1ec645f7f7_25 e
example : tests check_ad1ec645f7f7_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十五条（节选）　省、市、县、自治县建立志愿服务激励机制。
制度建设动作核对
-/
def check_6f1dcee04ca7_25 : Rule :=
  ⟨"省、市、县、自治县", .stated, "", .establish, none, "志愿服务激励机制"⟩
theorem rule_6f1dcee04ca7_25 (e : Evidence) :
    review check_6f1dcee04ca7_25 e = .matched ↔ confirmed check_6f1dcee04ca7_25 e :=
  matched_iff check_6f1dcee04ca7_25 e
example : tests check_6f1dcee04ca7_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五条（节选）　县级以上人民政府环境保护主管部门对水污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_92329498e39f_5 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_92329498e39f_5 (e : Evidence) :
    review check_92329498e39f_5 e = .matched ↔ confirmed check_92329498e39f_5 e :=
  matched_iff check_92329498e39f_5 e
example : tests check_92329498e39f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第十条（节选）　河道采砂实行总量控制制度。
制度运行与推行核对
-/
def check_b021d08ccdaf_10 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "总量控制制度"⟩
theorem rule_b021d08ccdaf_10 (e : Evidence) :
    review check_b021d08ccdaf_10 e = .matched ↔ confirmed check_b021d08ccdaf_10 e :=
  matched_iff check_b021d08ccdaf_10 e
example : tests check_b021d08ccdaf_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十三条（节选）　燃气使用实行实名制购气制度。
制度运行与推行核对
-/
def check_1f668803a248_23 : Rule :=
  ⟨"燃气使用", .stated, "", .operate, none, "实名制购气制度"⟩
theorem rule_1f668803a248_23 (e : Evidence) :
    review check_1f668803a248_23 e = .matched ↔ confirmed check_1f668803a248_23 e :=
  matched_iff check_1f668803a248_23 e
example : tests check_1f668803a248_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第八条（节选）　各单位实行爱国卫生责任制，
制度运行与推行核对
-/
def check_1e8dbf9f5a46_8 : Rule :=
  ⟨"各单位", .stated, "", .operate, none, "爱国卫生责任制"⟩
theorem rule_1e8dbf9f5a46_8 (e : Evidence) :
    review check_1e8dbf9f5a46_8 e = .matched ↔ confirmed check_1e8dbf9f5a46_8 e :=
  matched_iff check_1e8dbf9f5a46_8 e
example : tests check_1e8dbf9f5a46_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第三条（节选）　县级以上人民政府生态环境主管部门对生态环境监测和评价工作实施统一监督管理。
制度运行与推行核对
-/
def check_764739cdae21_3 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门对生态环境监测和评价工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_764739cdae21_3 (e : Evidence) :
    review check_764739cdae21_3 e = .matched ↔ confirmed check_764739cdae21_3 e :=
  matched_iff check_764739cdae21_3 e
example : tests check_764739cdae21_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十条（节选）　本省实施绿色船舶标识管理。
制度运行与推行核对
-/
def check_3ea86ae5dc84_10 : Rule :=
  ⟨"本省", .stated, "", .implement, none, "绿色船舶标识管理"⟩
theorem rule_3ea86ae5dc84_10 (e : Evidence) :
    review check_3ea86ae5dc84_10 e = .matched ↔ confirmed check_3ea86ae5dc84_10 e :=
  matched_iff check_3ea86ae5dc84_10 e
example : tests check_3ea86ae5dc84_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十四条（节选）　本省建立健全航运生态环保信用评价等级和金融服务的关联机制，
制度建立和完善分项核对
-/
def check_3ea86ae5dc84_14 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "航运生态环保信用评价等级和金融服务的关联机制"⟩
theorem rule_3ea86ae5dc84_14 (e : Evidence) :
    review check_3ea86ae5dc84_14 e = .matched ↔ confirmed check_3ea86ae5dc84_14 e :=
  matched_iff check_3ea86ae5dc84_14 e
example : tests check_3ea86ae5dc84_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第五条（节选）　本省实行节能目标责任制和节能考核评价制度，
制度运行与推行核对
-/
def check_2eb23fab9946_5 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "节能目标责任制和节能考核评价制度"⟩
theorem rule_2eb23fab9946_5 (e : Evidence) :
    review check_2eb23fab9946_5 e = .matched ↔ confirmed check_2eb23fab9946_5 e :=
  matched_iff check_2eb23fab9946_5 e
example : tests check_2eb23fab9946_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第五条（节选）　饮用水水源保护实行环境目标责任制和考核评价机制，
制度运行与推行核对
-/
def check_b5843ebd5bd0_5 : Rule :=
  ⟨"饮用水水源保护", .stated, "", .operate, none, "环境目标责任制和考核评价机制"⟩
theorem rule_b5843ebd5bd0_5 (e : Evidence) :
    review check_b5843ebd5bd0_5 e = .matched ↔ confirmed check_b5843ebd5bd0_5 e :=
  matched_iff check_b5843ebd5bd0_5 e
example : tests check_b5843ebd5bd0_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
