import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十七条（节选）　公园内水、电、燃气等市政管线应隐蔽设置，不得破坏公园景观，
禁止行为与对象同案核对
-/
def check_150ddaea0c1c_17 : Rule :=
  ⟨"公园内水、电、燃气等市政管线应隐蔽设置，", .ban, none, "破坏", "公园景观"⟩
theorem rule_150ddaea0c1c_17 (e : Evidence) :
    review check_150ddaea0c1c_17 e = .fulfilled ∨ review check_150ddaea0c1c_17 e = .exercised ∨
      review check_150ddaea0c1c_17 e = .prohibited ↔ occurred check_150ddaea0c1c_17 e :=
  event_iff check_150ddaea0c1c_17 e
example : tests check_150ddaea0c1c_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十三条（节选）　禁止占用城市道路开展棋牌等娱乐活动。
禁止行为与对象同案核对
-/
def check_20990d653258_23 : Rule :=
  ⟨"", .ban, none, "占用", "城市道路开展棋牌等娱乐活动"⟩
theorem rule_20990d653258_23 (e : Evidence) :
    review check_20990d653258_23 e = .fulfilled ∨ review check_20990d653258_23 e = .exercised ∨
      review check_20990d653258_23 e = .prohibited ↔ occurred check_20990d653258_23 e :=
  event_iff check_20990d653258_23 e
example : tests check_20990d653258_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
