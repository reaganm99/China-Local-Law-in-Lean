import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第四十三条（节选）　旗县级以上人民政府科学技术行政部门及其有关部门工作人员在科技成果转化活动中不履行法定职责，有下列行为之一的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）阻碍、干扰科技成果转化活动，造成严重后果的；（二）泄露国家秘密、他人商业秘密或者侵犯知识产权的；（三）截留、挪用、贪污科技成果转化资金的；（四）包庇他人骗取科技成果转化奖励资金的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_f430d07044b0_43 : Rule := ⟨"旗县级以上人民政府科学技术行政部门及其有关部门工作人员在科技成果转化活动中不履行法定职责，", "由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "任免机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "阻碍、干扰科技成果转化活动，造成严重后果的", ["泄露国家秘密、他人商业秘密或者侵犯知识产权的", "截留、挪用、贪污科技成果转化资金的", "包庇他人骗取科技成果转化奖励资金的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_f430d07044b0_43 (e : Evidence) :
    review check_f430d07044b0_43 e = .matched ↔ supported check_f430d07044b0_43 e :=
  matched_iff check_f430d07044b0_43 e
example : tests check_f430d07044b0_43 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十六条（节选）　元上都文化遗产管理机构或者其他有关行政部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）贪污、挪用保护经费的；（二）因不负责任造成元上都遗址文物损毁或者流失的；（三）随意变更元上都遗址的各项规划及界限和功能区域的；（四）对检举、控告破坏元上都遗址及保护设施的违法行为不及时受理或者不予查处，造成严重后果的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_853764cc5acd_36 : Rule := ⟨"元上都文化遗产管理机构或者其他有关行政部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "贪污、挪用保护经费的", ["因不负责任造成元上都遗址文物损毁或者流失的", "随意变更元上都遗址的各项规划及界限和功能区域的", "对检举、控告破坏元上都遗址及保护设施的违法行为不及时受理或者不予查处，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_853764cc5acd_36 (e : Evidence) :
    review check_853764cc5acd_36 e = .matched ↔ supported check_853764cc5acd_36 e :=
  matched_iff check_853764cc5acd_36 e
example : tests check_853764cc5acd_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第七十四条（节选）　旗县级以上人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制养老服务设施规划的；（二）未按照规定配置建设养老服务设施的；（三）未按照规定履行监督管理职责，造成严重后果的；（四）未按照规定落实养老服务优惠扶持政策的；（五）对接到的投诉、举报，未及时调查处理的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_91f81fe3da07_74 : Rule := ⟨"旗县级以上人民政府及其有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定编制养老服务设施规划的", ["未按照规定配置建设养老服务设施的", "未按照规定履行监督管理职责，造成严重后果的", "未按照规定落实养老服务优惠扶持政策的", "对接到的投诉、举报，未及时调查处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_91f81fe3da07_74 (e : Evidence) :
    review check_91f81fe3da07_74 e = .matched ↔ supported check_91f81fe3da07_74 e :=
  matched_iff check_91f81fe3da07_74 e
example : tests check_91f81fe3da07_74 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第三十五条（节选）　水行政、农牧行政主管部门以及农业灌溉管理工作人员玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和直接责任人员依法给予处分;
履职行为处分核对
-/
def check_39abc3102604_35 : Rule := ⟨"", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "水行政、农牧行政主管部门以及农业灌溉管理工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_39abc3102604_35 (e : Evidence) :
    review check_39abc3102604_35 e = .matched ↔ supported check_39abc3102604_35 e :=
  matched_iff check_39abc3102604_35 e
example : tests check_39abc3102604_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十七条（节选）　保护区所在地人民政府及其有关部门和保护区管理机构违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:（一）不执行或者擅自变更保护区总体规划的；（二）超越权限批准进入保护区从事相关活动的；（三）未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_67ce7b90eb86_37 : Rule := ⟨"保护区所在地人民政府及其有关部门和保护区管理机构违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不执行或者擅自变更保护区总体规划的", ["超越权限批准进入保护区从事相关活动的", "未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_67ce7b90eb86_37 (e : Evidence) :
    review check_67ce7b90eb86_37 e = .matched ↔ supported check_67ce7b90eb86_37 e :=
  matched_iff check_67ce7b90eb86_37 e
example : tests check_67ce7b90eb86_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第五十二条（节选）　自治区人民政府地方金融监督管理部门、地方金融工作机构及其工作人员在地方金融监督管理以及风险防范与处置中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行地方金融监督管理职责，造成严重后果的；（二）发现违法行为或者接到对违法行为的投诉、举报后不予处理的；（三）泄露在监督管理中知悉的技术秘密和商业秘密的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_a9879d8c88d0_52 : Rule := ⟨"自治区人民政府地方金融监督管理部门、地方金融工作机构及其工作人员在地方金融监督管理以及风险防范与处置中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行地方金融监督管理职责，造成严重后果的", ["发现违法行为或者接到对违法行为的投诉、举报后不予处理的", "泄露在监督管理中知悉的技术秘密和商业秘密的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_a9879d8c88d0_52 (e : Evidence) :
    review check_a9879d8c88d0_52 e = .matched ↔ supported check_a9879d8c88d0_52 e :=
  matched_iff check_a9879d8c88d0_52 e
example : tests check_a9879d8c88d0_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第四十六条（节选）　违反本条例规定，各级人民政府、生活垃圾管理等有关部门的工作人员未履行生活垃圾监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_e14b1fca1121_46 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，各级人民政府、生活垃圾管理等有关部门的工作人员未履行生活垃圾监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_e14b1fca1121_46 (e : Evidence) :
    review check_e14b1fca1121_46 e = .matched ↔ supported check_e14b1fca1121_46 e :=
  matched_iff check_e14b1fca1121_46 e
example : tests check_e14b1fca1121_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第三十八条（节选）　国家有关管理部门及其工作人员在房地产开发经营监督管理中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，未达到资质条件而批准资质等级的；（二）超过法定审批时限，符合条件而不审批的；（三）违反自然资源、园林、消防等法律、法规规定，擅自批准建设的；（四）没有法律、法规的依据，向房地产开发企业收费的；（五）不具备商品房预售条件而批准预售的；（六）随意处罚当事人的；（七）其他滥用职权、玩忽职守或者徇私舞弊的行为。
列举行为处分核对
-/
def check_d7887108c40f_38 : Rule := ⟨"国家有关管理部门及其工作人员在房地产开发经营监督管理中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，未达到资质条件而批准资质等级的", ["超过法定审批时限，符合条件而不审批的", "违反自然资源、园林、消防等法律、法规规定，擅自批准建设的", "没有法律、法规的依据，向房地产开发企业收费的", "不具备商品房预售条件而批准预售的", "随意处罚当事人的", "其他滥用职权、玩忽职守或者徇私舞弊的行为"]⟩
theorem rule_d7887108c40f_38 (e : Evidence) :
    review check_d7887108c40f_38 e = .matched ↔ supported check_d7887108c40f_38 e :=
  matched_iff check_d7887108c40f_38 e
example : tests check_d7887108c40f_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十九条（节选）　水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，违反本办法有关规定，有下列行为之一的，由有关部门按管理权限对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位或者个人核发许可证、签署审查同意意见的；（二）对符合法定条件的取水申请单位和个人，未在规定期限内办理许可审批手续的；（三）不按照规定收取水资源税的；（四）拒不执行水量分配方案和水量调度预案的；（五）不按照径流调蓄计划或者水量分配方案蓄水或者泄水的；（六）不履行监督检查职责或者发现违法行为不予查处，造成严重后果的；（七）利用职务便利收取他人财物或者其他好处的。
列举行为处分核对
-/
def check_f3810f119ebd_39 : Rule := ⟨"水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，违反本办法有关规定，", "由有关部门按管理权限对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对不符合法定条件的单位或者个人核发许可证、签署审查同意意见的", ["对符合法定条件的取水申请单位和个人，未在规定期限内办理许可审批手续的", "不按照规定收取水资源税的", "拒不执行水量分配方案和水量调度预案的", "不按照径流调蓄计划或者水量分配方案蓄水或者泄水的", "不履行监督检查职责或者发现违法行为不予查处，造成严重后果的", "利用职务便利收取他人财物或者其他好处的"]⟩
theorem rule_f3810f119ebd_39 (e : Evidence) :
    review check_f3810f119ebd_39 e = .matched ↔ supported check_f3810f119ebd_39 e :=
  matched_iff check_f3810f119ebd_39 e
example : tests check_f3810f119ebd_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六十四条（节选）　行政管理部门和消费者权益保护委员会工作人员有下列行为之一的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行法定职责的；（二）以营利为目的向社会推荐商品和服务的；（三）利用职权从事商品经营和营利性服务的；（四）向社会发布错误的消费警示信息和消费指导信息的；（五）收受贿赂、徇私舞弊的。
列举行为处分核对
-/
def check_ea70e8b522a3_64 : Rule := ⟨"行政管理部门和消费者权益保护委员会工作人员", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行法定职责的", ["以营利为目的向社会推荐商品和服务的", "利用职权从事商品经营和营利性服务的", "向社会发布错误的消费警示信息和消费指导信息的", "收受贿赂、徇私舞弊的"]⟩
theorem rule_ea70e8b522a3_64 (e : Evidence) :
    review check_ea70e8b522a3_64 e = .matched ↔ supported check_ea70e8b522a3_64 e :=
  matched_iff check_ea70e8b522a3_64 e
example : tests check_ea70e8b522a3_64 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十六条（节选）　管理节能工作的部门和行业管理部门的工作人员有下列情形之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定进行固定资产投资项目节能审查的；（二）指定第三方服务中介机构编制固定资产投资项目节能报告的；（三）未依法实施监督检查和行政处罚的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_bba3928a378a_56 : Rule := ⟨"管理节能工作的部门和行业管理部门的工作人员", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按照规定进行固定资产投资项目节能审查的", ["指定第三方服务中介机构编制固定资产投资项目节能报告的", "未依法实施监督检查和行政处罚的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_bba3928a378a_56 (e : Evidence) :
    review check_bba3928a378a_56 e = .matched ↔ supported check_bba3928a378a_56 e :=
  matched_iff check_bba3928a378a_56 e
example : tests check_bba3928a378a_56 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十八条（节选）　无线电管理机构及其工作人员有下列行为之一的，由其所在单位或者上级主管部门，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任:（一）未依照国家规定权限和程序实施无线电频率使用许可的；（二）未依法审批设置、使用无线电台（站）的；（三）未依法对无线电发射设备进行检测的；（四）未依法履行无线电监督检查职责的；（五）发现违法行为不及时查处造成严重后果的；（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_d214ececace4_38 : Rule := ⟨"无线电管理机构及其工作人员", "由其所在单位或者上级主管部门，对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依照国家规定权限和程序实施无线电频率使用许可的", ["未依法审批设置、使用无线电台（站）的", "未依法对无线电发射设备进行检测的", "未依法履行无线电监督检查职责的", "发现违法行为不及时查处造成严重后果的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_d214ececace4_38 (e : Evidence) :
    review check_d214ececace4_38 e = .matched ↔ supported check_d214ececace4_38 e :=
  matched_iff check_d214ececace4_38 e
example : tests check_d214ececace4_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第六十一条（节选）　旗县级以上人民政府及其有关部门，在民用建筑节能和绿色建筑发展工作中有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对投诉举报和监督检查中发现的问题不及时调查处理的;（二）对依法应予追究责任的人员不予追究的;（三）滥用职权、超越职权的;（四）其他不依法履行监督管理职责的。
列举行为处分核对
-/
def check_10b765ff0dd5_61 : Rule := ⟨"旗县级以上人民政府及其有关部门，在民用建筑节能和绿色建筑发展工作中", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对投诉举报和监督检查中发现的问题不及时调查处理的", ["对依法应予追究责任的人员不予追究的", "滥用职权、超越职权的", "其他不依法履行监督管理职责的"]⟩
theorem rule_10b765ff0dd5_61 (e : Evidence) :
    review check_10b765ff0dd5_61 e = .matched ↔ supported check_10b765ff0dd5_61 e :=
  matched_iff check_10b765ff0dd5_61 e
example : tests check_10b765ff0dd5_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第四十条（节选）　气象主管机构及所属气象台站和其他有关部门及其工作人员有下列行为之一的，由其所在单位或者上级机关对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定向气象灾害信息共享平台提供气象或者灾情监测信息的；（二）因玩忽职守导致气象灾害预报、警报出现重大漏报、错报事故的；（三）未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责，导致重大或者特大事故的；（四）对违法行为不查处或者查处不力，造成严重后果的；（五）隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情的。
列举行为处分核对
-/
def check_4fe28eddcb00_40 : Rule := ⟨"气象主管机构及所属气象台站和其他有关部门及其工作人员", "由其所在单位或者上级机关对直接负责的主管人员和其他直接责任人员给予处分", some "其所在单位或者上级机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定向气象灾害信息共享平台提供气象或者灾情监测信息的", ["因玩忽职守导致气象灾害预报、警报出现重大漏报、错报事故的", "未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责，导致重大或者特大事故的", "对违法行为不查处或者查处不力，造成严重后果的", "隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情的"]⟩
theorem rule_4fe28eddcb00_40 (e : Evidence) :
    review check_4fe28eddcb00_40 e = .matched ↔ supported check_4fe28eddcb00_40 e :=
  matched_iff check_4fe28eddcb00_40 e
example : tests check_4fe28eddcb00_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第五十一条（节选）　违反本条例规定，测绘行政主管部门和其他有关部门的工作人员有下列行为之一的，由有关部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法履行监督职责或者发现违法行为不予查处，造成严重后果的；（二）对不符合法定条件的单位发放测绘资质证书的；（三）在地图审核或者组织实施测绘成果汇交工作中玩忽职守的；（四）利用职务上的便利收受他人财物或者其他好处的。
列举行为行政处分核对
-/
def check_4b2772e0d3f8_51 : Rule := ⟨"违反本条例规定，测绘行政主管部门和其他有关部门的工作人员", "由有关部门依法给予行政处分", some "有关部门", none, .administrative,
    "未依法履行监督职责或者发现违法行为不予查处，造成严重后果的", ["对不符合法定条件的单位发放测绘资质证书的", "在地图审核或者组织实施测绘成果汇交工作中玩忽职守的", "利用职务上的便利收受他人财物或者其他好处的"]⟩
theorem rule_4b2772e0d3f8_51 (e : Evidence) :
    review check_4b2772e0d3f8_51 e = .matched ↔ supported check_4b2772e0d3f8_51 e :=
  matched_iff check_4b2772e0d3f8_51 e
example : tests check_4b2772e0d3f8_51 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第五十三条（节选）　燃气管理部门和其他有关行政主管部门工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任：（一）违反法定职权或者法定程序进行审批的;（二）对不符合规定条件的单位和个人许可燃气经营的;（三）对违反燃气质量、安全、价格等规定的行为不依法查处的;（四）发生重大燃气事故后不及时组织抢修、不及时调查处理的;（五）利用职权谋取非法利益的;（六）未依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_ef5ac17367ca_53 : Rule := ⟨"燃气管理部门和其他有关行政主管部门工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定职权或者法定程序进行审批的", ["对不符合规定条件的单位和个人许可燃气经营的", "对违反燃气质量、安全、价格等规定的行为不依法查处的", "发生重大燃气事故后不及时组织抢修、不及时调查处理的", "利用职权谋取非法利益的", "未依法履行监督管理职责的其他行为"]⟩
theorem rule_ef5ac17367ca_53 (e : Evidence) :
    review check_ef5ac17367ca_53 e = .matched ↔ supported check_ef5ac17367ca_53 e :=
  matched_iff check_ef5ac17367ca_53 e
example : tests check_ef5ac17367ca_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第四十二条（节选）　违反本条例规定，自治区电信管理机构以及其他相关部门的工作人员在电信设施建设和保护工作中未履行法定职责，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法编制或者组织实施通信业发展规划的；（二）未依法履行电信设施共建共享的组织协调职责的；（三）未依法履行电信设施建设监督职责的；（四）在监督检查中或者接到举报后，发现问题未依法处理的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4ec95f7c3ceb_42 : Rule := ⟨"违反本条例规定，自治区电信管理机构以及其他相关部门的工作人员在电信设施建设和保护工作中未履行法定职责，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法编制或者组织实施通信业发展规划的", ["未依法履行电信设施共建共享的组织协调职责的", "未依法履行电信设施建设监督职责的", "在监督检查中或者接到举报后，发现问题未依法处理的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4ec95f7c3ceb_42 (e : Evidence) :
    review check_4ec95f7c3ceb_42 e = .matched ↔ supported check_4ec95f7c3ceb_42 e :=
  matched_iff check_4ec95f7c3ceb_42 e
example : tests check_4ec95f7c3ceb_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第三十九条（节选）　违反本条例规定，旗县级以上人民政府交通运输主管部门的工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依照本条例规定的条件、程序和期限实施行政许可的；（二）参与或者变相参与道路运输经营以及道路运输相关业务的；（三）发现违法行为不及时查处的；（四）违反规定拦截、检查正常行驶的道路运输车辆的；（五）违法扣留运输车辆、车辆营运证的；（六）索取、收受他人财物或者谋取其他利益的；（七）法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_71cb0ec0684f_39 : Rule := ⟨"违反本条例规定，旗县级以上人民政府交通运输主管部门的工作人员", "依法给予处分", none, none, .discipline,
    "不依照本条例规定的条件、程序和期限实施行政许可的", ["参与或者变相参与道路运输经营以及道路运输相关业务的", "发现违法行为不及时查处的", "违反规定拦截、检查正常行驶的道路运输车辆的", "违法扣留运输车辆、车辆营运证的", "索取、收受他人财物或者谋取其他利益的", "法律法规规定的其他违法行为"]⟩
theorem rule_71cb0ec0684f_39 (e : Evidence) :
    review check_71cb0ec0684f_39 e = .matched ↔ supported check_71cb0ec0684f_39 e :=
  matched_iff check_71cb0ec0684f_39 e
example : tests check_71cb0ec0684f_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第五十七条（节选）　邮政管理部门工作人员有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法审批快递业务经营许可证的；（二）未依法履行监督检查职责的；（三）未依法受理有关服务质量投诉的；（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_af706742a885_57 : Rule := ⟨"邮政管理部门工作人员", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未依法审批快递业务经营许可证的", ["未依法履行监督检查职责的", "未依法受理有关服务质量投诉的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_af706742a885_57 (e : Evidence) :
    review check_af706742a885_57 e = .matched ↔ supported check_af706742a885_57 e :=
  matched_iff check_af706742a885_57 e
example : tests check_af706742a885_57 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五十五条（节选）　旗县级以上人民政府地震工作主管部门或者机构以及其他依照本条例规定行使监督管理权的主管部门及其工作人员，违反本条例规定，未履行监督管理职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_92768b507d8b_55 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "旗县级以上人民政府地震工作主管部门或者机构以及其他依照本条例规定行使监督管理权的主管部门及其工作人员，违反本条例规定，未履行监督管理职责的", []⟩
theorem rule_92768b507d8b_55 (e : Evidence) :
    review check_92768b507d8b_55 e = .matched ↔ supported check_92768b507d8b_55 e :=
  matched_iff check_92768b507d8b_55 e
example : tests check_92768b507d8b_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第六十一条（节选）　旗县级以上人民政府文化主管部门和其他有关部门及其工作人员在非物质文化遗产保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对非物质文化遗产珍贵资料、实物等造成破坏和损失的；（二）违反法定条件和程序认定非物质文化遗产代表性项目及其保护单位和代表性传承人的；（三）进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的；（四）贪污、挪用非物质文化遗产保护经费的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_6aff1fe5dfaf_61 : Rule := ⟨"旗县级以上人民政府文化主管部门和其他有关部门及其工作人员在非物质文化遗产保护工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对非物质文化遗产珍贵资料、实物等造成破坏和损失的", ["违反法定条件和程序认定非物质文化遗产代表性项目及其保护单位和代表性传承人的", "进行非物质文化遗产调查时侵犯调查对象风俗习惯，造成严重后果的", "贪污、挪用非物质文化遗产保护经费的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_6aff1fe5dfaf_61 (e : Evidence) :
    review check_6aff1fe5dfaf_61 e = .matched ↔ supported check_6aff1fe5dfaf_61 e :=
  matched_iff check_6aff1fe5dfaf_61 e
example : tests check_6aff1fe5dfaf_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第四十三条（节选）　胡杨林所在地旗县级以上人民政府及其林业主管部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制或者擅自变更胡杨林保护规划的；（二）未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_8a02c131fe2b_43 : Rule := ⟨"胡杨林所在地旗县级以上人民政府及其林业主管部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按照规定编制或者擅自变更胡杨林保护规划的", ["未依法履行监督管理职责或者发现违法行为不予查处，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_8a02c131fe2b_43 (e : Evidence) :
    review check_8a02c131fe2b_43 e = .matched ↔ supported check_8a02c131fe2b_43 e :=
  matched_iff check_8a02c131fe2b_43 e
example : tests check_8a02c131fe2b_43 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
