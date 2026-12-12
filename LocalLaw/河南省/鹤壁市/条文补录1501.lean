import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十八条（节选）　鼓励、支持建立保存和展示传统历史文化的实体场所。
鼓励与支持事项
-/
def check_dae0d98ef92d_18 : Rule := ⟨.both, "", none, "建立保存和展示传统历史文化的实体场所"⟩
theorem rule_dae0d98ef92d_18 (e : Evidence) (c : Claim) :
    review check_dae0d98ef92d_18 e c = .matchesText ↔ applies check_dae0d98ef92d_18 e c :=
  matches_iff check_dae0d98ef92d_18 e c
example : tests check_dae0d98ef92d_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十九条（节选）　鼓励、支持社会资本参与乡村旅游、文化创意、民宿餐饮等传统村落的相关产业。
鼓励与支持事项
-/
def check_dae0d98ef92d_19 : Rule := ⟨.both, "", none, "社会资本参与乡村旅游、文化创意、民宿餐饮等传统村落的相关产业"⟩
theorem rule_dae0d98ef92d_19 (e : Evidence) (c : Claim) :
    review check_dae0d98ef92d_19 e c = .matchesText ↔ applies check_dae0d98ef92d_19 e c :=
  matches_iff check_dae0d98ef92d_19 e c
example : tests check_dae0d98ef92d_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第二十条（节选）　鼓励和支持社区公园、游园等设置相应的便民服务设施。
鼓励与支持事项
-/
def check_5c0c15245c16_20 : Rule := ⟨.both, "", none, "社区公园、游园等设置相应的便民服务设施"⟩
theorem rule_5c0c15245c16_20 (e : Evidence) (c : Claim) :
    review check_5c0c15245c16_20 e c = .matchesText ↔ applies check_5c0c15245c16_20 e c :=
  matches_iff check_5c0c15245c16_20 e c
example : tests check_5c0c15245c16_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十条（节选）　鼓励村（居）民合理利用菜园、果园、花园等就地消纳生活污水。
鼓励事项
-/
def check_7695cffe7983_20 : Rule := ⟨.encourage, "", none, "村（居）民合理利用菜园、果园、花园等就地消纳生活污水"⟩
theorem rule_7695cffe7983_20 (e : Evidence) (c : Claim) :
    review check_7695cffe7983_20 e c = .matchesText ↔ applies check_7695cffe7983_20 e c :=
  matches_iff check_7695cffe7983_20 e c
example : tests check_7695cffe7983_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第四条（节选）　鼓励和支持社会资本参与大气污染防治。
鼓励与支持事项
-/
def check_1b642e31db52_4 : Rule := ⟨.both, "", none, "社会资本参与大气污染防治"⟩
theorem rule_1b642e31db52_4 (e : Evidence) (c : Claim) :
    review check_1b642e31db52_4 e c = .matchesText ↔ applies check_1b642e31db52_4 e c :=
  matches_iff check_1b642e31db52_4 e c
example : tests check_1b642e31db52_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十六条（节选）　鼓励公民购买、使用新能源或者清洁能源机动车。
鼓励事项
-/
def check_1b642e31db52_26 : Rule := ⟨.encourage, "", none, "公民购买、使用新能源或者清洁能源机动车"⟩
theorem rule_1b642e31db52_26 (e : Evidence) (c : Claim) :
    review check_1b642e31db52_26 e c = .matchesText ↔ applies check_1b642e31db52_26 e c :=
  matches_iff check_1b642e31db52_26 e c
example : tests check_1b642e31db52_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第九条（节选）　支持专业组织、机构运营管理综合养老服务中心、社区养老服务中心和农村幸福院。
支持事项
-/
def check_cf4b205d10d3_9 : Rule := ⟨.support, "", none, "专业组织、机构运营管理综合养老服务中心、社区养老服务中心和农村幸福院"⟩
theorem rule_cf4b205d10d3_9 (e : Evidence) (c : Claim) :
    review check_cf4b205d10d3_9 e c = .matchesText ↔ applies check_cf4b205d10d3_9 e c :=
  matches_iff check_cf4b205d10d3_9 e c
example : tests check_cf4b205d10d3_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十四条（节选）　支持社会力量设立医养结合机构。
支持事项
-/
def check_cf4b205d10d3_14 : Rule := ⟨.support, "", none, "社会力量设立医养结合机构"⟩
theorem rule_cf4b205d10d3_14 (e : Evidence) (c : Claim) :
    review check_cf4b205d10d3_14 e c = .matchesText ↔ applies check_cf4b205d10d3_14 e c :=
  matches_iff check_cf4b205d10d3_14 e c
example : tests check_cf4b205d10d3_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十五条（节选）　支持有条件的医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务。
支持事项
-/
def check_cf4b205d10d3_15 : Rule := ⟨.support, "", some "有条件的", "医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务"⟩
theorem rule_cf4b205d10d3_15 (e : Evidence) (c : Claim) :
    review check_cf4b205d10d3_15 e c = .matchesText ↔ applies check_cf4b205d10d3_15 e c :=
  matches_iff check_cf4b205d10d3_15 e c
example : tests check_cf4b205d10d3_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十六条（节选）　鼓励和支持社会力量利用本地生态、旅游等资源为有需求的老年人提供生态疗养、休闲养生、康复疗养等康养服务。
鼓励与支持事项
-/
def check_cf4b205d10d3_16 : Rule := ⟨.both, "", none, "社会力量利用本地生态、旅游等资源为有需求的老年人提供生态疗养、休闲养生、康复疗养等康养服务"⟩
theorem rule_cf4b205d10d3_16 (e : Evidence) (c : Claim) :
    review check_cf4b205d10d3_16 e c = .matchesText ↔ applies check_cf4b205d10d3_16 e c :=
  matches_iff check_cf4b205d10d3_16 e c
example : tests check_cf4b205d10d3_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十二条（节选）　鼓励新建、改建项目优先使用再生水。
鼓励事项
-/
def check_815670e9a2aa_22 : Rule := ⟨.encourage, "", none, "新建、改建项目优先使用再生水"⟩
theorem rule_815670e9a2aa_22 (e : Evidence) (c : Claim) :
    review check_815670e9a2aa_22 e c = .matchesText ↔ applies check_815670e9a2aa_22 e c :=
  matches_iff check_815670e9a2aa_22 e c
example : tests check_815670e9a2aa_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十七条（节选）　鼓励城市道路交通标志采购使用太阳能、夜光材料等节能技术。
鼓励事项
-/
def check_815670e9a2aa_27 : Rule := ⟨.encourage, "", none, "城市道路交通标志采购使用太阳能、夜光材料等节能技术"⟩
theorem rule_815670e9a2aa_27 (e : Evidence) (c : Claim) :
    review check_815670e9a2aa_27 e c = .matchesText ↔ applies check_815670e9a2aa_27 e c :=
  matches_iff check_815670e9a2aa_27 e c
example : tests check_815670e9a2aa_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十三条（节选）　鼓励有条件的建设项目配套建设再生水回收利用设施；
鼓励事项
-/
def check_815670e9a2aa_33 : Rule := ⟨.encourage, "", some "有条件的", "建设项目配套建设再生水回收利用设施"⟩
theorem rule_815670e9a2aa_33 (e : Evidence) (c : Claim) :
    review check_815670e9a2aa_33 e c = .matchesText ↔ applies check_815670e9a2aa_33 e c :=
  matches_iff check_815670e9a2aa_33 e c
example : tests check_815670e9a2aa_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十条（节选）　鼓励机关、企业事业单位和其他组织为开展志愿服务活动和其他社会公益活动提供场所和便利条件。
鼓励事项
-/
def check_7ba15b4c85b7_20 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和其他组织为开展志愿服务活动和其他社会公益活动提供场所和便利条件"⟩
theorem rule_7ba15b4c85b7_20 (e : Evidence) (c : Claim) :
    review check_7ba15b4c85b7_20 e c = .matchesText ↔ applies check_7ba15b4c85b7_20 e c :=
  matches_iff check_7ba15b4c85b7_20 e c
example : tests check_7ba15b4c85b7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作。
鼓励事项
-/
def check_7ba15b4c85b7_28 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以提供资金、技术、劳务等方式参与文明行为促进工作"⟩
theorem rule_7ba15b4c85b7_28 (e : Evidence) (c : Claim) :
    review check_7ba15b4c85b7_28 e c = .matchesText ↔ applies check_7ba15b4c85b7_28 e c :=
  matches_iff check_7ba15b4c85b7_28 e c
example : tests check_7ba15b4c85b7_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
