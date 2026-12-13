import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十条（节选）　编制供水水源开发利用规划的基本原则：（一）符合本市开发利用水资源和防治水害综合规划的要求，并与水长期供求计划相协调；（二）优先利用地表水，严格控制和合理开采地下水；
按共同前提逐项核对前两项归属
-/
def check_40a5d7374c2c_10 : Rule :=
  ⟨"编制供水水源开发利用规划的基本原则", .member, "符合本市开发利用水资源和防治水害综合规划的要求，并与水长期供求计划相协调", "优先利用地表水，严格控制和合理开采地下水"⟩
theorem rule_40a5d7374c2c_10 (e : Evidence) (i : Position) :
    review check_40a5d7374c2c_10 e i = .listed ↔
    e.applies check_40a5d7374c2c_10 i (words check_40a5d7374c2c_10 i) = .yes ∧
    e.fact check_40a5d7374c2c_10 i (words check_40a5d7374c2c_10 i) = .yes :=
  positive_iff check_40a5d7374c2c_10 e i
example : tests check_40a5d7374c2c_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十五条（节选）　本条例所称的监护缺失，包括下列情形：（一）因死亡、失踪、失联、重残、重病、被执行限制人身自由的刑罚和措施、被撤销监护资格、被遣送（驱逐）出境等原因，无法履行监护职责的；（二）因突发事件等紧急情况正在接受治疗、被隔离观察或者参与相关应对工作，无法履行监护职责的；
按共同前提逐项核对前两项归属
-/
def check_c997d5bb5253_75 : Rule :=
  ⟨"本条例所称的监护缺失，包括下列情形", .member, "因死亡、失踪、失联、重残、重病、被执行限制人身自由的刑罚和措施、被撤销监护资格、被遣送（驱逐）出境等原因，无法履行监护职责的", "因突发事件等紧急情况正在接受治疗、被隔离观察或者参与相关应对工作，无法履行监护职责的"⟩
theorem rule_c997d5bb5253_75 (e : Evidence) (i : Position) :
    review check_c997d5bb5253_75 e i = .listed ↔
    e.applies check_c997d5bb5253_75 i (words check_c997d5bb5253_75 i) = .yes ∧
    e.fact check_c997d5bb5253_75 i (words check_c997d5bb5253_75 i) = .yes :=
  positive_iff check_c997d5bb5253_75 e i
example : tests check_c997d5bb5253_75 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第七条（节选）　渔业水域实行分级经营：（一）跨省、市的渔业水域，与有关省商定经营办法；（二）跨区的渔业水域，由有关区协商经营；
按共同前提逐项核对前两项归属
-/
def check_9902f1bb7bab_7 : Rule :=
  ⟨"渔业水域实行分级经营", .member, "跨省、市的渔业水域，与有关省商定经营办法", "跨区的渔业水域，由有关区协商经营"⟩
theorem rule_9902f1bb7bab_7 (e : Evidence) (i : Position) :
    review check_9902f1bb7bab_7 e i = .listed ↔
    e.applies check_9902f1bb7bab_7 i (words check_9902f1bb7bab_7 i) = .yes ∧
    e.fact check_9902f1bb7bab_7 i (words check_9902f1bb7bab_7 i) = .yes :=
  positive_iff check_9902f1bb7bab_7 e i
example : tests check_9902f1bb7bab_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第十条（节选）　特种行业和公共场所的法定代表人或者经营负责人是本单位的治安责任人，负责本单位的治安防范工作，并履行下列义务：（一）制定并落实各项治安防范制度；（二）检查治安防范工作；
按共同前提逐项核对前两项归属
-/
def check_645beb1a974f_10 : Rule :=
  ⟨"特种行业和公共场所的法定代表人或者经营负责人是本单位的治安责任人，负责本单位的治安防范工作，并履行下列义务", .member, "制定并落实各项治安防范制度", "检查治安防范工作"⟩
theorem rule_645beb1a974f_10 (e : Evidence) (i : Position) :
    review check_645beb1a974f_10 e i = .listed ↔
    e.applies check_645beb1a974f_10 i (words check_645beb1a974f_10 i) = .yes ∧
    e.fact check_645beb1a974f_10 i (words check_645beb1a974f_10 i) = .yes :=
  positive_iff check_645beb1a974f_10 e i
example : tests check_645beb1a974f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十三条（节选）　公安机关对符合下列情形之一的吸毒人员不再实行动态管控，并及时更新维护相关信息，但拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外：（一）吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的；（二）被责令社区戒毒、社区康复，自执行之日起三年内没有吸毒行为的；
按共同前提逐项核对前两项归属
-/
def check_65323869b786_33 : Rule :=
  ⟨"公安机关对符合下列情形之一的吸毒人员不再实行动态管控，并及时更新维护相关信息，但拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外", .member, "吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的", "被责令社区戒毒、社区康复，自执行之日起三年内没有吸毒行为的"⟩
theorem rule_65323869b786_33 (e : Evidence) (i : Position) :
    review check_65323869b786_33 e i = .listed ↔
    e.applies check_65323869b786_33 i (words check_65323869b786_33 i) = .yes ∧
    e.fact check_65323869b786_33 i (words check_65323869b786_33 i) = .yes :=
  positive_iff check_65323869b786_33 e i
example : tests check_65323869b786_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十五条（节选）　专业服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯、未成年被害人提供下列司法社会服务：（一）附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等；（二）拘留所、看守所、未成年犯管教所、戒毒所等场所的教育矫治；
按共同前提逐项核对前两项归属
-/
def check_861079669184_15 : Rule :=
  ⟨"专业服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯、未成年被害人提供下列司法社会服务", .member, "附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等", "拘留所、看守所、未成年犯管教所、戒毒所等场所的教育矫治"⟩
theorem rule_861079669184_15 (e : Evidence) (i : Position) :
    review check_861079669184_15 e i = .listed ↔
    e.applies check_861079669184_15 i (words check_861079669184_15 i) = .yes ∧
    e.fact check_861079669184_15 i (words check_861079669184_15 i) = .yes :=
  positive_iff check_861079669184_15 e i
example : tests check_861079669184_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十条（节选）　未成年人的父母或者其他监护人是预防未成年人犯罪的直接责任人，应当依法履行监护职责，树立优良家风，培养未成年人良好品行，采取下列措施有效预防未成年人犯罪：（一）加强对未成年人道德品质、心理健康、生活学习习惯、生命安全、防毒禁毒、自我保护、法律常识等方面的教育，提高未成年人识别、防范和应对性侵害、学生欺凌、网络不良信息和不法侵害等的意识和能力；（二）发现未成年人心理、行为异常的，应当及时了解情况并进行教育、引导和劝诫，并及时与学校沟通，不得拒绝或者怠于履行监护职责；
按共同前提逐项核对前两项归属
-/
def check_861079669184_20 : Rule :=
  ⟨"未成年人的父母或者其他监护人是预防未成年人犯罪的直接责任人，应当依法履行监护职责，树立优良家风，培养未成年人良好品行，采取下列措施有效预防未成年人犯罪", .member, "加强对未成年人道德品质、心理健康、生活学习习惯、生命安全、防毒禁毒、自我保护、法律常识等方面的教育，提高未成年人识别、防范和应对性侵害、学生欺凌、网络不良信息和不法侵害等的意识和能力", "发现未成年人心理、行为异常的，应当及时了解情况并进行教育、引导和劝诫，并及时与学校沟通，不得拒绝或者怠于履行监护职责"⟩
theorem rule_861079669184_20 (e : Evidence) (i : Position) :
    review check_861079669184_20 e i = .listed ↔
    e.applies check_861079669184_20 i (words check_861079669184_20 i) = .yes ∧
    e.fact check_861079669184_20 i (words check_861079669184_20 i) = .yes :=
  positive_iff check_861079669184_20 e i
example : tests check_861079669184_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
