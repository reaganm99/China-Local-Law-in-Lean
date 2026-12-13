import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十八条（节选）　对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：（一）违反《中华人民共和国立法法》等有关法律关于立法权限的规定；（二）违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变；（三）与法律法规的规定相抵触；（四）与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定；（五）与上级或者市人大及其常委会的决议、决定相违背；（六）具有司法解释性质；（七）超越权限，减损公民、法人和其他组织权利，或者增加其义务；（八）超越权限，违法设定国家机关职责；（九）违背法定程序；（十）其他违背法律、法规规定的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_f87f02e04862_18 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：", .candidate, ["违反《中华人民共和国立法法》等有关法律关于立法权限的规定", "违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变", "与法律法规的规定相抵触", "与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定", "与上级或者市人大及其常委会的决议、决定相违背", "具有司法解释性质", "超越权限，减损公民、法人和其他组织权利，或者增加其义务", "超越权限，违法设定国家机关职责", "违背法定程序", "其他违背法律、法规规定的情形"]⟩
theorem rule_f87f02e04862_18 (e : Evidence) :
    confirmed check_f87f02e04862_18 e = true ↔ e.sameCase = true ∧ e.common check_f87f02e04862_18.head = .yes ∧
      (∃ s ∈ check_f87f02e04862_18.items, matched check_f87f02e04862_18 e s = true) ∧
      (requiresAll check_f87f02e04862_18.mode = true → ∀ s ∈ check_f87f02e04862_18.items, accounted check_f87f02e04862_18 e s = true) :=
  confirmed_iff check_f87f02e04862_18 e
set_option maxRecDepth 4096 in
example : tests check_f87f02e04862_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十六条（节选）　城镇裸露地面应当由下列单位或个人采取绿化、硬化或者透水铺装等方法防治扬尘污染：（一）机关、企业、事业单位或者其他生产经营者所属区域，由使用单位负责；（二）居住区内的，由全体业主或业主大会委托物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地的，由土地储备管理机构负责；（五）闲置土地的，由土地所有权人或者使用权人负责；（六）其他区域的，由所在地镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0af3265117b0_36 : Rule :=
  ⟨"城镇裸露地面应当由下列单位或个人采取绿化、硬化或者透水铺装等方法防治扬尘污染：", .candidate, ["机关、企业、事业单位或者其他生产经营者所属区域，由使用单位负责", "居住区内的，由全体业主或业主大会委托物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地的，由土地储备管理机构负责", "闲置土地的，由土地所有权人或者使用权人负责", "其他区域的，由所在地镇人民政府、街道办事处负责"]⟩
theorem rule_0af3265117b0_36 (e : Evidence) :
    confirmed check_0af3265117b0_36 e = true ↔ e.sameCase = true ∧ e.common check_0af3265117b0_36.head = .yes ∧
      (∃ s ∈ check_0af3265117b0_36.items, matched check_0af3265117b0_36 e s = true) ∧
      (requiresAll check_0af3265117b0_36.mode = true → ∀ s ∈ check_0af3265117b0_36.items, accounted check_0af3265117b0_36 e s = true) :=
  confirmed_iff check_0af3265117b0_36 e
set_option maxRecDepth 4096 in
example : tests check_0af3265117b0_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
