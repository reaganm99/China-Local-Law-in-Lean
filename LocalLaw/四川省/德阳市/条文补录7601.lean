import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_bf0f55f0c6b3_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_bf0f55f0c6b3_5 (e : Evidence) :
    review check_bf0f55f0c6b3_5 e = .fulfilled ∨ review check_bf0f55f0c6b3_5 e = .exercised ∨
      review check_bf0f55f0c6b3_5 e = .prohibited ↔ occurred check_bf0f55f0c6b3_5 e :=
  event_iff check_bf0f55f0c6b3_5 e
example : tests check_bf0f55f0c6b3_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_bf0f55f0c6b3_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_bf0f55f0c6b3_7 (e : Evidence) :
    review check_bf0f55f0c6b3_7 e = .fulfilled ∨ review check_bf0f55f0c6b3_7 e = .exercised ∨
      review check_bf0f55f0c6b3_7 e = .prohibited ↔ occurred check_bf0f55f0c6b3_7 e :=
  event_iff check_bf0f55f0c6b3_7 e
example : tests check_bf0f55f0c6b3_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十一条（节选）　地方性法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_bf0f55f0c6b3_61 : Rule :=
  ⟨"地方性法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_bf0f55f0c6b3_61 (e : Evidence) :
    review check_bf0f55f0c6b3_61 e = .fulfilled ∨ review check_bf0f55f0c6b3_61 e = .exercised ∨
      review check_bf0f55f0c6b3_61 e = .prohibited ↔ occurred check_bf0f55f0c6b3_61 e :=
  event_iff check_bf0f55f0c6b3_61 e
example : tests check_bf0f55f0c6b3_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第九条（节选）　任何单位和个人不得干预市场主体依法自主决策，
禁止行为与对象同案核对
-/
def check_493a3e7989c6_9 : Rule :=
  ⟨"任何单位和个人", .ban, none, "干预", "市场主体依法自主决策"⟩
theorem rule_493a3e7989c6_9 (e : Evidence) :
    review check_493a3e7989c6_9 e = .fulfilled ∨ review check_493a3e7989c6_9 e = .exercised ∨
      review check_493a3e7989c6_9 e = .prohibited ↔ occurred check_493a3e7989c6_9 e :=
  event_iff check_493a3e7989c6_9 e
example : tests check_493a3e7989c6_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十九条（节选）　市和区（市、县）人民政府财政、工业和信息化、发展改革、市场监管等有关部门，应当严格执行涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。
正向行为及其限定核对
-/
def check_493a3e7989c6_19 : Rule :=
  ⟨"市和区（市、县）人民政府财政、工业和信息化、发展改革、市场监管等有关部门，", .duty, (some "严格"), "执行", "涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单"⟩
theorem rule_493a3e7989c6_19 (e : Evidence) :
    review check_493a3e7989c6_19 e = .fulfilled ∨ review check_493a3e7989c6_19 e = .exercised ∨
      review check_493a3e7989c6_19 e = .prohibited ↔ occurred check_493a3e7989c6_19 e :=
  event_iff check_493a3e7989c6_19 e
example : tests check_493a3e7989c6_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第六条（节选）　供水、供电、供气、邮政、通讯、有线电视、公共交通等服务单位应当保证经营服务范围内设备、设施的正常运行和使用安全，
正向行为及其限定核对
-/
def check_44fc5c5e9d0f_6 : Rule :=
  ⟨"供水、供电、供气、邮政、通讯、有线电视、公共交通等服务单位", .duty, none, "保证", "经营服务范围内设备、设施的正常运行和使用安全"⟩
theorem rule_44fc5c5e9d0f_6 (e : Evidence) :
    review check_44fc5c5e9d0f_6 e = .fulfilled ∨ review check_44fc5c5e9d0f_6 e = .exercised ∨
      review check_44fc5c5e9d0f_6 e = .prohibited ↔ occurred check_44fc5c5e9d0f_6 e :=
  event_iff check_44fc5c5e9d0f_6 e
example : tests check_44fc5c5e9d0f_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第七条（节选）　市、县（市、区）人民政府以及相关部门应当加强宣传教育，
正向行为及其限定核对
-/
def check_44fc5c5e9d0f_7 : Rule :=
  ⟨"市、县（市、区）人民政府以及相关部门", .duty, none, "加强", "宣传教育"⟩
theorem rule_44fc5c5e9d0f_7 (e : Evidence) :
    review check_44fc5c5e9d0f_7 e = .fulfilled ∨ review check_44fc5c5e9d0f_7 e = .exercised ∨
      review check_44fc5c5e9d0f_7 e = .prohibited ↔ occurred check_44fc5c5e9d0f_7 e :=
  event_iff check_44fc5c5e9d0f_7 e
example : tests check_44fc5c5e9d0f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十二条（节选）　设置户外广告、店招店牌应当符合城市容貌标准和技术规范要求，
正向行为及其限定核对
-/
def check_44fc5c5e9d0f_12 : Rule :=
  ⟨"设置户外广告、店招店牌", .duty, none, "符合", "城市容貌标准和技术规范要求"⟩
theorem rule_44fc5c5e9d0f_12 (e : Evidence) :
    review check_44fc5c5e9d0f_12 e = .fulfilled ∨ review check_44fc5c5e9d0f_12 e = .exercised ∨
      review check_44fc5c5e9d0f_12 e = .prohibited ↔ occurred check_44fc5c5e9d0f_12 e :=
  event_iff check_44fc5c5e9d0f_12 e
example : tests check_44fc5c5e9d0f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十二条（节选）　民用建筑的内墙外墙涂料应当使用水性涂料，
正向行为及其限定核对
-/
def check_2f28138581ab_32 : Rule :=
  ⟨"民用建筑的内墙外墙涂料", .duty, none, "使用", "水性涂料"⟩
theorem rule_2f28138581ab_32 (e : Evidence) :
    review check_2f28138581ab_32 e = .fulfilled ∨ review check_2f28138581ab_32 e = .exercised ∨
      review check_2f28138581ab_32 e = .prohibited ↔ occurred check_2f28138581ab_32 e :=
  event_iff check_2f28138581ab_32 e
example : tests check_2f28138581ab_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十九条（节选）　业主委员会任期届满的，根据业主共同决定，可以委托第三方机构对其进行财务审计，
可选行为及其限定核对
-/
def check_aaa98b92eee5_19 : Rule :=
  ⟨"业主委员会任期届满的，根据业主共同决定，", .option, none, "委托", "第三方机构对其进行财务审计"⟩
theorem rule_aaa98b92eee5_19 (e : Evidence) :
    review check_aaa98b92eee5_19 e = .fulfilled ∨ review check_aaa98b92eee5_19 e = .exercised ∨
      review check_aaa98b92eee5_19 e = .prohibited ↔ occurred check_aaa98b92eee5_19 e :=
  event_iff check_aaa98b92eee5_19 e
example : tests check_aaa98b92eee5_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
