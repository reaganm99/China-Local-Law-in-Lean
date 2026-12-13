import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三条（节选）　制定本市地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_fdd75db03942_3 : Rule :=
  ⟨"制定本市地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_fdd75db03942_3 (e : Evidence) :
    review check_fdd75db03942_3 e = .fulfilled ∨ review check_fdd75db03942_3 e = .exercised ∨
      review check_fdd75db03942_3 e = .prohibited ↔ occurred check_fdd75db03942_3 e :=
  event_iff check_fdd75db03942_3 e
example : tests check_fdd75db03942_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十二条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_fdd75db03942_62 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_fdd75db03942_62 (e : Evidence) :
    review check_fdd75db03942_62 e = .fulfilled ∨ review check_fdd75db03942_62 e = .exercised ∨
      review check_fdd75db03942_62 e = .prohibited ↔ occurred check_fdd75db03942_62 e :=
  event_iff check_fdd75db03942_62 e
example : tests check_fdd75db03942_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第十九条（节选）　设计单位应当保证设计成果的真实性和准确性。
正向行为及其限定核对
-/
def check_086cb1fe16be_19 : Rule :=
  ⟨"设计单位", .duty, none, "保证", "设计成果的真实性和准确性"⟩
theorem rule_086cb1fe16be_19 (e : Evidence) :
    review check_086cb1fe16be_19 e = .fulfilled ∨ review check_086cb1fe16be_19 e = .exercised ∨
      review check_086cb1fe16be_19 e = .prohibited ↔ occurred check_086cb1fe16be_19 e :=
  event_iff check_086cb1fe16be_19 e
example : tests check_086cb1fe16be_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十八条（节选）　从事车辆清洗修理、废品收购和废弃物接纳作业的，不得占用城市道路、人行道和其他公共场所经营，
禁止行为与对象同案核对
-/
def check_ce749d8b58c7_18 : Rule :=
  ⟨"从事车辆清洗修理、废品收购和废弃物接纳作业的，", .ban, none, "占用", "城市道路、人行道和其他公共场所经营"⟩
theorem rule_ce749d8b58c7_18 (e : Evidence) :
    review check_ce749d8b58c7_18 e = .fulfilled ∨ review check_ce749d8b58c7_18 e = .exercised ∨
      review check_ce749d8b58c7_18 e = .prohibited ↔ occurred check_ce749d8b58c7_18 e :=
  event_iff check_ce749d8b58c7_18 e
example : tests check_ce749d8b58c7_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十八条（节选）　公共厕所、公用厕所应当设置明显、可识别的标志，
正向行为及其限定核对
-/
def check_ce749d8b58c7_28 : Rule :=
  ⟨"公共厕所、公用厕所", .duty, none, "设置", "明显、可识别的标志"⟩
theorem rule_ce749d8b58c7_28 (e : Evidence) :
    review check_ce749d8b58c7_28 e = .fulfilled ∨ review check_ce749d8b58c7_28 e = .exercised ∨
      review check_ce749d8b58c7_28 e = .prohibited ↔ occurred check_ce749d8b58c7_28 e :=
  event_iff check_ce749d8b58c7_28 e
example : tests check_ce749d8b58c7_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十三条（节选）　城市道路两侧种植的行道树应当选择适应城市道路环境条件、符合交通安全要求、与道路景观相协调、地方特色鲜明的树种。
正向行为及其限定核对
-/
def check_745aa61d92a0_13 : Rule :=
  ⟨"城市道路两侧种植的行道树", .duty, none, "选择", "适应城市道路环境条件、符合交通安全要求、与道路景观相协调、地方特色鲜明的树种"⟩
theorem rule_745aa61d92a0_13 (e : Evidence) :
    review check_745aa61d92a0_13 e = .fulfilled ∨ review check_745aa61d92a0_13 e = .exercised ∨
      review check_745aa61d92a0_13 e = .prohibited ↔ occurred check_745aa61d92a0_13 e :=
  event_iff check_745aa61d92a0_13 e
example : tests check_745aa61d92a0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十八条（节选）　石山应当实行封山育林与人工造林相结合、群众造林与专业队伍造林相结合进行绿化。
正向行为及其限定核对
-/
def check_745aa61d92a0_28 : Rule :=
  ⟨"石山", .duty, none, "实行", "封山育林与人工造林相结合、群众造林与专业队伍造林相结合进行绿化"⟩
theorem rule_745aa61d92a0_28 (e : Evidence) :
    review check_745aa61d92a0_28 e = .fulfilled ∨ review check_745aa61d92a0_28 e = .exercised ∨
      review check_745aa61d92a0_28 e = .prohibited ↔ occurred check_745aa61d92a0_28 e :=
  event_iff check_745aa61d92a0_28 e
example : tests check_745aa61d92a0_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十一条（节选）　在漓江风景名胜区内从事水上游览经营活动的船舶应当具备法律、法规规定的条件，
正向行为及其限定核对
-/
def check_fdd725fcc9f1_21 : Rule :=
  ⟨"在漓江风景名胜区内从事水上游览经营活动的船舶", .duty, none, "具备", "法律、法规规定的条件"⟩
theorem rule_fdd725fcc9f1_21 (e : Evidence) :
    review check_fdd725fcc9f1_21 e = .fulfilled ∨ review check_fdd725fcc9f1_21 e = .exercised ∨
      review check_fdd725fcc9f1_21 e = .prohibited ↔ occurred check_fdd725fcc9f1_21 e :=
  event_iff check_fdd725fcc9f1_21 e
example : tests check_fdd725fcc9f1_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十六条（节选）　在经公布为文物保护单位的石刻的保护范围内和建设控制地带内的企业事业单位和其他生产经营者，不得违法排放大气污染物和污水。
禁止行为明示修饰语核对
-/
def check_3054a57c1cae_16 : Rule :=
  ⟨"在经公布为文物保护单位的石刻的保护范围内和建设控制地带内的企业事业单位和其他生产经营者，", .ban, (some "违法"), "排放", "大气污染物和污水"⟩
theorem rule_3054a57c1cae_16 (e : Evidence) :
    review check_3054a57c1cae_16 e = .fulfilled ∨ review check_3054a57c1cae_16 e = .exercised ∨
      review check_3054a57c1cae_16 e = .prohibited ↔ occurred check_3054a57c1cae_16 e :=
  event_iff check_3054a57c1cae_16 e
example : tests check_3054a57c1cae_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三十六条（节选）　石刻的讲解应当体现石刻的历史、文化、艺术、科学价值，
正向行为及其限定核对
-/
def check_3054a57c1cae_36 : Rule :=
  ⟨"石刻的讲解", .duty, none, "体现", "石刻的历史、文化、艺术、科学价值"⟩
theorem rule_3054a57c1cae_36 (e : Evidence) :
    review check_3054a57c1cae_36 e = .fulfilled ∨ review check_3054a57c1cae_36 e = .exercised ∨
      review check_3054a57c1cae_36 e = .prohibited ↔ occurred check_3054a57c1cae_36 e :=
  event_iff check_3054a57c1cae_36 e
example : tests check_3054a57c1cae_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
