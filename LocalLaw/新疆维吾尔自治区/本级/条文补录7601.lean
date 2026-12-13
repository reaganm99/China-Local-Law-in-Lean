import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四条（节选）　自治区级立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_a43a4efdddf9_4 : Rule :=
  ⟨"自治区级立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_a43a4efdddf9_4 (e : Evidence) :
    review check_a43a4efdddf9_4 e = .fulfilled ∨ review check_a43a4efdddf9_4 e = .exercised ∨
      review check_a43a4efdddf9_4 e = .prohibited ↔ occurred check_a43a4efdddf9_4 e :=
  event_iff check_a43a4efdddf9_4 e
example : tests check_a43a4efdddf9_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七条（节选）　自治区级立法应当适应改革需要，
正向行为及其限定核对
-/
def check_a43a4efdddf9_7 : Rule :=
  ⟨"自治区级立法", .duty, none, "适应", "改革需要"⟩
theorem rule_a43a4efdddf9_7 (e : Evidence) :
    review check_a43a4efdddf9_7 e = .fulfilled ∨ review check_a43a4efdddf9_7 e = .exercised ∨
      review check_a43a4efdddf9_7 e = .prohibited ↔ occurred check_a43a4efdddf9_7 e :=
  event_iff check_a43a4efdddf9_7 e
example : tests check_a43a4efdddf9_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十五条（节选）　法规草案有关内容与其他地方性法规规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a43a4efdddf9_65 : Rule :=
  ⟨"法规草案有关内容与其他地方性法规规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a43a4efdddf9_65 (e : Evidence) :
    review check_a43a4efdddf9_65 e = .fulfilled ∨ review check_a43a4efdddf9_65 e = .exercised ∨
      review check_a43a4efdddf9_65 e = .prohibited ↔ occurred check_a43a4efdddf9_65 e :=
  event_iff check_a43a4efdddf9_65 e
example : tests check_a43a4efdddf9_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四十八条（节选）　各级人民政府及有关部门、人民法院、人民检察院和有关人民团体、社会团体、基层群众性自治组织以及其他组织开展矛盾纠纷多元化解工作应当自觉接受社会监督。
正向行为及其限定核对
-/
def check_ddd6bba47abd_48 : Rule :=
  ⟨"各级人民政府及有关部门、人民法院、人民检察院和有关人民团体、社会团体、基层群众性自治组织以及其他组织开展矛盾纠纷多元化解工作", .duty, (some "自觉"), "接受", "社会监督"⟩
theorem rule_ddd6bba47abd_48 (e : Evidence) :
    review check_ddd6bba47abd_48 e = .fulfilled ∨ review check_ddd6bba47abd_48 e = .exercised ∨
      review check_ddd6bba47abd_48 e = .prohibited ↔ occurred check_ddd6bba47abd_48 e :=
  event_iff check_ddd6bba47abd_48 e
example : tests check_ddd6bba47abd_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十七条（节选）　在民用建筑物、公共区域敷设、附挂通信线路、设置小型天线、移动通信基站等通信设施的,应当符合建筑物荷载要求，
正向行为及其限定核对
-/
def check_3afcb192b6e7_17 : Rule :=
  ⟨"在民用建筑物、公共区域敷设、附挂通信线路、设置小型天线、移动通信基站等通信设施的,", .duty, none, "符合", "建筑物荷载要求"⟩
theorem rule_3afcb192b6e7_17 (e : Evidence) :
    review check_3afcb192b6e7_17 e = .fulfilled ∨ review check_3afcb192b6e7_17 e = .exercised ∨
      review check_3afcb192b6e7_17 e = .prohibited ↔ occurred check_3afcb192b6e7_17 e :=
  event_iff check_3afcb192b6e7_17 e
example : tests check_3afcb192b6e7_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十九条（节选）　在历史文化区、自然保护区、风景名胜区等区域建设通信设施，应当依法保护历史文物和自然资源，
正向行为及其限定核对
-/
def check_3afcb192b6e7_19 : Rule :=
  ⟨"在历史文化区、自然保护区、风景名胜区等区域建设通信设施，", .duty, (some "依法"), "保护", "历史文物和自然资源"⟩
theorem rule_3afcb192b6e7_19 (e : Evidence) :
    review check_3afcb192b6e7_19 e = .fulfilled ∨ review check_3afcb192b6e7_19 e = .exercised ∨
      review check_3afcb192b6e7_19 e = .prohibited ↔ occurred check_3afcb192b6e7_19 e :=
  event_iff check_3afcb192b6e7_19 e
example : tests check_3afcb192b6e7_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
