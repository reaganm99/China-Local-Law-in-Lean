import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第十三条（节选）　裸露地面应当绿化，不具备绿化条件的，应当硬化、透水铺装或者覆盖，其责任人按照下列规定确定：（一）机关、团体、部队、企业事业单位范围内的，由所在单位负责；（二）居住区范围内的，由物业服务人负责；没有物业服务人的，由所在地乡镇人民政府、街道办事处负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地范围内的，由土地储备管理机构负责；（五）空闲土地范围内的，由土地使用权人负责；其他区域内的，由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_48f6f62d7d98_13 : Rule :=
  ⟨"裸露地面应当绿化，不具备绿化条件的，应当硬化、透水铺装或者覆盖，其责任人按照下列规定确定：", .candidate, ["机关、团体、部队、企业事业单位范围内的，由所在单位负责", "居住区范围内的，由物业服务人负责；没有物业服务人的，由所在地乡镇人民政府、街道办事处负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地范围内的，由土地储备管理机构负责", "空闲土地范围内的，由土地使用权人负责；其他区域内的，由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_48f6f62d7d98_13 (e : Evidence) :
    confirmed check_48f6f62d7d98_13 e = true ↔ e.sameCase = true ∧ e.common check_48f6f62d7d98_13.head = .yes ∧
      (∃ s ∈ check_48f6f62d7d98_13.items, matched check_48f6f62d7d98_13 e s = true) ∧
      (requiresAll check_48f6f62d7d98_13.mode = true → ∀ s ∈ check_48f6f62d7d98_13.items, accounted check_48f6f62d7d98_13 e s = true) :=
  confirmed_iff check_48f6f62d7d98_13 e
set_option maxRecDepth 4096 in
example : tests check_48f6f62d7d98_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十一条（节选）　在维护经营文明方面，自觉遵守下列行为规范：（一）公平竞争，合理定价，明码标价，不强买强卖、缺斤短两；（二）礼貌待客、诚信经营，不作虚假或者引人误解的宣传、推销；（三）未经消费者同意，不收集、使用或者泄露消费者个人信息；（四）不占道经营，不乱摆乱卖，不恶意竞争，不随意张贴悬挂宣传品，不使用高音喇叭或者以其他发出高噪音的方式招揽顾客和推广宣传；履行市容和环境卫生管理责任，保持生产经营场所内外整洁；（五）不生产、销售不利于身心健康的产品，不向老年人虚假宣传、恶意兜售保健产品、养老服务；（六）其他经营文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_43dc1652ebf3_11 : Rule :=
  ⟨"在维护经营文明方面，自觉遵守下列行为规范：", .candidate, ["公平竞争，合理定价，明码标价，不强买强卖、缺斤短两", "礼貌待客、诚信经营，不作虚假或者引人误解的宣传、推销", "未经消费者同意，不收集、使用或者泄露消费者个人信息", "不占道经营，不乱摆乱卖，不恶意竞争，不随意张贴悬挂宣传品，不使用高音喇叭或者以其他发出高噪音的方式招揽顾客和推广宣传；履行市容和环境卫生管理责任，保持生产经营场所内外整洁", "不生产、销售不利于身心健康的产品，不向老年人虚假宣传、恶意兜售保健产品、养老服务", "其他经营文明行为规范"]⟩
theorem rule_43dc1652ebf3_11 (e : Evidence) :
    confirmed check_43dc1652ebf3_11 e = true ↔ e.sameCase = true ∧ e.common check_43dc1652ebf3_11.head = .yes ∧
      (∃ s ∈ check_43dc1652ebf3_11.items, matched check_43dc1652ebf3_11 e s = true) ∧
      (requiresAll check_43dc1652ebf3_11.mode = true → ∀ s ∈ check_43dc1652ebf3_11.items, accounted check_43dc1652ebf3_11 e s = true) :=
  confirmed_iff check_43dc1652ebf3_11 e
set_option maxRecDepth 4096 in
example : tests check_43dc1652ebf3_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十三条（节选）　在维护校园文明方面，自觉遵守下列行为规范：（一）维护文明和谐校园环境，爱护教育教学设施，树立尊师重教的良好社会风尚；（二）学校应当加强师德师风建设，深化文明校园创建，培育健康向上的校园文化；（三）教育工作者应当践行立德树人根本任务，遵守职业行为准则，尊重学生人格尊严，关注学生身心健康，培养学生文明行为习惯；（四）学生应当遵守学生守则，学习践行文明礼仪礼节，尊重教师，友爱同学，抵制校园欺凌；勤俭节约，不互相攀比；不沉迷手机及网络游戏；（五）家庭和社会应当关爱学生成长，关心支持教育，不实施扰乱教育教学秩序和危害师生人身安全的行为；（六）其他校园文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_43dc1652ebf3_13 : Rule :=
  ⟨"在维护校园文明方面，自觉遵守下列行为规范：", .candidate, ["维护文明和谐校园环境，爱护教育教学设施，树立尊师重教的良好社会风尚", "学校应当加强师德师风建设，深化文明校园创建，培育健康向上的校园文化", "教育工作者应当践行立德树人根本任务，遵守职业行为准则，尊重学生人格尊严，关注学生身心健康，培养学生文明行为习惯", "学生应当遵守学生守则，学习践行文明礼仪礼节，尊重教师，友爱同学，抵制校园欺凌；勤俭节约，不互相攀比；不沉迷手机及网络游戏", "家庭和社会应当关爱学生成长，关心支持教育，不实施扰乱教育教学秩序和危害师生人身安全的行为", "其他校园文明行为规范"]⟩
theorem rule_43dc1652ebf3_13 (e : Evidence) :
    confirmed check_43dc1652ebf3_13 e = true ↔ e.sameCase = true ∧ e.common check_43dc1652ebf3_13.head = .yes ∧
      (∃ s ∈ check_43dc1652ebf3_13.items, matched check_43dc1652ebf3_13 e s = true) ∧
      (requiresAll check_43dc1652ebf3_13.mode = true → ∀ s ∈ check_43dc1652ebf3_13.items, accounted check_43dc1652ebf3_13 e s = true) :=
  confirmed_iff check_43dc1652ebf3_13 e
set_option maxRecDepth 4096 in
example : tests check_43dc1652ebf3_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十五条（节选）　在培养良好家风方面，自觉遵守下列文明行为规范：（一）珍爱家庭、重视家教、培养家风；（二）夫妻互相忠实，互敬互爱；关心亲友，勤俭持家；（三）尊敬长辈，履行赡养义务，对老人多理解、多关爱、多探望、多陪伴；（四）关心关爱未成年人身心健康，多陪伴、多沟通、多鼓励；（五）家庭成员平等相待，相互尊重，彼此关心；（六）其他家庭文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_43dc1652ebf3_15 : Rule :=
  ⟨"在培养良好家风方面，自觉遵守下列文明行为规范：", .candidate, ["珍爱家庭、重视家教、培养家风", "夫妻互相忠实，互敬互爱；关心亲友，勤俭持家", "尊敬长辈，履行赡养义务，对老人多理解、多关爱、多探望、多陪伴", "关心关爱未成年人身心健康，多陪伴、多沟通、多鼓励", "家庭成员平等相待，相互尊重，彼此关心", "其他家庭文明行为规范"]⟩
theorem rule_43dc1652ebf3_15 (e : Evidence) :
    confirmed check_43dc1652ebf3_15 e = true ↔ e.sameCase = true ∧ e.common check_43dc1652ebf3_15.head = .yes ∧
      (∃ s ∈ check_43dc1652ebf3_15.items, matched check_43dc1652ebf3_15 e s = true) ∧
      (requiresAll check_43dc1652ebf3_15.mode = true → ∀ s ∈ check_43dc1652ebf3_15.items, accounted check_43dc1652ebf3_15 e s = true) :=
  confirmed_iff check_43dc1652ebf3_15 e
set_option maxRecDepth 4096 in
example : tests check_43dc1652ebf3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
