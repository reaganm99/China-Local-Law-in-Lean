import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第二十五条　公共停车场、向社会提供停车服务的专用停车场的经营管理者，应当遵循下列规定：
（一）在显著位置设置停车场标志牌，标明停车场名称、开放时间、服务项目、收费标准、定价形式、定价依据、收费主体、监督电话等；
（二）维护停车场内车辆停放和行驶秩序，保持标志标线清晰和环境清洁卫生；
（三）在消防救援机构、城市管理及执法机构指导下，建立健全安防制度和措施，加强停放车辆动态巡检，保障停放车辆安全；
（四）按照公示标准收费并出具有效凭据；
（五）无正当理由不得拒绝车辆停放；
（六）法律法规和相关技术标准、规范规定的其他要求。
分项义务 · 「公共停车场、向社会提供停车服务的专用停车场的经营管理者，应当遵循下列规定：」
-/
def check_be880f346a46_25 := review .obligation 6
theorem rule_be880f346a46_25 (xs : List Item) :
    check_be880f346a46_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be880f346a46_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be880f346a46_25 (List.replicate 6 .yes) = .clear := by decide
example : check_be880f346a46_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_be880f346a46_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文
第三十一条　停放车辆应当遵守下列规定：
（一）在允许的时间和区域，按照交通标志、标线有序停放车辆；
（二）不得损坏停车场设施设备；
（三）不得装载易燃、易爆、有毒、有害等危险品进入停车场；
（四）无充电需要的车辆不得占用配备有充电设施的车位，充电结束后的车辆应当及时腾挪车位；
（五）按规定缴纳停车服务费；
（六）无障碍停车位优先供肢体残疾人驾驶或者乘坐的机动车使用；
（七）法律法规的其他规定。
分项义务 · 「停放车辆应当遵守下列规定：」
-/
def check_be880f346a46_31 := review .obligation 7
theorem rule_be880f346a46_31 (xs : List Item) :
    check_be880f346a46_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_be880f346a46_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_be880f346a46_31 (List.replicate 7 .yes) = .clear := by decide
example : check_be880f346a46_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_be880f346a46_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文
第十三条　饲养犬只的个人应当具有完全民事行为能力。
个人办理养犬登记，应当提供下列材料：
（一）个人身份证明；
（二）房产证明或者房屋租赁合同；
（三）有效犬只免疫证；
（四）犬只站立正面及侧面全身彩色照片。
除前款规定外，饲养烈性犬的还应当提供安全措施说明。
分项义务 · 「个人办理养犬登记，应当提供下列材料：」
-/
def check_b8e19ce71264_13 := review .obligation 4
theorem rule_b8e19ce71264_13 (xs : List Item) :
    check_b8e19ce71264_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b8e19ce71264_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b8e19ce71264_13 (List.replicate 4 .yes) = .clear := by decide
example : check_b8e19ce71264_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_b8e19ce71264_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文
第二条　本条例适用于本市行政区域内城乡居民饮用水水源、供水设施、水质保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内城乡居民饮用水水源、供水设施、水质保护及其监督管理活动。」
-/
def domain_c4b1c1c3b9c8_2 : Domain := ⟨"宁夏回族自治区", "中卫市", "城乡居民饮用水水源、供水设施、水质保护及其监督管理活动", false⟩
def check_c4b1c1c3b9c8_2 := route domain_c4b1c1c3b9c8_2
theorem rule_c4b1c1c3b9c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c4b1c1c3b9c8_2 p c fact other = .included ↔ territory domain_c4b1c1c3b9c8_2 p c ∧
    fact domain_c4b1c1c3b9c8_2.subject = .yes ∧ (domain_c4b1c1c3b9c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c4b1c1c3b9c8_2 p c fact other
example : check_c4b1c1c3b9c8_2 "宁夏回族自治区" "中卫市" (fun _ => .yes) .no = .included := by decide
example : check_c4b1c1c3b9c8_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c4b1c1c3b9c8_2 "宁夏回族自治区" "中卫市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文
第二条　本市行政区域内的文明行为及其促进工作，适用本条例。
本条例所称文明行为，是指遵守法律，崇尚科学，爱护自然，尊重他人，践行中华优秀文明，符合公序良俗，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为及其促进工作，适用本条例。」
-/
def domain_3f5cbf1f075b_2 : Domain := ⟨"宁夏回族自治区", "中卫市", "的文明行为及其促进工作", false⟩
def check_3f5cbf1f075b_2 := route domain_3f5cbf1f075b_2
theorem rule_3f5cbf1f075b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f5cbf1f075b_2 p c fact other = .included ↔ territory domain_3f5cbf1f075b_2 p c ∧
    fact domain_3f5cbf1f075b_2.subject = .yes ∧ (domain_3f5cbf1f075b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f5cbf1f075b_2 p c fact other
example : check_3f5cbf1f075b_2 "宁夏回族自治区" "中卫市" (fun _ => .yes) .no = .included := by decide
example : check_3f5cbf1f075b_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f5cbf1f075b_2 "宁夏回族自治区" "中卫市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文
第二条　本条例适用于本市行政区域内清水河流域协同保护及其监督管理活动。
本条例所称清水河流域，是指清水河干流及其支流的集水区域。具体范围由市人民政府划定并向社会公布。
地域和事项 · 「本条例适用于本市行政区域内清水河流域协同保护及其监督管理活动。」
-/
def domain_0c516cd0c8c6_2 : Domain := ⟨"宁夏回族自治区", "中卫市", "清水河流域协同保护及其监督管理活动", false⟩
def check_0c516cd0c8c6_2 := route domain_0c516cd0c8c6_2
theorem rule_0c516cd0c8c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c516cd0c8c6_2 p c fact other = .included ↔ territory domain_0c516cd0c8c6_2 p c ∧
    fact domain_0c516cd0c8c6_2.subject = .yes ∧ (domain_0c516cd0c8c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c516cd0c8c6_2 p c fact other
example : check_0c516cd0c8c6_2 "宁夏回族自治区" "中卫市" (fun _ => .yes) .no = .included := by decide
example : check_0c516cd0c8c6_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c516cd0c8c6_2 "宁夏回族自治区" "中卫市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文
第二条　在本市行政区域内开展湿地保护、修复、利用及其管理活动的，适用本条例。
地域和事项 · 「在本市行政区域内开展湿地保护、修复、利用及其管理活动的，适用本条例。」
-/
def domain_cbccb66906a4_2 : Domain := ⟨"宁夏回族自治区", "中卫市", "开展湿地保护、修复、利用及其管理活动的", false⟩
def check_cbccb66906a4_2 := route domain_cbccb66906a4_2
theorem rule_cbccb66906a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbccb66906a4_2 p c fact other = .included ↔ territory domain_cbccb66906a4_2 p c ∧
    fact domain_cbccb66906a4_2.subject = .yes ∧ (domain_cbccb66906a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbccb66906a4_2 p c fact other
example : check_cbccb66906a4_2 "宁夏回族自治区" "中卫市" (fun _ => .yes) .no = .included := by decide
example : check_cbccb66906a4_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbccb66906a4_2 "宁夏回族自治区" "中卫市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
