import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十条（节选）　开发、利用森林公园内的水资源，必须保障生态基流。
正向行为及其限定核对
-/
def check_61a10b6a14ea_20 : Rule :=
  ⟨"开发、利用森林公园内的水资源，", .duty, none, "保障", "生态基流"⟩
theorem rule_61a10b6a14ea_20 (e : Evidence) :
    review check_61a10b6a14ea_20 e = .fulfilled ∨ review check_61a10b6a14ea_20 e = .exercised ∨
      review check_61a10b6a14ea_20 e = .prohibited ↔ occurred check_61a10b6a14ea_20 e :=
  event_iff check_61a10b6a14ea_20 e
example : tests check_61a10b6a14ea_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第六条（节选）　充电设施运营主体应当保障充电设施安全稳定运行，
正向行为及其限定核对
-/
def check_45a106cf7647_6 : Rule :=
  ⟨"充电设施运营主体", .duty, none, "保障", "充电设施安全稳定运行"⟩
theorem rule_45a106cf7647_6 (e : Evidence) :
    review check_45a106cf7647_6 e = .fulfilled ∨ review check_45a106cf7647_6 e = .exercised ∨
      review check_45a106cf7647_6 e = .prohibited ↔ occurred check_45a106cf7647_6 e :=
  event_iff check_45a106cf7647_6 e
example : tests check_45a106cf7647_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十八条（节选）　资江流域从事水产养殖应当保护水域生态环境，
正向行为及其限定核对
-/
def check_38abec50d712_18 : Rule :=
  ⟨"资江流域从事水产养殖", .duty, none, "保护", "水域生态环境"⟩
theorem rule_38abec50d712_18 (e : Evidence) :
    review check_38abec50d712_18 e = .fulfilled ∨ review check_38abec50d712_18 e = .exercised ∨
      review check_38abec50d712_18 e = .prohibited ↔ occurred check_38abec50d712_18 e :=
  event_iff check_38abec50d712_18 e
example : tests check_38abec50d712_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
