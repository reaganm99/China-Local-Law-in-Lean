import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第十四条（节选）　鼓励有条件的村庄统筹规划建设文化休闲等设施。
鼓励事项
-/
def check_27f368b6d440_14 : Rule := ⟨.encourage, "", some "有条件的", "村庄统筹规划建设文化休闲等设施"⟩
theorem rule_27f368b6d440_14 (e : Evidence) (c : Claim) :
    review check_27f368b6d440_14 e c = .matchesText ↔ applies check_27f368b6d440_14 e c :=
  matches_iff check_27f368b6d440_14 e c
example : tests check_27f368b6d440_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十四条（节选）　鼓励在森林公园内使用低碳、节能、环保的交通工具。
鼓励事项
-/
def check_61a10b6a14ea_24 : Rule := ⟨.encourage, "", none, "在森林公园内使用低碳、节能、环保的交通工具"⟩
theorem rule_61a10b6a14ea_24 (e : Evidence) (c : Claim) :
    review check_61a10b6a14ea_24 e c = .matchesText ↔ applies check_61a10b6a14ea_24 e c :=
  matches_iff check_61a10b6a14ea_24 e c
example : tests check_61a10b6a14ea_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十七条（节选）　鼓励开展文明城市、文明村镇、文明单位、文明校园、文明窗口、文明小区、文明家庭等群众性精神文明创建活动。
鼓励事项
-/
def check_b0d5e4261d63_17 : Rule := ⟨.encourage, "", none, "开展文明城市、文明村镇、文明单位、文明校园、文明窗口、文明小区、文明家庭等群众性精神文明创建活动"⟩
theorem rule_b0d5e4261d63_17 (e : Evidence) (c : Claim) :
    review check_b0d5e4261d63_17 e c = .matchesText ↔ applies check_b0d5e4261d63_17 e c :=
  matches_iff check_b0d5e4261d63_17 e c
example : tests check_b0d5e4261d63_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十一条（节选）　鼓励企业和其他组织在同等条件下优先聘用获得文明行为表彰奖励的个人。
鼓励事项
-/
def check_b0d5e4261d63_21 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先聘用获得文明行为表彰奖励的个人"⟩
theorem rule_b0d5e4261d63_21 (e : Evidence) (c : Claim) :
    review check_b0d5e4261d63_21 e c = .matchesText ↔ applies check_b0d5e4261d63_21 e c :=
  matches_iff check_b0d5e4261d63_21 e c
example : tests check_b0d5e4261d63_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第四条（节选）　鼓励建设集约化、智能化立体停车设施。
鼓励事项
-/
def check_a03aa7bff4ff_4 : Rule := ⟨.encourage, "", none, "建设集约化、智能化立体停车设施"⟩
theorem rule_a03aa7bff4ff_4 (e : Evidence) (c : Claim) :
    review check_a03aa7bff4ff_4 e c = .matchesText ↔ applies check_a03aa7bff4ff_4 e c :=
  matches_iff check_a03aa7bff4ff_4 e c
example : tests check_a03aa7bff4ff_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第五条（节选）　鼓励充电服务企业为住宅小区提供充电设施统一建设、运营等服务。
鼓励事项
-/
def check_45a106cf7647_5 : Rule := ⟨.encourage, "", none, "充电服务企业为住宅小区提供充电设施统一建设、运营等服务"⟩
theorem rule_45a106cf7647_5 (e : Evidence) (c : Claim) :
    review check_45a106cf7647_5 e c = .matchesText ↔ applies check_45a106cf7647_5 e c :=
  matches_iff check_45a106cf7647_5 e c
example : tests check_45a106cf7647_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第五条（节选）　鼓励将资江流域保护纳入村规民约、居民公约。
鼓励事项
-/
def check_38abec50d712_5 : Rule := ⟨.encourage, "", none, "将资江流域保护纳入村规民约、居民公约"⟩
theorem rule_38abec50d712_5 (e : Evidence) (c : Claim) :
    review check_38abec50d712_5 e c = .matchesText ↔ applies check_38abec50d712_5 e c :=
  matches_iff check_38abec50d712_5 e c
example : tests check_38abec50d712_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
