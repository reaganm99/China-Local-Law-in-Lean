import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十二条（节选）　省人大常委会讨论、决定重大事项，按照省人大常委会议事规则进行。
转引依据与办理记录
-/
def check_5e3c62c7c5ba_12 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", "省人大常委会议事规则", "进行", .direct⟩
theorem rule_5e3c62c7c5ba_12 (e : Evidence) :
    documented check_5e3c62c7c5ba_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_5e3c62c7c5ba_12.matter = .yes ∧
      e.identified check_5e3c62c7c5ba_12.basis = .yes ∧ e.fits check_5e3c62c7c5ba_12.matter check_5e3c62c7c5ba_12.basis = .yes ∧
      condition check_5e3c62c7c5ba_12.mode e = true ∧ e.performed check_5e3c62c7c5ba_12.basis check_5e3c62c7c5ba_12.action = .yes :=
  documented_iff check_5e3c62c7c5ba_12 e
example : tests check_5e3c62c7c5ba_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第二十条（节选）　对违反本规定的相关机关或者责任人员，按照《安徽省各级人民代表大会常务委员会监督条例》第五十六条的规定处理。
转引依据与办理记录
-/
def check_5e3c62c7c5ba_20 : Rule :=
  ⟨"对违反本规定的相关机关或者责任人员，", "《安徽省各级人民代表大会常务委员会监督条例》第五十六条的规定", "处理", .direct⟩
theorem rule_5e3c62c7c5ba_20 (e : Evidence) :
    documented check_5e3c62c7c5ba_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_5e3c62c7c5ba_20.matter = .yes ∧
      e.identified check_5e3c62c7c5ba_20.basis = .yes ∧ e.fits check_5e3c62c7c5ba_20.matter check_5e3c62c7c5ba_20.basis = .yes ∧
      condition check_5e3c62c7c5ba_20.mode e = true ∧ e.performed check_5e3c62c7c5ba_20.basis check_5e3c62c7c5ba_20.action = .yes :=
  documented_iff check_5e3c62c7c5ba_20 e
example : tests check_5e3c62c7c5ba_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第六条（节选）　检察机关和监察机关办理举报案件，应与有关部门密切配合，根据各自职责范围，建立案件的移送和协调办理制度。
转引依据与办理记录
-/
def check_16e73e429b23_6 : Rule :=
  ⟨"检察机关和监察机关办理举报案件，应与有关部门密切配合，", "各自职责范围", "建立案件的移送和协调办理制度", .direct⟩
theorem rule_16e73e429b23_6 (e : Evidence) :
    documented check_16e73e429b23_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_16e73e429b23_6.matter = .yes ∧
      e.identified check_16e73e429b23_6.basis = .yes ∧ e.fits check_16e73e429b23_6.matter check_16e73e429b23_6.basis = .yes ∧
      condition check_16e73e429b23_6.mode e = true ∧ e.performed check_16e73e429b23_6.basis check_16e73e429b23_6.action = .yes :=
  documented_iff check_16e73e429b23_6 e
example : tests check_16e73e429b23_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第六条（节选）　司法鉴定行业协会在司法行政部门的监督指导下，依照协会章程开展活动，对会员加强职业道德、行为规范以及执业技能等自律管理，处理投诉和会员申诉，调解执业纠纷，依法保护会员合法权益。
转引依据与办理记录
-/
def check_f750bbe7913a_6 : Rule :=
  ⟨"司法鉴定行业协会在司法行政部门的监督指导下，", "协会章程", "开展活动，对会员加强职业道德、行为规范以及执业技能等自律管理，处理投诉和会员申诉，调解执业纠纷，依法保护会员合法权益", .direct⟩
theorem rule_f750bbe7913a_6 (e : Evidence) :
    documented check_f750bbe7913a_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_f750bbe7913a_6.matter = .yes ∧
      e.identified check_f750bbe7913a_6.basis = .yes ∧ e.fits check_f750bbe7913a_6.matter check_f750bbe7913a_6.basis = .yes ∧
      condition check_f750bbe7913a_6.mode e = true ∧ e.performed check_f750bbe7913a_6.basis check_f750bbe7913a_6.action = .yes :=
  documented_iff check_f750bbe7913a_6 e
example : tests check_f750bbe7913a_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第十四条（节选）　各级人民代表大会常务委员会按照有备必审的要求完善审查工作机制，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_b59bc37483d7_14 : Rule :=
  ⟨"各级人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_b59bc37483d7_14 (e : Evidence) :
    documented check_b59bc37483d7_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_b59bc37483d7_14.matter = .yes ∧
      e.identified check_b59bc37483d7_14.basis = .yes ∧ e.fits check_b59bc37483d7_14.matter check_b59bc37483d7_14.basis = .yes ∧
      condition check_b59bc37483d7_14.mode e = true ∧ e.performed check_b59bc37483d7_14.basis check_b59bc37483d7_14.action = .yes :=
  documented_iff check_b59bc37483d7_14 e
example : tests check_b59bc37483d7_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十五条（节选）　违反本条例第十九条、第二十二条、第三十一条规定未办理登记手续的，由市、县负责房地产交易的管理部门责令限期予以补办，并及时通知同级税务机关，经税务机关查实，房地产交易当事人偷税、逃税的，按照税收法律、法规处理。
转引依据与办理记录
-/
def check_3134aba95732_35 : Rule :=
  ⟨"违反本条例第十九条、第二十二条、第三十一条规定未办理登记手续的，由市、县负责房地产交易的管理部门责令限期予以补办，并及时通知同级税务机关，经税务机关查实，房地产交易当事人偷税、逃税的，", "税收法律、法规", "处理", .direct⟩
theorem rule_3134aba95732_35 (e : Evidence) :
    documented check_3134aba95732_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_3134aba95732_35.matter = .yes ∧
      e.identified check_3134aba95732_35.basis = .yes ∧ e.fits check_3134aba95732_35.matter check_3134aba95732_35.basis = .yes ∧
      condition check_3134aba95732_35.mode e = true ∧ e.performed check_3134aba95732_35.basis check_3134aba95732_35.action = .yes :=
  documented_iff check_3134aba95732_35 e
example : tests check_3134aba95732_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第五十三条（节选）　经批准设立的其他教育机构的安全工作，参照本条例执行。
参照依据与可比性记录
-/
def check_1e50f183f091_53 : Rule :=
  ⟨"经批准设立的其他教育机构的安全工作，", "本条例", "执行", .reference⟩
theorem rule_1e50f183f091_53 (e : Evidence) :
    documented check_1e50f183f091_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_1e50f183f091_53.matter = .yes ∧
      e.identified check_1e50f183f091_53.basis = .yes ∧ e.fits check_1e50f183f091_53.matter check_1e50f183f091_53.basis = .yes ∧
      condition check_1e50f183f091_53.mode e = true ∧ e.performed check_1e50f183f091_53.basis check_1e50f183f091_53.action = .yes :=
  documented_iff check_1e50f183f091_53 e
example : tests check_1e50f183f091_53 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十四条（节选）　非农业建设经批准使用国有农、林、牧、渔场的农用地和未利用地的补偿安置标准，参照所在乡镇的区片综合地价、地上附着物和青苗等补偿标准执行。
参照依据与可比性记录
-/
def check_9f8569187095_34 : Rule :=
  ⟨"非农业建设经批准使用国有农、林、牧、渔场的农用地和未利用地的补偿安置标准，", "所在乡镇的区片综合地价、地上附着物和青苗等补偿标准", "执行", .reference⟩
theorem rule_9f8569187095_34 (e : Evidence) :
    documented check_9f8569187095_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_9f8569187095_34.matter = .yes ∧
      e.identified check_9f8569187095_34.basis = .yes ∧ e.fits check_9f8569187095_34.matter check_9f8569187095_34.basis = .yes ∧
      condition check_9f8569187095_34.mode e = true ∧ e.performed check_9f8569187095_34.basis check_9f8569187095_34.action = .yes :=
  documented_iff check_9f8569187095_34 e
example : tests check_9f8569187095_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五条（节选）　有关行业协会商会依照法律法规和章程，发挥协调和自律作用，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护等服务，及时反映意见建议和合理诉求，依法化解纠纷，推动民营经济健康发展。
转引依据与办理记录
-/
def check_3156a40e9e32_5 : Rule :=
  ⟨"有关行业协会商会", "法律法规和章程", "发挥协调和自律作用，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护等服务，及时反映意见建议和合理诉求，依法化解纠纷，推动民营经济健康发展", .direct⟩
theorem rule_3156a40e9e32_5 (e : Evidence) :
    documented check_3156a40e9e32_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_3156a40e9e32_5.matter = .yes ∧
      e.identified check_3156a40e9e32_5.basis = .yes ∧ e.fits check_3156a40e9e32_5.matter check_3156a40e9e32_5.basis = .yes ∧
      condition check_3156a40e9e32_5.mode e = true ∧ e.performed check_3156a40e9e32_5.basis check_3156a40e9e32_5.action = .yes :=
  documented_iff check_3156a40e9e32_5 e
example : tests check_3156a40e9e32_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第二十条（节选）　对遭遇突发性、紧迫性、临时性事件，导致基本生活暂时出现严重困难的新就业形态劳动者，依照社会救助法律法规给予临时救助。
转引依据与办理记录
-/
def check_e09639a590d7_20 : Rule :=
  ⟨"对遭遇突发性、紧迫性、临时性事件，导致基本生活暂时出现严重困难的新就业形态劳动者，", "社会救助法律法规", "给予临时救助", .direct⟩
theorem rule_e09639a590d7_20 (e : Evidence) :
    documented check_e09639a590d7_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_e09639a590d7_20.matter = .yes ∧
      e.identified check_e09639a590d7_20.basis = .yes ∧ e.fits check_e09639a590d7_20.matter check_e09639a590d7_20.basis = .yes ∧
      condition check_e09639a590d7_20.mode e = true ∧ e.performed check_e09639a590d7_20.basis check_e09639a590d7_20.action = .yes :=
  documented_iff check_e09639a590d7_20 e
example : tests check_e09639a590d7_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十七条（节选）　贫困、重度残疾人参加新型农村社会养老保险的最低标准保险费，按照省规定由政府代缴或者给予补贴。
转引依据与办理记录
-/
def check_37b92f9c4313_37 : Rule :=
  ⟨"贫困、重度残疾人参加新型农村社会养老保险的最低标准保险费，", "省规定", "由政府代缴或者给予补贴", .direct⟩
theorem rule_37b92f9c4313_37 (e : Evidence) :
    documented check_37b92f9c4313_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_37b92f9c4313_37.matter = .yes ∧
      e.identified check_37b92f9c4313_37.basis = .yes ∧ e.fits check_37b92f9c4313_37.matter check_37b92f9c4313_37.basis = .yes ∧
      condition check_37b92f9c4313_37.mode e = true ∧ e.performed check_37b92f9c4313_37.basis check_37b92f9c4313_37.action = .yes :=
  documented_iff check_37b92f9c4313_37 e
example : tests check_37b92f9c4313_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第四十条（节选）　海事管理机构及其工作人员不履行法定职责，依据《中华人民共和国内河交通安全管理条例》的规定对负有责任的主管人员和其他直接责任人员给予处分。
转引依据与办理记录
-/
def check_43af8a84b3e8_40 : Rule :=
  ⟨"海事管理机构及其工作人员不履行法定职责，", "《中华人民共和国内河交通安全管理条例》的规定", "对负有责任的主管人员和其他直接责任人员给予处分", .direct⟩
theorem rule_43af8a84b3e8_40 (e : Evidence) :
    documented check_43af8a84b3e8_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_43af8a84b3e8_40.matter = .yes ∧
      e.identified check_43af8a84b3e8_40.basis = .yes ∧ e.fits check_43af8a84b3e8_40.matter check_43af8a84b3e8_40.basis = .yes ∧
      condition check_43af8a84b3e8_40.mode e = true ∧ e.performed check_43af8a84b3e8_40.basis check_43af8a84b3e8_40.action = .yes :=
  documented_iff check_43af8a84b3e8_40 e
example : tests check_43af8a84b3e8_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第五十条（节选）　未纳入湖泊保护名录，常年水面面积0.5平方公里以下的湖泊的管理和保护，参照本条例有关规定执行。
参照依据与可比性记录
-/
def check_859254ef0180_50 : Rule :=
  ⟨"未纳入湖泊保护名录，常年水面面积0.5平方公里以下的湖泊的管理和保护，", "本条例有关规定", "执行", .reference⟩
theorem rule_859254ef0180_50 (e : Evidence) :
    documented check_859254ef0180_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_859254ef0180_50.matter = .yes ∧
      e.identified check_859254ef0180_50.basis = .yes ∧ e.fits check_859254ef0180_50.matter check_859254ef0180_50.basis = .yes ∧
      condition check_859254ef0180_50.mode e = true ∧ e.performed check_859254ef0180_50.basis check_859254ef0180_50.action = .yes :=
  documented_iff check_859254ef0180_50 e
example : tests check_859254ef0180_50 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第四条（节选）　省、市、县（市、区）科协机关参照《国家公务员暂行条例》进行管理。
参照依据与可比性记录
-/
def check_ac090430a75e_4 : Rule :=
  ⟨"省、市、县（市、区）科协机关", "《国家公务员暂行条例》", "进行管理", .reference⟩
theorem rule_ac090430a75e_4 (e : Evidence) :
    documented check_ac090430a75e_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_ac090430a75e_4.matter = .yes ∧
      e.identified check_ac090430a75e_4.basis = .yes ∧ e.fits check_ac090430a75e_4.matter check_ac090430a75e_4.basis = .yes ∧
      condition check_ac090430a75e_4.mode e = true ∧ e.performed check_ac090430a75e_4.basis check_ac090430a75e_4.action = .yes :=
  documented_iff check_ac090430a75e_4 e
example : tests check_ac090430a75e_4 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第六条（节选）　专项监督，一般由财政部门专职监督机构围绕经济社会发展和财政管理的重大事项，或者对举报等发现的问题，按照规定程序组织监督检查。
转引依据与办理记录
-/
def check_76ddd516d4d6_6 : Rule :=
  ⟨"专项监督，一般由财政部门专职监督机构围绕经济社会发展和财政管理的重大事项，或者对举报等发现的问题，", "规定程序", "组织监督检查", .direct⟩
theorem rule_76ddd516d4d6_6 (e : Evidence) :
    documented check_76ddd516d4d6_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_76ddd516d4d6_6.matter = .yes ∧
      e.identified check_76ddd516d4d6_6.basis = .yes ∧ e.fits check_76ddd516d4d6_6.matter check_76ddd516d4d6_6.basis = .yes ∧
      condition check_76ddd516d4d6_6.mode e = true ∧ e.performed check_76ddd516d4d6_6.basis check_76ddd516d4d6_6.action = .yes :=
  documented_iff check_76ddd516d4d6_6 e
example : tests check_76ddd516d4d6_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十三条（节选）　取消、停征非税收入项目以及调整征收对象、范围、标准和期限，应当按照设立非税收入的权限和程序办理。
转引依据与办理记录
-/
def check_375558b297a5_13 : Rule :=
  ⟨"取消、停征非税收入项目以及调整征收对象、范围、标准和期限，应当", "设立非税收入的权限和程序", "办理", .direct⟩
theorem rule_375558b297a5_13 (e : Evidence) :
    documented check_375558b297a5_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_375558b297a5_13.matter = .yes ∧
      e.identified check_375558b297a5_13.basis = .yes ∧ e.fits check_375558b297a5_13.matter check_375558b297a5_13.basis = .yes ∧
      condition check_375558b297a5_13.mode e = true ∧ e.performed check_375558b297a5_13.basis check_375558b297a5_13.action = .yes :=
  documented_iff check_375558b297a5_13 e
example : tests check_375558b297a5_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
