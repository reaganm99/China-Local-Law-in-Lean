import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七十七条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2655412843ea_77 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2655412843ea_77 (e : Evidence) :
    review check_2655412843ea_77 e = .fulfilled ∨ review check_2655412843ea_77 e = .exercised ∨
      review check_2655412843ea_77 e = .prohibited ↔ occurred check_2655412843ea_77 e :=
  event_iff check_2655412843ea_77 e
example : tests check_2655412843ea_77 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十一条（节选）　在噪声敏感建筑物集中区域及其附近的街道、广场、公园等公共区域，每日十二时至十四时、二十二时至次日七时，不得使用乐器、扩音设备、抽打陀螺、甩响鞭以及其他发出高噪声方式进行娱乐健身活动，
禁止行为与对象同案核对
-/
def check_f9203c805ef7_11 : Rule :=
  ⟨"在噪声敏感建筑物集中区域及其附近的街道、广场、公园等公共区域，每日十二时至十四时、二十二时至次日七时，", .ban, none, "使用", "乐器、扩音设备、抽打陀螺、甩响鞭以及其他发出高噪声方式进行娱乐健身活动"⟩
theorem rule_f9203c805ef7_11 (e : Evidence) :
    review check_f9203c805ef7_11 e = .fulfilled ∨ review check_f9203c805ef7_11 e = .exercised ∨
      review check_f9203c805ef7_11 e = .prohibited ↔ occurred check_f9203c805ef7_11 e :=
  event_iff check_f9203c805ef7_11 e
example : tests check_f9203c805ef7_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十八条（节选）　工业用水应当采用先进技术、工艺和设备，
正向行为及其限定核对
-/
def check_4e54edfe860c_18 : Rule :=
  ⟨"工业用水", .duty, none, "采用", "先进技术、工艺和设备"⟩
theorem rule_4e54edfe860c_18 (e : Evidence) :
    review check_4e54edfe860c_18 e = .fulfilled ∨ review check_4e54edfe860c_18 e = .exercised ∨
      review check_4e54edfe860c_18 e = .prohibited ↔ occurred check_4e54edfe860c_18 e :=
  event_iff check_4e54edfe860c_18 e
example : tests check_4e54edfe860c_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十四条（节选）　纯净水、矿泉水、饮料、酒类等以水为主要原料的生产企业，应当采用国家规定的节水工艺和技术，
正向行为及其限定核对
-/
def check_4e54edfe860c_34 : Rule :=
  ⟨"纯净水、矿泉水、饮料、酒类等以水为主要原料的生产企业，", .duty, none, "采用", "国家规定的节水工艺和技术"⟩
theorem rule_4e54edfe860c_34 (e : Evidence) :
    review check_4e54edfe860c_34 e = .fulfilled ∨ review check_4e54edfe860c_34 e = .exercised ∨
      review check_4e54edfe860c_34 e = .prohibited ↔ occurred check_4e54edfe860c_34 e :=
  event_iff check_4e54edfe860c_34 e
example : tests check_4e54edfe860c_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十五条（节选）　洗浴、游泳场馆、水上娱乐场所、滑雪场等高耗水服务业，应当采用国家规定的节约用水工艺和设施。
正向行为及其限定核对
-/
def check_4e54edfe860c_35 : Rule :=
  ⟨"洗浴、游泳场馆、水上娱乐场所、滑雪场等高耗水服务业，", .duty, none, "采用", "国家规定的节约用水工艺和设施"⟩
theorem rule_4e54edfe860c_35 (e : Evidence) :
    review check_4e54edfe860c_35 e = .fulfilled ∨ review check_4e54edfe860c_35 e = .exercised ∨
      review check_4e54edfe860c_35 e = .prohibited ↔ occurred check_4e54edfe860c_35 e :=
  event_iff check_4e54edfe860c_35 e
example : tests check_4e54edfe860c_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
