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

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十四条（节选）　经延期不能达成调解协议或者不愿意继续调解的，应当下达终止调解通知书，并且告知当事人其他合法解决途径。
条件下的两项义务
-/
def check_619a5241e8c3_24 : Branch := ⟨.dd, "经延期不能达成调解协议或者不愿意继续调解的", "", "下达终止调解通知书", "告知当事人其他合法解决途径"⟩
theorem rule_619a5241e8c3_24 (e) :
    evaluate check_619a5241e8c3_24 e = .opposed ↔ Violated check_619a5241e8c3_24 e :=
  conflict_iff _ _
example : tests check_619a5241e8c3_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第五条（节选）　全部占用的，应当在学校服务半径内按照不少于原面积先安置后拆迁；
分句条件义务
-/
def check_787828abf0e3_5 : Branch := ⟨.d, "全部占用的", "", "在学校服务半径内按照不少于原面积先安置后拆迁", ""⟩
theorem rule_787828abf0e3_5 (e) :
    evaluate check_787828abf0e3_5 e = .opposed ↔ Violated check_787828abf0e3_5 e :=
  conflict_iff _ _
example : tests check_787828abf0e3_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十一条（节选）　农业机械在村道、组道上短距离行驶的，应当采取安全保护措施；
分句条件义务
-/
def check_a64842f22181_21 : Branch := ⟨.d, "农业机械在村道、组道上短距离行驶的", "", "采取安全保护措施", ""⟩
theorem rule_a64842f22181_21 (e) :
    evaluate check_a64842f22181_21 e = .opposed ↔ Violated check_a64842f22181_21 e :=
  conflict_iff _ _
example : tests check_a64842f22181_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第十七条（节选）　确需新增宅基地或者扩大原址建筑面积的，乡镇人民政府应当报县级人民政府同意。
分句条件义务
-/
def check_bb6772669a0f_17 : Branch := ⟨.d, "确需新增宅基地或者扩大原址建筑面积的", "乡镇人民政府", "报县级人民政府同意", ""⟩
theorem rule_bb6772669a0f_17 (e) :
    evaluate check_bb6772669a0f_17 e = .opposed ↔ Violated check_bb6772669a0f_17 e :=
  conflict_iff _ _
example : tests check_bb6772669a0f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十七条（节选）　乡镇人民政府组织编制村庄规划时，应当确定农村生活垃圾处理设施用地布局原则、规模和标准，并向社会公布。
条件下的两项义务
-/
def check_5d5472d2cef0_17 : Branch := ⟨.dd, "乡镇人民政府组织编制村庄规划时", "", "确定农村生活垃圾处理设施用地布局原则、规模和标准", "向社会公布"⟩
theorem rule_5d5472d2cef0_17 (e) :
    evaluate check_5d5472d2cef0_17 e = .opposed ↔ Violated check_5d5472d2cef0_17 e :=
  conflict_iff _ _
example : tests check_5d5472d2cef0_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二十一条（节选）　劳动保障主管部门作出责令停产停业、吊销许可证或者执照、较大数额罚款等行政处罚决定之前，应当告知当事人有要求举行听证的权利；
分句条件义务
-/
def check_5978dd261ea6_21 : Branch := ⟨.d, "劳动保障主管部门作出责令停产停业、吊销许可证或者执照、较大数额罚款等行政处罚决定之前", "", "告知当事人有要求举行听证的权利", ""⟩
theorem rule_5978dd261ea6_21 (e) :
    evaluate check_5978dd261ea6_21 e = .opposed ↔ Violated check_5978dd261ea6_21 e :=
  conflict_iff _ _
example : tests check_5978dd261ea6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第十九条（节选）　急救网络医疗机构的医疗急救人员到达现场后，应当根据患者症状，按照院前医疗急救操作规范对患者实施急救措施。
分句条件义务
-/
def check_6f5108229b78_19 : Branch := ⟨.d, "急救网络医疗机构的医疗急救人员到达现场后", "", "根据患者症状，按照院前医疗急救操作规范对患者实施急救措施", ""⟩
theorem rule_6f5108229b78_19 (e) :
    evaluate check_6f5108229b78_19 e = .opposed ↔ Violated check_6f5108229b78_19 e :=
  conflict_iff _ _
example : tests check_6f5108229b78_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十三条（节选）　相邻地块地下空间具备整体开发条件的，建设单位应当按照规划要求和建设用地使用权出让合同的约定，整体设计、统筹建设。
分句条件义务
-/
def check_6af9e89ced0c_13 : Branch := ⟨.d, "相邻地块地下空间具备整体开发条件的", "建设单位", "按照规划要求和建设用地使用权出让合同的约定，整体设计、统筹建设", ""⟩
theorem rule_6af9e89ced0c_13 (e) :
    evaluate check_6af9e89ced0c_13 e = .opposed ↔ Violated check_6af9e89ced0c_13 e :=
  conflict_iff _ _
example : tests check_6af9e89ced0c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十八条（节选）　规划条件对新建地下建设项目有连通要求的，先建单位应当根据规划要求和相关技术标准规范制定连通方案预留接口，后建单位负责地下连通通道建设。
分句条件义务
-/
def check_6af9e89ced0c_18 : Branch := ⟨.d, "规划条件对新建地下建设项目有连通要求的", "先建单位", "根据规划要求和相关技术标准规范制定连通方案预留接口，后建单位负责地下连通通道建设", ""⟩
theorem rule_6af9e89ced0c_18 (e) :
    evaluate check_6af9e89ced0c_18 e = .opposed ↔ Violated check_6af9e89ced0c_18 e :=
  conflict_iff _ _
example : tests check_6af9e89ced0c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第九条（节选）　调研类项目在作出调研结论前，相关专门委员会应当组织法制工作机构、市人民政府法制工作机构及有关部门召开专题会议，并形成会议纪要。
条件下的两项义务
-/
def check_01f462d4213f_9 : Branch := ⟨.dd, "调研类项目在作出调研结论前", "相关专门委员会", "组织法制工作机构、市人民政府法制工作机构及有关部门召开专题会议", "形成会议纪要"⟩
theorem rule_01f462d4213f_9 (e) :
    evaluate check_01f462d4213f_9 e = .opposed ↔ Violated check_01f462d4213f_9 e :=
  conflict_iff _ _
example : tests check_01f462d4213f_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十七条（节选）　专项规划确需修改的，城乡规划主管部门应当组织专家对修改的必要性和修改方案进行论证，并且按照原审批程序报批。
条件下的两项义务
-/
def check_134f0ac6503e_17 : Branch := ⟨.dd, "专项规划确需修改的", "城乡规划主管部门", "组织专家对修改的必要性和修改方案进行论证", "按照原审批程序报批"⟩
theorem rule_134f0ac6503e_17 (e) :
    evaluate check_134f0ac6503e_17 e = .opposed ↔ Violated check_134f0ac6503e_17 e :=
  conflict_iff _ _
example : tests check_134f0ac6503e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十二条（节选）　以拍卖等方式依法处置房屋、土地权益前，处置机构应当事先向城乡规划主管部门核实被处置房屋、土地的相关规划要求，不得擅自变更规划要求。
条件下的义务与禁止
-/
def check_134f0ac6503e_32 : Branch := ⟨.db, "以拍卖等方式依法处置房屋、土地权益前", "处置机构", "事先向城乡规划主管部门核实被处置房屋、土地的相关规划要求", "擅自变更规划要求"⟩
theorem rule_134f0ac6503e_32 (e) :
    evaluate check_134f0ac6503e_32 e = .opposed ↔ Violated check_134f0ac6503e_32 e :=
  conflict_iff _ _
example : tests check_134f0ac6503e_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第八条（节选）　因城市建设确需占用、改变场站等用地的，应当按照规定报请批准，按照规划就近归还用地；
分句条件义务
-/
def check_77ce5fab741e_8 : Branch := ⟨.d, "因城市建设确需占用、改变场站等用地的", "", "按照规定报请批准，按照规划就近归还用地", ""⟩
theorem rule_77ce5fab741e_8 (e) :
    evaluate check_77ce5fab741e_8 e = .opposed ↔ Violated check_77ce5fab741e_8 e :=
  conflict_iff _ _
example : tests check_77ce5fab741e_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十七条（节选）　新建、扩建、改建的工程项目需要配套建设用水设施的，应当采用节水型工艺、设备和器具，并且与主体工程同时设计、同时施工、同时投产使用。
条件下的两项义务
-/
def check_09ed195d39de_17 : Branch := ⟨.dd, "新建、扩建、改建的工程项目需要配套建设用水设施的", "", "采用节水型工艺、设备和器具", "与主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_09ed195d39de_17 (e) :
    evaluate check_09ed195d39de_17 e = .opposed ↔ Violated check_09ed195d39de_17 e :=
  conflict_iff _ _
example : tests check_09ed195d39de_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十一条（节选）　确需修改的，应当按照原审批程序办理。
分句条件义务
-/
def check_eb030e4753ed_11 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序办理", ""⟩
theorem rule_eb030e4753ed_11 (e) :
    evaluate check_eb030e4753ed_11 e = .opposed ↔ Violated check_eb030e4753ed_11 e :=
  conflict_iff _ _
example : tests check_eb030e4753ed_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十五条（节选）　城市轨道交通工程建设期间，城市轨道交通运营单位应当对城市轨道交通沿线已有建（构）筑物和供电、供水、排水、输油（气）、通信等设施进行调查、记录，并采取相应安全保护措施。
条件下的两项义务
-/
def check_eb030e4753ed_15 : Branch := ⟨.dd, "城市轨道交通工程建设期间", "城市轨道交通运营单位", "对城市轨道交通沿线已有建（构）筑物和供电、供水、排水、输油（气）、通信等设施进行调查、记录", "采取相应安全保护措施"⟩
theorem rule_eb030e4753ed_15 (e) :
    evaluate check_eb030e4753ed_15 e = .opposed ↔ Violated check_eb030e4753ed_15 e :=
  conflict_iff _ _
example : tests check_eb030e4753ed_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第二十三条（节选）　发现施工作业危及或者可能危及轨道交通安全的，应当要求作业单位停止施工作业、采取补救措施消除隐患，并报告有关部门处理。
条件下的两项义务
-/
def check_eb030e4753ed_23 : Branch := ⟨.dd, "发现施工作业危及或者可能危及轨道交通安全的", "", "要求作业单位停止施工作业、采取补救措施消除隐患", "报告有关部门处理"⟩
theorem rule_eb030e4753ed_23 (e) :
    evaluate check_eb030e4753ed_23 e = .opposed ↔ Violated check_eb030e4753ed_23 e :=
  conflict_iff _ _
example : tests check_eb030e4753ed_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十二条（节选）　城市轨道交通运营单位应当执行政府确定的票价和票价相关政策，不得擅自调整。
义务与禁止
-/
def check_eb030e4753ed_32 : Branch := ⟨.db, "", "城市轨道交通运营单位", "执行政府确定的票价和票价相关政策", "擅自调整"⟩
theorem rule_eb030e4753ed_32 (e) :
    evaluate check_eb030e4753ed_32 e = .opposed ↔ Violated check_eb030e4753ed_32 e :=
  conflict_iff _ _
example : tests check_eb030e4753ed_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十三条（节选）　不接受安全检查的，安全检查人员应当拒绝其进站乘车；
分句条件义务
-/
def check_eb030e4753ed_33 : Branch := ⟨.d, "不接受安全检查的", "安全检查人员", "拒绝其进站乘车", ""⟩
theorem rule_eb030e4753ed_33 (e) :
    evaluate check_eb030e4753ed_33 e = .opposed ↔ Violated check_eb030e4753ed_33 e :=
  conflict_iff _ _
example : tests check_eb030e4753ed_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第八条（节选）　有关部门接到举报、投诉后，应当按照规定及时处理，并将处理情况告知举报人、投诉人。
条件下的两项义务
-/
def check_36189ff49cb2_8 : Branch := ⟨.dd, "有关部门接到举报、投诉后", "", "按照规定及时处理", "将处理情况告知举报人、投诉人"⟩
theorem rule_36189ff49cb2_8 (e) :
    evaluate check_36189ff49cb2_8 e = .opposed ↔ Violated check_36189ff49cb2_8 e :=
  conflict_iff _ _
example : tests check_36189ff49cb2_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十条（节选）　伤人犬只疑似感染狂犬病的，应当立即报告所在地县级人民政府农业农村部门；
分句条件义务
-/
def check_36189ff49cb2_30 : Branch := ⟨.d, "伤人犬只疑似感染狂犬病的", "", "立即报告所在地县级人民政府农业农村部门", ""⟩
theorem rule_36189ff49cb2_30 (e) :
    evaluate check_36189ff49cb2_30 e = .opposed ↔ Violated check_36189ff49cb2_30 e :=
  conflict_iff _ _
example : tests check_36189ff49cb2_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第十一条（节选）　配套养老服务设施竣工验收合格后，建设单位应当自竣工验收合格之日起3个月内，将配套养老服务设施以及有关建设资料无偿移交所在地县级人民政府。
分句条件义务
-/
def check_f8a46b64dcfa_11 : Branch := ⟨.d, "配套养老服务设施竣工验收合格后", "建设单位", "自竣工验收合格之日起3个月内，将配套养老服务设施以及有关建设资料无偿移交所在地县级人民政府", ""⟩
theorem rule_f8a46b64dcfa_11 (e) :
    evaluate check_f8a46b64dcfa_11 e = .opposed ↔ Violated check_f8a46b64dcfa_11 e :=
  conflict_iff _ _
example : tests check_f8a46b64dcfa_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十八条（节选）　管理责任人不重新分拣的，收集、运输服务企业或者单位应当拒绝收集、运输，并报告有管理权限的市容环境卫生主管部门处理。
条件下的两项义务
-/
def check_2e9920133357_28 : Branch := ⟨.dd, "管理责任人不重新分拣的", "收集、运输服务企业或者单位", "拒绝收集、运输", "报告有管理权限的市容环境卫生主管部门处理"⟩
theorem rule_2e9920133357_28 (e) :
    evaluate check_2e9920133357_28 e = .opposed ↔ Violated check_2e9920133357_28 e :=
  conflict_iff _ _
example : tests check_2e9920133357_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十三条（节选）　不重新分拣的，应当拒绝接收处理，并报告有管理权限的市容环境卫生主管部门处理。
条件下的两项义务
-/
def check_2e9920133357_33 : Branch := ⟨.dd, "不重新分拣的", "", "拒绝接收处理", "报告有管理权限的市容环境卫生主管部门处理"⟩
theorem rule_2e9920133357_33 (e) :
    evaluate check_2e9920133357_33 e = .opposed ↔ Violated check_2e9920133357_33 e :=
  conflict_iff _ _
example : tests check_2e9920133357_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第六条（节选）　拆除工程完工后，建设单位应当组织施工、监理等单位验收，并且报工程所在地建设工程安全生产监督管理机构备案。
条件下的两项义务
-/
def check_922c6e07c633_6 : Branch := ⟨.dd, "拆除工程完工后", "建设单位", "组织施工、监理等单位验收", "报工程所在地建设工程安全生产监督管理机构备案"⟩
theorem rule_922c6e07c633_6 (e) :
    evaluate check_922c6e07c633_6 e = .opposed ↔ Violated check_922c6e07c633_6 e :=
  conflict_iff _ _
example : tests check_922c6e07c633_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第十条（节选）　建设工程竣工后，建设工程安全生产监督管理机构应当根据建设工程安全生产情况，将建设工程安全生产评定为不合格、合格、优良等级。
分句条件义务
-/
def check_922c6e07c633_10 : Branch := ⟨.d, "建设工程竣工后", "建设工程安全生产监督管理机构", "根据建设工程安全生产情况，将建设工程安全生产评定为不合格、合格、优良等级", ""⟩
theorem rule_922c6e07c633_10 (e) :
    evaluate check_922c6e07c633_10 e = .opposed ↔ Violated check_922c6e07c633_10 e :=
  conflict_iff _ _
example : tests check_922c6e07c633_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十四条（节选）　志愿者在参与志愿服务组织、提供志愿服务的其他组织安排的志愿服务活动中受到人身伤害的，志愿服务组织、提供志愿服务的其他组织应当及时组织救助；
分句条件义务
-/
def check_ef55b5288561_14 : Branch := ⟨.d, "志愿者在参与志愿服务组织、提供志愿服务的其他组织安排的志愿服务活动中受到人身伤害的", "志愿服务组织、提供志愿服务的其他组织", "及时组织救助", ""⟩
theorem rule_ef55b5288561_14 (e) :
    evaluate check_ef55b5288561_14 e = .opposed ↔ Violated check_ef55b5288561_14 e :=
  conflict_iff _ _
example : tests check_ef55b5288561_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十条（节选）　被委托的第三方专业机构应当依照相关法律、法规、标准规范和合同约定提供服务，不得伙同使用申请人、施工单位或者其他管理人弄虚作假损害业主合法权益。
义务与禁止
-/
def check_cc57744a5e67_30 : Branch := ⟨.db, "", "被委托的第三方专业机构", "依照相关法律、法规、标准规范和合同约定提供服务", "伙同使用申请人、施工单位或者其他管理人弄虚作假损害业主合法权益"⟩
theorem rule_cc57744a5e67_30 (e) :
    evaluate check_cc57744a5e67_30 e = .opposed ↔ Violated check_cc57744a5e67_30 e :=
  conflict_iff _ _
example : tests check_cc57744a5e67_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十六条（节选）　劝阻无效的，应当及时报告有关主管部门。
分句条件义务
-/
def check_25bb6aea62f4_16 : Branch := ⟨.d, "劝阻无效的", "", "及时报告有关主管部门", ""⟩
theorem rule_25bb6aea62f4_16 (e) :
    evaluate check_25bb6aea62f4_16 e = .opposed ↔ Violated check_25bb6aea62f4_16 e :=
  conflict_iff _ _
example : tests check_25bb6aea62f4_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十条（节选）　未安排或者安排残疾人就业未达到规定比例的，应当按照年度缴纳残疾人就业保障金，缴纳标准、具体征收、使用和管理按照国家和省的有关规定执行。
分句条件义务
-/
def check_064d3b7bbd89_10 : Branch := ⟨.d, "未安排或者安排残疾人就业未达到规定比例的", "", "按照年度缴纳残疾人就业保障金，缴纳标准、具体征收、使用和管理按照国家和省的有关规定执行", ""⟩
theorem rule_064d3b7bbd89_10 (e) :
    evaluate check_064d3b7bbd89_10 e = .opposed ↔ Violated check_064d3b7bbd89_10 e :=
  conflict_iff _ _
example : tests check_064d3b7bbd89_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第二十二条（节选）　逾期不改的，不得进行蓄水；
分句条件禁止
-/
def check_b13b2f2ff1ec_22 : Branch := ⟨.b, "逾期不改的", "", "进行蓄水", ""⟩
theorem rule_b13b2f2ff1ec_22 (e) :
    evaluate check_b13b2f2ff1ec_22 e = .opposed ↔ Violated check_b13b2f2ff1ec_22 e :=
  conflict_iff _ _
example : tests check_b13b2f2ff1ec_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第十九条（节选）　依法设置户外广告、灯杆、架空管线、绿化景观的，不得影响排烟、疏散、火灾扑救和人员逃生，不得破坏原建筑物、构筑物的防火条件或者消防安全。
条件下的两项禁止
-/
def check_cf892b4be120_19 : Branch := ⟨.bb, "依法设置户外广告、灯杆、架空管线、绿化景观的", "", "影响排烟、疏散、火灾扑救和人员逃生", "破坏原建筑物、构筑物的防火条件或者消防安全"⟩
theorem rule_cf892b4be120_19 (e) :
    evaluate check_cf892b4be120_19 e = .opposed ↔ Violated check_cf892b4be120_19 e :=
  conflict_iff _ _
example : tests check_cf892b4be120_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十五条（节选）　未经业主大会同意，不得出租或者改变用途。
分句条件禁止
-/
def check_749d199b07f2_15 : Branch := ⟨.b, "未经业主大会同意", "", "出租或者改变用途", ""⟩
theorem rule_749d199b07f2_15 (e) :
    evaluate check_749d199b07f2_15 e = .opposed ↔ Violated check_749d199b07f2_15 e :=
  conflict_iff _ _
example : tests check_749d199b07f2_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十四条（节选）　公安机关作出责令社区戒毒康复决定前，应当查明拟被责令社区戒毒康复人员的执行地，并且在决定书中载明。
条件下的两项义务
-/
def check_454554ce01c4_24 : Branch := ⟨.dd, "公安机关作出责令社区戒毒康复决定前", "", "查明拟被责令社区戒毒康复人员的执行地", "在决定书中载明"⟩
theorem rule_454554ce01c4_24 (e) :
    evaluate check_454554ce01c4_24 e = .opposed ↔ Violated check_454554ce01c4_24 e :=
  conflict_iff _ _
example : tests check_454554ce01c4_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十六条（节选）　公安机关作出责令社区戒毒康复决定后，应当在24小时内将决定书送达社区戒毒康复人员本人及其家属，通知执行地乡（镇）人民政府、街道办事处和公安派出所。
分句条件义务
-/
def check_454554ce01c4_26 : Branch := ⟨.d, "公安机关作出责令社区戒毒康复决定后", "", "在24小时内将决定书送达社区戒毒康复人员本人及其家属，通知执行地乡（镇）人民政府、街道办事处和公安派出所", ""⟩
theorem rule_454554ce01c4_26 (e) :
    evaluate check_454554ce01c4_26 e = .opposed ↔ Violated check_454554ce01c4_26 e :=
  conflict_iff _ _
example : tests check_454554ce01c4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十八条（节选）　社区戒毒康复人员离开社区戒毒康复执行地所在县级行政区域2日内的，应当向社区戒毒康复工作小组报告；
分句条件义务
-/
def check_454554ce01c4_28 : Branch := ⟨.d, "社区戒毒康复人员离开社区戒毒康复执行地所在县级行政区域2日内的", "", "向社区戒毒康复工作小组报告", ""⟩
theorem rule_454554ce01c4_28 (e) :
    evaluate check_454554ce01c4_28 e = .opposed ↔ Violated check_454554ce01c4_28 e :=
  conflict_iff _ _
example : tests check_454554ce01c4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十六条（节选）　胸径30厘米及以上的，应当补植胸径10厘米以上生态、经济、观赏价值相当的树木5株。
分句条件义务
-/
def check_43158a6b936e_26 : Branch := ⟨.d, "胸径30厘米及以上的", "", "补植胸径10厘米以上生态、经济、观赏价值相当的树木5株", ""⟩
theorem rule_43158a6b936e_26 (e) :
    evaluate check_43158a6b936e_26 e = .opposed ↔ Violated check_43158a6b936e_26 e :=
  conflict_iff _ _
example : tests check_43158a6b936e_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十六条（节选）　营运载客汽车、重型载货汽车、半挂牵引车、危险货物运输车辆等按照规定安装、使用卫星定位装置的，应当接入交通主管部门的监管平台，并保持正常使用。
条件下的两项义务
-/
def check_ff29260a9f8b_16 : Branch := ⟨.dd, "营运载客汽车、重型载货汽车、半挂牵引车、危险货物运输车辆等按照规定安装、使用卫星定位装置的", "", "接入交通主管部门的监管平台", "保持正常使用"⟩
theorem rule_ff29260a9f8b_16 (e) :
    evaluate check_ff29260a9f8b_16 e = .opposed ↔ Violated check_ff29260a9f8b_16 e :=
  conflict_iff _ _
example : tests check_ff29260a9f8b_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十二条（节选）　遇有大型群众性活动、大范围施工等情况需要采取限制交通措施的，公安交通主管部门应当提前向社会公告；
分句条件义务
-/
def check_ff29260a9f8b_32 : Branch := ⟨.d, "遇有大型群众性活动、大范围施工等情况需要采取限制交通措施的", "公安交通主管部门", "提前向社会公告", ""⟩
theorem rule_ff29260a9f8b_32 (e) :
    evaluate check_ff29260a9f8b_32 e = .opposed ↔ Violated check_ff29260a9f8b_32 e :=
  conflict_iff _ _
example : tests check_ff29260a9f8b_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第十条（节选）　管理机构、生态环境主管部门发现水体异常的，应当及时报告市人民政府，并通报有关区人民政府及有关部门。
条件下的两项义务
-/
def check_97601d8be6a2_10 : Branch := ⟨.dd, "管理机构、生态环境主管部门发现水体异常的", "", "及时报告市人民政府", "通报有关区人民政府及有关部门"⟩
theorem rule_97601d8be6a2_10 (e) :
    evaluate check_97601d8be6a2_10 e = .opposed ↔ Violated check_97601d8be6a2_10 e :=
  conflict_iff _ _
example : tests check_97601d8be6a2_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第十四条（节选）　不属于职责范围的，应当及时移送有关部门处理。
分句条件义务
-/
def check_97601d8be6a2_14 : Branch := ⟨.d, "不属于职责范围的", "", "及时移送有关部门处理", ""⟩
theorem rule_97601d8be6a2_14 (e) :
    evaluate check_97601d8be6a2_14 e = .opposed ↔ Violated check_97601d8be6a2_14 e :=
  conflict_iff _ _
example : tests check_97601d8be6a2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第四条（节选）　非公有制经济组织有工会会员25人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_ff41234132fb_4 : Branch := ⟨.d, "非公有制经济组织有工会会员25人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_ff41234132fb_4 (e) :
    evaluate check_ff41234132fb_4 e = .opposed ↔ Violated check_ff41234132fb_4 e :=
  conflict_iff _ _
example : tests check_ff41234132fb_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第四条（节选）　综保区及其配套区域的范围和面积需要调整的，应当按照程序报经批准后实施，并且向社会公布。
条件下的两项义务
-/
def check_61a23c41406f_4 : Branch := ⟨.dd, "综保区及其配套区域的范围和面积需要调整的", "", "按照程序报经批准后实施", "向社会公布"⟩
theorem rule_61a23c41406f_4 (e) :
    evaluate check_61a23c41406f_4 e = .opposed ↔ Violated check_61a23c41406f_4 e :=
  conflict_iff _ _
example : tests check_61a23c41406f_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
