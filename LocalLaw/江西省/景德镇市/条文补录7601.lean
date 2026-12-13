import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第九条（节选）　地下管线规划管理是城市规划管理的重要内容，供水、排水、燃气、电力、通信、广播电视等地下管线工程应当服从地下管线规划管理。
正向行为及其限定核对
-/
def check_cb9c55c4cc90_9 : Rule :=
  ⟨"地下管线规划管理是城市规划管理的重要内容，供水、排水、燃气、电力、通信、广播电视等地下管线工程", .duty, none, "服从", "地下管线规划管理"⟩
theorem rule_cb9c55c4cc90_9 (e : Evidence) :
    review check_cb9c55c4cc90_9 e = .fulfilled ∨ review check_cb9c55c4cc90_9 e = .exercised ∨
      review check_cb9c55c4cc90_9 e = .prohibited ↔ occurred check_cb9c55c4cc90_9 e :=
  event_iff check_cb9c55c4cc90_9 e
example : tests check_cb9c55c4cc90_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十四条（节选）　维护和管理责任人应当加强日常维护和安全运行管理，
正向行为及其限定核对
-/
def check_b059d200837b_24 : Rule :=
  ⟨"维护和管理责任人", .duty, none, "加强", "日常维护和安全运行管理"⟩
theorem rule_b059d200837b_24 (e : Evidence) :
    review check_b059d200837b_24 e = .fulfilled ∨ review check_b059d200837b_24 e = .exercised ∨
      review check_b059d200837b_24 e = .prohibited ↔ occurred check_b059d200837b_24 e :=
  event_iff check_b059d200837b_24 e
example : tests check_b059d200837b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第三条（节选）　御窑厂遗址保护管理工作应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_8e12f0863989_3 : Rule :=
  ⟨"御窑厂遗址保护管理工作", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_8e12f0863989_3 (e : Evidence) :
    review check_8e12f0863989_3 e = .fulfilled ∨ review check_8e12f0863989_3 e = .exercised ∨
      review check_8e12f0863989_3 e = .prohibited ↔ occurred check_8e12f0863989_3 e :=
  event_iff check_8e12f0863989_3 e
example : tests check_8e12f0863989_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第六条（节选）　企事业单位、社会团体、其他组织和个人应当参与文明行为促进活动，
正向行为及其限定核对
-/
def check_1a007cf594d0_6 : Rule :=
  ⟨"企事业单位、社会团体、其他组织和个人", .duty, none, "参与", "文明行为促进活动"⟩
theorem rule_1a007cf594d0_6 (e : Evidence) :
    review check_1a007cf594d0_6 e = .fulfilled ∨ review check_1a007cf594d0_6 e = .exercised ∨
      review check_1a007cf594d0_6 e = .prohibited ↔ occurred check_1a007cf594d0_6 e :=
  event_iff check_1a007cf594d0_6 e
example : tests check_1a007cf594d0_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十六条（节选）　在瓷业文化遗产区内拍摄影视作品、开展科学考察或者举办大型活动等，应当征得瓷业文化遗产保护管理机构同意，
正向行为及其限定核对
-/
def check_aead137d30ba_16 : Rule :=
  ⟨"在瓷业文化遗产区内拍摄影视作品、开展科学考察或者举办大型活动等，", .duty, none, "征得", "瓷业文化遗产保护管理机构同意"⟩
theorem rule_aead137d30ba_16 (e : Evidence) :
    review check_aead137d30ba_16 e = .fulfilled ∨ review check_aead137d30ba_16 e = .exercised ∨
      review check_aead137d30ba_16 e = .prohibited ↔ occurred check_aead137d30ba_16 e :=
  event_iff check_aead137d30ba_16 e
example : tests check_aead137d30ba_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十八条（节选）　4.保守商业秘密，保护知识产权，不得损害陶瓷传统制作技艺项目保护单位形象及合法权益。
禁止行为与对象同案核对
-/
def check_1b8a3df69929_28 : Rule :=
  ⟨"4.保守商业秘密，保护知识产权，", .ban, none, "损害", "陶瓷传统制作技艺项目保护单位形象及合法权益"⟩
theorem rule_1b8a3df69929_28 (e : Evidence) :
    review check_1b8a3df69929_28 e = .fulfilled ∨ review check_1b8a3df69929_28 e = .exercised ∨
      review check_1b8a3df69929_28 e = .prohibited ↔ occurred check_1b8a3df69929_28 e :=
  event_iff check_1b8a3df69929_28 e
example : tests check_1b8a3df69929_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十四条（节选）　瑶里古镇历史地段保护范围内的历史街巷应当保持原有的视线走廊以及空间尺度，
正向行为及其限定核对
-/
def check_c261f9d6802e_24 : Rule :=
  ⟨"瑶里古镇历史地段保护范围内的历史街巷", .duty, none, "保持", "原有的视线走廊以及空间尺度"⟩
theorem rule_c261f9d6802e_24 (e : Evidence) :
    review check_c261f9d6802e_24 e = .fulfilled ∨ review check_c261f9d6802e_24 e = .exercised ∨
      review check_c261f9d6802e_24 e = .prohibited ↔ occurred check_c261f9d6802e_24 e :=
  event_iff check_c261f9d6802e_24 e
example : tests check_c261f9d6802e_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十九条（节选）　进入风景名胜区的车辆，应当服从风景名胜区管委会的管理，
正向行为及其限定核对
-/
def check_c261f9d6802e_39 : Rule :=
  ⟨"进入风景名胜区的车辆，", .duty, none, "服从", "风景名胜区管委会的管理"⟩
theorem rule_c261f9d6802e_39 (e : Evidence) :
    review check_c261f9d6802e_39 e = .fulfilled ∨ review check_c261f9d6802e_39 e = .exercised ∨
      review check_c261f9d6802e_39 e = .prohibited ↔ occurred check_c261f9d6802e_39 e :=
  event_iff check_c261f9d6802e_39 e
example : tests check_c261f9d6802e_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
