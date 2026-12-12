import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十条（节选）　仙女寨区域分为一级保护区和二级保护区，一级保护区和二级保护区的划分应当与水府庙国家湿地公园各级保护区的划分相协调，
协调关系核对
-/
def check_4f09f67f024d_10 : Rule := ⟨"仙女寨区域分为一级保护区和二级保护区，一级保护区和二级保护区的划分", .relation, "与", "水府庙国家湿地公园各级保护区的划分", "相协调"⟩
theorem rule_4f09f67f024d_10 (e : Evidence) :
    review check_4f09f67f024d_10 e = .met ↔ fulfilled check_4f09f67f024d_10 e :=
  met_iff check_4f09f67f024d_10 e
example : tests check_4f09f67f024d_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第十条（节选）　县（市、区）人民政府应当通过优先安排新增建设用地计划指标、村庄整治、废旧宅基地腾退等方式，增加宅基地供给，
明示途径核对
-/
def check_a48e59a5e5f7_10 : Rule := ⟨"县（市、区）人民政府", .means, "通过", "优先安排新增建设用地计划指标、村庄整治、废旧宅基地腾退等方式", "增加宅基地供给"⟩
theorem rule_a48e59a5e5f7_10 (e : Evidence) :
    review check_a48e59a5e5f7_10 e = .met ↔ fulfilled check_a48e59a5e5f7_10 e :=
  met_iff check_a48e59a5e5f7_10 e
example : tests check_a48e59a5e5f7_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第五条（节选）　新建、改建、扩建项目的建设单位应当按照配建标准和设计规范配建专用停车场。
遵照依据核对
-/
def check_a03aa7bff4ff_5 : Rule := ⟨"新建、改建、扩建项目的建设单位", .source, "按照", "配建标准和设计", "规范配建专用停车场"⟩
theorem rule_a03aa7bff4ff_5 (e : Evidence) :
    review check_a03aa7bff4ff_5 e = .met ↔ fulfilled check_a03aa7bff4ff_5 e :=
  met_iff check_a03aa7bff4ff_5 e
example : tests check_a03aa7bff4ff_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十五条（节选）　市、资江流域县（市）人民政府应当采取措施保护堤防、护堤的安全，
明示途径核对
-/
def check_38abec50d712_25 : Rule := ⟨"市、资江流域县（市）人民政府", .means, "采取", "措施", "保护堤防、护堤的安全"⟩
theorem rule_38abec50d712_25 (e : Evidence) :
    review check_38abec50d712_25 e = .met ↔ fulfilled check_38abec50d712_25 e :=
  met_iff check_38abec50d712_25 e
example : tests check_38abec50d712_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十六条（节选）　资江流域实行挖沙、采石、采矿管控制度，经依法许可的，应当采取有效措施，防止污染环境、破坏生态。
明示途径核对
-/
def check_38abec50d712_26 : Rule := ⟨"资江流域实行挖沙、采石、采矿管控制度，经依法许可的，", .means, "采取", "有效措施", "防止污染环境、破坏生态"⟩
theorem rule_38abec50d712_26 (e : Evidence) :
    review check_38abec50d712_26 e = .met ↔ fulfilled check_38abec50d712_26 e :=
  met_iff check_38abec50d712_26 e
example : tests check_38abec50d712_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
