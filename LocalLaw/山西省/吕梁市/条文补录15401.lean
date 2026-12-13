import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第三十二条（节选）　互联网租赁车辆经营企业应当依法规范经营行为，维护停车秩序，遵守下列规定：（一）向城市管理部门和公安机关交通管理部门开放运营数据，包括车辆投放的类型、数量、区域以及车辆行驶轨迹等，实时接入全市统一的智慧停车信息管理平台；（二）按照车辆类型在相应的停车设施内停放；（三）配备必要的管理维护人员，规范车辆调度、停放、回收等管理，及时清理违规停放的车辆；（四）运用现代信息技术手段规范承租人依法停放车辆，客户端应当显示允许停放、禁止停放区域，并告知有关惩戒措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_c0ab153d938a_32 : Rule :=
  ⟨"互联网租赁车辆经营企业应当依法规范经营行为，维护停车秩序，遵守下列规定：", .duty, ["向城市管理部门和公安机关交通管理部门开放运营数据，包括车辆投放的类型、数量、区域以及车辆行驶轨迹等，实时接入全市统一的智慧停车信息管理平台", "按照车辆类型在相应的停车设施内停放", "配备必要的管理维护人员，规范车辆调度、停放、回收等管理，及时清理违规停放的车辆", "运用现代信息技术手段规范承租人依法停放车辆，客户端应当显示允许停放、禁止停放区域，并告知有关惩戒措施"]⟩
theorem rule_c0ab153d938a_32 (e : Evidence) :
    confirmed check_c0ab153d938a_32 e = true ↔ e.sameCase = true ∧ e.common check_c0ab153d938a_32.head = .yes ∧
      (∃ s ∈ check_c0ab153d938a_32.items, matched check_c0ab153d938a_32 e s = true) ∧
      (requiresAll check_c0ab153d938a_32.mode = true → ∀ s ∈ check_c0ab153d938a_32.items, accounted check_c0ab153d938a_32 e s = true) :=
  confirmed_iff check_c0ab153d938a_32 e
set_option maxRecDepth 4096 in
example : tests check_c0ab153d938a_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第十四条（节选）　房屋所有权人应当根据房屋安全鉴定报告载明的处理意见，对危险房屋分别采取下列处置措施：（一）鉴定为观察使用的，应当按照鉴定报告注明的观察使用的条件和时限使用；（二）鉴定为处理使用的，应当委托具有相应资质等级的设计单位出具解危技术措施方案，委托施工单位按照方案施工，并按照设计单位确定的后续使用年限使用；（三）鉴定为停止使用、整体拆除的，应当停止使用，立即搬出。
连续编号分项核对·列举事项的分项归属
-/
def check_5dbc1ac5490f_14 : Rule :=
  ⟨"房屋所有权人应当根据房屋安全鉴定报告载明的处理意见，对危险房屋分别采取下列处置措施：", .candidate, ["鉴定为观察使用的，应当按照鉴定报告注明的观察使用的条件和时限使用", "鉴定为处理使用的，应当委托具有相应资质等级的设计单位出具解危技术措施方案，委托施工单位按照方案施工，并按照设计单位确定的后续使用年限使用", "鉴定为停止使用、整体拆除的，应当停止使用，立即搬出"]⟩
theorem rule_5dbc1ac5490f_14 (e : Evidence) :
    confirmed check_5dbc1ac5490f_14 e = true ↔ e.sameCase = true ∧ e.common check_5dbc1ac5490f_14.head = .yes ∧
      (∃ s ∈ check_5dbc1ac5490f_14.items, matched check_5dbc1ac5490f_14 e s = true) ∧
      (requiresAll check_5dbc1ac5490f_14.mode = true → ∀ s ∈ check_5dbc1ac5490f_14.items, accounted check_5dbc1ac5490f_14 e s = true) :=
  confirmed_iff check_5dbc1ac5490f_14 e
set_option maxRecDepth 4096 in
example : tests check_5dbc1ac5490f_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十二条（节选）　二级保护区为下列河谷段渗漏区：（一）方山县西相王至大武北川河河谷段；（二）离石区严村至车家湾小东川河河谷段；（三）离石区上王营庄至田家会东川河河谷段；（四）中阳县陈家湾水库至县城南川河河谷段；（五）柳林县李家湾三川河河谷段。
连续编号分项核对·列举事项的分项归属
-/
def check_df5ebb7a5476_12 : Rule :=
  ⟨"二级保护区为下列河谷段渗漏区：", .candidate, ["方山县西相王至大武北川河河谷段", "离石区严村至车家湾小东川河河谷段", "离石区上王营庄至田家会东川河河谷段", "中阳县陈家湾水库至县城南川河河谷段", "柳林县李家湾三川河河谷段"]⟩
theorem rule_df5ebb7a5476_12 (e : Evidence) :
    confirmed check_df5ebb7a5476_12 e = true ↔ e.sameCase = true ∧ e.common check_df5ebb7a5476_12.head = .yes ∧
      (∃ s ∈ check_df5ebb7a5476_12.items, matched check_df5ebb7a5476_12 e s = true) ∧
      (requiresAll check_df5ebb7a5476_12.mode = true → ∀ s ∈ check_df5ebb7a5476_12.items, accounted check_df5ebb7a5476_12 e s = true) :=
  confirmed_iff check_df5ebb7a5476_12 e
set_option maxRecDepth 4096 in
example : tests check_df5ebb7a5476_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第二十四条（节选）　驾驶电动自行车上道路行驶，应当遵守下列规定:（一）在非机动车道内行驶;没有划设非机动车道的，靠车行道右侧行驶;（二）转弯、变更车道、靠边停车时注意瞭望示意减速慢行;转弯时让直行车辆、行人优先通行;超越前车时不妨碍被超越车辆行驶;（三）行经繁华路段、交叉路口、人行横道、急弯路等容易发生危险的路段时，不得超车;（四）在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，开启照明灯光，减速慢行。
连续编号分项核对·逐项要求的履行记录
-/
def check_a5576143d476_24 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，应当遵守下列规定:", .duty, ["在非机动车道内行驶;没有划设非机动车道的，靠车行道右侧行驶", "转弯、变更车道、靠边停车时注意瞭望示意减速慢行;转弯时让直行车辆、行人优先通行;超越前车时不妨碍被超越车辆行驶", "行经繁华路段、交叉路口、人行横道、急弯路等容易发生危险的路段时，不得超车", "在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，开启照明灯光，减速慢行"]⟩
theorem rule_a5576143d476_24 (e : Evidence) :
    confirmed check_a5576143d476_24 e = true ↔ e.sameCase = true ∧ e.common check_a5576143d476_24.head = .yes ∧
      (∃ s ∈ check_a5576143d476_24.items, matched check_a5576143d476_24 e s = true) ∧
      (requiresAll check_a5576143d476_24.mode = true → ∀ s ∈ check_a5576143d476_24.items, accounted check_a5576143d476_24 e s = true) :=
  confirmed_iff check_a5576143d476_24 e
set_option maxRecDepth 4096 in
example : tests check_a5576143d476_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十七条（节选）　电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处警告或者二十元罚款:（一）不按照交通信号规定通行，不服从交通警察指挥或者交通协管员引导；（二）手离车把、手中持物、接听浏览通讯设备或者在车把上悬挂物品；（三）擅自拼装、改装、加装影响驾驶安全的装置；（四）违反规定载人、载物；（五）不按规定停放。
连续编号分项核对·择一事由的触发
-/
def check_a5576143d476_37 : Rule :=
  ⟨"电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处警告或者二十元罚款:", .reason, ["不按照交通信号规定通行，不服从交通警察指挥或者交通协管员引导", "手离车把、手中持物、接听浏览通讯设备或者在车把上悬挂物品", "擅自拼装、改装、加装影响驾驶安全的装置", "违反规定载人、载物", "不按规定停放"]⟩
theorem rule_a5576143d476_37 (e : Evidence) :
    confirmed check_a5576143d476_37 e = true ↔ e.sameCase = true ∧ e.common check_a5576143d476_37.head = .yes ∧
      (∃ s ∈ check_a5576143d476_37.items, matched check_a5576143d476_37 e s = true) ∧
      (requiresAll check_a5576143d476_37.mode = true → ∀ s ∈ check_a5576143d476_37.items, accounted check_a5576143d476_37 e s = true) :=
  confirmed_iff check_a5576143d476_37 e
set_option maxRecDepth 4096 in
example : tests check_a5576143d476_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第八条（节选）　在古镇内从事建设、维护和修缮等活动的单位和个人，应当依法办理有关审批手续，并遵守下列规定：（一）不得改变其传统格局和历史风貌；（二）不得损害历史文化遗产的真实性和完整性；（三）在施工过程中对文化古迹、古树名木、水体地貌采取保护措施，并设置安全标志和防护设施，文明施工；（四）未经批准不得占道堆放建筑材料、建筑垃圾及其他杂物。
连续编号分项核对·逐项要求的履行记录
-/
def check_f835dac31e6c_8 : Rule :=
  ⟨"在古镇内从事建设、维护和修缮等活动的单位和个人，应当依法办理有关审批手续，并遵守下列规定：", .duty, ["不得改变其传统格局和历史风貌", "不得损害历史文化遗产的真实性和完整性", "在施工过程中对文化古迹、古树名木、水体地貌采取保护措施，并设置安全标志和防护设施，文明施工", "未经批准不得占道堆放建筑材料、建筑垃圾及其他杂物"]⟩
theorem rule_f835dac31e6c_8 (e : Evidence) :
    confirmed check_f835dac31e6c_8 e = true ↔ e.sameCase = true ∧ e.common check_f835dac31e6c_8.head = .yes ∧
      (∃ s ∈ check_f835dac31e6c_8.items, matched check_f835dac31e6c_8 e s = true) ∧
      (requiresAll check_f835dac31e6c_8.mode = true → ∀ s ∈ check_f835dac31e6c_8.items, accounted check_f835dac31e6c_8 e s = true) :=
  confirmed_iff check_f835dac31e6c_8 e
set_option maxRecDepth 4096 in
example : tests check_f835dac31e6c_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第二十三条（节选）　热用户室内供热温度因下列情形不达标的，供热单位不承担责任：（一）建筑区划内的供热配套设施、室内供热设施不符合供热设计规范或者气堵、物堵不畅通；（二）室内装修或者其他设施严重遮挡散热器，影响供热效果；（三）室外最低温度连续五日低于供热设计规范温度；（四）非供热单位故障造成供热中断；（五）房屋围护结构和门窗等不符合保温技术规范；（六）拒绝、阻挠供热单位正常检测、检修、抢修；（七）未按照规定交纳热费；（八）擅自改造室内或者室外相关供热设施；（九）其他由热用户自身原因造成室内温度不达标。
连续编号分项核对·列举事项的分项归属
-/
def check_a3c4bd92e616_23 : Rule :=
  ⟨"热用户室内供热温度因下列情形不达标的，供热单位不承担责任：", .candidate, ["建筑区划内的供热配套设施、室内供热设施不符合供热设计规范或者气堵、物堵不畅通", "室内装修或者其他设施严重遮挡散热器，影响供热效果", "室外最低温度连续五日低于供热设计规范温度", "非供热单位故障造成供热中断", "房屋围护结构和门窗等不符合保温技术规范", "拒绝、阻挠供热单位正常检测、检修、抢修", "未按照规定交纳热费", "擅自改造室内或者室外相关供热设施", "其他由热用户自身原因造成室内温度不达标"]⟩
theorem rule_a3c4bd92e616_23 (e : Evidence) :
    confirmed check_a3c4bd92e616_23 e = true ↔ e.sameCase = true ∧ e.common check_a3c4bd92e616_23.head = .yes ∧
      (∃ s ∈ check_a3c4bd92e616_23.items, matched check_a3c4bd92e616_23 e s = true) ∧
      (requiresAll check_a3c4bd92e616_23.mode = true → ∀ s ∈ check_a3c4bd92e616_23.items, accounted check_a3c4bd92e616_23 e s = true) :=
  confirmed_iff check_a3c4bd92e616_23 e
set_option maxRecDepth 4096 in
example : tests check_a3c4bd92e616_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
