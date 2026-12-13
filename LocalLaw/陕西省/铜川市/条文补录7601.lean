import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十八条（节选）　市地方性法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_75f8636c416e_58 : Rule :=
  ⟨"市地方性法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_75f8636c416e_58 (e : Evidence) :
    review check_75f8636c416e_58 e = .fulfilled ∨ review check_75f8636c416e_58 e = .exercised ∨
      review check_75f8636c416e_58 e = .prohibited ↔ occurred check_75f8636c416e_58 e :=
  event_iff check_75f8636c416e_58 e
example : tests check_75f8636c416e_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第十六条（节选）　任何单位和个人不得危害二次供水设施安全，
禁止行为与对象同案核对
-/
def check_08fe3243240e_16 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "二次供水设施安全"⟩
theorem rule_08fe3243240e_16 (e : Evidence) :
    review check_08fe3243240e_16 e = .fulfilled ∨ review check_08fe3243240e_16 e = .exercised ∨
      review check_08fe3243240e_16 e = .prohibited ↔ occurred check_08fe3243240e_16 e :=
  event_iff check_08fe3243240e_16 e
example : tests check_08fe3243240e_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十条（节选）　生活垃圾收集、转运、处理设施工程竣工后，建设单位应当依法组织竣工验收，
正向行为及其限定核对
-/
def check_b3e9e3a88205_20 : Rule :=
  ⟨"生活垃圾收集、转运、处理设施工程竣工后，建设单位", .duty, (some "依法"), "组织", "竣工验收"⟩
theorem rule_b3e9e3a88205_20 (e : Evidence) :
    review check_b3e9e3a88205_20 e = .fulfilled ∨ review check_b3e9e3a88205_20 e = .exercised ∨
      review check_b3e9e3a88205_20 e = .prohibited ↔ occurred check_b3e9e3a88205_20 e :=
  event_iff check_b3e9e3a88205_20 e
example : tests check_b3e9e3a88205_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十二条（节选）　照金革命旧址的保护范围和建设控制地带内已有的危害文物保护单位安全、破坏文物保护单位历史风貌的建（构）筑物，市、区（县）人民政府应当组织相关部门制定改造或者拆迁方案，
正向行为及其限定核对
-/
def check_0b59817a509b_22 : Rule :=
  ⟨"照金革命旧址的保护范围和建设控制地带内已有的危害文物保护单位安全、破坏文物保护单位历史风貌的建（构）筑物，市、区（县）人民政府", .duty, none, "组织", "相关部门制定改造或者拆迁方案"⟩
theorem rule_0b59817a509b_22 (e : Evidence) :
    review check_0b59817a509b_22 e = .fulfilled ∨ review check_0b59817a509b_22 e = .exercised ∨
      review check_0b59817a509b_22 e = .prohibited ↔ occurred check_0b59817a509b_22 e :=
  event_iff check_0b59817a509b_22 e
example : tests check_0b59817a509b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十三条（节选）　在照金革命旧址的保护范围和建设控制地带内，不得建设污染旧址及其环境的设施，
禁止行为与对象同案核对
-/
def check_0b59817a509b_23 : Rule :=
  ⟨"在照金革命旧址的保护范围和建设控制地带内，", .ban, none, "建设", "污染旧址及其环境的设施"⟩
theorem rule_0b59817a509b_23 (e : Evidence) :
    review check_0b59817a509b_23 e = .fulfilled ∨ review check_0b59817a509b_23 e = .exercised ∨
      review check_0b59817a509b_23 e = .prohibited ↔ occurred check_0b59817a509b_23 e :=
  event_iff check_0b59817a509b_23 e
example : tests check_0b59817a509b_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
