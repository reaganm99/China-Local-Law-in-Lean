import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第十八条（节选）　快递经营企业、智能快件箱运营企业及其从业人员应当保护用户信息安全，
正向行为及其限定核对
-/
def check_fcc82348d1ae_18 : Rule :=
  ⟨"快递经营企业、智能快件箱运营企业及其从业人员", .duty, none, "保护", "用户信息安全"⟩
theorem rule_fcc82348d1ae_18 (e : Evidence) :
    review check_fcc82348d1ae_18 e = .fulfilled ∨ review check_fcc82348d1ae_18 e = .exercised ∨
      review check_fcc82348d1ae_18 e = .prohibited ↔ occurred check_fcc82348d1ae_18 e :=
  event_iff check_fcc82348d1ae_18 e
example : tests check_fcc82348d1ae_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第十三条（节选）　公民应当共同维护社区公共文明，
正向行为及其限定核对
-/
def check_a072fd6734b9_13 : Rule :=
  ⟨"公民", .duty, (some "共同"), "维护", "社区公共文明"⟩
theorem rule_a072fd6734b9_13 (e : Evidence) :
    review check_a072fd6734b9_13 e = .fulfilled ∨ review check_a072fd6734b9_13 e = .exercised ∨
      review check_a072fd6734b9_13 e = .prohibited ↔ occurred check_a072fd6734b9_13 e :=
  event_iff check_a072fd6734b9_13 e
example : tests check_a072fd6734b9_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
