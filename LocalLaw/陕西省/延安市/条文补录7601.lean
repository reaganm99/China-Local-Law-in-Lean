import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第九条（节选）　农村供水工程建设用地作为公益性基础设施用地，应当纳入当地年度建设用地供应计划优先安排，
正向行为及其限定核对
-/
def check_0f646405c291_9 : Rule :=
  ⟨"农村供水工程建设用地作为公益性基础设施用地，", .duty, none, "纳入", "当地年度建设用地供应计划优先安排"⟩
theorem rule_0f646405c291_9 (e : Evidence) :
    review check_0f646405c291_9 e = .fulfilled ∨ review check_0f646405c291_9 e = .exercised ∨
      review check_0f646405c291_9 e = .prohibited ↔ occurred check_0f646405c291_9 e :=
  event_iff check_0f646405c291_9 e
example : tests check_0f646405c291_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十六条（节选）　法规案应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_eda75d09a9c1_16 : Rule :=
  ⟨"法规案", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_eda75d09a9c1_16 (e : Evidence) :
    review check_eda75d09a9c1_16 e = .fulfilled ∨ review check_eda75d09a9c1_16 e = .exercised ∨
      review check_eda75d09a9c1_16 e = .prohibited ↔ occurred check_eda75d09a9c1_16 e :=
  event_iff check_eda75d09a9c1_16 e
example : tests check_eda75d09a9c1_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十三条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_eda75d09a9c1_53 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_eda75d09a9c1_53 (e : Evidence) :
    review check_eda75d09a9c1_53 e = .fulfilled ∨ review check_eda75d09a9c1_53 e = .exercised ∨
      review check_eda75d09a9c1_53 e = .prohibited ↔ occurred check_eda75d09a9c1_53 e :=
  event_iff check_eda75d09a9c1_53 e
example : tests check_eda75d09a9c1_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十四条（节选）　城区内各类经营场所应当保持摊位和经营场地周围的整洁，
正向行为及其限定核对
-/
def check_acb4bdf41d93_54 : Rule :=
  ⟨"城区内各类经营场所", .duty, none, "保持", "摊位和经营场地周围的整洁"⟩
theorem rule_acb4bdf41d93_54 (e : Evidence) :
    review check_acb4bdf41d93_54 e = .fulfilled ∨ review check_acb4bdf41d93_54 e = .exercised ∨
      review check_acb4bdf41d93_54 e = .prohibited ↔ occurred check_acb4bdf41d93_54 e :=
  event_iff check_acb4bdf41d93_54 e
example : tests check_acb4bdf41d93_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十条（节选）　煤炭燃用单位应当依法执行能耗和环保标准，
正向行为及其限定核对
-/
def check_9baf11b4df71_20 : Rule :=
  ⟨"煤炭燃用单位", .duty, (some "依法"), "执行", "能耗和环保标准"⟩
theorem rule_9baf11b4df71_20 (e : Evidence) :
    review check_9baf11b4df71_20 e = .fulfilled ∨ review check_9baf11b4df71_20 e = .exercised ∨
      review check_9baf11b4df71_20 e = .prohibited ↔ occurred check_9baf11b4df71_20 e :=
  event_iff check_9baf11b4df71_20 e
example : tests check_9baf11b4df71_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十五条（节选）　使用非物质文化遗产，应当尊重其核心技艺、文化内涵和自然演变。
正向行为及其限定核对
-/
def check_1a8d9de1585a_35 : Rule :=
  ⟨"使用非物质文化遗产，", .duty, none, "尊重", "其核心技艺、文化内涵和自然演变"⟩
theorem rule_1a8d9de1585a_35 (e : Evidence) :
    review check_1a8d9de1585a_35 e = .fulfilled ∨ review check_1a8d9de1585a_35 e = .exercised ∨
      review check_1a8d9de1585a_35 e = .prohibited ↔ occurred check_1a8d9de1585a_35 e :=
  event_iff check_1a8d9de1585a_35 e
example : tests check_1a8d9de1585a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
