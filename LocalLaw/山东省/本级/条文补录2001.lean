import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十八条（节选）　乡镇人民代表大会主席团在决定召集本级人民代表大会会议前，应当开展下列筹备工作：（一）确定会议召开的日期；（二）拟定会议议程草案、列席会议人员名单草案，提出议案审查委员会和预算审查委员会名单草案；（三）提出下次会议主席团名单草案；（四）批准乡镇人民代表大会代表资格审查委员会的审查报告；（五）督促本级人民政府做好提交会议审议事项的有关工作；（六）会务工作和其他筹备工作。
清单义务适用
-/
def check_f76d631a3164_28 : Rule := ⟨.duty, "乡镇人民代表大会主席团在决定召集本级人民代表大会会议前，应当开展下列筹备工作：", ["确定会议召开的日期", "拟定会议议程草案、列席会议人员名单草案，提出议案审查委员会和预算审查委员会名单草案", "提出下次会议主席团名单草案", "批准乡镇人民代表大会代表资格审查委员会的审查报告", "督促本级人民政府做好提交会议审议事项的有关工作", "会务工作和其他筹备工作"]⟩
theorem rule_f76d631a3164_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f76d631a3164_28.items[k]? = some s) (a : eligible e s) :
    review check_f76d631a3164_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f76d631a3164_28 e k s h a
example : tests check_f76d631a3164_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十条（节选）　提请省人民代表大会常务委员会审议的重大事项的议案、报告一般应当包括下列主要内容：（一）基本情况；（二）有关法律、法规和政策依据；（三）需要解决的主要问题和解决方案；（四）必要性、可行性说明、统计数据等其他有关资料；（五）在实施与办理过程中遇到的问题以及采取的相应措施。
清单义务适用
-/
def check_015d39ae1895_10 : Rule := ⟨.duty, "提请省人民代表大会常务委员会审议的重大事项的议案、报告一般应当包括下列主要内容：", ["基本情况", "有关法律、法规和政策依据", "需要解决的主要问题和解决方案", "必要性、可行性说明、统计数据等其他有关资料", "在实施与办理过程中遇到的问题以及采取的相应措施"]⟩
theorem rule_015d39ae1895_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_015d39ae1895_10.items[k]? = some s) (a : eligible e s) :
    review check_015d39ae1895_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_015d39ae1895_10 e k s h a
example : tests check_015d39ae1895_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十一条（节选）　职工代表履行下列义务：（一）学习有关法律、法规、政策，提高政治、文化、技术业务素质和参与管理的水平；（二）代表职工合法利益，反映职工的意见和要求，认真执行职工代表大会的决议，做好职工代表大会交办的各项工作；（三）遵守法律、法规和企业规章制度，保守企业商业秘密，做好本职工作。
清单义务适用
-/
def check_fcd91a0acfee_11 : Rule := ⟨.duty, "职工代表履行下列义务：", ["学习有关法律、法规、政策，提高政治、文化、技术业务素质和参与管理的水平", "代表职工合法利益，反映职工的意见和要求，认真执行职工代表大会的决议，做好职工代表大会交办的各项工作", "遵守法律、法规和企业规章制度，保守企业商业秘密，做好本职工作"]⟩
theorem rule_fcd91a0acfee_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_fcd91a0acfee_11.items[k]? = some s) (a : eligible e s) :
    review check_fcd91a0acfee_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fcd91a0acfee_11 e k s h a
example : tests check_fcd91a0acfee_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十条（节选）　国有、国有控股企业职工代表大会行使下列职权：（一）听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同等情况的报告，并提出意见和建议；（二）审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，裁员分流方案，企业改革、改制方案，企业破产实施方案以及重要的规章制度；（三）审议通过或者否决集体合同草案、工资集体协议草案；（四）审议决定职工福利基金、公益金使用方案以及有关职工生活福利的重大事项；（五）评议、监督企业高级和中级管理人员，提出奖惩建议；（六）选举、罢免职工董事、职工监事和参加平等协商的职工方代表；（七）依照法律、法规规定，或者经企业与企业工会组织协商确定需要由职工代表大会行使的其他职权。
清单职权适用
-/
def check_fcd91a0acfee_20 : Rule := ⟨.power, "国有、国有控股企业职工代表大会行使下列职权：", ["听取和审议企业的经营方针，发展规划，年度计划，企业财务会计报告，重大投资计划，职工培训计划，业务招待费使用情况以及履行集体合同等情况的报告，并提出意见和建议", "审议企业提出的工资调整方案，奖金分配方案，劳动安全卫生和女职工劳动保护措施，裁员分流方案，企业改革、改制方案，企业破产实施方案以及重要的规章制度", "审议通过或者否决集体合同草案、工资集体协议草案", "审议决定职工福利基金、公益金使用方案以及有关职工生活福利的重大事项", "评议、监督企业高级和中级管理人员，提出奖惩建议", "选举、罢免职工董事、职工监事和参加平等协商的职工方代表", "依照法律、法规规定，或者经企业与企业工会组织协商确定需要由职工代表大会行使的其他职权"]⟩
theorem rule_fcd91a0acfee_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_fcd91a0acfee_20.items[k]? = some s) (a : eligible e s) :
    review check_fcd91a0acfee_20 e (k+1) = resolve .power (e.acted s) :=
  applicable check_fcd91a0acfee_20 e k s h a
example : tests check_fcd91a0acfee_20 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二十一条（节选）　农业机械驾驶人员申领驾驶证，应当向县级农业机械化主管部门提交以下材料：（一）农业机械驾驶证申请表；（二）申请人的身份证明；（三）体检证明。
清单义务适用
-/
def check_cac238dd912a_21 : Rule := ⟨.duty, "农业机械驾驶人员申领驾驶证，应当向县级农业机械化主管部门提交以下材料：", ["农业机械驾驶证申请表", "申请人的身份证明", "体检证明"]⟩
theorem rule_cac238dd912a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_cac238dd912a_21.items[k]? = some s) (a : eligible e s) :
    review check_cac238dd912a_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cac238dd912a_21 e k s h a
example : tests check_cac238dd912a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第二十八条（节选）　发生重大洪涝、干旱、地震等自然灾害和生态破坏、水污染、工程安全事故等突发事件时，省人民政府或者省人民政府授权的部门应当按照规定程序启动南水北调工程水量调度应急预案，依法可以采取下列应急处置措施：（一）临时限制取水、用水、排水；（二）统一调度有关河道的水工程；（三）征用治污、供水等所需设施；（四）封闭通航河道。
清单许可适用
-/
def check_fc34e37477a7_28 : Rule := ⟨.option, "发生重大洪涝、干旱、地震等自然灾害和生态破坏、水污染、工程安全事故等突发事件时，省人民政府或者省人民政府授权的部门应当按照规定程序启动南水北调工程水量调度应急预案，依法可以采取下列应急处置措施：", ["临时限制取水、用水、排水", "统一调度有关河道的水工程", "征用治污、供水等所需设施", "封闭通航河道"]⟩
theorem rule_fc34e37477a7_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_fc34e37477a7_28.items[k]? = some s) (a : eligible e s) :
    review check_fc34e37477a7_28 e (k+1) = resolve .option (e.acted s) :=
  applicable check_fc34e37477a7_28 e k s h a
example : tests check_fc34e37477a7_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第九条（节选）　非公有制企业和民办非企业单位应当公开下列事项：（一）订立、履行集体合同和工资集体协议情况，执行工资指导线情况；（二）直接涉及职工切身利益的规章制度；（三）单位缴纳社会保险费和住房公积金情况；（四）职工培训计划，劳动保护、职业病防治措施，安全事故发生情况及其处理结果；（五）评选先进和推荐劳动模范的条件、数量和结果；（六）工会与单位经营者或者管理者经过协商同意公开的事项；（七）依照法律、法规规定应当公开的其他事项。
清单义务适用
-/
def check_fedf9fe73e64_9 : Rule := ⟨.duty, "非公有制企业和民办非企业单位应当公开下列事项：", ["订立、履行集体合同和工资集体协议情况，执行工资指导线情况", "直接涉及职工切身利益的规章制度", "单位缴纳社会保险费和住房公积金情况", "职工培训计划，劳动保护、职业病防治措施，安全事故发生情况及其处理结果", "评选先进和推荐劳动模范的条件、数量和结果", "工会与单位经营者或者管理者经过协商同意公开的事项", "依照法律、法规规定应当公开的其他事项"]⟩
theorem rule_fedf9fe73e64_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_fedf9fe73e64_9.items[k]? = some s) (a : eligible e s) :
    review check_fedf9fe73e64_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fedf9fe73e64_9 e k s h a
example : tests check_fedf9fe73e64_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十条（节选）　厂务公开除采取职工代表大会基本形式外，还可以采取下列形式：（一）厂务公开栏、内部报刊以及广播、电视、网络等信息传播手段；（二）厂务工作会、厂务联席会、厂情发布会、职工代表团（组）长联席会；（三）职工代表巡视和民主恳谈会。
清单许可适用
-/
def check_fedf9fe73e64_10 : Rule := ⟨.option, "厂务公开除采取职工代表大会基本形式外，还可以采取下列形式：", ["厂务公开栏、内部报刊以及广播、电视、网络等信息传播手段", "厂务工作会、厂务联席会、厂情发布会、职工代表团（组）长联席会", "职工代表巡视和民主恳谈会"]⟩
theorem rule_fedf9fe73e64_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_fedf9fe73e64_10.items[k]? = some s) (a : eligible e s) :
    review check_fedf9fe73e64_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_fedf9fe73e64_10 e k s h a
example : tests check_fedf9fe73e64_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第八条（节选）　房地产开发企业申请商品房预售许可，应当提交下列材料：（一）房地产开发企业的营业执照和资质证书；（二）符合本条例第七条规定条件的证明文件；（三）临时管理规约；（四）已签订的前期物业服务合同；（五）商品房预售方案。
清单义务适用
-/
def check_7ee3cbba4920_8 : Rule := ⟨.duty, "房地产开发企业申请商品房预售许可，应当提交下列材料：", ["房地产开发企业的营业执照和资质证书", "符合本条例第七条规定条件的证明文件", "临时管理规约", "已签订的前期物业服务合同", "商品房预售方案"]⟩
theorem rule_7ee3cbba4920_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_7ee3cbba4920_8.items[k]? = some s) (a : eligible e s) :
    review check_7ee3cbba4920_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7ee3cbba4920_8 e k s h a
example : tests check_7ee3cbba4920_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十七条（节选）　修复活动期间，实施土壤污染修复的单位或者个人应当采取以下措施：（一）按照要求设置警示标识、围墙或者硬质围挡并保持其完整，警示标识损毁、丢失的，应当及时更换、补充；（二）设立公告牌，公开工程基本情况、环境影响以及防范措施；（三）因修复措施不当等原因，造成突发环境事件的，应当及时采取应急措施，并按照规定向生态环境主管部门和其他有关部门报告；（四）产生的污染物，应当按照规定进行处理、处置，并达到相关环境保护标准，不得对土壤和周边环境造成新的污染。
清单义务适用
-/
def check_3bab600ae07f_57 : Rule := ⟨.duty, "修复活动期间，实施土壤污染修复的单位或者个人应当采取以下措施：", ["按照要求设置警示标识、围墙或者硬质围挡并保持其完整，警示标识损毁、丢失的，应当及时更换、补充", "设立公告牌，公开工程基本情况、环境影响以及防范措施", "因修复措施不当等原因，造成突发环境事件的，应当及时采取应急措施，并按照规定向生态环境主管部门和其他有关部门报告", "产生的污染物，应当按照规定进行处理、处置，并达到相关环境保护标准，不得对土壤和周边环境造成新的污染"]⟩
theorem rule_3bab600ae07f_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bab600ae07f_57.items[k]? = some s) (a : eligible e s) :
    review check_3bab600ae07f_57 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bab600ae07f_57 e k s h a
example : tests check_3bab600ae07f_57 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十八条（节选）　宗教教职人员应当遵守宪法和法律，维护国家统一、民族团结和社会稳定，并履行下列义务：（一）服从宗教团体的管理，遵守宗教团体的规章制度；（二）服从宗教活动场所管理组织的管理，遵守宗教活动场所的管理制度；（三）认真履行职责，教育引导信教公民依法参加宗教活动；（四）法律、法规规定的其他义务。
清单义务适用
-/
def check_7c497a7af6eb_28 : Rule := ⟨.duty, "宗教教职人员应当遵守宪法和法律，维护国家统一、民族团结和社会稳定，并履行下列义务：", ["服从宗教团体的管理，遵守宗教团体的规章制度", "服从宗教活动场所管理组织的管理，遵守宗教活动场所的管理制度", "认真履行职责，教育引导信教公民依法参加宗教活动", "法律、法规规定的其他义务"]⟩
theorem rule_7c497a7af6eb_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c497a7af6eb_28.items[k]? = some s) (a : eligible e s) :
    review check_7c497a7af6eb_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c497a7af6eb_28 e k s h a
example : tests check_7c497a7af6eb_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十二条（节选）　申请非机动车登记的，应当提交下列证明：（一）车辆所有人身份证明；（二）车辆来历证明；（三）车辆出厂合格证明或者进口证明；（四）省人民政府规定应当提交的其他证明。
清单义务适用
-/
def check_f8d99323e4e3_22 : Rule := ⟨.duty, "申请非机动车登记的，应当提交下列证明：", ["车辆所有人身份证明", "车辆来历证明", "车辆出厂合格证明或者进口证明", "省人民政府规定应当提交的其他证明"]⟩
theorem rule_f8d99323e4e3_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8d99323e4e3_22.items[k]? = some s) (a : eligible e s) :
    review check_f8d99323e4e3_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f8d99323e4e3_22 e k s h a
example : tests check_f8d99323e4e3_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十四条（节选）　在河道、湖泊管理范围内禁止下列活动：（一）建设妨碍行洪的建筑物、构筑物；（二）倾倒垃圾、渣土及其他废弃物或者沉船；（三）在行洪区种植阻碍行洪的林木和高秆作物等；（四）修建围堤、阻水渠道、阻水道路；（五）设置拦河渔具；（六）在堤坝及其护堤地上取土、打井、挖窑、筑坟；（七）法律、法规规定的其他严重危害河道、湖泊安全的行为。
清单禁止适用
-/
def check_765f52c60101_14 : Rule := ⟨.prohibition, "在河道、湖泊管理范围内禁止下列活动：", ["建设妨碍行洪的建筑物、构筑物", "倾倒垃圾、渣土及其他废弃物或者沉船", "在行洪区种植阻碍行洪的林木和高秆作物等", "修建围堤、阻水渠道、阻水道路", "设置拦河渔具", "在堤坝及其护堤地上取土、打井、挖窑、筑坟", "法律、法规规定的其他严重危害河道、湖泊安全的行为"]⟩
theorem rule_765f52c60101_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_765f52c60101_14.items[k]? = some s) (a : eligible e s) :
    review check_765f52c60101_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_765f52c60101_14 e k s h a
example : tests check_765f52c60101_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第十六条（节选）　集会、游行、示威的负责人在集会、游行、示威中，应履行下列义务：（一）随时保持与人民警察现场负责人的联系，组织好集会、游行、示威；（二）负责维护集会、游行、示威的秩序，严格防止其他人进入队伍；（三）指定专人佩带统一标志，协助人民警察维护秩序。
清单义务适用
-/
def check_97c81e100efc_16 : Rule := ⟨.duty, "集会、游行、示威的负责人在集会、游行、示威中，应履行下列义务：", ["随时保持与人民警察现场负责人的联系，组织好集会、游行、示威", "负责维护集会、游行、示威的秩序，严格防止其他人进入队伍", "指定专人佩带统一标志，协助人民警察维护秩序"]⟩
theorem rule_97c81e100efc_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_97c81e100efc_16.items[k]? = some s) (a : eligible e s) :
    review check_97c81e100efc_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_97c81e100efc_16 e k s h a
example : tests check_97c81e100efc_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四条（节选）　家庭教育应当符合以下要求：（一）尊重未成年人身心发展规律和个体差异；（二）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；（三）遵循家庭教育特点，注重言传身教、培根溯源，贯彻科学的家庭教育理念和方法；（四）家庭教育、学校教育、社会教育紧密结合、协调一致；（五）结合实际情况采取灵活多样的措施。
清单义务适用
-/
def check_472da91e071c_4 : Rule := ⟨.duty, "家庭教育应当符合以下要求：", ["尊重未成年人身心发展规律和个体差异", "尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益", "遵循家庭教育特点，注重言传身教、培根溯源，贯彻科学的家庭教育理念和方法", "家庭教育、学校教育、社会教育紧密结合、协调一致", "结合实际情况采取灵活多样的措施"]⟩
theorem rule_472da91e071c_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_472da91e071c_4.items[k]? = some s) (a : eligible e s) :
    review check_472da91e071c_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_472da91e071c_4 e k s h a
example : tests check_472da91e071c_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第八条（节选）　教育行政部门应当加强对学校家庭教育指导服务工作的管理，畅通学校、家庭沟通渠道，推进学校教育和家庭教育相互配合，具体履行以下职责：（一）推动学校将家庭教育指导服务纳入工作计划，加强教师家庭教育指导能力建设，设立学校家长学校，定期开展家庭教育指导服务工作；（二）将学校的家庭教育指导服务工作纳入教育督导范围，依法实施督导；（三）其他应当承担的家庭教育工作日常事务。
清单义务适用
-/
def check_472da91e071c_8 : Rule := ⟨.duty, "教育行政部门应当加强对学校家庭教育指导服务工作的管理，畅通学校、家庭沟通渠道，推进学校教育和家庭教育相互配合，具体履行以下职责：", ["推动学校将家庭教育指导服务纳入工作计划，加强教师家庭教育指导能力建设，设立学校家长学校，定期开展家庭教育指导服务工作", "将学校的家庭教育指导服务工作纳入教育督导范围，依法实施督导", "其他应当承担的家庭教育工作日常事务"]⟩
theorem rule_472da91e071c_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_472da91e071c_8.items[k]? = some s) (a : eligible e s) :
    review check_472da91e071c_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_472da91e071c_8 e k s h a
example : tests check_472da91e071c_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十一条（节选）　慈善信托受托人应当向社会公开下列信息：（一）慈善信托设立情况；（二）慈善信托事务处理情况报告、财产状况报告；（三）慈善信托变更、终止情况；（四）需要公开的其他信息。
清单义务适用
-/
def check_5f75e283cdf8_61 : Rule := ⟨.duty, "慈善信托受托人应当向社会公开下列信息：", ["慈善信托设立情况", "慈善信托事务处理情况报告、财产状况报告", "慈善信托变更、终止情况", "需要公开的其他信息"]⟩
theorem rule_5f75e283cdf8_61 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f75e283cdf8_61.items[k]? = some s) (a : eligible e s) :
    review check_5f75e283cdf8_61 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f75e283cdf8_61 e k s h a
example : tests check_5f75e283cdf8_61 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十条（节选）　督学受教育督导机构指派实施教育督导，可以采取下列措施：（一）检查被督导单位遵守有关教育法律、法规的情况；（二）对学生课业负担情况和收费及其使用情况进行检查；（三）参加教育、教学活动，列席被督导单位的有关会议；（四）查阅、复制财务账目和与督导事项有关的文件、档案、资料；（五）要求被督导单位就督导事项有关问题作出说明，并开展调查；（六）对被督导单位的工作提出意见和建议或者向人民政府及其有关部门反映情况，提出意见和建议；（七）法律、法规规定的其他职权。
清单许可适用
-/
def check_f565d27448f3_10 : Rule := ⟨.option, "督学受教育督导机构指派实施教育督导，可以采取下列措施：", ["检查被督导单位遵守有关教育法律、法规的情况", "对学生课业负担情况和收费及其使用情况进行检查", "参加教育、教学活动，列席被督导单位的有关会议", "查阅、复制财务账目和与督导事项有关的文件、档案、资料", "要求被督导单位就督导事项有关问题作出说明，并开展调查", "对被督导单位的工作提出意见和建议或者向人民政府及其有关部门反映情况，提出意见和建议", "法律、法规规定的其他职权"]⟩
theorem rule_f565d27448f3_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_f565d27448f3_10.items[k]? = some s) (a : eligible e s) :
    review check_f565d27448f3_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_f565d27448f3_10 e k s h a
example : tests check_f565d27448f3_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十二条（节选）　省和设区的市无线电监测站作为无线电管理技术机构，分别在省无线电管理机构和设区的市无线电管理机构领导下，加强无线电监测和设备检测能力建设，优化无线电监测网络，为维护电波秩序提供技术保障，并承担下列职责：（一）对无线电信号实施监测；（二）查找无线电干扰源和未经许可设置、使用的无线电台（站）；（三）开展无线电监测联网与联动机制建设；（四）对生产、进口、销售和使用的无线电发射设备主要技术指标进行检测；（五）对侵占无线电频率资源、干扰合法无线电台（站）、影响公民人身财产安全的无线电发射行为，经无线电管理机构批准，采取技术措施予以制止；（六）省无线电管理机构和设区的市无线电管理机构委托的其他事项。
清单职责适用
-/
def check_64bbfdf49564_42 : Rule := ⟨.responsibility, "省和设区的市无线电监测站作为无线电管理技术机构，分别在省无线电管理机构和设区的市无线电管理机构领导下，加强无线电监测和设备检测能力建设，优化无线电监测网络，为维护电波秩序提供技术保障，并承担下列职责：", ["对无线电信号实施监测", "查找无线电干扰源和未经许可设置、使用的无线电台（站）", "开展无线电监测联网与联动机制建设", "对生产、进口、销售和使用的无线电发射设备主要技术指标进行检测", "对侵占无线电频率资源、干扰合法无线电台（站）、影响公民人身财产安全的无线电发射行为，经无线电管理机构批准，采取技术措施予以制止", "省无线电管理机构和设区的市无线电管理机构委托的其他事项"]⟩
theorem rule_64bbfdf49564_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_64bbfdf49564_42.items[k]? = some s) (a : eligible e s) :
    review check_64bbfdf49564_42 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_64bbfdf49564_42 e k s h a
example : tests check_64bbfdf49564_42 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第六条（节选）　乡镇人民政府具体负责本行政区域内村务公开工作的组织和指导，承担下列工作：（一）帮助完善村务公开规章制度；（二）对村民委员会成员、村务监督委员会成员进行业务培训；（三）接受村民对村务公开有关事项的申诉，调查和协调处理村民委员会和村民有关村务公开的争议；（四）对村民委员会履行村务公开职责情况进行定期检查。
清单职责适用
-/
def check_73c4da83116c_6 : Rule := ⟨.responsibility, "乡镇人民政府具体负责本行政区域内村务公开工作的组织和指导，承担下列工作：", ["帮助完善村务公开规章制度", "对村民委员会成员、村务监督委员会成员进行业务培训", "接受村民对村务公开有关事项的申诉，调查和协调处理村民委员会和村民有关村务公开的争议", "对村民委员会履行村务公开职责情况进行定期检查"]⟩
theorem rule_73c4da83116c_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_73c4da83116c_6.items[k]? = some s) (a : eligible e s) :
    review check_73c4da83116c_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_73c4da83116c_6 e k s h a
example : tests check_73c4da83116c_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第七条（节选）　村民委员会应当公布下列事项：（一）本村的村民自治章程、议事规则、村规民约；（二）依法由村民会议或者授权村民代表会议讨论决定的事项及其实施情况；（三）本村经济、建设发展规划实施和财务收支情况，集体财产的保值、增值以及处置情况；（四）政府拨付和接受社会捐赠的救灾救助、补贴补助等资金、物资的管理使用情况；（五）支农资金使用、农业补贴资金发放、危房改造等惠农政策落实情况；（六）土地征收、征用及其补偿的收入、分配、使用情况，土地承包、租赁、流转等情况；（七）农村最低生活保障、特困人员供养、残疾人保障、困境儿童保障，以及农村留守儿童、妇女和老年人关爱服务，优抚对象优待抚恤等情况；（八）村公益事业和筹资筹劳方案的实施情况；（九）村务民主协商的实施过程和成果采纳、落实、反馈等情况；（十）法律、法规规定的其他事项。
清单义务适用
-/
def check_73c4da83116c_7 : Rule := ⟨.duty, "村民委员会应当公布下列事项：", ["本村的村民自治章程、议事规则、村规民约", "依法由村民会议或者授权村民代表会议讨论决定的事项及其实施情况", "本村经济、建设发展规划实施和财务收支情况，集体财产的保值、增值以及处置情况", "政府拨付和接受社会捐赠的救灾救助、补贴补助等资金、物资的管理使用情况", "支农资金使用、农业补贴资金发放、危房改造等惠农政策落实情况", "土地征收、征用及其补偿的收入、分配、使用情况，土地承包、租赁、流转等情况", "农村最低生活保障、特困人员供养、残疾人保障、困境儿童保障，以及农村留守儿童、妇女和老年人关爱服务，优抚对象优待抚恤等情况", "村公益事业和筹资筹劳方案的实施情况", "村务民主协商的实施过程和成果采纳、落实、反馈等情况", "法律、法规规定的其他事项"]⟩
theorem rule_73c4da83116c_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_73c4da83116c_7.items[k]? = some s) (a : eligible e s) :
    review check_73c4da83116c_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_73c4da83116c_7 e k s h a
example : tests check_73c4da83116c_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十七条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、临时管理规约、业主大会议事规则；（二）遵守物业服务区域内物业共用部位、共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_4a45af942e52_47 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、临时管理规约、业主大会议事规则", "遵守物业服务区域内物业共用部位、共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费", "法律、法规规定的其他义务"]⟩
theorem rule_4a45af942e52_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_4a45af942e52_47.items[k]? = some s) (a : eligible e s) :
    review check_4a45af942e52_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4a45af942e52_47 e k s h a
example : tests check_4a45af942e52_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十五条（节选）　具有本省户籍的老年人享受下列优待：（一）城镇低收入、住房困难的纯老年人家庭户，优先享受保障性住房待遇；（二）经济困难的农村老年人，其住房符合农村危房改造条件的，优先获得危房改造待遇；（三）农村老年人不承担兴办公益事业的筹劳义务；（四）低收入老年人接受政府兴办和支持的供水、供电、供热、供气等公用事业服务，享受价格优惠；（五）无劳动能力、无生活来源、无赡养人和扶养人的老年人，或者其赡养人和扶养人确无赡养、扶养能力的老年人，享受最低生活保障的老年人，以及属于重点优抚对象的老年人死亡的，免除基本丧葬服务费；（六）各级人民政府规定的其他优待。
清单权利适用
-/
def check_e3e16226b9ab_45 : Rule := ⟨.right, "具有本省户籍的老年人享受下列优待：", ["城镇低收入、住房困难的纯老年人家庭户，优先享受保障性住房待遇", "经济困难的农村老年人，其住房符合农村危房改造条件的，优先获得危房改造待遇", "农村老年人不承担兴办公益事业的筹劳义务", "低收入老年人接受政府兴办和支持的供水、供电、供热、供气等公用事业服务，享受价格优惠", "无劳动能力、无生活来源、无赡养人和扶养人的老年人，或者其赡养人和扶养人确无赡养、扶养能力的老年人，享受最低生活保障的老年人，以及属于重点优抚对象的老年人死亡的，免除基本丧葬服务费", "各级人民政府规定的其他优待"]⟩
theorem rule_e3e16226b9ab_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_e3e16226b9ab_45.items[k]? = some s) (a : eligible e s) :
    review check_e3e16226b9ab_45 e (k+1) = resolve .right (e.acted s) :=
  applicable check_e3e16226b9ab_45 e k s h a
example : tests check_e3e16226b9ab_45 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十七条（节选）　任何单位和个人不得从事下列损害胶东调水工程的行为：（一）侵占、损毁工程设施和监测、通信、照明、输变电等其他设施；（二）在专用输电线路上搭接线路；（三）损害调水工程的其他行为。
清单禁止适用
-/
def check_9575b7730ced_17 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列损害胶东调水工程的行为：", ["侵占、损毁工程设施和监测、通信、照明、输变电等其他设施", "在专用输电线路上搭接线路", "损害调水工程的其他行为"]⟩
theorem rule_9575b7730ced_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_9575b7730ced_17.items[k]? = some s) (a : eligible e s) :
    review check_9575b7730ced_17 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9575b7730ced_17 e k s h a
example : tests check_9575b7730ced_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十三条（节选）　任何单位和个人不得从事下列污染胶东调水水质的行为：（一）在调水工程上设置排污口；（二）在调水工程管理和保护范围内倾倒、堆放、存贮固体废物和其他污染物；（三）在调水工程管理和保护范围内建设严重污染水环境的生产项目；（四）法律、法规规定的其他污染水质的行为。
清单禁止适用
-/
def check_9575b7730ced_23 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列污染胶东调水水质的行为：", ["在调水工程上设置排污口", "在调水工程管理和保护范围内倾倒、堆放、存贮固体废物和其他污染物", "在调水工程管理和保护范围内建设严重污染水环境的生产项目", "法律、法规规定的其他污染水质的行为"]⟩
theorem rule_9575b7730ced_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_9575b7730ced_23.items[k]? = some s) (a : eligible e s) :
    review check_9575b7730ced_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9575b7730ced_23 e k s h a
example : tests check_9575b7730ced_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十九条（节选）　节能主管部门和其他有关部门实施监督检查时，可以依法采取下列措施：（一）查阅、复印或者摘录与监督检查事项有关的文件、财务账目等资料；（二）要求用能单位就监督检查事项所涉及的问题作出解释和说明；（三）根据需要对有关产品、设备、资料、场景等进行录像、拍照；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_62624f09fc8b_39 : Rule := ⟨.option, "节能主管部门和其他有关部门实施监督检查时，可以依法采取下列措施：", ["查阅、复印或者摘录与监督检查事项有关的文件、财务账目等资料", "要求用能单位就监督检查事项所涉及的问题作出解释和说明", "根据需要对有关产品、设备、资料、场景等进行录像、拍照", "法律、法规规定的其他措施"]⟩
theorem rule_62624f09fc8b_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_62624f09fc8b_39.items[k]? = some s) (a : eligible e s) :
    review check_62624f09fc8b_39 e (k+1) = resolve .option (e.acted s) :=
  applicable check_62624f09fc8b_39 e k s h a
example : tests check_62624f09fc8b_39 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十八条（节选）　生态环境影响跟踪评价报告应当明确下列内容：（一）规划实施过程中采取的生态环境影响减缓对策、措施的合理性和有效性；（二）对规划已实施部分造成的生态环境问题提出的解决方案；（三）对规划的后续实施提出优化调整建议或者减轻不良生态环境影响的对策、措施。
清单义务适用
-/
def check_93c4d81f64b3_28 : Rule := ⟨.duty, "生态环境影响跟踪评价报告应当明确下列内容：", ["规划实施过程中采取的生态环境影响减缓对策、措施的合理性和有效性", "对规划已实施部分造成的生态环境问题提出的解决方案", "对规划的后续实施提出优化调整建议或者减轻不良生态环境影响的对策、措施"]⟩
theorem rule_93c4d81f64b3_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_93c4d81f64b3_28.items[k]? = some s) (a : eligible e s) :
    review check_93c4d81f64b3_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_93c4d81f64b3_28 e k s h a
example : tests check_93c4d81f64b3_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十四条（节选）　禁止从事下列破坏海洋生态的行为：（一）非法改变、破坏山体、自然岸线、滨海湿地；（二）新建、扩建晒场；（三）拾捡、带离或者擅自采挖球石；（四）擅自采集国家或者省重点保护的野生植物；（五）猎捕、贩卖鸟类、蛇类等野生动物，损毁鸟巢或者采拾、买卖鸟蛋；（六）使用非专用食物投喂海鸟、海豹等野生动物；（七）开采海砂、海泥或者以其他方式破坏海底自然环境；（八）在划定的禁火区内吸烟、生火、烧香、烧纸；（九）其他破坏海洋生态的活动。
清单禁止适用
-/
def check_14f0b1457cd0_24 : Rule := ⟨.prohibition, "禁止从事下列破坏海洋生态的行为：", ["非法改变、破坏山体、自然岸线、滨海湿地", "新建、扩建晒场", "拾捡、带离或者擅自采挖球石", "擅自采集国家或者省重点保护的野生植物", "猎捕、贩卖鸟类、蛇类等野生动物，损毁鸟巢或者采拾、买卖鸟蛋", "使用非专用食物投喂海鸟、海豹等野生动物", "开采海砂、海泥或者以其他方式破坏海底自然环境", "在划定的禁火区内吸烟、生火、烧香、烧纸", "其他破坏海洋生态的活动"]⟩
theorem rule_14f0b1457cd0_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_14f0b1457cd0_24.items[k]? = some s) (a : eligible e s) :
    review check_14f0b1457cd0_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_14f0b1457cd0_24 e k s h a
example : tests check_14f0b1457cd0_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
