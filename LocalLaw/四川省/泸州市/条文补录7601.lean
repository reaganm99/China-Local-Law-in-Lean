import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十六条（节选）　保护山体周边建设控制区内的建（构）筑物应当符合山体生态保护和空间景观维护的要求，
正向行为及其限定核对
-/
def check_351d3dfb8959_26 : Rule :=
  ⟨"保护山体周边建设控制区内的建（构）筑物", .duty, none, "符合", "山体生态保护和空间景观维护的要求"⟩
theorem rule_351d3dfb8959_26 (e : Evidence) :
    review check_351d3dfb8959_26 e = .fulfilled ∨ review check_351d3dfb8959_26 e = .exercised ∨
      review check_351d3dfb8959_26 e = .prohibited ↔ occurred check_351d3dfb8959_26 e :=
  event_iff check_351d3dfb8959_26 e
example : tests check_351d3dfb8959_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十五条（节选）　破损山体修复治理竣工验收后，按照本条例第二十八条规定确定的山体保护责任单位应当做好后期管护工作。
正向行为及其限定核对
-/
def check_351d3dfb8959_35 : Rule :=
  ⟨"破损山体修复治理竣工验收后，按照本条例第二十八条规定确定的山体保护责任单位", .duty, none, "做好", "后期管护工作"⟩
theorem rule_351d3dfb8959_35 (e : Evidence) :
    review check_351d3dfb8959_35 e = .fulfilled ∨ review check_351d3dfb8959_35 e = .exercised ∨
      review check_351d3dfb8959_35 e = .prohibited ↔ occurred check_351d3dfb8959_35 e :=
  event_iff check_351d3dfb8959_35 e
example : tests check_351d3dfb8959_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_27c17fb32b75_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_27c17fb32b75_5 (e : Evidence) :
    review check_27c17fb32b75_5 e = .fulfilled ∨ review check_27c17fb32b75_5 e = .exercised ∨
      review check_27c17fb32b75_5 e = .prohibited ↔ occurred check_27c17fb32b75_5 e :=
  event_iff check_27c17fb32b75_5 e
example : tests check_27c17fb32b75_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_27c17fb32b75_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_27c17fb32b75_7 (e : Evidence) :
    review check_27c17fb32b75_7 e = .fulfilled ∨ review check_27c17fb32b75_7 e = .exercised ∨
      review check_27c17fb32b75_7 e = .prohibited ↔ occurred check_27c17fb32b75_7 e :=
  event_iff check_27c17fb32b75_7 e
example : tests check_27c17fb32b75_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十三条（节选）　委托单位应当负责委托起草工作的组织、管理、监督和评估。
正向行为及其限定核对
-/
def check_27c17fb32b75_23 : Rule :=
  ⟨"委托单位", .duty, none, "负责", "委托起草工作的组织、管理、监督和评估"⟩
theorem rule_27c17fb32b75_23 (e : Evidence) :
    review check_27c17fb32b75_23 e = .fulfilled ∨ review check_27c17fb32b75_23 e = .exercised ∨
      review check_27c17fb32b75_23 e = .prohibited ↔ occurred check_27c17fb32b75_23 e :=
  event_iff check_27c17fb32b75_23 e
example : tests check_27c17fb32b75_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第六十二条（节选）　法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_27c17fb32b75_62 : Rule :=
  ⟨"法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_27c17fb32b75_62 (e : Evidence) :
    review check_27c17fb32b75_62 e = .fulfilled ∨ review check_27c17fb32b75_62 e = .exercised ∨
      review check_27c17fb32b75_62 e = .prohibited ↔ occurred check_27c17fb32b75_62 e :=
  event_iff check_27c17fb32b75_62 e
example : tests check_27c17fb32b75_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十二条（节选）　装饰装修、广告制作、物流服务、再生资源回收、车辆修理和清洗等各类经营者，应当采取有效措施防止路面污损、污水外流或者废弃物抛撒滴漏，
正向行为及其限定核对
-/
def check_e4c724de63d9_32 : Rule :=
  ⟨"装饰装修、广告制作、物流服务、再生资源回收、车辆修理和清洗等各类经营者，", .duty, none, "采取", "有效措施防止路面污损、污水外流或者废弃物抛撒滴漏"⟩
theorem rule_e4c724de63d9_32 (e : Evidence) :
    review check_e4c724de63d9_32 e = .fulfilled ∨ review check_e4c724de63d9_32 e = .exercised ∨
      review check_e4c724de63d9_32 e = .prohibited ↔ occurred check_e4c724de63d9_32 e :=
  event_iff check_e4c724de63d9_32 e
example : tests check_e4c724de63d9_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十六条（节选）　国家机关、国有企业、事业单位和使用财政性资金的其他组织等应当实行绿色办公，
正向行为及其限定核对
-/
def check_9ddc0d9a03f8_26 : Rule :=
  ⟨"国家机关、国有企业、事业单位和使用财政性资金的其他组织等", .duty, none, "实行", "绿色办公"⟩
theorem rule_9ddc0d9a03f8_26 (e : Evidence) :
    review check_9ddc0d9a03f8_26 e = .fulfilled ∨ review check_9ddc0d9a03f8_26 e = .exercised ∨
      review check_9ddc0d9a03f8_26 e = .prohibited ↔ occurred check_9ddc0d9a03f8_26 e :=
  event_iff check_9ddc0d9a03f8_26 e
example : tests check_9ddc0d9a03f8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
