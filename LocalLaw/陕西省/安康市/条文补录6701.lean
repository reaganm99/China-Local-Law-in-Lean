import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第七条（节选）　报刊、广播、电视、网络等新闻媒体应当开展12345热线工作以及相关法律法规的宣传普及，
同一记录办理事项核对
-/
def check_59eb8441898c_7 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体应当", false, .actCarryOut, "12345热线工作以及相关法律法规的宣传普及"⟩
theorem rule_59eb8441898c_7 (e : Evidence) :
    review check_59eb8441898c_7 e = .matched ↔ backed check_59eb8441898c_7 e :=
  matched_iff check_59eb8441898c_7 e
example : tests check_59eb8441898c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十四条（节选）　服务对象应当遵守法律法规和社会公德，
同一记录办理事项核对
-/
def check_59eb8441898c_14 : Rule :=
  ⟨"服务对象应当", false, .actObserve, "法律法规和社会公德"⟩
theorem rule_59eb8441898c_14 (e : Evidence) :
    review check_59eb8441898c_14 e = .matched ↔ backed check_59eb8441898c_14 e :=
  matched_iff check_59eb8441898c_14 e
example : tests check_59eb8441898c_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第五条（节选）　化龙山保护区管理机构或者其行政主管部门可以接受国内外组织和个人的捐赠，
同一记录可选事项核对
-/
def check_bc198767c740_5 : Rule :=
  ⟨"化龙山保护区管理机构或者其行政主管部门可以", true, .actUndergo, "国内外组织和个人的捐赠"⟩
theorem rule_bc198767c740_5 (e : Evidence) :
    review check_bc198767c740_5 e = .matched ↔ backed check_bc198767c740_5 e :=
  matched_iff check_bc198767c740_5 e
example : tests check_bc198767c740_5 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_3ecba978946f_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_3ecba978946f_4 (e : Evidence) :
    review check_3ecba978946f_4 e = .matched ↔ backed check_3ecba978946f_4 e :=
  matched_iff check_3ecba978946f_4 e
example : tests check_3ecba978946f_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_3ecba978946f_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_3ecba978946f_10 (e : Evidence) :
    review check_3ecba978946f_10 e = .matched ↔ backed check_3ecba978946f_10 e :=
  matched_iff check_3ecba978946f_10 e
example : tests check_3ecba978946f_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第三十条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_3ecba978946f_30 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_3ecba978946f_30 (e : Evidence) :
    review check_3ecba978946f_30 e = .matched ↔ backed check_3ecba978946f_30 e :=
  matched_iff check_3ecba978946f_30 e
example : tests check_3ecba978946f_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十二条（节选）　尚未实现雨水、污水分流的区域，市、县（市、区）人民政府应当制定改造计划，
同一记录办理事项核对
-/
def check_9aef9bf942a0_12 : Rule :=
  ⟨"尚未实现雨水、污水分流的区域，市、县（市、区）人民政府应当", false, .actMake, "改造计划"⟩
theorem rule_9aef9bf942a0_12 (e : Evidence) :
    review check_9aef9bf942a0_12 e = .matched ↔ backed check_9aef9bf942a0_12 e :=
  matched_iff check_9aef9bf942a0_12 e
example : tests check_9aef9bf942a0_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第三十五条（节选）　机动车驾驶人使用道路停车泊位时应当遵守停放时段要求，
同一记录办理事项核对
-/
def check_70263bde4585_35 : Rule :=
  ⟨"机动车驾驶人使用道路停车泊位时应当", false, .actObserve, "停放时段要求"⟩
theorem rule_70263bde4585_35 (e : Evidence) :
    review check_70263bde4585_35 e = .matched ↔ backed check_70263bde4585_35 e :=
  matched_iff check_70263bde4585_35 e
example : tests check_70263bde4585_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三条（节选）　生态文明建设应当遵循人不负青山、青山定不负人的科学论断，
同一记录办理事项核对
-/
def check_5d7e0c0b3893_3 : Rule :=
  ⟨"生态文明建设应当", false, .actFollow, "人不负青山、青山定不负人的科学论断"⟩
theorem rule_5d7e0c0b3893_3 (e : Evidence) :
    review check_5d7e0c0b3893_3 e = .matched ↔ backed check_5d7e0c0b3893_3 e :=
  matched_iff check_5d7e0c0b3893_3 e
example : tests check_5d7e0c0b3893_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十九条（节选）　市、县（市、区）、镇人民政府应当健全河湖长制，
同一记录办理事项核对
-/
def check_5d7e0c0b3893_19 : Rule :=
  ⟨"市、县（市、区）、镇人民政府应当", false, .actStrengthen, "河湖长制"⟩
theorem rule_5d7e0c0b3893_19 (e : Evidence) :
    review check_5d7e0c0b3893_19 e = .matched ↔ backed check_5d7e0c0b3893_19 e :=
  matched_iff check_5d7e0c0b3893_19 e
example : tests check_5d7e0c0b3893_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十六条（节选）　旅游者进入旅游目的地，应当遵守安全、环保、卫生等有关法律、法规和文明旅游公约，
同一记录办理事项核对
-/
def check_4bfbf97d6eb8_36 : Rule :=
  ⟨"旅游者进入旅游目的地，应当", false, .actObserve, "安全、环保、卫生等有关法律、法规和文明旅游公约"⟩
theorem rule_4bfbf97d6eb8_36 (e : Evidence) :
    review check_4bfbf97d6eb8_36 e = .matched ↔ backed check_4bfbf97d6eb8_36 e :=
  matched_iff check_4bfbf97d6eb8_36 e
example : tests check_4bfbf97d6eb8_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
