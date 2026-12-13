import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第五十六条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_75f964af02f9_56 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_75f964af02f9_56 (e : Evidence) :
    review check_75f964af02f9_56 e = .fulfilled ∨ review check_75f964af02f9_56 e = .exercised ∨
      review check_75f964af02f9_56 e = .prohibited ↔ occurred check_75f964af02f9_56 e :=
  event_iff check_75f964af02f9_56 e
example : tests check_75f964af02f9_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第二十条（节选）　新增用于观光游览等经营服务的车辆和船舶，应当使用电力、天然气等符合国家标准的清洁能源。
正向行为及其限定核对
-/
def check_44e3c0022ed4_20 : Rule :=
  ⟨"新增用于观光游览等经营服务的车辆和船舶，", .duty, none, "使用", "电力、天然气等符合国家标准的清洁能源"⟩
theorem rule_44e3c0022ed4_20 (e : Evidence) :
    review check_44e3c0022ed4_20 e = .fulfilled ∨ review check_44e3c0022ed4_20 e = .exercised ∨
      review check_44e3c0022ed4_20 e = .prohibited ↔ occurred check_44e3c0022ed4_20 e :=
  event_iff check_44e3c0022ed4_20 e
example : tests check_44e3c0022ed4_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
