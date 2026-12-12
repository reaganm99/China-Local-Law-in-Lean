import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第八条（节选）　在市人民代表大会会议举行前，常务委员会应当做好下列准备工作：（一）决定会议召开日期；（二）提出会议议程草案和日程草案；（三）提出大会主席团和秘书长名单草案；（四）提出主席团常务主席、执行主席名单草案；（五）决定列席人员名单；（六）提出大会副秘书长名单草案；（七）提出议案审查委员会、计划和预算审查委员会等需要设立的委员会的组成人员名单草案；（八）审议通过常务委员会工作报告；（九）审议通过常务委员会代表资格审查委员会的代表资格审查报告；（十）组织代表视察并听取原选举单位和人民群众的意见；（十一）会议的其他准备事项。
清单义务适用
-/
def check_6dfd6f3d15ff_8 : Rule := ⟨.duty, "在市人民代表大会会议举行前，常务委员会应当做好下列准备工作：", ["决定会议召开日期", "提出会议议程草案和日程草案", "提出大会主席团和秘书长名单草案", "提出主席团常务主席、执行主席名单草案", "决定列席人员名单", "提出大会副秘书长名单草案", "提出议案审查委员会、计划和预算审查委员会等需要设立的委员会的组成人员名单草案", "审议通过常务委员会工作报告", "审议通过常务委员会代表资格审查委员会的代表资格审查报告", "组织代表视察并听取原选举单位和人民群众的意见", "会议的其他准备事项"]⟩
theorem rule_6dfd6f3d15ff_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_6dfd6f3d15ff_8.items[k]? = some s) (a : eligible e s) :
    review check_6dfd6f3d15ff_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6dfd6f3d15ff_8 e k s h a
example : tests check_6dfd6f3d15ff_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十九条（节选）　业主大会会议筹备组应当做好下列工作：（一）确认业主身份、业主人数以及业主所有的专有部分面积；（二）确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则；（三）起草管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则草案；（四）提出首届业主委员会委员、候补委员候选人名单；（五）法律、法规规定的其他工作。
清单义务适用
-/
def check_038f39fadb8d_19 : Rule := ⟨.duty, "业主大会会议筹备组应当做好下列工作：", ["确认业主身份、业主人数以及业主所有的专有部分面积", "确定首次业主大会会议召开的时间、地点、形式、内容以及表决规则", "起草管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则草案", "提出首届业主委员会委员、候补委员候选人名单", "法律、法规规定的其他工作"]⟩
theorem rule_038f39fadb8d_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_038f39fadb8d_19.items[k]? = some s) (a : eligible e s) :
    review check_038f39fadb8d_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_038f39fadb8d_19 e k s h a
example : tests check_038f39fadb8d_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十条（节选）　业主委员会应当向业主公布下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同以及物业服务人的基本信息；（四）专项维修资金的筹集、使用情况；（五）物业共有部分的使用和收益情况；（六）占用业主共有的道路或者其他场地用于停放汽车的车位使用、收益、处分情况；（七）业主大会和业主委员会工作经费的收支情况；（八）法律、法规规定以及管理规约规定的其他有关情况和资料。
清单义务适用
-/
def check_038f39fadb8d_30 : Rule := ⟨.duty, "业主委员会应当向业主公布下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同以及物业服务人的基本信息", "专项维修资金的筹集、使用情况", "物业共有部分的使用和收益情况", "占用业主共有的道路或者其他场地用于停放汽车的车位使用、收益、处分情况", "业主大会和业主委员会工作经费的收支情况", "法律、法规规定以及管理规约规定的其他有关情况和资料"]⟩
theorem rule_038f39fadb8d_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_038f39fadb8d_30.items[k]? = some s) (a : eligible e s) :
    review check_038f39fadb8d_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_038f39fadb8d_30 e k s h a
example : tests check_038f39fadb8d_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十六条（节选）　桑干河流域河道管理范围内，禁止从事下列活动：（一）建设妨碍行洪的建筑物、构筑物；（二）倾倒垃圾、渣土，弃置、堆放妨碍行洪物体；（三）种植阻碍行洪的林木或者高秆植物；（四）修建围堤、阻水渠道、阻水道路；（五）设置拦河渔具；（六）在堤防、护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；（七）围垦河道；（八）法律、法规禁止的其他活动。
清单禁止适用
-/
def check_adbd0f335c7d_36 : Rule := ⟨.prohibition, "桑干河流域河道管理范围内，禁止从事下列活动：", ["建设妨碍行洪的建筑物、构筑物", "倾倒垃圾、渣土，弃置、堆放妨碍行洪物体", "种植阻碍行洪的林木或者高秆植物", "修建围堤、阻水渠道、阻水道路", "设置拦河渔具", "在堤防、护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动", "围垦河道", "法律、法规禁止的其他活动"]⟩
theorem rule_adbd0f335c7d_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_adbd0f335c7d_36.items[k]? = some s) (a : eligible e s) :
    review check_adbd0f335c7d_36 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_adbd0f335c7d_36 e k s h a
example : tests check_adbd0f335c7d_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
