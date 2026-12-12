import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十九条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_797c8ad1598d_39 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_797c8ad1598d_39 (e : Evidence) :
    review check_797c8ad1598d_39 e = .matched ↔ backed check_797c8ad1598d_39 e :=
  matched_iff check_797c8ad1598d_39 e
example : tests check_797c8ad1598d_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十五条（节选）　海洋开发建设单位、施工单位应当落实安全生产主体责任，
同一记录办理事项核对
-/
def check_2e3bed6c48d0_35 : Rule :=
  ⟨"海洋开发建设单位、施工单位应当", false, .actImplement, "安全生产主体责任"⟩
theorem rule_2e3bed6c48d0_35 (e : Evidence) :
    review check_2e3bed6c48d0_35 e = .matched ↔ backed check_2e3bed6c48d0_35 e :=
  matched_iff check_2e3bed6c48d0_35 e
example : tests check_2e3bed6c48d0_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十一条（节选）　编制湿地保护规划应当开展调查研究，
同一记录办理事项核对
-/
def check_68bcc2768834_11 : Rule :=
  ⟨"编制湿地保护规划应当", false, .actCarryOut, "调查研究"⟩
theorem rule_68bcc2768834_11 (e : Evidence) :
    review check_68bcc2768834_11 e = .matched ↔ backed check_68bcc2768834_11 e :=
  matched_iff check_68bcc2768834_11 e
example : tests check_68bcc2768834_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第二十三条（节选）　农贸市场开办者或者经营者应当遵守市场环境卫生规定，
同一记录办理事项核对
-/
def check_43baf589ed49_23 : Rule :=
  ⟨"农贸市场开办者或者经营者应当", false, .actObserve, "市场环境卫生规定"⟩
theorem rule_43baf589ed49_23 (e : Evidence) :
    review check_43baf589ed49_23 e = .matched ↔ backed check_43baf589ed49_23 e :=
  matched_iff check_43baf589ed49_23 e
example : tests check_43baf589ed49_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十三条（节选）　餐饮服务经营者、单位食堂应当设置提示牌，
同一记录办理事项核对
-/
def check_6c99f1471f73_13 : Rule :=
  ⟨"餐饮服务经营者、单位食堂应当", false, .actSetUp, "提示牌"⟩
theorem rule_6c99f1471f73_13 (e : Evidence) :
    review check_6c99f1471f73_13 e = .matched ↔ backed check_6c99f1471f73_13 e :=
  matched_iff check_6c99f1471f73_13 e
example : tests check_6c99f1471f73_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十条（节选）　县（区）生活垃圾分类管理主管部门应当组织对辖区内生活垃圾进行收集、运输和处理，
同一记录办理事项核对
-/
def check_6c99f1471f73_20 : Rule :=
  ⟨"县（区）生活垃圾分类管理主管部门应当", false, .actOrganize, "对辖区内生活垃圾进行收集、运输和处理"⟩
theorem rule_6c99f1471f73_20 (e : Evidence) :
    review check_6c99f1471f73_20 e = .matched ↔ backed check_6c99f1471f73_20 e :=
  matched_iff check_6c99f1471f73_20 e
example : tests check_6c99f1471f73_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十九条（节选）　新闻媒体应当开展生活垃圾分类管理法律、法规和生活垃圾分类知识的公益宣传，
同一记录办理事项核对
-/
def check_6c99f1471f73_29 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "生活垃圾分类管理法律、法规和生活垃圾分类知识的公益宣传"⟩
theorem rule_6c99f1471f73_29 (e : Evidence) :
    review check_6c99f1471f73_29 e = .matched ↔ backed check_6c99f1471f73_29 e :=
  matched_iff check_6c99f1471f73_29 e
example : tests check_6c99f1471f73_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十五条（节选）　纳入取水许可管理的用水单位按国家、省规定缴纳水资源税，用水量超过计划的部分应当缴纳超计划水资源税。
同一记录办理事项核对
-/
def check_106482520aac_15 : Rule :=
  ⟨"纳入取水许可管理的用水单位按国家、省规定缴纳水资源税，用水量超过计划的部分应当", false, .actPay, "超计划水资源税"⟩
theorem rule_106482520aac_15 (e : Evidence) :
    review check_106482520aac_15 e = .matched ↔ backed check_106482520aac_15 e :=
  matched_iff check_106482520aac_15 e
example : tests check_106482520aac_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十六条（节选）　使用城市公共供水管网供水且纳入计划管理的非居民用水单位，用水量超过计划的部分应当缴纳超定额（计划）用水累进加价水费。
同一记录办理事项核对
-/
def check_106482520aac_16 : Rule :=
  ⟨"使用城市公共供水管网供水且纳入计划管理的非居民用水单位，用水量超过计划的部分应当", false, .actPay, "超定额（计划）用水累进加价水费"⟩
theorem rule_106482520aac_16 (e : Evidence) :
    review check_106482520aac_16 e = .matched ↔ backed check_106482520aac_16 e :=
  matched_iff check_106482520aac_16 e
example : tests check_106482520aac_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十一条（节选）　油气、盐矿、地热等矿业生产应当实施绿色开采和绿色加工，
同一记录办理事项核对
-/
def check_5658314f30bb_31 : Rule :=
  ⟨"油气、盐矿、地热等矿业生产应当", false, .actApply, "绿色开采和绿色加工"⟩
theorem rule_5658314f30bb_31 (e : Evidence) :
    review check_5658314f30bb_31 e = .matched ↔ backed check_5658314f30bb_31 e :=
  matched_iff check_5658314f30bb_31 e
example : tests check_5658314f30bb_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
