import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十六条（节选）　下列事项的地方性法规，由常务委员会制定：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定其他可以由设区的市作规定。
连续编号分项核对·列举事项的分项归属
-/
def check_ef6133525b40_36 : Rule :=
  ⟨"下列事项的地方性法规，由常务委员会制定：", .candidate, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定其他可以由设区的市作规定"]⟩
theorem rule_ef6133525b40_36 (e : Evidence) :
    confirmed check_ef6133525b40_36 e = true ↔ e.sameCase = true ∧ e.common check_ef6133525b40_36.head = .yes ∧
      (∃ s ∈ check_ef6133525b40_36.items, matched check_ef6133525b40_36 e s = true) ∧
      (requiresAll check_ef6133525b40_36.mode = true → ∀ s ∈ check_ef6133525b40_36.items, accounted check_ef6133525b40_36 e s = true) :=
  confirmed_iff check_ef6133525b40_36 e
set_option maxRecDepth 4096 in
example : tests check_ef6133525b40_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第十五条（节选）　在文明经营方面，自觉遵守下列规定：（一）农贸市场管理人应当科学设置摊档、摊位，做到生熟分开、干湿分离，引导农贸市场经营者进行诚信经营、文明经营；（二）不得出售过期、变质、伪劣食品、药品；（三）维护消费者的合法权益，不得违规收集、使用、泄露消费者个人信息；（四）不使用高音广播喇叭或者采用其他持续反复发出高噪声的方法招揽顾客；（五）不违反规定摆摊设点、占道经营；（六）不违反规定排放油烟，不乱倒餐厨垃圾；（七）加强经营场所消防安全管理，不得在不符合消防技术标准要求的生产、储存、经营场所内居住；（八）其他经营文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_210403cce665_15 : Rule :=
  ⟨"在文明经营方面，自觉遵守下列规定：", .candidate, ["农贸市场管理人应当科学设置摊档、摊位，做到生熟分开、干湿分离，引导农贸市场经营者进行诚信经营、文明经营", "不得出售过期、变质、伪劣食品、药品", "维护消费者的合法权益，不得违规收集、使用、泄露消费者个人信息", "不使用高音广播喇叭或者采用其他持续反复发出高噪声的方法招揽顾客", "不违反规定摆摊设点、占道经营", "不违反规定排放油烟，不乱倒餐厨垃圾", "加强经营场所消防安全管理，不得在不符合消防技术标准要求的生产、储存、经营场所内居住", "其他经营文明行为规范"]⟩
theorem rule_210403cce665_15 (e : Evidence) :
    confirmed check_210403cce665_15 e = true ↔ e.sameCase = true ∧ e.common check_210403cce665_15.head = .yes ∧
      (∃ s ∈ check_210403cce665_15.items, matched check_210403cce665_15 e s = true) ∧
      (requiresAll check_210403cce665_15.mode = true → ∀ s ∈ check_210403cce665_15.items, accounted check_210403cce665_15 e s = true) :=
  confirmed_iff check_210403cce665_15 e
set_option maxRecDepth 4096 in
example : tests check_210403cce665_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十二条（节选）　倡导下列基本文明行为：（一）践行社会互助，关爱独居老人、孤儿、留守儿童、失独家庭、孕妇、残疾人、外来务工人员及其未成年子女等社会群体，争做“好心茂名”人；（二）采取绿色低碳健康的生活方式，不吸烟，不酗酒；（三）参与全民阅读和全民健身；（四）尊重自然、爱护自然，保护生态环境，革除滥食野生动物的陋习；（五）破除陋习，节俭办理年例、婚丧事宜，开展文明祭扫；（六）法律、法规倡导的其他文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_210403cce665_22 : Rule :=
  ⟨"倡导下列基本文明行为：", .candidate, ["践行社会互助，关爱独居老人、孤儿、留守儿童、失独家庭、孕妇、残疾人、外来务工人员及其未成年子女等社会群体，争做“好心茂名”人", "采取绿色低碳健康的生活方式，不吸烟，不酗酒", "参与全民阅读和全民健身", "尊重自然、爱护自然，保护生态环境，革除滥食野生动物的陋习", "破除陋习，节俭办理年例、婚丧事宜，开展文明祭扫", "法律、法规倡导的其他文明行为"]⟩
theorem rule_210403cce665_22 (e : Evidence) :
    confirmed check_210403cce665_22 e = true ↔ e.sameCase = true ∧ e.common check_210403cce665_22.head = .yes ∧
      (∃ s ∈ check_210403cce665_22.items, matched check_210403cce665_22 e s = true) ∧
      (requiresAll check_210403cce665_22.mode = true → ∀ s ∈ check_210403cce665_22.items, accounted check_210403cce665_22 e s = true) :=
  confirmed_iff check_210403cce665_22 e
set_option maxRecDepth 4096 in
example : tests check_210403cce665_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第三十五条（节选）　市、区（县级市）人民政府应当通过资金奖补等方式对以下对象进行激励：（一）粪污零排放的畜禽养殖产业园区、养殖场、养殖专业户；（二）利用畜禽养殖废弃物进行有机肥生产的畜禽养殖场和粪污处理利用企业；（三）从事病死畜禽无害化处理的企业。
连续编号分项核对·列举事项的分项归属
-/
def check_4f70fd66c3ac_35 : Rule :=
  ⟨"市、区（县级市）人民政府应当通过资金奖补等方式对以下对象进行激励：", .candidate, ["粪污零排放的畜禽养殖产业园区、养殖场、养殖专业户", "利用畜禽养殖废弃物进行有机肥生产的畜禽养殖场和粪污处理利用企业", "从事病死畜禽无害化处理的企业"]⟩
theorem rule_4f70fd66c3ac_35 (e : Evidence) :
    confirmed check_4f70fd66c3ac_35 e = true ↔ e.sameCase = true ∧ e.common check_4f70fd66c3ac_35.head = .yes ∧
      (∃ s ∈ check_4f70fd66c3ac_35.items, matched check_4f70fd66c3ac_35 e s = true) ∧
      (requiresAll check_4f70fd66c3ac_35.mode = true → ∀ s ∈ check_4f70fd66c3ac_35.items, accounted check_4f70fd66c3ac_35 e s = true) :=
  confirmed_iff check_4f70fd66c3ac_35 e
set_option maxRecDepth 4096 in
example : tests check_4f70fd66c3ac_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
