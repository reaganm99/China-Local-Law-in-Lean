import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第二十八条（节选）　禁止任何单位和个人实施下列危害供水安全的行为：（一）将产生或使用有毒、有害物质的内部生产管道与城市公共供水管道直接连接；（二）将再生水管道、供热管道等非饮用水管道与城市公共供水管道直接连接；
按共同前提逐项核对前两项归属
-/
def check_8f7c494d0a49_28 : Rule :=
  ⟨"禁止任何单位和个人实施下列危害供水安全的行为", .member, "将产生或使用有毒、有害物质的内部生产管道与城市公共供水管道直接连接", "将再生水管道、供热管道等非饮用水管道与城市公共供水管道直接连接"⟩
theorem rule_8f7c494d0a49_28 (e : Evidence) (i : Position) :
    review check_8f7c494d0a49_28 e i = .listed ↔
    e.applies check_8f7c494d0a49_28 i (words check_8f7c494d0a49_28 i) = .yes ∧
    e.fact check_8f7c494d0a49_28 i (words check_8f7c494d0a49_28 i) = .yes :=
  positive_iff check_8f7c494d0a49_28 e i
example : tests check_8f7c494d0a49_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三十五条（节选）　供水设施的管理维护责任的划分：（一）结算水表在建筑物外（含趸售用户）的，以结算水表为界，结算水表用水端以前的由供水单位负责管理维护，结算水表及用水端以后的由用户负责管理维护；（二）结算水表在建筑物内的，以建筑物外第一个闸门为界，闸门以外由供水单位负责管理维护，闸门以内由用户负责管理维护；
按共同前提逐项核对前两项归属
-/
def check_8f7c494d0a49_35 : Rule :=
  ⟨"供水设施的管理维护责任的划分", .member, "结算水表在建筑物外（含趸售用户）的，以结算水表为界，结算水表用水端以前的由供水单位负责管理维护，结算水表及用水端以后的由用户负责管理维护", "结算水表在建筑物内的，以建筑物外第一个闸门为界，闸门以外由供水单位负责管理维护，闸门以内由用户负责管理维护"⟩
theorem rule_8f7c494d0a49_35 (e : Evidence) (i : Position) :
    review check_8f7c494d0a49_35 e i = .listed ↔
    e.applies check_8f7c494d0a49_35 i (words check_8f7c494d0a49_35 i) = .yes ∧
    e.fact check_8f7c494d0a49_35 i (words check_8f7c494d0a49_35 i) = .yes :=
  positive_iff check_8f7c494d0a49_35 e i
example : tests check_8f7c494d0a49_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四条（节选）　本条例所称市政工程设施是指下列设施：（一）城市道路：车行道、人行道、广场等；（二）城市桥涵：桥梁、涵洞、立交桥、人行天桥、地下通道等及其附属设施；
按共同前提逐项核对前两项归属
-/
def check_935e61382b9c_4 : Rule :=
  ⟨"本条例所称市政工程设施是指下列设施", .member, "城市道路：车行道、人行道、广场等", "城市桥涵：桥梁、涵洞、立交桥、人行天桥、地下通道等及其附属设施"⟩
theorem rule_935e61382b9c_4 (e : Evidence) (i : Position) :
    review check_935e61382b9c_4 e i = .listed ↔
    e.applies check_935e61382b9c_4 i (words check_935e61382b9c_4 i) = .yes ∧
    e.fact check_935e61382b9c_4 i (words check_935e61382b9c_4 i) = .yes :=
  positive_iff check_935e61382b9c_4 e i
example : tests check_935e61382b9c_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十七条（节选）　禁止在地下综合管廊安全保护范围内从事下列活动：（一）占用、挪移、损坏地下综合管廊及其附属设施；（二）移动、覆盖、涂改、拆除、损坏管廊及其附属设施的安全警示标识和质量终身责任永久性标牌；
按共同前提逐项核对前两项归属
-/
def check_935e61382b9c_27 : Rule :=
  ⟨"禁止在地下综合管廊安全保护范围内从事下列活动", .member, "占用、挪移、损坏地下综合管廊及其附属设施", "移动、覆盖、涂改、拆除、损坏管廊及其附属设施的安全警示标识和质量终身责任永久性标牌"⟩
theorem rule_935e61382b9c_27 (e : Evidence) (i : Position) :
    review check_935e61382b9c_27 e i = .listed ↔
    e.applies check_935e61382b9c_27 i (words check_935e61382b9c_27 i) = .yes ∧
    e.fact check_935e61382b9c_27 i (words check_935e61382b9c_27 i) = .yes :=
  positive_iff check_935e61382b9c_27 e i
example : tests check_935e61382b9c_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十九条（节选）　违反本条例规定，有下列行为之一的，由市、县级人民政府有关部门责令改正，并依法给予行政处罚；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：（一）侵占、毁损、拆除或者擅自移动自然灾害监测设施及其保护标志、应急避难场所标志的；（二）编造并传播有关自然灾害的虚假信息，或者明知是有关自然灾害的虚假信息而进行传播的；
按共同前提逐项核对前两项归属
-/
def check_bd806be771ec_49 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由市、县级人民政府有关部门责令改正，并依法给予行政处罚；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任", .member, "侵占、毁损、拆除或者擅自移动自然灾害监测设施及其保护标志、应急避难场所标志的", "编造并传播有关自然灾害的虚假信息，或者明知是有关自然灾害的虚假信息而进行传播的"⟩
theorem rule_bd806be771ec_49 (e : Evidence) (i : Position) :
    review check_bd806be771ec_49 e i = .listed ↔
    e.applies check_bd806be771ec_49 i (words check_bd806be771ec_49 i) = .yes ∧
    e.fact check_bd806be771ec_49 i (words check_bd806be771ec_49 i) = .yes :=
  positive_iff check_bd806be771ec_49 e i
example : tests check_bd806be771ec_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
