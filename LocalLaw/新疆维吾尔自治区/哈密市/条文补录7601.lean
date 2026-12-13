import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第二十八条（节选）　养犬人饲养犬只不得干扰他人正常生活，
禁止行为与对象同案核对
-/
def check_057c25c95265_28 : Rule :=
  ⟨"养犬人饲养犬只", .ban, none, "干扰", "他人正常生活"⟩
theorem rule_057c25c95265_28 (e : Evidence) :
    review check_057c25c95265_28 e = .fulfilled ∨ review check_057c25c95265_28 e = .exercised ∨
      review check_057c25c95265_28 e = .prohibited ↔ occurred check_057c25c95265_28 e :=
  event_iff check_057c25c95265_28 e
example : tests check_057c25c95265_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十六条（节选）　进入交易市场的犬只，应当取得犬只免疫证明。
正向行为及其限定核对
-/
def check_057c25c95265_36 : Rule :=
  ⟨"进入交易市场的犬只，", .duty, none, "取得", "犬只免疫证明"⟩
theorem rule_057c25c95265_36 (e : Evidence) :
    review check_057c25c95265_36 e = .fulfilled ∨ review check_057c25c95265_36 e = .exercised ∨
      review check_057c25c95265_36 e = .prohibited ↔ occurred check_057c25c95265_36 e :=
  event_iff check_057c25c95265_36 e
example : tests check_057c25c95265_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_0e16491dc8bb_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_0e16491dc8bb_4 (e : Evidence) :
    review check_0e16491dc8bb_4 e = .fulfilled ∨ review check_0e16491dc8bb_4 e = .exercised ∨
      review check_0e16491dc8bb_4 e = .prohibited ↔ occurred check_0e16491dc8bb_4 e :=
  event_iff check_0e16491dc8bb_4 e
example : tests check_0e16491dc8bb_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_0e16491dc8bb_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_0e16491dc8bb_5 (e : Evidence) :
    review check_0e16491dc8bb_5 e = .fulfilled ∨ review check_0e16491dc8bb_5 e = .exercised ∨
      review check_0e16491dc8bb_5 e = .prohibited ↔ occurred check_0e16491dc8bb_5 e :=
  event_iff check_0e16491dc8bb_5 e
example : tests check_0e16491dc8bb_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第八条（节选）　立法所需经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_0e16491dc8bb_8 : Rule :=
  ⟨"立法所需经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_0e16491dc8bb_8 (e : Evidence) :
    review check_0e16491dc8bb_8 e = .fulfilled ∨ review check_0e16491dc8bb_8 e = .exercised ∨
      review check_0e16491dc8bb_8 e = .prohibited ↔ occurred check_0e16491dc8bb_8 e :=
  event_iff check_0e16491dc8bb_8 e
example : tests check_0e16491dc8bb_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十三条（节选）　对地方性法规起草过程中的重大分歧意见，起草单位和部门应当做好研究论证和协调工作。
正向行为及其限定核对
-/
def check_0e16491dc8bb_53 : Rule :=
  ⟨"对地方性法规起草过程中的重大分歧意见，起草单位和部门", .duty, none, "做好", "研究论证和协调工作"⟩
theorem rule_0e16491dc8bb_53 (e : Evidence) :
    review check_0e16491dc8bb_53 e = .fulfilled ∨ review check_0e16491dc8bb_53 e = .exercised ∨
      review check_0e16491dc8bb_53 e = .prohibited ↔ occurred check_0e16491dc8bb_53 e :=
  event_iff check_0e16491dc8bb_53 e
example : tests check_0e16491dc8bb_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十七条（节选）　配套建设的居家养老服务设施未经法定程序，不得擅自改变性质、用途或者拆除。
禁止行为明示修饰语核对
-/
def check_794d13e6434f_17 : Rule :=
  ⟨"配套建设的居家养老服务设施未经法定程序，", .ban, (some "擅自"), "改变", "性质、用途或者拆除"⟩
theorem rule_794d13e6434f_17 (e : Evidence) :
    review check_794d13e6434f_17 e = .fulfilled ∨ review check_794d13e6434f_17 e = .exercised ∨
      review check_794d13e6434f_17 e = .prohibited ↔ occurred check_794d13e6434f_17 e :=
  event_iff check_794d13e6434f_17 e
example : tests check_794d13e6434f_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十条（节选）　市、区（县）市场监督管理部门应当优化经营主体注销办理流程，
正向行为及其限定核对
-/
def check_b0f68332bc60_20 : Rule :=
  ⟨"市、区（县）市场监督管理部门", .duty, none, "优化", "经营主体注销办理流程"⟩
theorem rule_b0f68332bc60_20 (e : Evidence) :
    review check_b0f68332bc60_20 e = .fulfilled ∨ review check_b0f68332bc60_20 e = .exercised ∨
      review check_b0f68332bc60_20 e = .prohibited ↔ occurred check_b0f68332bc60_20 e :=
  event_iff check_b0f68332bc60_20 e
example : tests check_b0f68332bc60_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
