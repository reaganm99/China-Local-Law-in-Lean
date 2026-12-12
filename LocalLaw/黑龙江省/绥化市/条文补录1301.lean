import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十条（节选）　中小学校出入口最低交通行走距离二百米范围内不得设置营业性娱乐场所、互联网上网服务营业场所、桌球室、酒吧等不适宜未成年人活动的场所和成人性用品商店。
直接禁止行为
-/
def check_3b7ebb80b7b3_20 : Rule := ⟨.direct, "中小学校出入口最低交通行走距离二百米范围内", "", "设置营业性娱乐场所、互联网上网服务营业场所、桌球室、酒吧等不适宜未成年人活动的场所和成人性用品商店"⟩
theorem rule_3b7ebb80b7b3_20 (e : Evidence) :
    review check_3b7ebb80b7b3_20 e = .conflict ↔ conflictFacts check_3b7ebb80b7b3_20 e :=
  conflict_iff check_3b7ebb80b7b3_20 e
example : tests check_3b7ebb80b7b3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十八条（节选）　禁止擅自将自建设施供水管网系统与城市公共供水管网系统连接。
擅自行为限制
-/
def check_d8e0969f6ada_18 : Rule := ⟨.unilateral, "", "擅自", "将自建设施供水管网系统与城市公共供水管网系统连接"⟩
theorem rule_d8e0969f6ada_18 (e : Evidence) :
    review check_d8e0969f6ada_18 e = .conflict ↔ conflictFacts check_d8e0969f6ada_18 e :=
  conflict_iff check_d8e0969f6ada_18 e
example : tests check_d8e0969f6ada_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十三条（节选）　禁止在城市道路两侧临街的护栏、路牌、广告牌、杆线、树木、绿篱、草坪、花坛、建筑物墙体及其他公共场所的设施或者场地晾晒衣物、拉搭线缆、堆放和吊挂有碍市容的物品。
直接禁止行为
-/
def check_210b5451dcb0_13 : Rule := ⟨.direct, "", "", "在城市道路两侧临街的护栏、路牌、广告牌、杆线、树木、绿篱、草坪、花坛、建筑物墙体及其他公共场所的设施或者场地晾晒衣物、拉搭线缆、堆放和吊挂有碍市容的物品"⟩
theorem rule_210b5451dcb0_13 (e : Evidence) :
    review check_210b5451dcb0_13 e = .conflict ↔ conflictFacts check_210b5451dcb0_13 e :=
  conflict_iff check_210b5451dcb0_13 e
example : tests check_210b5451dcb0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十一条（节选）　禁止随意倾倒、抛洒或者堆放城市生活垃圾。
直接禁止行为
-/
def check_210b5451dcb0_31 : Rule := ⟨.direct, "", "", "随意倾倒、抛洒或者堆放城市生活垃圾"⟩
theorem rule_210b5451dcb0_31 (e : Evidence) :
    review check_210b5451dcb0_31 e = .conflict ↔ conflictFacts check_210b5451dcb0_31 e :=
  conflict_iff check_210b5451dcb0_31 e
example : tests check_210b5451dcb0_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第二十二条（节选）　新区建设和老旧城区改建不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_3807ba8aef1f_22 : Rule := ⟨.direct, "新区建设和老旧城区改建", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_3807ba8aef1f_22 (e : Evidence) :
    review check_3807ba8aef1f_22 e = .conflict ↔ conflictFacts check_3807ba8aef1f_22 e :=
  conflict_iff check_3807ba8aef1f_22 e
example : tests check_3807ba8aef1f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十八条（节选）　位于停车设施供需缺口小、矛盾不突出区域的道路路内停车位，不得收取停车服务费。
直接禁止行为
-/
def check_ccd3b0747a7a_28 : Rule := ⟨.direct, "位于停车设施供需缺口小、矛盾不突出区域的道路路内停车位，", "", "收取停车服务费"⟩
theorem rule_ccd3b0747a7a_28 (e : Evidence) :
    review check_ccd3b0747a7a_28 e = .conflict ↔ conflictFacts check_ccd3b0747a7a_28 e :=
  conflict_iff check_ccd3b0747a7a_28 e
example : tests check_ccd3b0747a7a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
