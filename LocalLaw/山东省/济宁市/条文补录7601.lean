import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第二十五条（节选）　养犬人饲养犬只不得占用楼道、楼顶、绿地等居民共有区域，
禁止行为与对象同案核对
-/
def check_1d38b14489e8_25 : Rule :=
  ⟨"养犬人饲养犬只", .ban, none, "占用", "楼道、楼顶、绿地等居民共有区域"⟩
theorem rule_1d38b14489e8_25 (e : Evidence) :
    review check_1d38b14489e8_25 e = .fulfilled ∨ review check_1d38b14489e8_25 e = .exercised ∨
      review check_1d38b14489e8_25 e = .prohibited ↔ occurred check_1d38b14489e8_25 e :=
  event_iff check_1d38b14489e8_25 e
example : tests check_1d38b14489e8_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五条（节选）　制定地方性法规，应当体现人民的意志，
正向行为及其限定核对
-/
def check_0d01e7fd8e81_5 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "体现", "人民的意志"⟩
theorem rule_0d01e7fd8e81_5 (e : Evidence) :
    review check_0d01e7fd8e81_5 e = .fulfilled ∨ review check_0d01e7fd8e81_5 e = .exercised ∨
      review check_0d01e7fd8e81_5 e = .prohibited ↔ occurred check_0d01e7fd8e81_5 e :=
  event_iff check_0d01e7fd8e81_5 e
example : tests check_0d01e7fd8e81_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第七条（节选）　制定地方性法规，应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_0d01e7fd8e81_7 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_0d01e7fd8e81_7 (e : Evidence) :
    review check_0d01e7fd8e81_7 e = .fulfilled ∨ review check_0d01e7fd8e81_7 e = .exercised ∨
      review check_0d01e7fd8e81_7 e = .prohibited ↔ occurred check_0d01e7fd8e81_7 e :=
  event_iff check_0d01e7fd8e81_7 e
example : tests check_0d01e7fd8e81_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十八条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0d01e7fd8e81_58 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0d01e7fd8e81_58 (e : Evidence) :
    review check_0d01e7fd8e81_58 e = .fulfilled ∨ review check_0d01e7fd8e81_58 e = .exercised ∨
      review check_0d01e7fd8e81_58 e = .prohibited ↔ occurred check_0d01e7fd8e81_58 e :=
  event_iff check_0d01e7fd8e81_58 e
example : tests check_0d01e7fd8e81_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十一条（节选）　住房和城乡建设、自然资源和规划、城市管理、生态环境等部门应当履行各自文明行为促进工作职责，
正向行为及其限定核对
-/
def check_cc49fe915bac_41 : Rule :=
  ⟨"住房和城乡建设、自然资源和规划、城市管理、生态环境等部门", .duty, none, "履行", "各自文明行为促进工作职责"⟩
theorem rule_cc49fe915bac_41 (e : Evidence) :
    review check_cc49fe915bac_41 e = .fulfilled ∨ review check_cc49fe915bac_41 e = .exercised ∨
      review check_cc49fe915bac_41 e = .prohibited ↔ occurred check_cc49fe915bac_41 e :=
  event_iff check_cc49fe915bac_41 e
example : tests check_cc49fe915bac_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三条（节选）　泗河保护管理应当服从防洪的总体安排，
正向行为及其限定核对
-/
def check_e4bb4907277a_3 : Rule :=
  ⟨"泗河保护管理", .duty, none, "服从", "防洪的总体安排"⟩
theorem rule_e4bb4907277a_3 (e : Evidence) :
    review check_e4bb4907277a_3 e = .fulfilled ∨ review check_e4bb4907277a_3 e = .exercised ∨
      review check_e4bb4907277a_3 e = .prohibited ↔ occurred check_e4bb4907277a_3 e :=
  event_iff check_e4bb4907277a_3 e
example : tests check_e4bb4907277a_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十条（节选）　规划分为总体规划和专项规划，专项规划应当服从总体规划。
正向行为及其限定核对
-/
def check_e4bb4907277a_10 : Rule :=
  ⟨"规划分为总体规划和专项规划，专项规划", .duty, none, "服从", "总体规划"⟩
theorem rule_e4bb4907277a_10 (e : Evidence) :
    review check_e4bb4907277a_10 e = .fulfilled ∨ review check_e4bb4907277a_10 e = .exercised ∨
      review check_e4bb4907277a_10 e = .prohibited ↔ occurred check_e4bb4907277a_10 e :=
  event_iff check_e4bb4907277a_10 e
example : tests check_e4bb4907277a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十条（节选）　在汛期，任何单位和个人在水域管理区从事生产、建设、经营、游乐等活动，应当服从防汛安全的需要。
正向行为及其限定核对
-/
def check_e4bb4907277a_30 : Rule :=
  ⟨"在汛期，任何单位和个人在水域管理区从事生产、建设、经营、游乐等活动，", .duty, none, "服从", "防汛安全的需要"⟩
theorem rule_e4bb4907277a_30 (e : Evidence) :
    review check_e4bb4907277a_30 e = .fulfilled ∨ review check_e4bb4907277a_30 e = .exercised ∨
      review check_e4bb4907277a_30 e = .prohibited ↔ occurred check_e4bb4907277a_30 e :=
  event_iff check_e4bb4907277a_30 e
example : tests check_e4bb4907277a_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第十八条（节选）　电梯应当依法进行监督检验和定期检验，
正向行为及其限定核对
-/
def check_a42c22527636_18 : Rule :=
  ⟨"电梯", .duty, (some "依法"), "进行", "监督检验和定期检验"⟩
theorem rule_a42c22527636_18 (e : Evidence) :
    review check_a42c22527636_18 e = .fulfilled ∨ review check_a42c22527636_18 e = .exercised ∨
      review check_a42c22527636_18 e = .prohibited ↔ occurred check_a42c22527636_18 e :=
  event_iff check_a42c22527636_18 e
example : tests check_a42c22527636_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十四条（节选）　工业园区应当提高用水规模效益，
正向行为及其限定核对
-/
def check_3cd031aac6db_14 : Rule :=
  ⟨"工业园区", .duty, none, "提高", "用水规模效益"⟩
theorem rule_3cd031aac6db_14 (e : Evidence) :
    review check_3cd031aac6db_14 e = .fulfilled ∨ review check_3cd031aac6db_14 e = .exercised ∨
      review check_3cd031aac6db_14 e = .prohibited ↔ occurred check_3cd031aac6db_14 e :=
  event_iff check_3cd031aac6db_14 e
example : tests check_3cd031aac6db_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
