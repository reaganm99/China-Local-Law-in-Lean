import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十四条（节选）　传统村落保护应当保持村落空间、历史和价值的完整性，
正向行为及其限定核对
-/
def check_0d3a89d2005b_14 : Rule :=
  ⟨"传统村落保护", .duty, none, "保持", "村落空间、历史和价值的完整性"⟩
theorem rule_0d3a89d2005b_14 (e : Evidence) :
    review check_0d3a89d2005b_14 e = .fulfilled ∨ review check_0d3a89d2005b_14 e = .exercised ∨
      review check_0d3a89d2005b_14 e = .prohibited ↔ occurred check_0d3a89d2005b_14 e :=
  event_iff check_0d3a89d2005b_14 e
example : tests check_0d3a89d2005b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三十二条（节选）　传统村落所在地镇人民政府、街道办事处应当加强对传统村落保护工作的日常巡查，
正向行为及其限定核对
-/
def check_0d3a89d2005b_32 : Rule :=
  ⟨"传统村落所在地镇人民政府、街道办事处", .duty, none, "加强", "对传统村落保护工作的日常巡查"⟩
theorem rule_0d3a89d2005b_32 (e : Evidence) :
    review check_0d3a89d2005b_32 e = .fulfilled ∨ review check_0d3a89d2005b_32 e = .exercised ∨
      review check_0d3a89d2005b_32 e = .prohibited ↔ occurred check_0d3a89d2005b_32 e :=
  event_iff check_0d3a89d2005b_32 e
example : tests check_0d3a89d2005b_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十一条（节选）　县道、乡道建设使用土地应当纳入区（市）人民政府年度用地计划统筹安排，
正向行为及其限定核对
-/
def check_896bd4a8338d_11 : Rule :=
  ⟨"县道、乡道建设使用土地", .duty, none, "纳入", "区（市）人民政府年度用地计划统筹安排"⟩
theorem rule_896bd4a8338d_11 (e : Evidence) :
    review check_896bd4a8338d_11 e = .fulfilled ∨ review check_896bd4a8338d_11 e = .exercised ∨
      review check_896bd4a8338d_11 e = .prohibited ↔ occurred check_896bd4a8338d_11 e :=
  event_iff check_896bd4a8338d_11 e
example : tests check_896bd4a8338d_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_1a1ff0c24bb8_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_1a1ff0c24bb8_4 (e : Evidence) :
    review check_1a1ff0c24bb8_4 e = .fulfilled ∨ review check_1a1ff0c24bb8_4 e = .exercised ∨
      review check_1a1ff0c24bb8_4 e = .prohibited ↔ occurred check_1a1ff0c24bb8_4 e :=
  event_iff check_1a1ff0c24bb8_4 e
example : tests check_1a1ff0c24bb8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_1a1ff0c24bb8_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_1a1ff0c24bb8_6 (e : Evidence) :
    review check_1a1ff0c24bb8_6 e = .fulfilled ∨ review check_1a1ff0c24bb8_6 e = .exercised ∨
      review check_1a1ff0c24bb8_6 e = .prohibited ↔ occurred check_1a1ff0c24bb8_6 e :=
  event_iff check_1a1ff0c24bb8_6 e
example : tests check_1a1ff0c24bb8_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十三条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_1a1ff0c24bb8_63 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_1a1ff0c24bb8_63 (e : Evidence) :
    review check_1a1ff0c24bb8_63 e = .fulfilled ∨ review check_1a1ff0c24bb8_63 e = .exercised ∨
      review check_1a1ff0c24bb8_63 e = .prohibited ↔ occurred check_1a1ff0c24bb8_63 e :=
  event_iff check_1a1ff0c24bb8_63 e
example : tests check_1a1ff0c24bb8_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第八条（节选）　市、区（市）人民政府、枣庄高新区管委会以及国土资源、林业等部门对在山体保护工作中做出突出成绩和贡献的单位、个人，以及提供损毁山体重大违法案件关键线索或者证据的举报人，应当给予表彰奖励。
正向行为及其限定核对
-/
def check_0970d1bafc92_8 : Rule :=
  ⟨"市、区（市）人民政府、枣庄高新区管委会以及国土资源、林业等部门对在山体保护工作中做出突出成绩和贡献的单位、个人，以及提供损毁山体重大违法案件关键线索或者证据的举报人，", .duty, none, "给予", "表彰奖励"⟩
theorem rule_0970d1bafc92_8 (e : Evidence) :
    review check_0970d1bafc92_8 e = .fulfilled ∨ review check_0970d1bafc92_8 e = .exercised ∨
      review check_0970d1bafc92_8 e = .prohibited ↔ occurred check_0970d1bafc92_8 e :=
  event_iff check_0970d1bafc92_8 e
example : tests check_0970d1bafc92_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第十七条（节选）　区（市）人民政府、枣庄高新区管委会应当设立山体保护永久性界桩或者其他边界标识，
正向行为及其限定核对
-/
def check_0970d1bafc92_17 : Rule :=
  ⟨"区（市）人民政府、枣庄高新区管委会", .duty, none, "设立", "山体保护永久性界桩或者其他边界标识"⟩
theorem rule_0970d1bafc92_17 (e : Evidence) :
    review check_0970d1bafc92_17 e = .fulfilled ∨ review check_0970d1bafc92_17 e = .exercised ∨
      review check_0970d1bafc92_17 e = .prohibited ↔ occurred check_0970d1bafc92_17 e :=
  event_iff check_0970d1bafc92_17 e
example : tests check_0970d1bafc92_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十条（节选）　通信运营商应当保证电梯轿厢内移动通信信号覆盖，
正向行为及其限定核对
-/
def check_89b9dfa76827_10 : Rule :=
  ⟨"通信运营商", .duty, none, "保证", "电梯轿厢内移动通信信号覆盖"⟩
theorem rule_89b9dfa76827_10 (e : Evidence) :
    review check_89b9dfa76827_10 e = .fulfilled ∨ review check_89b9dfa76827_10 e = .exercised ∨
      review check_89b9dfa76827_10 e = .prohibited ↔ occurred check_89b9dfa76827_10 e :=
  event_iff check_89b9dfa76827_10 e
example : tests check_89b9dfa76827_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十九条（节选）　原房屋开发企业、村民委员会、居民委员会、业主委员会、物业服务企业和供水、供电、供气、通信等单位对既有住宅加装电梯应当给予协助和支持。
正向行为及其限定核对
-/
def check_89b9dfa76827_19 : Rule :=
  ⟨"原房屋开发企业、村民委员会、居民委员会、业主委员会、物业服务企业和供水、供电、供气、通信等单位对既有住宅加装电梯", .duty, none, "给予", "协助和支持"⟩
theorem rule_89b9dfa76827_19 (e : Evidence) :
    review check_89b9dfa76827_19 e = .fulfilled ∨ review check_89b9dfa76827_19 e = .exercised ∨
      review check_89b9dfa76827_19 e = .prohibited ↔ occurred check_89b9dfa76827_19 e :=
  event_iff check_89b9dfa76827_19 e
example : tests check_89b9dfa76827_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十二条（节选）　饮用水水源应当依法划定饮用水水源保护区。
正向行为及其限定核对
-/
def check_c4070f56d359_12 : Rule :=
  ⟨"饮用水水源", .duty, (some "依法"), "划定", "饮用水水源保护区"⟩
theorem rule_c4070f56d359_12 (e : Evidence) :
    review check_c4070f56d359_12 e = .fulfilled ∨ review check_c4070f56d359_12 e = .exercised ∨
      review check_c4070f56d359_12 e = .prohibited ↔ occurred check_c4070f56d359_12 e :=
  event_iff check_c4070f56d359_12 e
example : tests check_c4070f56d359_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十四条（节选）　已撤销饮用水水源保护区划定方案的水源应当停止供应饮用水。
正向行为及其限定核对
-/
def check_c4070f56d359_14 : Rule :=
  ⟨"已撤销饮用水水源保护区划定方案的水源", .duty, none, "停止", "供应饮用水"⟩
theorem rule_c4070f56d359_14 (e : Evidence) :
    review check_c4070f56d359_14 e = .fulfilled ∨ review check_c4070f56d359_14 e = .exercised ∨
      review check_c4070f56d359_14 e = .prohibited ↔ occurred check_c4070f56d359_14 e :=
  event_iff check_c4070f56d359_14 e
example : tests check_c4070f56d359_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十条（节选）　住房城乡建设部门或者负有职能的部门应当加强生活污水处理设施建设指导和污水处理工作的监督管理。
正向行为及其限定核对
-/
def check_c4070f56d359_30 : Rule :=
  ⟨"住房城乡建设部门或者负有职能的部门", .duty, none, "加强", "生活污水处理设施建设指导和污水处理工作的监督管理"⟩
theorem rule_c4070f56d359_30 (e : Evidence) :
    review check_c4070f56d359_30 e = .fulfilled ∨ review check_c4070f56d359_30 e = .exercised ∨
      review check_c4070f56d359_30 e = .prohibited ↔ occurred check_c4070f56d359_30 e :=
  event_iff check_c4070f56d359_30 e
example : tests check_c4070f56d359_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
