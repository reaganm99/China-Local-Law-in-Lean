import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十三条（节选）　在遗产区内拍摄影视作品、科学考察或者举办大型活动等，应当征得遗产点保护机构同意，
正向行为及其限定核对
-/
def check_706626cb4662_23 : Rule :=
  ⟨"在遗产区内拍摄影视作品、科学考察或者举办大型活动等，", .duty, none, "征得", "遗产点保护机构同意"⟩
theorem rule_706626cb4662_23 (e : Evidence) :
    review check_706626cb4662_23 e = .fulfilled ∨ review check_706626cb4662_23 e = .exercised ∨
      review check_706626cb4662_23 e = .prohibited ↔ occurred check_706626cb4662_23 e :=
  event_iff check_706626cb4662_23 e
example : tests check_706626cb4662_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第八条（节选）　文化旅游经营者、旅游者应当保护文化旅游资源，
正向行为及其限定核对
-/
def check_046eb2027b2f_8 : Rule :=
  ⟨"文化旅游经营者、旅游者", .duty, none, "保护", "文化旅游资源"⟩
theorem rule_046eb2027b2f_8 (e : Evidence) :
    review check_046eb2027b2f_8 e = .fulfilled ∨ review check_046eb2027b2f_8 e = .exercised ∨
      review check_046eb2027b2f_8 e = .prohibited ↔ occurred check_046eb2027b2f_8 e :=
  event_iff check_046eb2027b2f_8 e
example : tests check_046eb2027b2f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
