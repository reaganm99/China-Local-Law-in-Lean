import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十二条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持以下材料向城乡规划主管部门申请办理建设工程规划许可证：（一）申请书；（二）建设用地规划许可证；（三）土地批复文件；（四）消防审核意见；（五）经审查的建设工程设计方案以及总平面图；（六）单体工程各层平面图、立面图和剖面图；（七）法律、法规规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_65f26fa73389_22 : Rule :=
  ⟨"在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持以下材料向城乡规划主管部门申请办理建设工程规划许可证：", .candidate, ["申请书", "建设用地规划许可证", "土地批复文件", "消防审核意见", "经审查的建设工程设计方案以及总平面图", "单体工程各层平面图、立面图和剖面图", "法律、法规规定的其他材料"]⟩
theorem rule_65f26fa73389_22 (e : Evidence) :
    confirmed check_65f26fa73389_22 e = true ↔ e.sameCase = true ∧ e.common check_65f26fa73389_22.head = .yes ∧
      (∃ s ∈ check_65f26fa73389_22.items, matched check_65f26fa73389_22 e s = true) ∧
      (requiresAll check_65f26fa73389_22.mode = true → ∀ s ∈ check_65f26fa73389_22.items, accounted check_65f26fa73389_22 e s = true) :=
  confirmed_iff check_65f26fa73389_22 e
set_option maxRecDepth 4096 in
example : tests check_65f26fa73389_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十条（节选）　建设单位违反本条例规定，由市供热行政主管部门按照下列规定予以处罚：（一）未按照市供热行政主管部门批准的供热方案建设，责令限期整改；逾期未改正的，处二十万元罚款；（二）未经验收或者验收不合格的供热工程投入使用的，责令停止使用，限期改正，处供热工程合同价款的百分之十五罚款；（三）新建建筑未按照规定安装符合国家相关标准的供热计量和室温调控装置的，责令限期改正；逾期不改正的，住宅建筑按建筑面积处每平方米二十五元罚款，非住宅建筑处安装供热计量和室温调控装置所需价款的两倍罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_8169b94bbb00_40 : Rule :=
  ⟨"建设单位违反本条例规定，由市供热行政主管部门按照下列规定予以处罚：", .candidate, ["未按照市供热行政主管部门批准的供热方案建设，责令限期整改；逾期未改正的，处二十万元罚款", "未经验收或者验收不合格的供热工程投入使用的，责令停止使用，限期改正，处供热工程合同价款的百分之十五罚款", "新建建筑未按照规定安装符合国家相关标准的供热计量和室温调控装置的，责令限期改正；逾期不改正的，住宅建筑按建筑面积处每平方米二十五元罚款，非住宅建筑处安装供热计量和室温调控装置所需价款的两倍罚款"]⟩
theorem rule_8169b94bbb00_40 (e : Evidence) :
    confirmed check_8169b94bbb00_40 e = true ↔ e.sameCase = true ∧ e.common check_8169b94bbb00_40.head = .yes ∧
      (∃ s ∈ check_8169b94bbb00_40.items, matched check_8169b94bbb00_40 e s = true) ∧
      (requiresAll check_8169b94bbb00_40.mode = true → ∀ s ∈ check_8169b94bbb00_40.items, accounted check_8169b94bbb00_40 e s = true) :=
  confirmed_iff check_8169b94bbb00_40 e
set_option maxRecDepth 4096 in
example : tests check_8169b94bbb00_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十一条（节选）　热源单位或者供热单位违反本条例规定，由市供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：（一）未按照供热专项规划确定的管网布局和供热方案，擅自为建设单位接入供热管网的，没收其违法所得，并处十万元罚款；（二）未取得供热许可证擅自从事供热经营活动的，责令停止违法活动，没收违法所得，并处十万元罚款；（三）擅自转让供热许可证，责令限期改正；逾期不改正的，处五万元罚款；情节严重的，吊销供热许可证；（四）未经批准擅自停业或者歇业的，责令限期改正，处十万元罚款；（五）擅自推迟供热或者提前停热的，责令按照推迟供热或者提前停热日数退还用户两倍热费，并处以等额罚款；（六）在供热期内擅自停止供热的，责令限期改正，处十万元罚款；（七）分散锅炉间歇式供热每天运行时间少于十六小时的，处一万元罚款；供热设施发生故障，需停热八小时以上未及时通知用户的，处五千元罚款；未立即组织抢修恢复供热的，处二万元罚款；逾期不改正的，处十万元罚款；（八）热源单位、供热单位未按照规定参数运行，造成居民室内温度不达标的，责令限期整改；（九）未执行市人民政府提前或者延长供热决定的，责令限期整改；（十）未按规定处置投诉、测温、给用户退费的，责令限期整改；（十一）未按规定交纳供热质量保证金的，责令限期交纳；（十二）连续两个供热期供热质量综合评价不合格的，吊销供热经营许可证。
连续编号分项核对·列举事项的分项归属
-/
def check_8169b94bbb00_41 : Rule :=
  ⟨"热源单位或者供热单位违反本条例规定，由市供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：", .candidate, ["未按照供热专项规划确定的管网布局和供热方案，擅自为建设单位接入供热管网的，没收其违法所得，并处十万元罚款", "未取得供热许可证擅自从事供热经营活动的，责令停止违法活动，没收违法所得，并处十万元罚款", "擅自转让供热许可证，责令限期改正；逾期不改正的，处五万元罚款；情节严重的，吊销供热许可证", "未经批准擅自停业或者歇业的，责令限期改正，处十万元罚款", "擅自推迟供热或者提前停热的，责令按照推迟供热或者提前停热日数退还用户两倍热费，并处以等额罚款", "在供热期内擅自停止供热的，责令限期改正，处十万元罚款", "分散锅炉间歇式供热每天运行时间少于十六小时的，处一万元罚款；供热设施发生故障，需停热八小时以上未及时通知用户的，处五千元罚款；未立即组织抢修恢复供热的，处二万元罚款；逾期不改正的，处十万元罚款", "热源单位、供热单位未按照规定参数运行，造成居民室内温度不达标的，责令限期整改", "未执行市人民政府提前或者延长供热决定的，责令限期整改", "未按规定处置投诉、测温、给用户退费的，责令限期整改", "未按规定交纳供热质量保证金的，责令限期交纳", "连续两个供热期供热质量综合评价不合格的，吊销供热经营许可证"]⟩
theorem rule_8169b94bbb00_41 (e : Evidence) :
    confirmed check_8169b94bbb00_41 e = true ↔ e.sameCase = true ∧ e.common check_8169b94bbb00_41.head = .yes ∧
      (∃ s ∈ check_8169b94bbb00_41.items, matched check_8169b94bbb00_41 e s = true) ∧
      (requiresAll check_8169b94bbb00_41.mode = true → ∀ s ∈ check_8169b94bbb00_41.items, accounted check_8169b94bbb00_41 e s = true) :=
  confirmed_iff check_8169b94bbb00_41 e
set_option maxRecDepth 4096 in
example : tests check_8169b94bbb00_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第二十七条（节选）　下列情形不得挖掘城市道路：（一）新建、改建、扩建的城市道路交付使用后五年内；（二）大修的城市道路竣工三年内；（三）在当年十月二十日至次年四月二十日城市道路禁挖期内；（四）挖掘申请单位违反挖掘城市道路规定，经查处未整改的；（五）法律、法规规定其他不得挖掘城市道路的情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_2a502540e6cd_27 : Rule :=
  ⟨"下列情形不得挖掘城市道路：", .prohibited, ["新建、改建、扩建的城市道路交付使用后五年内", "大修的城市道路竣工三年内", "在当年十月二十日至次年四月二十日城市道路禁挖期内", "挖掘申请单位违反挖掘城市道路规定，经查处未整改的", "法律、法规规定其他不得挖掘城市道路的情形"]⟩
theorem rule_2a502540e6cd_27 (e : Evidence) :
    confirmed check_2a502540e6cd_27 e = true ↔ e.sameCase = true ∧ e.common check_2a502540e6cd_27.head = .yes ∧
      (∃ s ∈ check_2a502540e6cd_27.items, matched check_2a502540e6cd_27 e s = true) ∧
      (requiresAll check_2a502540e6cd_27.mode = true → ∀ s ∈ check_2a502540e6cd_27.items, accounted check_2a502540e6cd_27 e s = true) :=
  confirmed_iff check_2a502540e6cd_27 e
set_option maxRecDepth 4096 in
example : tests check_2a502540e6cd_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第四十四条（节选）　本条例所称拒绝载客是指下列行为：（一）所驾驶的车辆开启空车标志，遇乘客招手，停车后不载客的；（二）所驾驶的车辆内无乘客，未开启空车标志，遇乘客招手，停车后不载客的；（三）所驾驶的车辆开启空车标志，在客运集散点或者道路边待租时不载客的；（四）所驾驶的车辆内无乘客，未开启空车标志，在客运集散点或者道路边待租时不载客的；（五）未按照预约租车要求，无正当理由未按照规定的时间到指定地点待客的；（六）载客营运途中，无正当理由中途甩客或者倒客的。
连续编号分项核对·列举事项的分项归属
-/
def check_b84f5c8a54a7_44 : Rule :=
  ⟨"本条例所称拒绝载客是指下列行为：", .candidate, ["所驾驶的车辆开启空车标志，遇乘客招手，停车后不载客的", "所驾驶的车辆内无乘客，未开启空车标志，遇乘客招手，停车后不载客的", "所驾驶的车辆开启空车标志，在客运集散点或者道路边待租时不载客的", "所驾驶的车辆内无乘客，未开启空车标志，在客运集散点或者道路边待租时不载客的", "未按照预约租车要求，无正当理由未按照规定的时间到指定地点待客的", "载客营运途中，无正当理由中途甩客或者倒客的"]⟩
theorem rule_b84f5c8a54a7_44 (e : Evidence) :
    confirmed check_b84f5c8a54a7_44 e = true ↔ e.sameCase = true ∧ e.common check_b84f5c8a54a7_44.head = .yes ∧
      (∃ s ∈ check_b84f5c8a54a7_44.items, matched check_b84f5c8a54a7_44 e s = true) ∧
      (requiresAll check_b84f5c8a54a7_44.mode = true → ∀ s ∈ check_b84f5c8a54a7_44.items, accounted check_b84f5c8a54a7_44 e s = true) :=
  confirmed_iff check_b84f5c8a54a7_44 e
set_option maxRecDepth 4096 in
example : tests check_b84f5c8a54a7_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十条（节选）　公民应当维护道路交通秩序，遵守下列规定：（一）乘坐公共交通工具礼让老、弱、病、残、孕及携带婴幼儿的乘客，不得强占座位、辱骂或殴打司机、乘客，不在车厢内违规饮食，不携带违禁物品上车；（二）驾驶机动车应当按照道路交通管理法规使用灯光、喇叭，不随意变道、穿插、超车或者超速行驶；（三）驾驶机动车行经人行横道或者积水坑时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；（四）驾驶机动车应当向两侧主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；（五）驾驶和乘坐机动车时，不向车外抛撒垃圾等物品；（六）驾驶机动车时，避免使用电话或者其他电子设备，影响交通安全；（七）驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶；（八）行人行走时按照交通信号指示安全快速通行，不违反规定横穿道路、翻越交通护栏；（九）按照规定停放机动车、非机动车，不妨碍、影响其他车辆和行人通行；（十）法律法规规定的其他应当遵守的道路交通秩序。
连续编号分项核对·逐项要求的履行记录
-/
def check_87b01219eacf_10 : Rule :=
  ⟨"公民应当维护道路交通秩序，遵守下列规定：", .duty, ["乘坐公共交通工具礼让老、弱、病、残、孕及携带婴幼儿的乘客，不得强占座位、辱骂或殴打司机、乘客，不在车厢内违规饮食，不携带违禁物品上车", "驾驶机动车应当按照道路交通管理法规使用灯光、喇叭，不随意变道、穿插、超车或者超速行驶", "驾驶机动车行经人行横道或者积水坑时，应当减速行驶；遇行人正在通过人行横道，应当停车让行", "驾驶机动车应当向两侧主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆", "驾驶和乘坐机动车时，不向车外抛撒垃圾等物品", "驾驶机动车时，避免使用电话或者其他电子设备，影响交通安全", "驾驶非机动车按照交通信号指示通行，不违反规定进入机动车道、人行道行驶", "行人行走时按照交通信号指示安全快速通行，不违反规定横穿道路、翻越交通护栏", "按照规定停放机动车、非机动车，不妨碍、影响其他车辆和行人通行", "法律法规规定的其他应当遵守的道路交通秩序"]⟩
theorem rule_87b01219eacf_10 (e : Evidence) :
    confirmed check_87b01219eacf_10 e = true ↔ e.sameCase = true ∧ e.common check_87b01219eacf_10.head = .yes ∧
      (∃ s ∈ check_87b01219eacf_10.items, matched check_87b01219eacf_10 e s = true) ∧
      (requiresAll check_87b01219eacf_10.mode = true → ∀ s ∈ check_87b01219eacf_10.items, accounted check_87b01219eacf_10 e s = true) :=
  confirmed_iff check_87b01219eacf_10 e
set_option maxRecDepth 4096 in
example : tests check_87b01219eacf_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十五条（节选）　下列区域应当划入水土流失重点治理区域：（一）水土流失严重的河流源头、饮用水水源保护区域；（二）侵蚀沟道密集的区域；（三）二十五度以下、十五度以上水土流失严重的坡耕地；（四）崩塌、滑坡、塌方危险区和泥石流易发区；（五）开山修路、建房、矿山开采等人为活动造成严重水土流失的区域；（六）其他水土流失严重、对经济社会发展产生严重影响的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_6a6006ead327_15 : Rule :=
  ⟨"下列区域应当划入水土流失重点治理区域：", .candidate, ["水土流失严重的河流源头、饮用水水源保护区域", "侵蚀沟道密集的区域", "二十五度以下、十五度以上水土流失严重的坡耕地", "崩塌、滑坡、塌方危险区和泥石流易发区", "开山修路、建房、矿山开采等人为活动造成严重水土流失的区域", "其他水土流失严重、对经济社会发展产生严重影响的区域"]⟩
theorem rule_6a6006ead327_15 (e : Evidence) :
    confirmed check_6a6006ead327_15 e = true ↔ e.sameCase = true ∧ e.common check_6a6006ead327_15.head = .yes ∧
      (∃ s ∈ check_6a6006ead327_15.items, matched check_6a6006ead327_15 e s = true) ∧
      (requiresAll check_6a6006ead327_15.mode = true → ∀ s ∈ check_6a6006ead327_15.items, accounted check_6a6006ead327_15 e s = true) :=
  confirmed_iff check_6a6006ead327_15 e
set_option maxRecDepth 4096 in
example : tests check_6a6006ead327_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十八条（节选）　村民委员会负责本村生活垃圾的清扫、分类、收集、运输工作，并履行下列职责：（一）通过村民代表会议，建立生活垃圾分类减量减排及资源化利用管理制度，将生活垃圾分类及资源化利用纳入村规民约，引导村民积极参与生活垃圾分类减量减排及资源化利用；（二）制定本村生活垃圾分类减量减排及资源化利用工作方案；（三）组建专业保洁员队伍，制定保洁员工作职责，并监督实施；（四）组织开展环境卫生治理，保持村容整洁卫生，建设生活垃圾分类暂存场所；（五）指导、监督村民、驻村单位进行生活垃圾分类减量减排及资源化利用。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_5bd3e7a2b4f3_18 : Rule :=
  ⟨"村民委员会负责本村生活垃圾的清扫、分类、收集、运输工作，并履行下列职责：", .role, ["通过村民代表会议，建立生活垃圾分类减量减排及资源化利用管理制度，将生活垃圾分类及资源化利用纳入村规民约，引导村民积极参与生活垃圾分类减量减排及资源化利用", "制定本村生活垃圾分类减量减排及资源化利用工作方案", "组建专业保洁员队伍，制定保洁员工作职责，并监督实施", "组织开展环境卫生治理，保持村容整洁卫生，建设生活垃圾分类暂存场所", "指导、监督村民、驻村单位进行生活垃圾分类减量减排及资源化利用"]⟩
theorem rule_5bd3e7a2b4f3_18 (e : Evidence) :
    confirmed check_5bd3e7a2b4f3_18 e = true ↔ e.sameCase = true ∧ e.common check_5bd3e7a2b4f3_18.head = .yes ∧
      (∃ s ∈ check_5bd3e7a2b4f3_18.items, matched check_5bd3e7a2b4f3_18 e s = true) ∧
      (requiresAll check_5bd3e7a2b4f3_18.mode = true → ∀ s ∈ check_5bd3e7a2b4f3_18.items, accounted check_5bd3e7a2b4f3_18 e s = true) :=
  confirmed_iff check_5bd3e7a2b4f3_18 e
set_option maxRecDepth 4096 in
example : tests check_5bd3e7a2b4f3_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
