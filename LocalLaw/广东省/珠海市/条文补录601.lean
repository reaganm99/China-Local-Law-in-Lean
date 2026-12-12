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

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十四条（节选）　法规草案拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，起草单位应当通过听证会、论证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_4bf95396d49a_14 : Branch := ⟨.dd, "法规草案拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "起草单位", "通过听证会、论证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_4bf95396d49a_14 (e) :
    evaluate check_4bf95396d49a_14 e = .opposed ↔ Violated check_4bf95396d49a_14 e :=
  conflict_iff _ _
example : tests check_4bf95396d49a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十六条（节选）　主任会议决定法规案先交有关专门委员会审议的，专门委员会应当向主任会议提出初审报告；
分句条件义务
-/
def check_4bf95396d49a_36 : Branch := ⟨.d, "主任会议决定法规案先交有关专门委员会审议的", "专门委员会", "向主任会议提出初审报告", ""⟩
theorem rule_4bf95396d49a_36 (e) :
    evaluate check_4bf95396d49a_36 e = .opposed ↔ Violated check_4bf95396d49a_36 e :=
  conflict_iff _ _
example : tests check_4bf95396d49a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第八条（节选）　已开办市场的，应当按照国家规定实行管办分离。
分句条件义务
-/
def check_301cf70e3713_8 : Branch := ⟨.d, "已开办市场的", "", "按照国家规定实行管办分离", ""⟩
theorem rule_301cf70e3713_8 (e) :
    evaluate check_301cf70e3713_8 e = .opposed ↔ Violated check_301cf70e3713_8 e :=
  conflict_iff _ _
example : tests check_301cf70e3713_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第十八条（节选）　市场开办者向经营者收取场地、设施租金或者其他服务性费用的，不得超过物价管理部门规定的最高标准；
分句条件禁止
-/
def check_301cf70e3713_18 : Branch := ⟨.b, "市场开办者向经营者收取场地、设施租金或者其他服务性费用的", "", "超过物价管理部门规定的最高标准", ""⟩
theorem rule_301cf70e3713_18 (e) :
    evaluate check_301cf70e3713_18 e = .opposed ↔ Violated check_301cf70e3713_18 e :=
  conflict_iff _ _
example : tests check_301cf70e3713_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十一条（节选）　在市场内调查或者进行检查时，应当向当事人或者有关人员出示证件。
分句条件义务
-/
def check_301cf70e3713_31 : Branch := ⟨.d, "在市场内调查或者进行检查时", "", "向当事人或者有关人员出示证件", ""⟩
theorem rule_301cf70e3713_31 (e) :
    evaluate check_301cf70e3713_31 e = .opposed ↔ Violated check_301cf70e3713_31 e :=
  conflict_iff _ _
example : tests check_301cf70e3713_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十三条（节选）　地下管线工程开工前，管线建设单位应当委托具备资质的测绘单位进行放线；
分句条件义务
-/
def check_e5f1db6603dc_13 : Branch := ⟨.d, "地下管线工程开工前", "管线建设单位", "委托具备资质的测绘单位进行放线", ""⟩
theorem rule_e5f1db6603dc_13 (e) :
    evaluate check_e5f1db6603dc_13 e = .opposed ↔ Violated check_e5f1db6603dc_13 e :=
  conflict_iff _ _
example : tests check_e5f1db6603dc_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第二十二条（节选）　因地下管线建设工程需要占用、挖掘道路的，应当依法经市市政主管部门或者公路管理机构批准；
分句条件义务
-/
def check_e5f1db6603dc_22 : Branch := ⟨.d, "因地下管线建设工程需要占用、挖掘道路的", "", "依法经市市政主管部门或者公路管理机构批准", ""⟩
theorem rule_e5f1db6603dc_22 (e) :
    evaluate check_e5f1db6603dc_22 e = .opposed ↔ Violated check_e5f1db6603dc_22 e :=
  conflict_iff _ _
example : tests check_e5f1db6603dc_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第二十七条（节选）　地下管线工程施工时，施工单位应当在施工现场设置施工标牌，并在施工场地周围设置安全警戒线。
条件下的两项义务
-/
def check_e5f1db6603dc_27 : Branch := ⟨.dd, "地下管线工程施工时", "施工单位", "在施工现场设置施工标牌", "在施工场地周围设置安全警戒线"⟩
theorem rule_e5f1db6603dc_27 (e) :
    evaluate check_e5f1db6603dc_27 e = .opposed ↔ Violated check_e5f1db6603dc_27 e :=
  conflict_iff _ _
example : tests check_e5f1db6603dc_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十一条（节选）　律师根据法律规定查阅、摘抄、复制所承办案件的诉讼文书、技术性鉴定材料的，人民检察院应当准许，并提供必要的条件。
条件下的两项义务
-/
def check_13467acd212a_21 : Branch := ⟨.dd, "律师根据法律规定查阅、摘抄、复制所承办案件的诉讼文书、技术性鉴定材料的", "人民检察院", "准许", "提供必要的条件"⟩
theorem rule_13467acd212a_21 (e) :
    evaluate check_13467acd212a_21 e = .opposed ↔ Violated check_13467acd212a_21 e :=
  conflict_iff _ _
example : tests check_13467acd212a_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十四条（节选）　因房地产权属证书灭失申请补发的，应当向登记机构报失，并刊登灭失声明和补发公告；
条件下的两项义务
-/
def check_449cd5692bdf_44 : Branch := ⟨.dd, "因房地产权属证书灭失申请补发的", "", "向登记机构报失", "刊登灭失声明和补发公告"⟩
theorem rule_449cd5692bdf_44 (e) :
    evaluate check_449cd5692bdf_44 e = .opposed ↔ Violated check_449cd5692bdf_44 e :=
  conflict_iff _ _
example : tests check_449cd5692bdf_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第八条（节选）　执收单位应当依法征收或者收取政府非税收入，不得多征、少征或者擅自缓征、减征、免征。
义务与禁止
-/
def check_020f70037f84_8 : Branch := ⟨.db, "", "执收单位", "依法征收或者收取政府非税收入", "多征、少征或者擅自缓征、减征、免征"⟩
theorem rule_020f70037f84_8 (e) :
    evaluate check_020f70037f84_8 e = .opposed ↔ Violated check_020f70037f84_8 e :=
  conflict_iff _ _
example : tests check_020f70037f84_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十二条（节选）　执收单位或者受委托单位依法当场收取现款的，应当在本级财政部门规定的时间内，将所收款项全额缴入政府非税收入汇缴结算账户。
分句条件义务
-/
def check_020f70037f84_12 : Branch := ⟨.d, "执收单位或者受委托单位依法当场收取现款的", "", "在本级财政部门规定的时间内，将所收款项全额缴入政府非税收入汇缴结算账户", ""⟩
theorem rule_020f70037f84_12 (e) :
    evaluate check_020f70037f84_12 e = .opposed ↔ Violated check_020f70037f84_12 e :=
  conflict_iff _ _
example : tests check_020f70037f84_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第二十二条（节选）　遗失政府非税收入票据的，应当及时报告本级财政部门，并公告作废。
条件下的两项义务
-/
def check_020f70037f84_22 : Branch := ⟨.dd, "遗失政府非税收入票据的", "", "及时报告本级财政部门", "公告作废"⟩
theorem rule_020f70037f84_22 (e) :
    evaluate check_020f70037f84_22 e = .opposed ↔ Violated check_020f70037f84_22 e :=
  conflict_iff _ _
example : tests check_020f70037f84_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十一条（节选）　对本市具有重要保存价值的，应当制作复制件移交市档案馆。
分句条件义务
-/
def check_fe9a5c343e04_31 : Branch := ⟨.d, "对本市具有重要保存价值的", "", "制作复制件移交市档案馆", ""⟩
theorem rule_fe9a5c343e04_31 (e) :
    evaluate check_fe9a5c343e04_31 e = .opposed ↔ Violated check_fe9a5c343e04_31 e :=
  conflict_iff _ _
example : tests check_fe9a5c343e04_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第二十五条（节选）　水上水下工程的建设单位在工程可行性研究阶段或者初步设计前、水上大型体育赛事等活动组织单位在活动筹划前，应当委托具备资质的单位编制通航安全评估报告，并向海事机构申请评审。
条件下的两项义务
-/
def check_3c4dcfe661fa_25 : Branch := ⟨.dd, "水上水下工程的建设单位在工程可行性研究阶段或者初步设计前、水上大型体育赛事等活动组织单位在活动筹划前", "", "委托具备资质的单位编制通航安全评估报告", "向海事机构申请评审"⟩
theorem rule_3c4dcfe661fa_25 (e) :
    evaluate check_3c4dcfe661fa_25 e = .opposed ↔ Violated check_3c4dcfe661fa_25 e :=
  conflict_iff _ _
example : tests check_3c4dcfe661fa_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十五条（节选）　确需退出的，应当报经市海上搜救中心同意。
分句条件义务
-/
def check_3c4dcfe661fa_35 : Branch := ⟨.d, "确需退出的", "", "报经市海上搜救中心同意", ""⟩
theorem rule_3c4dcfe661fa_35 (e) :
    evaluate check_3c4dcfe661fa_35 e = .opposed ↔ Violated check_3c4dcfe661fa_35 e :=
  conflict_iff _ _
example : tests check_3c4dcfe661fa_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第九条（节选）　已建港口、码头尚未设置接收、处理设施的，应当限期建成。
分句条件义务
-/
def check_0624062ffdf0_9 : Branch := ⟨.d, "已建港口、码头尚未设置接收、处理设施的", "", "限期建成", ""⟩
theorem rule_0624062ffdf0_9 (e) :
    evaluate check_0624062ffdf0_9 e = .opposed ↔ Violated check_0624062ffdf0_9 e :=
  conflict_iff _ _
example : tests check_0624062ffdf0_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十六条（节选）　装卸作业中发生危险货物落水时，船舶和码头经营人应当迅速打捞清除，并立即向海事、港口等行政主管部门报告。
条件下的两项义务
-/
def check_0624062ffdf0_16 : Branch := ⟨.dd, "装卸作业中发生危险货物落水时", "船舶和码头经营人", "迅速打捞清除", "立即向海事、港口等行政主管部门报告"⟩
theorem rule_0624062ffdf0_16 (e) :
    evaluate check_0624062ffdf0_16 e = .opposed ↔ Violated check_0624062ffdf0_16 e :=
  conflict_iff _ _
example : tests check_0624062ffdf0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十八条（节选）　船舶需在港区水域内进行舷外拷铲、油漆作业的，应当在作业前向主管部门报告；
分句条件义务
-/
def check_0624062ffdf0_18 : Branch := ⟨.d, "船舶需在港区水域内进行舷外拷铲、油漆作业的", "", "在作业前向主管部门报告", ""⟩
theorem rule_0624062ffdf0_18 (e) :
    evaluate check_0624062ffdf0_18 e = .opposed ↔ Violated check_0624062ffdf0_18 e :=
  conflict_iff _ _
example : tests check_0624062ffdf0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十一条（节选）　属于危险废物的，应当交有资质的单位处理。
分句条件义务
-/
def check_0624062ffdf0_31 : Branch := ⟨.d, "属于危险废物的", "", "交有资质的单位处理", ""⟩
theorem rule_0624062ffdf0_31 (e) :
    evaluate check_0624062ffdf0_31 e = .opposed ↔ Violated check_0624062ffdf0_31 e :=
  conflict_iff _ _
example : tests check_0624062ffdf0_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
