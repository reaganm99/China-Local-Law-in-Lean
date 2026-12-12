import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十六条（节选）　禁止以下损害中小企业合法权益的行为：（一）强制或者变相强制中小企业参加指定培训、指定服务、购买指定产品或者法律、法规规定以外的保险；（二）强制或者变相强制中小企业参加达标、评比、评优、考核、升级、排序等活动；（三）强迫中小企业接受有偿新闻、征订报刊；（四）强迫中小企业提供赞助或捐赠；（五）法律法规规定之外或者没有明确监督检查事项的检查；（六）利用职权非法占有或者无偿使用中小企业财产；（七）截留、挪用扶持中小企业发展的各项专项资金；（八）其他损害中小企业合法权益的行为。
清单禁止适用
-/
def check_3f46e00aabba_36 : Rule := ⟨.prohibition, "禁止以下损害中小企业合法权益的行为：", ["强制或者变相强制中小企业参加指定培训、指定服务、购买指定产品或者法律、法规规定以外的保险", "强制或者变相强制中小企业参加达标、评比、评优、考核、升级、排序等活动", "强迫中小企业接受有偿新闻、征订报刊", "强迫中小企业提供赞助或捐赠", "法律法规规定之外或者没有明确监督检查事项的检查", "利用职权非法占有或者无偿使用中小企业财产", "截留、挪用扶持中小企业发展的各项专项资金", "其他损害中小企业合法权益的行为"]⟩
theorem rule_3f46e00aabba_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f46e00aabba_36.items[k]? = some s) (a : eligible e s) :
    review check_3f46e00aabba_36 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_3f46e00aabba_36 e k s h a
example : tests check_3f46e00aabba_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第七条（节选）　中心城区山体保护专项规划应当包括以下内容：（一）山体保护名录以及保护级别；（二）山体保护范围以及界限；（三）法定图则；（四）分级保护范围和措施；（五）修复治理；（六）其他有关事项。
清单义务适用
-/
def check_3672ba66ac04_7 : Rule := ⟨.duty, "中心城区山体保护专项规划应当包括以下内容：", ["山体保护名录以及保护级别", "山体保护范围以及界限", "法定图则", "分级保护范围和措施", "修复治理", "其他有关事项"]⟩
theorem rule_3672ba66ac04_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_3672ba66ac04_7.items[k]? = some s) (a : eligible e s) :
    review check_3672ba66ac04_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3672ba66ac04_7 e k s h a
example : tests check_3672ba66ac04_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十条（节选）　提请市人大常委会讨论、决定的重大事项议案、报告，应当包括以下主要内容：（一）该重大事项的基本情况和需要解决的问题；（二）与该重大事项有关的法律、法规、规章、政策依据；（三）该重大事项的决策方案及必要性、可行性说明；（四）与该重大事项有关的统计数据、调查论证报告等其他有关材料；（五）市人大常委会认为需要提供的其他材料。
清单义务适用
-/
def check_e38eebb4a9e8_10 : Rule := ⟨.duty, "提请市人大常委会讨论、决定的重大事项议案、报告，应当包括以下主要内容：", ["该重大事项的基本情况和需要解决的问题", "与该重大事项有关的法律、法规、规章、政策依据", "该重大事项的决策方案及必要性、可行性说明", "与该重大事项有关的统计数据、调查论证报告等其他有关材料", "市人大常委会认为需要提供的其他材料"]⟩
theorem rule_e38eebb4a9e8_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e38eebb4a9e8_10.items[k]? = some s) (a : eligible e s) :
    review check_e38eebb4a9e8_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e38eebb4a9e8_10 e k s h a
example : tests check_e38eebb4a9e8_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第四十一条（节选）　《水费交纳通知书》应当标明以下内容：（一）抄录水表日期及水表读数；（二）本期实际用水量；（三）本期应交水费总额；（四）交纳水费的时间、地点和方式。
清单义务适用
-/
def check_2e50890532d3_41 : Rule := ⟨.duty, "《水费交纳通知书》应当标明以下内容：", ["抄录水表日期及水表读数", "本期实际用水量", "本期应交水费总额", "交纳水费的时间、地点和方式"]⟩
theorem rule_2e50890532d3_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e50890532d3_41.items[k]? = some s) (a : eligible e s) :
    review check_2e50890532d3_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e50890532d3_41 e k s h a
example : tests check_2e50890532d3_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十六条（节选）　禁止下列侵占、毁损城市公共交通设施或者影响其使用功能的行为：（一）擅自迁移、挤占城市公共交通设施；（二）涂改、覆盖、毁坏城市公共交通设施；（三）在公共交通车站沿道路前后30米内（以车站站牌为准）路段停放其他车辆、设置摊点、摆放物品；（四）改变城市公共交通设施使用用途；（五）其他影响正常营运安全的行为。
清单禁止适用
-/
def check_85417078c8b3_16 : Rule := ⟨.prohibition, "禁止下列侵占、毁损城市公共交通设施或者影响其使用功能的行为：", ["擅自迁移、挤占城市公共交通设施", "涂改、覆盖、毁坏城市公共交通设施", "在公共交通车站沿道路前后30米内（以车站站牌为准）路段停放其他车辆、设置摊点、摆放物品", "改变城市公共交通设施使用用途", "其他影响正常营运安全的行为"]⟩
theorem rule_85417078c8b3_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_85417078c8b3_16.items[k]? = some s) (a : eligible e s) :
    review check_85417078c8b3_16 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_85417078c8b3_16 e k s h a
example : tests check_85417078c8b3_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十八条（节选）　禁止下列损害城市道路照明设施或者影响照明设施使用功能的行为：（一）擅自拆卸、移动、改动城市道路照明设施；（二）在城市道路照明设施3米范围内搭棚围栏、挖坑取土、修建建筑物、堆放杂物、倾倒有腐蚀性的液体、废渣及擅自使用明火作业；（三）擅自架设、安装、悬挂、张贴广告、标牌、灯箱、条幅等；（四）擅自接用、切断路灯电源；（五）偷盗、破坏城市道路照明设施；（六）擅自启闭城市道路照明设施；（七）利用城市道路照明设施从事牵引作业；（八）其他侵占和损害城市道路照明设施的行为。
清单禁止适用
-/
def check_e302e78354fc_28 : Rule := ⟨.prohibition, "禁止下列损害城市道路照明设施或者影响照明设施使用功能的行为：", ["擅自拆卸、移动、改动城市道路照明设施", "在城市道路照明设施3米范围内搭棚围栏、挖坑取土、修建建筑物、堆放杂物、倾倒有腐蚀性的液体、废渣及擅自使用明火作业", "擅自架设、安装、悬挂、张贴广告、标牌、灯箱、条幅等", "擅自接用、切断路灯电源", "偷盗、破坏城市道路照明设施", "擅自启闭城市道路照明设施", "利用城市道路照明设施从事牵引作业", "其他侵占和损害城市道路照明设施的行为"]⟩
theorem rule_e302e78354fc_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_e302e78354fc_28.items[k]? = some s) (a : eligible e s) :
    review check_e302e78354fc_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e302e78354fc_28 e k s h a
example : tests check_e302e78354fc_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十五条（节选）　市、县（区）人民政府及有关部门应当完善下列公共服务设施：（一）交通标志、标线、信号灯、监控系统、交通隔离设施等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）公共厕所，垃圾、污水处理等环卫设施；（五）体育场（馆）、图书馆、文化馆、美术馆、博物馆等公共体育文化设施；（六）公园、广场、影剧院等休闲娱乐设施；（七）居民小区、街道、楼宇、门牌等地名标识标志设施；（八）公益广告栏、宣传栏，文明行为提示牌等广告宣传设施；（九）志愿服务站等志愿服务设施；（十）其他与文明行为促进有关的设施。
清单义务适用
-/
def check_757fea11c5aa_15 : Rule := ⟨.duty, "市、县（区）人民政府及有关部门应当完善下列公共服务设施：", ["交通标志、标线、信号灯、监控系统、交通隔离设施等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车位等市政设施", "盲道、坡道、电梯等无障碍设施", "公共厕所，垃圾、污水处理等环卫设施", "体育场（馆）、图书馆、文化馆、美术馆、博物馆等公共体育文化设施", "公园、广场、影剧院等休闲娱乐设施", "居民小区、街道、楼宇、门牌等地名标识标志设施", "公益广告栏、宣传栏，文明行为提示牌等广告宣传设施", "志愿服务站等志愿服务设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_757fea11c5aa_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_757fea11c5aa_15.items[k]? = some s) (a : eligible e s) :
    review check_757fea11c5aa_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_757fea11c5aa_15 e k s h a
example : tests check_757fea11c5aa_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第五条（节选）　森林资源流转应当遵循以下原则：（一）依法、自愿、有偿、公开、公正、公平、诚信；（二）有利于保护、发展和合理利用森林资源，引导适度规模经营，提高林业经济效益；（三）有利于维护国家、集体利益和个人合法权益。
清单义务适用
-/
def check_f68e13a011d1_5 : Rule := ⟨.duty, "森林资源流转应当遵循以下原则：", ["依法、自愿、有偿、公开、公正、公平、诚信", "有利于保护、发展和合理利用森林资源，引导适度规模经营，提高林业经济效益", "有利于维护国家、集体利益和个人合法权益"]⟩
theorem rule_f68e13a011d1_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_f68e13a011d1_5.items[k]? = some s) (a : eligible e s) :
    review check_f68e13a011d1_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f68e13a011d1_5 e k s h a
example : tests check_f68e13a011d1_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十二条（节选）　筹备组应当履行下列职责：（一）确定召开首次业主大会的时间、地点、形式和内容；（二）确定业主代表选举产生的条件、方式、人数；（三）拟定管理规约、业主大会议事规则草案；（四）确认并公示业主身份、业主人数和入住面积，确定业主在首次业主大会上的投票权数；（五）制定业主委员会委员候选人条件、选举办法和名单；（六）召开首次业主大会会议的其他准备工作。
清单义务适用
-/
def check_aebbb4524b01_22 : Rule := ⟨.duty, "筹备组应当履行下列职责：", ["确定召开首次业主大会的时间、地点、形式和内容", "确定业主代表选举产生的条件、方式、人数", "拟定管理规约、业主大会议事规则草案", "确认并公示业主身份、业主人数和入住面积，确定业主在首次业主大会上的投票权数", "制定业主委员会委员候选人条件、选举办法和名单", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_aebbb4524b01_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_aebbb4524b01_22.items[k]? = some s) (a : eligible e s) :
    review check_aebbb4524b01_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aebbb4524b01_22 e k s h a
example : tests check_aebbb4524b01_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十五条（节选）　生活垃圾分类投放管理责任人应当履行以下责任：（一）建立生活垃圾分类日常管理制度，实行生活垃圾分类台账管理；（二）宣传、指导、监督单位和个人进行生活垃圾分类投放。
清单义务适用
-/
def check_b347e2929cd9_15 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当履行以下责任：", ["建立生活垃圾分类日常管理制度，实行生活垃圾分类台账管理", "宣传、指导、监督单位和个人进行生活垃圾分类投放"]⟩
theorem rule_b347e2929cd9_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_b347e2929cd9_15.items[k]? = some s) (a : eligible e s) :
    review check_b347e2929cd9_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b347e2929cd9_15 e k s h a
example : tests check_b347e2929cd9_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
