import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十五条（节选）　代表对承办单位的办理工作和办理结果表示不满意的，市人大常委会人事代表工作委员会应当以督办函的形式督促承办单位二次办理，并且在规定时间内再次答复代表。
条件下的两项义务
-/
def check_880eefcdc7c9_25 : Branch := ⟨.dd, "代表对承办单位的办理工作和办理结果表示不满意的", "市人大常委会人事代表工作委员会", "以督办函的形式督促承办单位二次办理", "在规定时间内再次答复代表"⟩
theorem rule_880eefcdc7c9_25 (e) :
    evaluate check_880eefcdc7c9_25 e = .opposed ↔ Violated check_880eefcdc7c9_25 e :=
  conflict_iff _ _
example : tests check_880eefcdc7c9_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十一条（节选）　常务委员会举行会议时，市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人应当列席会议。
分句条件义务
-/
def check_75b84e53d7f9_11 : Branch := ⟨.d, "常务委员会举行会议时", "市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人", "列席会议", ""⟩
theorem rule_75b84e53d7f9_11 (e) :
    evaluate check_75b84e53d7f9_11 e = .opposed ↔ Violated check_75b84e53d7f9_11 e :=
  conflict_iff _ _
example : tests check_75b84e53d7f9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十三条（节选）　不提请常务委员会审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_75b84e53d7f9_13 : Branch := ⟨.d, "不提请常务委员会审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_75b84e53d7f9_13 (e) :
    evaluate check_75b84e53d7f9_13 e = .opposed ↔ Violated check_75b84e53d7f9_13 e :=
  conflict_iff _ _
example : tests check_75b84e53d7f9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_6dfd6f3d15ff_63 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_6dfd6f3d15ff_63 (e) :
    evaluate check_6dfd6f3d15ff_63 e = .opposed ↔ Violated check_6dfd6f3d15ff_63 e :=
  conflict_iff _ _
example : tests check_6dfd6f3d15ff_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十条（节选）　未经业主大会同意，任何单位和个人不得擅自占用或者将其改作他用。
分句条件禁止
-/
def check_038f39fadb8d_10 : Branch := ⟨.b, "未经业主大会同意", "任何单位和个人", "擅自占用或者将其改作他用", ""⟩
theorem rule_038f39fadb8d_10 (e) :
    evaluate check_038f39fadb8d_10 e = .opposed ↔ Violated check_038f39fadb8d_10 e :=
  conflict_iff _ _
example : tests check_038f39fadb8d_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十二条（节选）　业主委员会在规定时间内不组织换届选举的，街道办事处、乡（镇）人民政府应当责令限期组织换届选举；
分句条件义务
-/
def check_038f39fadb8d_32 : Branch := ⟨.d, "业主委员会在规定时间内不组织换届选举的", "街道办事处、乡（镇）人民政府", "责令限期组织换届选举", ""⟩
theorem rule_038f39fadb8d_32 (e) :
    evaluate check_038f39fadb8d_32 e = .opposed ↔ Violated check_038f39fadb8d_32 e :=
  conflict_iff _ _
example : tests check_038f39fadb8d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十八条（节选）　建设单位在符合商品房预售或者现售条件前，应当依据法律、法规的规定制定临时管理规约、选聘前期物业服务人，签订书面的前期物业服务合同。
分句条件义务
-/
def check_038f39fadb8d_38 : Branch := ⟨.d, "建设单位在符合商品房预售或者现售条件前", "", "依据法律、法规的规定制定临时管理规约、选聘前期物业服务人，签订书面的前期物业服务合同", ""⟩
theorem rule_038f39fadb8d_38 (e) :
    evaluate check_038f39fadb8d_38 e = .opposed ↔ Violated check_038f39fadb8d_38 e :=
  conflict_iff _ _
example : tests check_038f39fadb8d_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十条（节选）　双方同意的，应当在合同期限届满前续订物业服务合同；
分句条件义务
-/
def check_038f39fadb8d_50 : Branch := ⟨.d, "双方同意的", "", "在合同期限届满前续订物业服务合同", ""⟩
theorem rule_038f39fadb8d_50 (e) :
    evaluate check_038f39fadb8d_50 e = .opposed ↔ Violated check_038f39fadb8d_50 e :=
  conflict_iff _ _
example : tests check_038f39fadb8d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第七条（节选）　接到举报、投诉后，应当登记并及时处理。
分句条件义务
-/
def check_764cad82d8c7_7 : Branch := ⟨.d, "接到举报、投诉后", "", "登记并及时处理", ""⟩
theorem rule_764cad82d8c7_7 (e) :
    evaluate check_764cad82d8c7_7 e = .opposed ↔ Violated check_764cad82d8c7_7 e :=
  conflict_iff _ _
example : tests check_764cad82d8c7_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十二条（节选）　法规草案表决前，应当送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
条件下的两项义务
-/
def check_c616770fb9e7_62 : Branch := ⟨.dd, "法规草案表决前", "", "送省人民代表大会常务委员会组成人员征求意见", "反馈采纳情况"⟩
theorem rule_c616770fb9e7_62 (e) :
    evaluate check_c616770fb9e7_62 e = .opposed ↔ Violated check_c616770fb9e7_62 e :=
  conflict_iff _ _
example : tests check_c616770fb9e7_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十五条（节选）　属于法规修改决定的，应当同时公布修改后的法规文本。
分句条件义务
-/
def check_c616770fb9e7_65 : Branch := ⟨.d, "属于法规修改决定的", "", "同时公布修改后的法规文本", ""⟩
theorem rule_c616770fb9e7_65 (e) :
    evaluate check_c616770fb9e7_65 e = .opposed ↔ Violated check_c616770fb9e7_65 e :=
  conflict_iff _ _
example : tests check_c616770fb9e7_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十五条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防止扬尘污染。
条件下的两项义务
-/
def check_65fbfef5b1cd_25 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防止扬尘污染"⟩
theorem rule_65fbfef5b1cd_25 (e) :
    evaluate check_65fbfef5b1cd_25 e = .opposed ↔ Violated check_65fbfef5b1cd_25 e :=
  conflict_iff _ _
example : tests check_65fbfef5b1cd_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十条（节选）　对实名举报的，应当反馈处理结果等情况，并对举报人的相关信息予以保密。
条件下的两项义务
-/
def check_3aa44e4adc25_10 : Branch := ⟨.dd, "对实名举报的", "", "反馈处理结果等情况", "对举报人的相关信息予以保密"⟩
theorem rule_3aa44e4adc25_10 (e) :
    evaluate check_3aa44e4adc25_10 e = .opposed ↔ Violated check_3aa44e4adc25_10 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十一条（节选）　被检查的单位或者个人应当配合检查并如实提供相关资料，不得拒绝、阻挠检查或者弄虚作假。
义务与禁止
-/
def check_3aa44e4adc25_11 : Branch := ⟨.db, "", "被检查的单位或者个人", "配合检查并如实提供相关资料", "拒绝、阻挠检查或者弄虚作假"⟩
theorem rule_3aa44e4adc25_11 (e) :
    evaluate check_3aa44e4adc25_11 e = .opposed ↔ Violated check_3aa44e4adc25_11 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十四条（节选）　因生产工艺、设备原因不能封闭的，应当设置有效防尘措施；
分句条件义务
-/
def check_3aa44e4adc25_14 : Branch := ⟨.d, "因生产工艺、设备原因不能封闭的", "", "设置有效防尘措施", ""⟩
theorem rule_3aa44e4adc25_14 (e) :
    evaluate check_3aa44e4adc25_14 e = .opposed ↔ Violated check_3aa44e4adc25_14 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十五条（节选）　无法密闭的，应当安装防尘设施或者采取其他抑尘措施；
分句条件义务
-/
def check_3aa44e4adc25_15 : Branch := ⟨.d, "无法密闭的", "", "安装防尘设施或者采取其他抑尘措施", ""⟩
theorem rule_3aa44e4adc25_15 (e) :
    evaluate check_3aa44e4adc25_15 e = .opposed ↔ Violated check_3aa44e4adc25_15 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十六条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖；
分句条件义务
-/
def check_3aa44e4adc25_16 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_3aa44e4adc25_16 (e) :
    evaluate check_3aa44e4adc25_16 e = .opposed ↔ Violated check_3aa44e4adc25_16 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十七条（节选）　其他区域的施工工地设置混凝土、砂浆搅拌机的，应当配备并使用防尘设施；
分句条件义务
-/
def check_3aa44e4adc25_17 : Branch := ⟨.d, "其他区域的施工工地设置混凝土、砂浆搅拌机的", "", "配备并使用防尘设施", ""⟩
theorem rule_3aa44e4adc25_17 (e) :
    evaluate check_3aa44e4adc25_17 e = .opposed ↔ Violated check_3aa44e4adc25_17 e :=
  conflict_iff _ _
example : tests check_3aa44e4adc25_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十七条（节选）　年度考核不达标的，县（市、区）人民政府应当按照考核要求和标准采取河道清淤、截污纳管、提升污水处理能力、入河排污口达标整治、生态补水等措施，改善水生态环境。
分句条件义务
-/
def check_adbd0f335c7d_37 : Branch := ⟨.d, "年度考核不达标的", "县（市、区）人民政府", "按照考核要求和标准采取河道清淤、截污纳管、提升污水处理能力、入河排污口达标整治、生态补水等措施，改善水生态环境", ""⟩
theorem rule_adbd0f335c7d_37 (e) :
    evaluate check_adbd0f335c7d_37 e = .opposed ↔ Violated check_adbd0f335c7d_37 e :=
  conflict_iff _ _
example : tests check_adbd0f335c7d_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十六条（节选）　发现违法行为的，应当及时采取措施并向有关主管部门报告。
分句条件义务
-/
def check_adbd0f335c7d_46 : Branch := ⟨.d, "发现违法行为的", "", "及时采取措施并向有关主管部门报告", ""⟩
theorem rule_adbd0f335c7d_46 (e) :
    evaluate check_adbd0f335c7d_46 e = .opposed ↔ Violated check_adbd0f335c7d_46 e :=
  conflict_iff _ _
example : tests check_adbd0f335c7d_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第十四条（节选）　确需占用林地的，应当按照法律、行政法规和国家有关规定办理建设用地审批手续。
分句条件义务
-/
def check_dc6d3b0dbf17_14 : Branch := ⟨.d, "确需占用林地的", "", "按照法律、行政法规和国家有关规定办理建设用地审批手续", ""⟩
theorem rule_dc6d3b0dbf17_14 (e) :
    evaluate check_dc6d3b0dbf17_14 e = .opposed ↔ Violated check_dc6d3b0dbf17_14 e :=
  conflict_iff _ _
example : tests check_dc6d3b0dbf17_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十条（节选）　造成湿地公园环境污染的，应当按照谁污染、谁治理的原则，依法采取治理措施。
分句条件义务
-/
def check_e0fcf0415bfe_20 : Branch := ⟨.d, "造成湿地公园环境污染的", "", "按照谁污染、谁治理的原则，依法采取治理措施", ""⟩
theorem rule_e0fcf0415bfe_20 (e) :
    evaluate check_e0fcf0415bfe_20 e = .opposed ↔ Violated check_e0fcf0415bfe_20 e :=
  conflict_iff _ _
example : tests check_e0fcf0415bfe_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第十五条（节选）　对提交的证明、凭证不齐全的，应当一次性告知需要补充的材料；
分句条件义务
-/
def check_1ccf96265737_15 : Branch := ⟨.d, "对提交的证明、凭证不齐全的", "", "一次性告知需要补充的材料", ""⟩
theorem rule_1ccf96265737_15 (e) :
    evaluate check_1ccf96265737_15 e = .opposed ↔ Violated check_1ccf96265737_15 e :=
  conflict_iff _ _
example : tests check_1ccf96265737_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十条（节选）　长城段落存在安全隐患的，应当及时采取措施设立警示标志，并不得对长城造成损坏。
条件下的义务与禁止
-/
def check_daef48505913_10 : Branch := ⟨.db, "长城段落存在安全隐患的", "", "及时采取措施设立警示标志", "对长城造成损坏"⟩
theorem rule_daef48505913_10 (e) :
    evaluate check_daef48505913_10 e = .opposed ↔ Violated check_daef48505913_10 e :=
  conflict_iff _ _
example : tests check_daef48505913_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十九条（节选）　对长城及古堡进行利用的，应当编制利用方案，并报省人民政府文物主管部门备案。
条件下的两项义务
-/
def check_daef48505913_19 : Branch := ⟨.dd, "对长城及古堡进行利用的", "", "编制利用方案", "报省人民政府文物主管部门备案"⟩
theorem rule_daef48505913_19 (e) :
    evaluate check_daef48505913_19 e = .opposed ↔ Violated check_daef48505913_19 e :=
  conflict_iff _ _
example : tests check_daef48505913_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第十九条（节选）　在饮用水水源保护区内饮用水水源水质下降时，水行政主管部门应当及时报告同级人民政府采取治理措施，并向生态环境主管部门通报。
条件下的两项义务
-/
def check_98f323d8612d_19 : Branch := ⟨.dd, "在饮用水水源保护区内饮用水水源水质下降时", "水行政主管部门", "及时报告同级人民政府采取治理措施", "向生态环境主管部门通报"⟩
theorem rule_98f323d8612d_19 (e) :
    evaluate check_98f323d8612d_19 e = .opposed ↔ Violated check_98f323d8612d_19 e :=
  conflict_iff _ _
example : tests check_98f323d8612d_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
