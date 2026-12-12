import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第十六条（节选）　乡镇人民政府、街道办事处、居（村）民委员会应当根据户外广告设置规划以及户外广告设置详细方案，选择适当地点设置公共信息栏、张贴栏。
办理依据核对
-/
def check_fc82d0858a7d_16 : Rule := ⟨"乡镇人民政府、街道办事处、居（村）民委员会", none, .basedOn, "户外广告设置规划以及户外广告设置详细方案",
    "户外广告设置规划以及户外广告设置详细方案", [], some "选择适当地点设置公共信息栏、张贴栏"⟩
theorem rule_fc82d0858a7d_16 (e : Evidence) :
    review check_fc82d0858a7d_16 e = .unmet ↔ gap check_fc82d0858a7d_16 e :=
  gap_iff check_fc82d0858a7d_16 e
example : tests check_fc82d0858a7d_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第四条（节选）　机动车公共停车场规划、建设和管理应当遵循政府引导、科学规划、建管并重、社会参与的原则。
原则适用核对
-/
def check_dea53478dd04_4 : Rule := ⟨"机动车公共停车场规划、建设和管理", none, .principle, "政府引导、科学规划、建管并重、社会参与的原则",
    "政府引导、科学规划、建管并重、社会参与的原则", [], none⟩
theorem rule_dea53478dd04_4 (e : Evidence) :
    review check_dea53478dd04_4 e = .unmet ↔ gap check_dea53478dd04_4 e :=
  gap_iff check_dea53478dd04_4 e
example : tests check_dea53478dd04_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十二条（节选）　紧急情况使用建筑物及其附属设施的维修资金，应当按照法律法规规定执行。
依规办理核对
-/
def check_7e556fc8ed1b_42 : Rule := ⟨"紧急情况使用建筑物及其附属设施的维修资金，", none, .applyRule, "法律法规",
    "法律法规", [], some "规定执行"⟩
theorem rule_7e556fc8ed1b_42 (e : Evidence) :
    review check_7e556fc8ed1b_42 e = .unmet ↔ gap check_7e556fc8ed1b_42 e :=
  gap_iff check_7e556fc8ed1b_42 e
example : tests check_7e556fc8ed1b_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
