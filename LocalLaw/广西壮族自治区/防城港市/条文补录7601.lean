import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十六条（节选）　实行整体性保护的京族传统村落或者特定区域应当尊重当地居民意愿，
正向行为及其限定核对
-/
def check_f631fac10cb9_16 : Rule :=
  ⟨"实行整体性保护的京族传统村落或者特定区域", .duty, none, "尊重", "当地居民意愿"⟩
theorem rule_f631fac10cb9_16 (e : Evidence) :
    review check_f631fac10cb9_16 e = .fulfilled ∨ review check_f631fac10cb9_16 e = .exercised ∨
      review check_f631fac10cb9_16 e = .prohibited ↔ occurred check_f631fac10cb9_16 e :=
  event_iff check_f631fac10cb9_16 e
example : tests check_f631fac10cb9_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第二十二条（节选）　市、东兴市人民政府应当做好京族历史文化名村、京族传统村落等项目的申报工作，
正向行为及其限定核对
-/
def check_f631fac10cb9_22 : Rule :=
  ⟨"市、东兴市人民政府", .duty, none, "做好", "京族历史文化名村、京族传统村落等项目的申报工作"⟩
theorem rule_f631fac10cb9_22 (e : Evidence) :
    review check_f631fac10cb9_22 e = .fulfilled ∨ review check_f631fac10cb9_22 e = .exercised ∨
      review check_f631fac10cb9_22 e = .prohibited ↔ occurred check_f631fac10cb9_22 e :=
  event_iff check_f631fac10cb9_22 e
example : tests check_f631fac10cb9_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第七条（节选）　任何单位和个人不得非法占用陆域、海域进行卸砂、堆砂、洗砂，
禁止行为明示修饰语核对
-/
def check_95a4e6def065_7 : Rule :=
  ⟨"任何单位和个人", .ban, (some "非法"), "占用", "陆域、海域进行卸砂、堆砂、洗砂"⟩
theorem rule_95a4e6def065_7 (e : Evidence) :
    review check_95a4e6def065_7 e = .fulfilled ∨ review check_95a4e6def065_7 e = .exercised ∨
      review check_95a4e6def065_7 e = .prohibited ↔ occurred check_95a4e6def065_7 e :=
  event_iff check_95a4e6def065_7 e
example : tests check_95a4e6def065_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第二十四条（节选）　政府投资建设的公共停车设施、道路停车泊位的国有资源有偿使用收入，应当纳入政府非税收入，
正向行为及其限定核对
-/
def check_834900aadf97_24 : Rule :=
  ⟨"政府投资建设的公共停车设施、道路停车泊位的国有资源有偿使用收入，", .duty, none, "纳入", "政府非税收入"⟩
theorem rule_834900aadf97_24 (e : Evidence) :
    review check_834900aadf97_24 e = .fulfilled ∨ review check_834900aadf97_24 e = .exercised ∨
      review check_834900aadf97_24 e = .prohibited ↔ occurred check_834900aadf97_24 e :=
  event_iff check_834900aadf97_24 e
example : tests check_834900aadf97_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十九条（节选）　严格保护区域、限制开发区域以及其他需要特别保护的区域禁止新建排污口。
禁止行为与对象同案核对
-/
def check_dde4cba85065_19 : Rule :=
  ⟨"严格保护区域、限制开发区域以及其他需要特别保护的区域", .ban, none, "新建", "排污口"⟩
theorem rule_dde4cba85065_19 (e : Evidence) :
    review check_dde4cba85065_19 e = .fulfilled ∨ review check_dde4cba85065_19 e = .exercised ∨
      review check_dde4cba85065_19 e = .prohibited ↔ occurred check_dde4cba85065_19 e :=
  event_iff check_dde4cba85065_19 e
example : tests check_dde4cba85065_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第九条（节选）　本市立法工作所需经费，应当列入市本级预算。
正向行为及其限定核对
-/
def check_738e59bdae18_9 : Rule :=
  ⟨"本市立法工作所需经费，", .duty, none, "列入", "市本级预算"⟩
theorem rule_738e59bdae18_9 (e : Evidence) :
    review check_738e59bdae18_9 e = .fulfilled ∨ review check_738e59bdae18_9 e = .exercised ∨
      review check_738e59bdae18_9 e = .prohibited ↔ occurred check_738e59bdae18_9 e :=
  event_iff check_738e59bdae18_9 e
example : tests check_738e59bdae18_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十三条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_738e59bdae18_63 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_738e59bdae18_63 (e : Evidence) :
    review check_738e59bdae18_63 e = .fulfilled ∨ review check_738e59bdae18_63 e = .exercised ∨
      review check_738e59bdae18_63 e = .prohibited ↔ occurred check_738e59bdae18_63 e :=
  event_iff check_738e59bdae18_63 e
example : tests check_738e59bdae18_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
