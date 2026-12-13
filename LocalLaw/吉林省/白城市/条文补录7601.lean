import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第四条（节选）　市、县（市、区）人民政府应当保障农村道路交通安全经费，
正向行为及其限定核对
-/
def check_909a72c6ec99_4 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "保障", "农村道路交通安全经费"⟩
theorem rule_909a72c6ec99_4 (e : Evidence) :
    review check_909a72c6ec99_4 e = .fulfilled ∨ review check_909a72c6ec99_4 e = .exercised ∨
      review check_909a72c6ec99_4 e = .prohibited ↔ occurred check_909a72c6ec99_4 e :=
  event_iff check_909a72c6ec99_4 e
example : tests check_909a72c6ec99_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第十条（节选）　饲养犬只的个人应当具有完全民事行为能力，
正向行为及其限定核对
-/
def check_811d9e33df94_10 : Rule :=
  ⟨"饲养犬只的个人", .duty, none, "具有", "完全民事行为能力"⟩
theorem rule_811d9e33df94_10 (e : Evidence) :
    review check_811d9e33df94_10 e = .fulfilled ∨ review check_811d9e33df94_10 e = .exercised ∨
      review check_811d9e33df94_10 e = .prohibited ↔ occurred check_811d9e33df94_10 e :=
  event_iff check_811d9e33df94_10 e
example : tests check_811d9e33df94_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十七条（节选）　（2）风格、造型、装饰及其附属设施应当符合规划要求和城市容貌标准，
正向行为及其限定核对
-/
def check_3bc1c66bd82d_17 : Rule :=
  ⟨"（2）风格、造型、装饰及其附属设施", .duty, none, "符合", "规划要求和城市容貌标准"⟩
theorem rule_3bc1c66bd82d_17 (e : Evidence) :
    review check_3bc1c66bd82d_17 e = .fulfilled ∨ review check_3bc1c66bd82d_17 e = .exercised ∨
      review check_3bc1c66bd82d_17 e = .prohibited ↔ occurred check_3bc1c66bd82d_17 e :=
  event_iff check_3bc1c66bd82d_17 e
example : tests check_3bc1c66bd82d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第十一条（节选）　建筑物的外立面应当保持清洁、美观。
正向行为及其限定核对
-/
def check_0a0afbdea6a5_11 : Rule :=
  ⟨"建筑物的外立面", .duty, none, "保持", "清洁、美观"⟩
theorem rule_0a0afbdea6a5_11 (e : Evidence) :
    review check_0a0afbdea6a5_11 e = .fulfilled ∨ review check_0a0afbdea6a5_11 e = .exercised ∨
      review check_0a0afbdea6a5_11 e = .prohibited ↔ occurred check_0a0afbdea6a5_11 e :=
  event_iff check_0a0afbdea6a5_11 e
example : tests check_0a0afbdea6a5_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第八条（节选）　国家机关、企事业单位、社会团体、其他组织和公民应当参与文明行为促进工作。
正向行为及其限定核对
-/
def check_54c40e0d3ebe_8 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、其他组织和公民", .duty, none, "参与", "文明行为促进工作"⟩
theorem rule_54c40e0d3ebe_8 (e : Evidence) :
    review check_54c40e0d3ebe_8 e = .fulfilled ∨ review check_54c40e0d3ebe_8 e = .exercised ∨
      review check_54c40e0d3ebe_8 e = .prohibited ↔ occurred check_54c40e0d3ebe_8 e :=
  event_iff check_54c40e0d3ebe_8 e
example : tests check_54c40e0d3ebe_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十三条（节选）　国家机关、企事业单位、行业协会和其他组织应当制定文明守则、行业守则或者其他文明行为规范，
正向行为及其限定核对
-/
def check_54c40e0d3ebe_33 : Rule :=
  ⟨"国家机关、企事业单位、行业协会和其他组织", .duty, none, "制定", "文明守则、行业守则或者其他文明行为规范"⟩
theorem rule_54c40e0d3ebe_33 (e : Evidence) :
    review check_54c40e0d3ebe_33 e = .fulfilled ∨ review check_54c40e0d3ebe_33 e = .exercised ∨
      review check_54c40e0d3ebe_33 e = .prohibited ↔ occurred check_54c40e0d3ebe_33 e :=
  event_iff check_54c40e0d3ebe_33 e
example : tests check_54c40e0d3ebe_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十六条（节选）　因草原权属发生争议，在争议解决前，任何一方不得改变草原利用现状，
禁止行为与对象同案核对
-/
def check_d2b66277f2e8_16 : Rule :=
  ⟨"因草原权属发生争议，在争议解决前，任何一方", .ban, none, "改变", "草原利用现状"⟩
theorem rule_d2b66277f2e8_16 (e : Evidence) :
    review check_d2b66277f2e8_16 e = .fulfilled ∨ review check_d2b66277f2e8_16 e = .exercised ∨
      review check_d2b66277f2e8_16 e = .prohibited ↔ occurred check_d2b66277f2e8_16 e :=
  event_iff check_d2b66277f2e8_16 e
example : tests check_d2b66277f2e8_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十六条（节选）　在草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，
正向行为及其限定核对
-/
def check_d2b66277f2e8_26 : Rule :=
  ⟨"在草原上开展经营性旅游活动，", .duty, none, "符合", "有关草原保护、建设、利用规划"⟩
theorem rule_d2b66277f2e8_26 (e : Evidence) :
    review check_d2b66277f2e8_26 e = .fulfilled ∨ review check_d2b66277f2e8_26 e = .exercised ∨
      review check_d2b66277f2e8_26 e = .prohibited ↔ occurred check_d2b66277f2e8_26 e :=
  event_iff check_d2b66277f2e8_26 e
example : tests check_d2b66277f2e8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
