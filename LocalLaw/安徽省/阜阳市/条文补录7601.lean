import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_e41234da860d_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_e41234da860d_5 (e : Evidence) :
    review check_e41234da860d_5 e = .fulfilled ∨ review check_e41234da860d_5 e = .exercised ∨
      review check_e41234da860d_5 e = .prohibited ↔ occurred check_e41234da860d_5 e :=
  event_iff check_e41234da860d_5 e
example : tests check_e41234da860d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十一条（节选）　建设单位应当提供前期物业管理开办费，
正向行为及其限定核对
-/
def check_abd2098a1b60_21 : Rule :=
  ⟨"建设单位", .duty, none, "提供", "前期物业管理开办费"⟩
theorem rule_abd2098a1b60_21 (e : Evidence) :
    review check_abd2098a1b60_21 e = .fulfilled ∨ review check_abd2098a1b60_21 e = .exercised ∨
      review check_abd2098a1b60_21 e = .prohibited ↔ occurred check_abd2098a1b60_21 e :=
  event_iff check_abd2098a1b60_21 e
example : tests check_abd2098a1b60_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十七条（节选）　经批准取用地下水的单位和个人，应当委托具有相应资质的凿井施工单位按照取水申请批准文件的规定开凿取水井。
正向行为及其限定核对
-/
def check_399ec06182be_17 : Rule :=
  ⟨"经批准取用地下水的单位和个人，", .duty, none, "委托", "具有相应资质的凿井施工单位按照取水申请批准文件的规定开凿取水井"⟩
theorem rule_399ec06182be_17 (e : Evidence) :
    review check_399ec06182be_17 e = .fulfilled ∨ review check_399ec06182be_17 e = .exercised ∨
      review check_399ec06182be_17 e = .prohibited ↔ occurred check_399ec06182be_17 e :=
  event_iff check_399ec06182be_17 e
example : tests check_399ec06182be_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十四条（节选）　在再生水输配管网覆盖区域内，工业生产应当使用符合用水水质要求的再生水；
正向行为及其限定核对
-/
def check_399ec06182be_24 : Rule :=
  ⟨"在再生水输配管网覆盖区域内，工业生产", .duty, none, "使用", "符合用水水质要求的再生水"⟩
theorem rule_399ec06182be_24 (e : Evidence) :
    review check_399ec06182be_24 e = .fulfilled ∨ review check_399ec06182be_24 e = .exercised ∨
      review check_399ec06182be_24 e = .prohibited ↔ occurred check_399ec06182be_24 e :=
  event_iff check_399ec06182be_24 e
example : tests check_399ec06182be_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第十七条（节选）　城市中的建筑物、构筑物、道路、园林绿化、公共场所、施工工地、水域、居住区和城市照明、户外广告、标识等各类设施应当符合城市容貌标准，
正向行为及其限定核对
-/
def check_9747cfaed074_17 : Rule :=
  ⟨"城市中的建筑物、构筑物、道路、园林绿化、公共场所、施工工地、水域、居住区和城市照明、户外广告、标识等各类设施", .duty, none, "符合", "城市容貌标准"⟩
theorem rule_9747cfaed074_17 (e : Evidence) :
    review check_9747cfaed074_17 e = .fulfilled ∨ review check_9747cfaed074_17 e = .exercised ∨
      review check_9747cfaed074_17 e = .prohibited ↔ occurred check_9747cfaed074_17 e :=
  event_iff check_9747cfaed074_17 e
example : tests check_9747cfaed074_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十五条（节选）　在城市规划和建设中应当合理安排地上、地下管线的位置和走向，
正向行为及其限定核对
-/
def check_a46551985046_15 : Rule :=
  ⟨"在城市规划和建设中", .duty, (some "合理"), "安排", "地上、地下管线的位置和走向"⟩
theorem rule_a46551985046_15 (e : Evidence) :
    review check_a46551985046_15 e = .fulfilled ∨ review check_a46551985046_15 e = .exercised ∨
      review check_a46551985046_15 e = .prohibited ↔ occurred check_a46551985046_15 e :=
  event_iff check_a46551985046_15 e
example : tests check_a46551985046_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十四条（节选）　从事燃气经营活动的企业，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_20b1da958355_14 : Rule :=
  ⟨"从事燃气经营活动的企业，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_20b1da958355_14 (e : Evidence) :
    review check_20b1da958355_14 e = .fulfilled ∨ review check_20b1da958355_14 e = .exercised ∨
      review check_20b1da958355_14 e = .prohibited ↔ occurred check_20b1da958355_14 e :=
  event_iff check_20b1da958355_14 e
example : tests check_20b1da958355_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
