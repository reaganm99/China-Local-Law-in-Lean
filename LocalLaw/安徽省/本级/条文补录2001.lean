import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十条（节选）　重大事项议案或者报告应当包括以下内容：（一）重大事项的基本情况；（二）与重大事项有关的法律、法规和政策规定；（三）决策方案及其必要性、可行性说明，以及相关统计数据和资料；（四）有关方面对重大事项的意见、存在的主要问题。
清单义务适用
-/
def check_5e3c62c7c5ba_10 : Rule := ⟨.duty, "重大事项议案或者报告应当包括以下内容：", ["重大事项的基本情况", "与重大事项有关的法律、法规和政策规定", "决策方案及其必要性、可行性说明，以及相关统计数据和资料", "有关方面对重大事项的意见、存在的主要问题"]⟩
theorem rule_5e3c62c7c5ba_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_5e3c62c7c5ba_10.items[k]? = some s) (a : eligible e s) :
    review check_5e3c62c7c5ba_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5e3c62c7c5ba_10 e k s h a
example : tests check_5e3c62c7c5ba_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十七条（节选）　国有及国有控股企业职工代表大会除行使第十六条规定的企业民主管理职权外，还行使下列职权：（一）听取和审议企业关于投资、担保、资产处置、大额资金使用、重大技术改造、财务预决算、业务招待费使用等情况的报告，企业公积金的使用等方案，提出意见和建议；（二）审议通过企业工资调整方案，奖金分配方案，企业年金方案和奖惩办法，以及职工裁员、分流、安置方案等涉及职工切身利益的事项；（三）对企业的合并、分立、改制、解散、申请破产等重大事项提出意见和建议；（四）听取企业管理人员薪酬水平、职务待遇、职务消费和业务消费以及廉洁自律规定执行情况，评议、监督企业中级高级管理人员，提出奖惩及任免建议。
清单职权适用
-/
def check_a57eea822575_17 : Rule := ⟨.power, "国有及国有控股企业职工代表大会除行使第十六条规定的企业民主管理职权外，还行使下列职权：", ["听取和审议企业关于投资、担保、资产处置、大额资金使用、重大技术改造、财务预决算、业务招待费使用等情况的报告，企业公积金的使用等方案，提出意见和建议", "审议通过企业工资调整方案，奖金分配方案，企业年金方案和奖惩办法，以及职工裁员、分流、安置方案等涉及职工切身利益的事项", "对企业的合并、分立、改制、解散、申请破产等重大事项提出意见和建议", "听取企业管理人员薪酬水平、职务待遇、职务消费和业务消费以及廉洁自律规定执行情况，评议、监督企业中级高级管理人员，提出奖惩及任免建议"]⟩
theorem rule_a57eea822575_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_a57eea822575_17.items[k]? = some s) (a : eligible e s) :
    review check_a57eea822575_17 e (k+1) = resolve .power (e.acted s) :=
  applicable check_a57eea822575_17 e k s h a
example : tests check_a57eea822575_17 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十八条（节选）　城镇集体所有制企业职工代表大会除行使第十六条、第十七条规定的企业民主管理职权外，还行使下列职权：（一）制定、修改企业章程和其他重要规章制度；（二）依法选举、罢免、聘用、解聘企业负责人；（三）审议决定职工福利等重大事项。
清单职权适用
-/
def check_a57eea822575_18 : Rule := ⟨.power, "城镇集体所有制企业职工代表大会除行使第十六条、第十七条规定的企业民主管理职权外，还行使下列职权：", ["制定、修改企业章程和其他重要规章制度", "依法选举、罢免、聘用、解聘企业负责人", "审议决定职工福利等重大事项"]⟩
theorem rule_a57eea822575_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_a57eea822575_18.items[k]? = some s) (a : eligible e s) :
    review check_a57eea822575_18 e (k+1) = resolve .power (e.acted s) :=
  applicable check_a57eea822575_18 e k s h a
example : tests check_a57eea822575_18 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第二十一条（节选）　县级以上人民政府和有关部门应当做好下列知识产权保护工作：（一）推进知识产权公共服务标准化城市建设，健全知识产权保护工作协调协作机制，加强知识产权全链条保护的区域协作，加强本地区重点产业海外知识产权纠纷应对指导工作；（二）指导企业加强商业秘密自我保护；（三）指导各类市场主体通过确权方式，维护自身合法权益；（四）查处侵犯知识产权违法行为，探索建立知识产权侵权快速处理机制；（五）完善行政执法与司法衔接机制，健全完善知识产权纠纷行政调解协议司法确认机制。
清单义务适用
-/
def check_7582db11e014_21 : Rule := ⟨.duty, "县级以上人民政府和有关部门应当做好下列知识产权保护工作：", ["推进知识产权公共服务标准化城市建设，健全知识产权保护工作协调协作机制，加强知识产权全链条保护的区域协作，加强本地区重点产业海外知识产权纠纷应对指导工作", "指导企业加强商业秘密自我保护", "指导各类市场主体通过确权方式，维护自身合法权益", "查处侵犯知识产权违法行为，探索建立知识产权侵权快速处理机制", "完善行政执法与司法衔接机制，健全完善知识产权纠纷行政调解协议司法确认机制"]⟩
theorem rule_7582db11e014_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_7582db11e014_21.items[k]? = some s) (a : eligible e s) :
    review check_7582db11e014_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7582db11e014_21 e k s h a
example : tests check_7582db11e014_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第六十三条（节选）　县级以上人民政府营商环境主管部门或者有关部门按照职责分工，可以采取下列方式开展营商环境监督工作：（一）按督查检查计划组织重点督查、专项检查、个别抽查、明察暗访；（二）向有关单位和个人了解情况，收集、调取证据；（三）约谈有关单位负责人；（四）向有权机关提出处理建议；（五）法律、法规、规章规定的其他监督方式。
清单许可适用
-/
def check_7582db11e014_63 : Rule := ⟨.option, "县级以上人民政府营商环境主管部门或者有关部门按照职责分工，可以采取下列方式开展营商环境监督工作：", ["按督查检查计划组织重点督查、专项检查、个别抽查、明察暗访", "向有关单位和个人了解情况，收集、调取证据", "约谈有关单位负责人", "向有权机关提出处理建议", "法律、法规、规章规定的其他监督方式"]⟩
theorem rule_7582db11e014_63 (e : Evidence) (k : Nat) (s : String)
    (h : check_7582db11e014_63.items[k]? = some s) (a : eligible e s) :
    review check_7582db11e014_63 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7582db11e014_63 e k s h a
example : tests check_7582db11e014_63 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十四条（节选）　经营者不得实施下列强制交易行为：（一）胁迫他人同自己或者他人之间进行交易；（二）胁迫竞争对手回避或者放弃与自己或者他人进行竞争；（三）阻碍他人之间建立正常的交易；（四）扰乱或者妨碍竞争对手的正常经营活动。
清单禁止适用
-/
def check_9dac0ab1fb2e_14 : Rule := ⟨.prohibition, "经营者不得实施下列强制交易行为：", ["胁迫他人同自己或者他人之间进行交易", "胁迫竞争对手回避或者放弃与自己或者他人进行竞争", "阻碍他人之间建立正常的交易", "扰乱或者妨碍竞争对手的正常经营活动"]⟩
theorem rule_9dac0ab1fb2e_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_9dac0ab1fb2e_14.items[k]? = some s) (a : eligible e s) :
    review check_9dac0ab1fb2e_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9dac0ab1fb2e_14 e k s h a
example : tests check_9dac0ab1fb2e_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十条（节选）　开展土地督察，可以采取下列方式：（一）听取被督察单位有关情况汇报，与有关负责人进行谈话；（二）查阅、复制、提取督察事项涉及的业务档案、会议记录、管理决策文件、执法案卷、图件等有关资料、数据和信息；（三）向其他有关单位和个人了解情况；（四）现场勘测、拍照、摄像；（五）要求被督察对象就督察事项涉及的问题作出解释说明；（六）法律、法规和国家规定的其他方式。
清单许可适用
-/
def check_6cdff15f2dab_20 : Rule := ⟨.option, "开展土地督察，可以采取下列方式：", ["听取被督察单位有关情况汇报，与有关负责人进行谈话", "查阅、复制、提取督察事项涉及的业务档案、会议记录、管理决策文件、执法案卷、图件等有关资料、数据和信息", "向其他有关单位和个人了解情况", "现场勘测、拍照、摄像", "要求被督察对象就督察事项涉及的问题作出解释说明", "法律、法规和国家规定的其他方式"]⟩
theorem rule_6cdff15f2dab_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_6cdff15f2dab_20.items[k]? = some s) (a : eligible e s) :
    review check_6cdff15f2dab_20 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6cdff15f2dab_20 e k s h a
example : tests check_6cdff15f2dab_20 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十八条（节选）　地方金融组织不得从事下列活动：（一）吸收存款或者变相吸收存款；（二）出借、出租许可证件或者试点资格取得文件；（三）非法受托投资、自营或者受托发放贷款；（四）国家和省禁止从事的其他活动。
清单禁止适用
-/
def check_1397b993d278_18 : Rule := ⟨.prohibition, "地方金融组织不得从事下列活动：", ["吸收存款或者变相吸收存款", "出借、出租许可证件或者试点资格取得文件", "非法受托投资、自营或者受托发放贷款", "国家和省禁止从事的其他活动"]⟩
theorem rule_1397b993d278_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_1397b993d278_18.items[k]? = some s) (a : eligible e s) :
    review check_1397b993d278_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_1397b993d278_18 e k s h a
example : tests check_1397b993d278_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十四条（节选）　开展数据活动的单位应当履行下列安全保护义务：（一）建立健全数据安全防护管理制度；（二）制定数据安全应急预案，定期开展安全评测、风险评估和应急演练；（三）采取安全保护技术措施，防止数据丢失、毁损、泄露和篡改，保障数据安全；（四）发生重大数据安全事件时，立即启动应急预案，及时采取补救措施，告知可能受到影响的用户，并按照规定向有关主管部门报告；（五）法律、法规规定的其他安全保护义务。
清单义务适用
-/
def check_c9e07fee6bf6_44 : Rule := ⟨.duty, "开展数据活动的单位应当履行下列安全保护义务：", ["建立健全数据安全防护管理制度", "制定数据安全应急预案，定期开展安全评测、风险评估和应急演练", "采取安全保护技术措施，防止数据丢失、毁损、泄露和篡改，保障数据安全", "发生重大数据安全事件时，立即启动应急预案，及时采取补救措施，告知可能受到影响的用户，并按照规定向有关主管部门报告", "法律、法规规定的其他安全保护义务"]⟩
theorem rule_c9e07fee6bf6_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9e07fee6bf6_44.items[k]? = some s) (a : eligible e s) :
    review check_c9e07fee6bf6_44 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9e07fee6bf6_44 e k s h a
example : tests check_c9e07fee6bf6_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第二十五条（节选）　在乡镇国家农业技术推广机构工作的专业技术人员享受下列待遇：（一）在乡镇（不含县人民政府所在地的镇）国家农业技术推广机构从事农业技术推广工作，具有技术员以上专业技术职称，积极工作，完成任务的，可按相关规定享受岗位浮动工资；（二）在乡镇国家农业技术推广机构工作满二十五年的农业科技人员，成绩显著，经县级人民政府推荐，由省人民政府颁发荣誉证书和物质奖励；（三）新聘用到乡镇国家农业技术推广机构工作的高校毕业生，直接执行定级工资；（四）国家和本省规定的其他待遇。
清单权利适用
-/
def check_071f394fdd6b_25 : Rule := ⟨.right, "在乡镇国家农业技术推广机构工作的专业技术人员享受下列待遇：", ["在乡镇（不含县人民政府所在地的镇）国家农业技术推广机构从事农业技术推广工作，具有技术员以上专业技术职称，积极工作，完成任务的，可按相关规定享受岗位浮动工资", "在乡镇国家农业技术推广机构工作满二十五年的农业科技人员，成绩显著，经县级人民政府推荐，由省人民政府颁发荣誉证书和物质奖励", "新聘用到乡镇国家农业技术推广机构工作的高校毕业生，直接执行定级工资", "国家和本省规定的其他待遇"]⟩
theorem rule_071f394fdd6b_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_071f394fdd6b_25.items[k]? = some s) (a : eligible e s) :
    review check_071f394fdd6b_25 e (k+1) = resolve .right (e.acted s) :=
  applicable check_071f394fdd6b_25 e k s h a
example : tests check_071f394fdd6b_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十三条（节选）　居民会议依法行使下列职权：（一）听取并审议居民委员会的工作报告；（二）讨论决定本居住地区居民的公共事务和公益事业的发展规划；（三）听取并审议居民委员会财务收支情况报告；（四）补选、撤换居民委员会成员；（五）制订、修改居民公约和有关规章制度；（六）改变或撤销居民委员会不适当的决定；（七）讨论决定涉及本居民委员会全体居民利益的其他重要事项。
清单职权适用
-/
def check_207c37535c43_13 : Rule := ⟨.power, "居民会议依法行使下列职权：", ["听取并审议居民委员会的工作报告", "讨论决定本居住地区居民的公共事务和公益事业的发展规划", "听取并审议居民委员会财务收支情况报告", "补选、撤换居民委员会成员", "制订、修改居民公约和有关规章制度", "改变或撤销居民委员会不适当的决定", "讨论决定涉及本居民委员会全体居民利益的其他重要事项"]⟩
theorem rule_207c37535c43_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_207c37535c43_13.items[k]? = some s) (a : eligible e s) :
    review check_207c37535c43_13 e (k+1) = resolve .power (e.acted s) :=
  applicable check_207c37535c43_13 e k s h a
example : tests check_207c37535c43_13 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十一条（节选）　归侨、侨眷中的中级、高级专业技术人员可享受下列优惠待遇：（一）根据本人自愿的原则，其直系亲属可按照规定登记居民户口；（二）夫妻两地分居的，有关部门应当协助联系接受单位；（三）在同等条件下，所在单位应优先安排住房。
清单权利适用
-/
def check_e5efa481b26e_21 : Rule := ⟨.right, "归侨、侨眷中的中级、高级专业技术人员可享受下列优惠待遇：", ["根据本人自愿的原则，其直系亲属可按照规定登记居民户口", "夫妻两地分居的，有关部门应当协助联系接受单位", "在同等条件下，所在单位应优先安排住房"]⟩
theorem rule_e5efa481b26e_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5efa481b26e_21.items[k]? = some s) (a : eligible e s) :
    review check_e5efa481b26e_21 e (k+1) = resolve .right (e.acted s) :=
  applicable check_e5efa481b26e_21 e k s h a
example : tests check_e5efa481b26e_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十六条（节选）　县级以上地方各级人民政府矿山企业主管部门对矿山安全工作行使下列管理职责：（一）检查矿山企业贯彻执行矿山安全法律、法规和国家有关矿山安全方面的规定的情况；（二）审查批准矿山建设工程安全设施的设计；（三）负责矿山建设工程安全设施的竣工验收；（四）负责矿山企业的矿长和安全管理人员的安全培训工作；（五）调查和处理矿山事故，检查矿山企业对事故处理批复意见的落实情况；（六）法律、法规规定的其它职责。
清单职责适用
-/
def check_f641ea2e23fc_36 : Rule := ⟨.responsibility, "县级以上地方各级人民政府矿山企业主管部门对矿山安全工作行使下列管理职责：", ["检查矿山企业贯彻执行矿山安全法律、法规和国家有关矿山安全方面的规定的情况", "审查批准矿山建设工程安全设施的设计", "负责矿山建设工程安全设施的竣工验收", "负责矿山企业的矿长和安全管理人员的安全培训工作", "调查和处理矿山事故，检查矿山企业对事故处理批复意见的落实情况", "法律、法规规定的其它职责"]⟩
theorem rule_f641ea2e23fc_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_f641ea2e23fc_36.items[k]? = some s) (a : eligible e s) :
    review check_f641ea2e23fc_36 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f641ea2e23fc_36 e k s h a
example : tests check_f641ea2e23fc_36 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第十四条（节选）　法治副校长、校外法治辅导员在履职期间应当做好下列预防未成年学生犯罪相关工作：（一）配合学校研究制订预防未成年学生犯罪教育计划，开展预防未成年学生犯罪教育等活动，指导、帮助道德与法治等课程教师开展预防未成年学生犯罪教育；（二）协助学校建立健全学生欺凌、性侵害和暴力伤害的预防处置机制、校内纠纷解决机制、突发事件应急处理机制；（三）协助学校加强与社区、家庭以及社会有关方面的沟通联系；（四）参与校园及其周边综合治理；（五）其他与预防未成年学生犯罪相关的工作。
清单义务适用
-/
def check_fc1e13203ac4_14 : Rule := ⟨.duty, "法治副校长、校外法治辅导员在履职期间应当做好下列预防未成年学生犯罪相关工作：", ["配合学校研究制订预防未成年学生犯罪教育计划，开展预防未成年学生犯罪教育等活动，指导、帮助道德与法治等课程教师开展预防未成年学生犯罪教育", "协助学校建立健全学生欺凌、性侵害和暴力伤害的预防处置机制、校内纠纷解决机制、突发事件应急处理机制", "协助学校加强与社区、家庭以及社会有关方面的沟通联系", "参与校园及其周边综合治理", "其他与预防未成年学生犯罪相关的工作"]⟩
theorem rule_fc1e13203ac4_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_fc1e13203ac4_14.items[k]? = some s) (a : eligible e s) :
    review check_fc1e13203ac4_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fc1e13203ac4_14 e k s h a
example : tests check_fc1e13203ac4_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十四条（节选）　工会劳动法律监督员应当具备以下条件：（一）遵纪守法，恪守社会公德和职业道德；（二）熟悉劳动法律、法规、规章和政策；（三）具有履行职责所需的能力；（四）热心维护职工合法权益。
清单义务适用
-/
def check_eb2a0b9854ef_14 : Rule := ⟨.duty, "工会劳动法律监督员应当具备以下条件：", ["遵纪守法，恪守社会公德和职业道德", "熟悉劳动法律、法规、规章和政策", "具有履行职责所需的能力", "热心维护职工合法权益"]⟩
theorem rule_eb2a0b9854ef_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb2a0b9854ef_14.items[k]? = some s) (a : eligible e s) :
    review check_eb2a0b9854ef_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb2a0b9854ef_14 e k s h a
example : tests check_eb2a0b9854ef_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十一条（节选）　志愿服务协议应当包括以下主要内容：（一）双方的权利和义务；（二）志愿服务的内容、方式、时间、地点；（三）工作条件、安全保障和风险防范措施；（四）志愿服务协议的变更和解除情形；（五）志愿服务有关争议的解决方式；（六）其他需要明确的事项。
清单义务适用
-/
def check_66b8747fe55b_21 : Rule := ⟨.duty, "志愿服务协议应当包括以下主要内容：", ["双方的权利和义务", "志愿服务的内容、方式、时间、地点", "工作条件、安全保障和风险防范措施", "志愿服务协议的变更和解除情形", "志愿服务有关争议的解决方式", "其他需要明确的事项"]⟩
theorem rule_66b8747fe55b_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_66b8747fe55b_21.items[k]? = some s) (a : eligible e s) :
    review check_66b8747fe55b_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_66b8747fe55b_21 e k s h a
example : tests check_66b8747fe55b_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十五条（节选）　严重干旱和特大干旱发生地的县级以上人民政府在防汛抗旱指挥机构采取本条例第二十四条规定的措施外，还可以采取下列措施：（一）限制或者暂停高耗水工业用水；（二）限制或者暂停洗车、浴池等高耗水服务业用水；（三）缩小农业供水范围或者减少农业供水量；（四）限制或者暂停排放工业污水；（五）限时或者限量供应城镇居民生活用水；（六）压减供水指标。
清单许可适用
-/
def check_38276d6bed22_25 : Rule := ⟨.option, "严重干旱和特大干旱发生地的县级以上人民政府在防汛抗旱指挥机构采取本条例第二十四条规定的措施外，还可以采取下列措施：", ["限制或者暂停高耗水工业用水", "限制或者暂停洗车、浴池等高耗水服务业用水", "缩小农业供水范围或者减少农业供水量", "限制或者暂停排放工业污水", "限时或者限量供应城镇居民生活用水", "压减供水指标"]⟩
theorem rule_38276d6bed22_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_38276d6bed22_25.items[k]? = some s) (a : eligible e s) :
    review check_38276d6bed22_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_38276d6bed22_25 e k s h a
example : tests check_38276d6bed22_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五条（节选）　县级以上人民政府应当建立未成年人保护工作协调机制，依法履行以下职责：（一）宣传、贯彻有关未成年人保护的法律、法规、政策；（二）督促国家机关、社会团体、企业事业单位做好未成年人保护工作；（三）接受对侵犯未成年人合法权益行为的举报、投诉，转交并督促有关部门调查处理；（四）建立完善未成年人保护工作制度；（五）研究未成年人保护工作中的重大事项，向有关国家机关提出意见和建议；（六）处理其他有关未成年人保护工作的事项。
清单义务适用
-/
def check_c64f875be52e_5 : Rule := ⟨.duty, "县级以上人民政府应当建立未成年人保护工作协调机制，依法履行以下职责：", ["宣传、贯彻有关未成年人保护的法律、法规、政策", "督促国家机关、社会团体、企业事业单位做好未成年人保护工作", "接受对侵犯未成年人合法权益行为的举报、投诉，转交并督促有关部门调查处理", "建立完善未成年人保护工作制度", "研究未成年人保护工作中的重大事项，向有关国家机关提出意见和建议", "处理其他有关未成年人保护工作的事项"]⟩
theorem rule_c64f875be52e_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_c64f875be52e_5.items[k]? = some s) (a : eligible e s) :
    review check_c64f875be52e_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c64f875be52e_5 e k s h a
example : tests check_c64f875be52e_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十八条（节选）　申请代理、刑事辩护或者代拟法律文书的法律援助，申请人应当提交下列申请材料：（一）法律援助申请表；（二）居民身份证或者其他有效身份证明，代理申请人还应当提交有代理权的证明；（三）经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料；（四）与所申请法律援助事项有关的其他材料。
清单义务适用
-/
def check_fedb2f4f837a_18 : Rule := ⟨.duty, "申请代理、刑事辩护或者代拟法律文书的法律援助，申请人应当提交下列申请材料：", ["法律援助申请表", "居民身份证或者其他有效身份证明，代理申请人还应当提交有代理权的证明", "经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料", "与所申请法律援助事项有关的其他材料"]⟩
theorem rule_fedb2f4f837a_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_fedb2f4f837a_18.items[k]? = some s) (a : eligible e s) :
    review check_fedb2f4f837a_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fedb2f4f837a_18 e k s h a
example : tests check_fedb2f4f837a_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十一条（节选）　履行工商行政管理职责的部门应当采取下列措施保护消费者合法权益：（一）健全消费者合法权益保护投诉举报制度，接受、处理消费者投诉、举报；（二）建立消费者合法权益保护预警制度，适时向社会发布消费警示信息；（三）宣传、普及消费者合法权益保护知识；（四）指导、督促经营者诚信自律、合法经营；（五）对商品和服务进行抽查、检验，及时向社会公布抽查、检验结果；（六）会同有关行政部门、行业协会，制定有关商品修理、更换、退货责任规定；（七）查处侵害消费者合法权益的违法行为；（八）提请本级人民政府研究、解决消费者合法权益保护的重大问题。
清单义务适用
-/
def check_eb3019d1c5c5_41 : Rule := ⟨.duty, "履行工商行政管理职责的部门应当采取下列措施保护消费者合法权益：", ["健全消费者合法权益保护投诉举报制度，接受、处理消费者投诉、举报", "建立消费者合法权益保护预警制度，适时向社会发布消费警示信息", "宣传、普及消费者合法权益保护知识", "指导、督促经营者诚信自律、合法经营", "对商品和服务进行抽查、检验，及时向社会公布抽查、检验结果", "会同有关行政部门、行业协会，制定有关商品修理、更换、退货责任规定", "查处侵害消费者合法权益的违法行为", "提请本级人民政府研究、解决消费者合法权益保护的重大问题"]⟩
theorem rule_eb3019d1c5c5_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_eb3019d1c5c5_41.items[k]? = some s) (a : eligible e s) :
    review check_eb3019d1c5c5_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eb3019d1c5c5_41 e k s h a
example : tests check_eb3019d1c5c5_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十一条（节选）　业主在物业管理活动中享有以下权利：（一）提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议；（二）向业主委员会和物业服务企业提出建议或者质询；（三）选举业主委员会成员，并享有被选举权；（四）依法使用物业共用部位、共用设施设备的权利，监督专项维修资金、业主共有资金的管理和使用；（五）对建设单位、物业服务企业或者其他管理人以及其他业主侵害自己合法权益的行为，有权请求其承担民事责任；（六）法律、法规规定的其他权利。
清单权利适用
-/
def check_4e5abe519af4_11 : Rule := ⟨.right, "业主在物业管理活动中享有以下权利：", ["提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议", "向业主委员会和物业服务企业提出建议或者质询", "选举业主委员会成员，并享有被选举权", "依法使用物业共用部位、共用设施设备的权利，监督专项维修资金、业主共有资金的管理和使用", "对建设单位、物业服务企业或者其他管理人以及其他业主侵害自己合法权益的行为，有权请求其承担民事责任", "法律、法规规定的其他权利"]⟩
theorem rule_4e5abe519af4_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e5abe519af4_11.items[k]? = some s) (a : eligible e s) :
    review check_4e5abe519af4_11 e (k+1) = resolve .right (e.acted s) :=
  applicable check_4e5abe519af4_11 e k s h a
example : tests check_4e5abe519af4_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十二条（节选）　业主在物业管理活动中履行以下义务：（一）遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定；（二）遵守物业管理区域内物业共用部位、共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）履行其承担的房屋使用安全责任；（四）按照规定交纳专项维修资金；（五）按照物业服务合同约定支付物业费；（六）配合、支持物业服务企业按照管理规约、物业服务合同实施的物业管理活动；（七）配合执行政府依法实施的应急处置措施；（八）法律、法规规定的其他义务。
清单义务适用
-/
def check_4e5abe519af4_12 : Rule := ⟨.duty, "业主在物业管理活动中履行以下义务：", ["遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定", "遵守物业管理区域内物业共用部位、共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "履行其承担的房屋使用安全责任", "按照规定交纳专项维修资金", "按照物业服务合同约定支付物业费", "配合、支持物业服务企业按照管理规约、物业服务合同实施的物业管理活动", "配合执行政府依法实施的应急处置措施", "法律、法规规定的其他义务"]⟩
theorem rule_4e5abe519af4_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e5abe519af4_12.items[k]? = some s) (a : eligible e s) :
    review check_4e5abe519af4_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4e5abe519af4_12 e k s h a
example : tests check_4e5abe519af4_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十七条（节选）　业主委员会履行以下职责：（一）执行业主大会的决定和决议；（二）召集业主大会会议，报告业主委员会工作和物业管理实施情况，报告业主大会、业主委员会工作经费、业主共有资金收支情况；（三）监督管理规约的实施；（四）与业主大会选聘的物业服务企业签订物业服务合同；（五）建立质价相符的物业服务评价机制，监督物业服务企业履行物业服务合同，督促业主履行支付物业费的义务；（六）根据业主大会决定组织实施或者监督物业服务企业实施物业共有部分的经营活动及其收益的使用、管理，并建立健全经营活动管理、经营收支公布等相关制度；（七）组织和监督专项维修资金的筹集和使用；（八）建立物业服务投诉、举报渠道，调解物业服务以及物业使用、维护和管理等方面的纠纷；（九）制作和保管业主大会、业主委员会会议记录；（十）执行财务管理制度；（十一）配合有关部门在物业管理区域内依法履行职责；（十二）配合街道办事处（乡镇人民政府）和居（村）民委员会依法履行职责，并接受其指导和监督；（十三）业主大会赋予的其他职责。
清单职责适用
-/
def check_4e5abe519af4_27 : Rule := ⟨.responsibility, "业主委员会履行以下职责：", ["执行业主大会的决定和决议", "召集业主大会会议，报告业主委员会工作和物业管理实施情况，报告业主大会、业主委员会工作经费、业主共有资金收支情况", "监督管理规约的实施", "与业主大会选聘的物业服务企业签订物业服务合同", "建立质价相符的物业服务评价机制，监督物业服务企业履行物业服务合同，督促业主履行支付物业费的义务", "根据业主大会决定组织实施或者监督物业服务企业实施物业共有部分的经营活动及其收益的使用、管理，并建立健全经营活动管理、经营收支公布等相关制度", "组织和监督专项维修资金的筹集和使用", "建立物业服务投诉、举报渠道，调解物业服务以及物业使用、维护和管理等方面的纠纷", "制作和保管业主大会、业主委员会会议记录", "执行财务管理制度", "配合有关部门在物业管理区域内依法履行职责", "配合街道办事处（乡镇人民政府）和居（村）民委员会依法履行职责，并接受其指导和监督", "业主大会赋予的其他职责"]⟩
theorem rule_4e5abe519af4_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e5abe519af4_27.items[k]? = some s) (a : eligible e s) :
    review check_4e5abe519af4_27 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4e5abe519af4_27 e k s h a
example : tests check_4e5abe519af4_27 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十条（节选）　新建物业的建设单位在申领商品房预售许可证或者现房销售备案前，应当向县级人民政府物业管理主管部门报送以下材料：（一）建设单位与物业服务企业签订的前期物业服务合同；（二）经批准的物业项目规划设计方案；（三）标注物业服务用房具体位置、面积的样图和配置标准的书面承诺；（四）应当招投标的物业管理项目招投标情况的书面材料；（五）物业配套建筑和设施设备的清单及产权归属说明等资料。
清单义务适用
-/
def check_4e5abe519af4_40 : Rule := ⟨.duty, "新建物业的建设单位在申领商品房预售许可证或者现房销售备案前，应当向县级人民政府物业管理主管部门报送以下材料：", ["建设单位与物业服务企业签订的前期物业服务合同", "经批准的物业项目规划设计方案", "标注物业服务用房具体位置、面积的样图和配置标准的书面承诺", "应当招投标的物业管理项目招投标情况的书面材料", "物业配套建筑和设施设备的清单及产权归属说明等资料"]⟩
theorem rule_4e5abe519af4_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_4e5abe519af4_40.items[k]? = some s) (a : eligible e s) :
    review check_4e5abe519af4_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4e5abe519af4_40 e k s h a
example : tests check_4e5abe519af4_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第十二条（节选）　申请勘查登记的探矿权申请人，应当向勘查登记管理机关提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查工作实施方案及附件；（五）勘查项目资金来源的证明文件；（六）登记管理机关需要提交的其他材料。
清单义务适用
-/
def check_a5e857bb1b65_12 : Rule := ⟨.duty, "申请勘查登记的探矿权申请人，应当向勘查登记管理机关提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查工作实施方案及附件", "勘查项目资金来源的证明文件", "登记管理机关需要提交的其他材料"]⟩
theorem rule_a5e857bb1b65_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a5e857bb1b65_12.items[k]? = some s) (a : eligible e s) :
    review check_a5e857bb1b65_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a5e857bb1b65_12 e k s h a
example : tests check_a5e857bb1b65_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第二十三条（节选）　采矿权申请人申请办理采矿登记的，应当向地质矿产主管部门提交下列资料：（一）采矿权申请书和申请人合法有效的身份证明；（二）相应的资金、技术条件证明材料；（三）矿产资源预申请的批准文件；（四）矿产资源开发利用方案；（五）符合国家产业政策和技术规范的可行性研究或矿山初步设计及其批准文件；（六）企业设立或项目立项的批准文件；（七）有关部门审查同意的矿山安全保障措施；（八）矿山地质环境影响评价报告；（九）采矿登记机关要求的其它资料。
清单义务适用
-/
def check_a5e857bb1b65_23 : Rule := ⟨.duty, "采矿权申请人申请办理采矿登记的，应当向地质矿产主管部门提交下列资料：", ["采矿权申请书和申请人合法有效的身份证明", "相应的资金、技术条件证明材料", "矿产资源预申请的批准文件", "矿产资源开发利用方案", "符合国家产业政策和技术规范的可行性研究或矿山初步设计及其批准文件", "企业设立或项目立项的批准文件", "有关部门审查同意的矿山安全保障措施", "矿山地质环境影响评价报告", "采矿登记机关要求的其它资料"]⟩
theorem rule_a5e857bb1b65_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_a5e857bb1b65_23.items[k]? = some s) (a : eligible e s) :
    review check_a5e857bb1b65_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a5e857bb1b65_23 e k s h a
example : tests check_a5e857bb1b65_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十六条（节选）　自然灾害、事故灾难或者公共卫生事件发生后，履行统一领导职责的人民政府，除采取《中华人民共和国突发事件应对法》规定的应急处置措施外，还可以采取下列措施：（一）优先运送受到突发事件危害的人员以及处置突发事件所需的救援人员和物资；（二）请求支援救援力量和应急救援物资；（三）指定救治单位和应急避难场所；（四）为受到危害的人员实施心理干预服务；（五）协调有关企业生产、供应生活必需品和应急救援物资。
清单许可适用
-/
def check_afac3910cb48_26 : Rule := ⟨.option, "自然灾害、事故灾难或者公共卫生事件发生后，履行统一领导职责的人民政府，除采取《中华人民共和国突发事件应对法》规定的应急处置措施外，还可以采取下列措施：", ["优先运送受到突发事件危害的人员以及处置突发事件所需的救援人员和物资", "请求支援救援力量和应急救援物资", "指定救治单位和应急避难场所", "为受到危害的人员实施心理干预服务", "协调有关企业生产、供应生活必需品和应急救援物资"]⟩
theorem rule_afac3910cb48_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_afac3910cb48_26.items[k]? = some s) (a : eligible e s) :
    review check_afac3910cb48_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_afac3910cb48_26 e k s h a
example : tests check_afac3910cb48_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十七条（节选）　社会安全事件发生后，组织处置工作的人民政府，除采取《中华人民共和国突发事件应对法》规定的应急处置措施外，还可以采取下列措施：（一）开展劝解、疏导，引导当事人理性表达诉求，防止矛盾激化和事态扩大；（二）根据事态发展，及时采取交通管制等必要措施；（三）对扰乱社会秩序、妨碍社会管理或者公共安全、侵犯人身安全或者财产安全的行为，依法采取强制措施。
清单许可适用
-/
def check_afac3910cb48_27 : Rule := ⟨.option, "社会安全事件发生后，组织处置工作的人民政府，除采取《中华人民共和国突发事件应对法》规定的应急处置措施外，还可以采取下列措施：", ["开展劝解、疏导，引导当事人理性表达诉求，防止矛盾激化和事态扩大", "根据事态发展，及时采取交通管制等必要措施", "对扰乱社会秩序、妨碍社会管理或者公共安全、侵犯人身安全或者财产安全的行为，依法采取强制措施"]⟩
theorem rule_afac3910cb48_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_afac3910cb48_27.items[k]? = some s) (a : eligible e s) :
    review check_afac3910cb48_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_afac3910cb48_27 e k s h a
example : tests check_afac3910cb48_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十二条（节选）　财政部门实施财政监督，可以依法采取下列措施：（一）调取、查阅、复制与监督事项有关的文件资料、会计资料、电子数据等；（二）核查与监督事项有关的现金、有价证券、实物资产等；（三）核实与监督事项有关的生产经营活动及其会计核算情况；（四）经财政部门负责人批准，可以向与被监督单位有经济业务往来的单位查询有关情况，可以向金融机构查询被监督单位的存款，有关单位和金融机构应当配合；（五）对可能灭失或者以后难以取得的证据，经财政部门负责人批准，可以先行登记保存；（六）法律、法规规定的其他措施。
清单许可适用
-/
def check_76ddd516d4d6_12 : Rule := ⟨.option, "财政部门实施财政监督，可以依法采取下列措施：", ["调取、查阅、复制与监督事项有关的文件资料、会计资料、电子数据等", "核查与监督事项有关的现金、有价证券、实物资产等", "核实与监督事项有关的生产经营活动及其会计核算情况", "经财政部门负责人批准，可以向与被监督单位有经济业务往来的单位查询有关情况，可以向金融机构查询被监督单位的存款，有关单位和金融机构应当配合", "对可能灭失或者以后难以取得的证据，经财政部门负责人批准，可以先行登记保存", "法律、法规规定的其他措施"]⟩
theorem rule_76ddd516d4d6_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_76ddd516d4d6_12.items[k]? = some s) (a : eligible e s) :
    review check_76ddd516d4d6_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_76ddd516d4d6_12 e k s h a
example : tests check_76ddd516d4d6_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十一条（节选）　区域性、行业性集体合同应当包括以下内容：（一）劳动报酬；（二）工资调整幅度；（三）劳动定额标准；（四）劳动安全卫生标准；（五）工作时间、休息休假；（六）职业技能培训；（七）其他需要约定的事项。
清单义务适用
-/
def check_cd8f31594cfb_41 : Rule := ⟨.duty, "区域性、行业性集体合同应当包括以下内容：", ["劳动报酬", "工资调整幅度", "劳动定额标准", "劳动安全卫生标准", "工作时间、休息休假", "职业技能培训", "其他需要约定的事项"]⟩
theorem rule_cd8f31594cfb_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_cd8f31594cfb_41.items[k]? = some s) (a : eligible e s) :
    review check_cd8f31594cfb_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cd8f31594cfb_41 e k s h a
example : tests check_cd8f31594cfb_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第九条（节选）　申请非煤矿山项目核准，建设单位应当向项目核准机关提交下列材料：（一）企业法人营业执照；（二）项目申请报告；（三）矿产资源管理、规划选址、项目用地预审、环境影响评价、安全生产预评价等方面的批复文件；（四）法律、法规规定应当提交的其他材料。
清单义务适用
-/
def check_9a6a6185dab3_9 : Rule := ⟨.duty, "申请非煤矿山项目核准，建设单位应当向项目核准机关提交下列材料：", ["企业法人营业执照", "项目申请报告", "矿产资源管理、规划选址、项目用地预审、环境影响评价、安全生产预评价等方面的批复文件", "法律、法规规定应当提交的其他材料"]⟩
theorem rule_9a6a6185dab3_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a6a6185dab3_9.items[k]? = some s) (a : eligible e s) :
    review check_9a6a6185dab3_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9a6a6185dab3_9 e k s h a
example : tests check_9a6a6185dab3_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十条（节选）　审查结果的报告应当包括以下内容：（一）对上一年度预算执行和落实本级人民代表大会预算决议情况的评价；（二）本年度预算安排的合法性、合理性；（三）本级人民政府关于实现预算措施的科学性、可行性；（四）关于本级预算草案的修改意见和实现预算的建议；（五）其他应予报告的内容。
清单义务适用
-/
def check_b59635758246_20 : Rule := ⟨.duty, "审查结果的报告应当包括以下内容：", ["对上一年度预算执行和落实本级人民代表大会预算决议情况的评价", "本年度预算安排的合法性、合理性", "本级人民政府关于实现预算措施的科学性、可行性", "关于本级预算草案的修改意见和实现预算的建议", "其他应予报告的内容"]⟩
theorem rule_b59635758246_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_b59635758246_20.items[k]? = some s) (a : eligible e s) :
    review check_b59635758246_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b59635758246_20 e k s h a
example : tests check_b59635758246_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四十条（节选）　决算草案的报告应当载明以下内容：（一）预算执行情况、主要成效及收支政策实施情况；（二）未实现预算的主要原因；（三）预算执行中存在的主要问题；（四）审计工作报告提出的问题及整改情况；（五）其他应当说明的事项。
清单义务适用
-/
def check_b59635758246_40 : Rule := ⟨.duty, "决算草案的报告应当载明以下内容：", ["预算执行情况、主要成效及收支政策实施情况", "未实现预算的主要原因", "预算执行中存在的主要问题", "审计工作报告提出的问题及整改情况", "其他应当说明的事项"]⟩
theorem rule_b59635758246_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_b59635758246_40.items[k]? = some s) (a : eligible e s) :
    review check_b59635758246_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b59635758246_40 e k s h a
example : tests check_b59635758246_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四十六条（节选）　审计工作报告应当载明以下内容：（一）审计查出的问题及详细清单；（二）存在问题的原因及分析；（三）审计查出问题的处理情况；（四）针对存在问题提出的意见建议；（五）其他需要报告的重要情况。
清单义务适用
-/
def check_b59635758246_46 : Rule := ⟨.duty, "审计工作报告应当载明以下内容：", ["审计查出的问题及详细清单", "存在问题的原因及分析", "审计查出问题的处理情况", "针对存在问题提出的意见建议", "其他需要报告的重要情况"]⟩
theorem rule_b59635758246_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_b59635758246_46.items[k]? = some s) (a : eligible e s) :
    review check_b59635758246_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b59635758246_46 e k s h a
example : tests check_b59635758246_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
