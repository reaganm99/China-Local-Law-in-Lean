import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十二条（节选）　除采取解危措施所必需外，房屋使用安全责任人不得对危险房屋的结构、墙体、使用荷载进行拆改、变动。
整句前提与禁止行为
-/
def check_f55caa1537d5_32 : Rule :=
  ⟨"除采取解危措施所必需外", "房屋使用安全责任人", "", "对危险房屋的结构、墙体、使用荷载进行拆改、变动", .ban⟩
theorem rule_f55caa1537d5_32 (e : Evidence) :
    review check_f55caa1537d5_32 e = outcome check_f55caa1537d5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f55caa1537d5_32.context = .yes ∧ e.party check_f55caa1537d5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f55caa1537d5_32.action = .yes ∧ qualification check_f55caa1537d5_32 e = .yes :=
  review_iff check_f55caa1537d5_32 e
example : tests check_f55caa1537d5_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十五条（节选）　智能网联车辆测试主体、应用主体应当按照网络安全相关法律、法规和信息安全标准的强制性要求，建立网络安全管理制度，落实网络安全等级保护制度，采取技术措施和其他必要措施，提高网络安全保护水平，保障网络安全、稳定运行。
整句前提与履行义务
-/
def check_c16ee67cd9bd_25 : Rule :=
  ⟨"智能网联车辆测试主体、应用主体", "智能网联车辆测试主体、应用主体", "", "按照网络安全相关法律、法规和信息安全标准的强制性要求，建立网络安全管理制度，落实网络安全等级保护制度，采取技术措施和其他必要措施，提高网络安全保护水平，保障网络安全、稳定运行", .duty⟩
theorem rule_c16ee67cd9bd_25 (e : Evidence) :
    review check_c16ee67cd9bd_25 e = outcome check_c16ee67cd9bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16ee67cd9bd_25.context = .yes ∧ e.party check_c16ee67cd9bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16ee67cd9bd_25.action = .yes ∧ qualification check_c16ee67cd9bd_25 e = .yes :=
  review_iff check_c16ee67cd9bd_25 e
example : tests check_c16ee67cd9bd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十条（节选）　居民委员会（社区）、村民委员会等基层群众性自治组织应当在其职责范围内做好预防和制止家庭暴力工作，开展文明家庭创建活动，宣传家庭暴力防范和自我保护的知识。
整句前提与履行义务
-/
def check_2b9df8162897_10 : Rule :=
  ⟨"居民委员会（社区）、村民委员会等基层群众性自治组织", "居民委员会（社区）、村民委员会等基层群众性自治组织", "", "在其职责范围内做好预防和制止家庭暴力工作，开展文明家庭创建活动，宣传家庭暴力防范和自我保护的知识", .duty⟩
theorem rule_2b9df8162897_10 (e : Evidence) :
    review check_2b9df8162897_10 e = outcome check_2b9df8162897_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b9df8162897_10.context = .yes ∧ e.party check_2b9df8162897_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b9df8162897_10.action = .yes ∧ qualification check_2b9df8162897_10 e = .yes :=
  review_iff check_2b9df8162897_10 e
example : tests check_2b9df8162897_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十七条（节选）　人民检察院应当依法对公安机关、人民法院办理的家庭暴力案件进行监督。
整句前提与履行义务
-/
def check_2b9df8162897_17 : Rule :=
  ⟨"人民检察院", "人民检察院", "依法", "对公安机关、人民法院办理的家庭暴力案件进行监督", .duty⟩
theorem rule_2b9df8162897_17 (e : Evidence) :
    review check_2b9df8162897_17 e = outcome check_2b9df8162897_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b9df8162897_17.context = .yes ∧ e.party check_2b9df8162897_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b9df8162897_17.action = .yes ∧ qualification check_2b9df8162897_17 e = .yes :=
  review_iff check_2b9df8162897_17 e
example : tests check_2b9df8162897_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十九条（节选）　妇女联合会、工会、共产主义青年团、老龄工作委员会、残疾人联合会等群众团体和机构应当为遭受家庭暴力的妇女、未成年人、老年人、残疾人等提供支持和帮助。
整句前提与履行义务
-/
def check_2b9df8162897_19 : Rule :=
  ⟨"妇女联合会、工会、共产主义青年团、老龄工作委员会、残疾人联合会等群众团体和机构", "妇女联合会、工会、共产主义青年团、老龄工作委员会、残疾人联合会等群众团体和机构", "", "为遭受家庭暴力的妇女、未成年人、老年人、残疾人等提供支持和帮助", .duty⟩
theorem rule_2b9df8162897_19 (e : Evidence) :
    review check_2b9df8162897_19 e = outcome check_2b9df8162897_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b9df8162897_19.context = .yes ∧ e.party check_2b9df8162897_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b9df8162897_19.action = .yes ∧ qualification check_2b9df8162897_19 e = .yes :=
  review_iff check_2b9df8162897_19 e
example : tests check_2b9df8162897_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
