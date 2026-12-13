import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十一条（节选）　诉求人不得歪曲捏造事实，
禁止行为与对象同案核对
-/
def check_53de64e33115_11 : Rule :=
  ⟨"诉求人", .ban, none, "歪曲", "捏造事实"⟩
theorem rule_53de64e33115_11 (e : Evidence) :
    review check_53de64e33115_11 e = .fulfilled ∨ review check_53de64e33115_11 e = .exercised ∨
      review check_53de64e33115_11 e = .prohibited ↔ occurred check_53de64e33115_11 e :=
  event_iff check_53de64e33115_11 e
example : tests check_53de64e33115_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第十四条（节选）　从事供热经营活动，应当依法取得供热经营许可证。
正向行为及其限定核对
-/
def check_bc7809cddabc_14 : Rule :=
  ⟨"从事供热经营活动，", .duty, (some "依法"), "取得", "供热经营许可证"⟩
theorem rule_bc7809cddabc_14 (e : Evidence) :
    review check_bc7809cddabc_14 e = .fulfilled ∨ review check_bc7809cddabc_14 e = .exercised ∨
      review check_bc7809cddabc_14 e = .prohibited ↔ occurred check_bc7809cddabc_14 e :=
  event_iff check_bc7809cddabc_14 e
example : tests check_bc7809cddabc_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十九条（节选）　用热的住宅小区（单位），其二级换热站应当具备独立设置的水表和电表，
正向行为及其限定核对
-/
def check_bc7809cddabc_29 : Rule :=
  ⟨"用热的住宅小区（单位），其二级换热站", .duty, none, "具备", "独立设置的水表和电表"⟩
theorem rule_bc7809cddabc_29 (e : Evidence) :
    review check_bc7809cddabc_29 e = .fulfilled ∨ review check_bc7809cddabc_29 e = .exercised ∨
      review check_bc7809cddabc_29 e = .prohibited ↔ occurred check_bc7809cddabc_29 e :=
  event_iff check_bc7809cddabc_29 e
example : tests check_bc7809cddabc_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_fa0e2ee84748_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_fa0e2ee84748_5 (e : Evidence) :
    review check_fa0e2ee84748_5 e = .fulfilled ∨ review check_fa0e2ee84748_5 e = .exercised ∨
      review check_fa0e2ee84748_5 e = .prohibited ↔ occurred check_fa0e2ee84748_5 e :=
  event_iff check_fa0e2ee84748_5 e
example : tests check_fa0e2ee84748_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第七条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_fa0e2ee84748_7 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_fa0e2ee84748_7 (e : Evidence) :
    review check_fa0e2ee84748_7 e = .fulfilled ∨ review check_fa0e2ee84748_7 e = .exercised ∨
      review check_fa0e2ee84748_7 e = .prohibited ↔ occurred check_fa0e2ee84748_7 e :=
  event_iff check_fa0e2ee84748_7 e
example : tests check_fa0e2ee84748_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第八条（节选）　制定地方性法规应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_fa0e2ee84748_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_fa0e2ee84748_8 (e : Evidence) :
    review check_fa0e2ee84748_8 e = .fulfilled ∨ review check_fa0e2ee84748_8 e = .exercised ∨
      review check_fa0e2ee84748_8 e = .prohibited ↔ occurred check_fa0e2ee84748_8 e :=
  event_iff check_fa0e2ee84748_8 e
example : tests check_fa0e2ee84748_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十四条（节选）　菏泽市城市总体规划、县城总体规划确定的规划建设用地范围外的街道办事处驻地城区，应当纳入菏泽市城市总体规划、县城总体规划的中心城区进行统一规划。
正向行为及其限定核对
-/
def check_9565b474d907_14 : Rule :=
  ⟨"菏泽市城市总体规划、县城总体规划确定的规划建设用地范围外的街道办事处驻地城区，", .duty, none, "纳入", "菏泽市城市总体规划、县城总体规划的中心城区进行统一规划"⟩
theorem rule_9565b474d907_14 (e : Evidence) :
    review check_9565b474d907_14 e = .fulfilled ∨ review check_9565b474d907_14 e = .exercised ∨
      review check_9565b474d907_14 e = .prohibited ↔ occurred check_9565b474d907_14 e :=
  event_iff check_9565b474d907_14 e
example : tests check_9565b474d907_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十八条（节选）　总体城市设计应当确定城市风貌特色，
正向行为及其限定核对
-/
def check_9565b474d907_18 : Rule :=
  ⟨"总体城市设计", .duty, none, "确定", "城市风貌特色"⟩
theorem rule_9565b474d907_18 (e : Evidence) :
    review check_9565b474d907_18 e = .fulfilled ∨ review check_9565b474d907_18 e = .exercised ∨
      review check_9565b474d907_18 e = .prohibited ↔ occurred check_9565b474d907_18 e :=
  event_iff check_9565b474d907_18 e
example : tests check_9565b474d907_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十条（节选）　国有土地使用权一经出让，任何建设单位和个人都不得擅自调整规划用地性质或者容积率。
禁止行为明示修饰语核对
-/
def check_9565b474d907_30 : Rule :=
  ⟨"国有土地使用权一经出让，任何建设单位和个人都", .ban, (some "擅自"), "调整", "规划用地性质或者容积率"⟩
theorem rule_9565b474d907_30 (e : Evidence) :
    review check_9565b474d907_30 e = .fulfilled ∨ review check_9565b474d907_30 e = .exercised ∨
      review check_9565b474d907_30 e = .prohibited ↔ occurred check_9565b474d907_30 e :=
  event_iff check_9565b474d907_30 e
example : tests check_9565b474d907_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十一条（节选）　城市绿地地下空间的建设利用，不得影响树木花草正常生长和绿地功能，
禁止行为与对象同案核对
-/
def check_599dd72c644a_21 : Rule :=
  ⟨"城市绿地地下空间的建设利用，", .ban, none, "影响", "树木花草正常生长和绿地功能"⟩
theorem rule_599dd72c644a_21 (e : Evidence) :
    review check_599dd72c644a_21 e = .fulfilled ∨ review check_599dd72c644a_21 e = .exercised ∨
      review check_599dd72c644a_21 e = .prohibited ↔ occurred check_599dd72c644a_21 e :=
  event_iff check_599dd72c644a_21 e
example : tests check_599dd72c644a_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第九条（节选）　餐厨废弃物收集运输、处置单位，应当依法取得餐厨废弃物收集运输、处置经营服务许可。
正向行为及其限定核对
-/
def check_e7f621587c86_9 : Rule :=
  ⟨"餐厨废弃物收集运输、处置单位，", .duty, (some "依法"), "取得", "餐厨废弃物收集运输、处置经营服务许可"⟩
theorem rule_e7f621587c86_9 (e : Evidence) :
    review check_e7f621587c86_9 e = .fulfilled ∨ review check_e7f621587c86_9 e = .exercised ∨
      review check_e7f621587c86_9 e = .prohibited ↔ occurred check_e7f621587c86_9 e :=
  event_iff check_e7f621587c86_9 e
example : tests check_e7f621587c86_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
