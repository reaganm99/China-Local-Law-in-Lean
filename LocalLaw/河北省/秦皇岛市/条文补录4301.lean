import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十四条（节选）　任何单位和个人不得有下列损害城市绿化的行为：（一）侵占绿地或者擅自改变其用途；（二）在绿地内驾驶、骑行或者停放车辆；（三）在绿地内摆设摊点、销售商品；（四）向绿地内抛撒杂物、攀摘公共树木的枝叶花果、践踏绿地；（五）擅自砍伐、迁移城市树木，将公共花草占为己有；（六）盗窃、损毁绿化设施；（七）法律、法规规定的其他损害城市绿化的行为。
逐项禁令核对
-/
def check_8187ee855d7d_34 : Rule := ⟨.prohibition, "任何单位和个人不得有下列损害城市绿化的行为：", ["侵占绿地或者擅自改变其用途", "在绿地内驾驶、骑行或者停放车辆", "在绿地内摆设摊点、销售商品", "向绿地内抛撒杂物、攀摘公共树木的枝叶花果、践踏绿地", "擅自砍伐、迁移城市树木，将公共花草占为己有", "盗窃、损毁绿化设施", "法律、法规规定的其他损害城市绿化的行为"]⟩
theorem rule_8187ee855d7d_34 (e : Evidence) (k : Nat) (s : String) (h : check_8187ee855d7d_34.items[k]? = some s) :
    (review check_8187ee855d7d_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8187ee855d7d_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8187ee855d7d_34 e k s h, applicable check_8187ee855d7d_34 e k s h⟩
example : probes check_8187ee855d7d_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十四条（节选）　市、县（区）人民政府应当提供经费保障，科学规划、合理布局、规范设置下列公共设施：（一）公共交通场站、交通标志标线、电子监控等交通设施；（二）过街天桥、地下通道、城市照明、停车泊位、雨污分流和污水排放系统等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）公共厕所、垃圾分类投放箱、垃圾中转站等环境卫生设施；（五）图书馆、博物馆、美术馆、体育场馆、妇女儿童活动中心等公共文化设施；（六）公益广告栏、文明行为指引标识等宣传设施；（七）自动体外除颤器等急救设施；（八）母婴室、第三卫生间等便民设施；（九）学雷锋志愿服务站等志愿服务设施；（十）其他与文明行为促进有关的公共设施。
逐项履行核对
-/
def check_c340d8a07de7_24 : Rule := ⟨.duty, "市、县（区）人民政府应当提供经费保障，科学规划、合理布局、规范设置下列公共设施：", ["公共交通场站、交通标志标线、电子监控等交通设施", "过街天桥、地下通道、城市照明、停车泊位、雨污分流和污水排放系统等市政设施", "盲道、坡道、电梯等无障碍设施", "公共厕所、垃圾分类投放箱、垃圾中转站等环境卫生设施", "图书馆、博物馆、美术馆、体育场馆、妇女儿童活动中心等公共文化设施", "公益广告栏、文明行为指引标识等宣传设施", "自动体外除颤器等急救设施", "母婴室、第三卫生间等便民设施", "学雷锋志愿服务站等志愿服务设施", "其他与文明行为促进有关的公共设施"]⟩
theorem rule_c340d8a07de7_24 (e : Evidence) (k : Nat) (s : String) (h : check_c340d8a07de7_24.items[k]? = some s) :
    (review check_c340d8a07de7_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c340d8a07de7_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c340d8a07de7_24 e k s h, applicable check_c340d8a07de7_24 e k s h⟩
example : probes check_c340d8a07de7_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十九条（节选）　旅行社不得有下列欺骗、强制旅游购物行为：（一）安排的购物场所属于非法营业或者未向社会公众开放的；（二）知道或者应当知道安排的购物场所的经营者有以假充真、以次充好等严重损害旅游者权益记录的；（三）以恐吓等方式强迫旅游者购物的；（四）法律、法规规定的其他欺骗、强制旅游购物行为。
逐项禁令核对
-/
def check_c815a808ddc9_39 : Rule := ⟨.prohibition, "旅行社不得有下列欺骗、强制旅游购物行为：", ["安排的购物场所属于非法营业或者未向社会公众开放的", "知道或者应当知道安排的购物场所的经营者有以假充真、以次充好等严重损害旅游者权益记录的", "以恐吓等方式强迫旅游者购物的", "法律、法规规定的其他欺骗、强制旅游购物行为"]⟩
theorem rule_c815a808ddc9_39 (e : Evidence) (k : Nat) (s : String) (h : check_c815a808ddc9_39.items[k]? = some s) :
    (review check_c815a808ddc9_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c815a808ddc9_39 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c815a808ddc9_39 e k s h, applicable check_c815a808ddc9_39 e k s h⟩
example : probes check_c815a808ddc9_39 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十九条（节选）　禁止在长城上从事下列活动：（一）刻划、涂污、张贴、书写广告等；（二）放养牲畜；（三）野炊、野营；（四）取土、取砖（石）或者种植作物；（五）架设、安装与长城保护无关或者可能对长城造成损坏的设施、设备及标志物；（六）驾驶交通工具，或者利用交通工具等跨越长城；（七）展示可能损坏长城的器物；（八）有组织地在未辟为参观游览区的长城段落举行活动；（九）《中华人民共和国文物保护法》《长城保护条例》等法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_c9e49466a76d_19 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["刻划、涂污、张贴、书写广告等", "放养牲畜", "野炊、野营", "取土、取砖（石）或者种植作物", "架设、安装与长城保护无关或者可能对长城造成损坏的设施、设备及标志物", "驾驶交通工具，或者利用交通工具等跨越长城", "展示可能损坏长城的器物", "有组织地在未辟为参观游览区的长城段落举行活动", "《中华人民共和国文物保护法》《长城保护条例》等法律、法规禁止的其他活动"]⟩
theorem rule_c9e49466a76d_19 (e : Evidence) (k : Nat) (s : String) (h : check_c9e49466a76d_19.items[k]? = some s) :
    (review check_c9e49466a76d_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c9e49466a76d_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c9e49466a76d_19 e k s h, applicable check_c9e49466a76d_19 e k s h⟩
example : probes check_c9e49466a76d_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
