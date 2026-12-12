import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十五条（节选）　村（居）民应当自觉做好下列庭院内外保洁：（一）保持农具堆放间、仓房、畜禽养殖棚圈等建筑物、构筑物整洁完好；（二）清除残墙断壁、废弃物；
列举前两项分别核对
-/
def check_e94d9ca5beb4_25 : Rule :=
  ⟨"村（居）民应当自觉做好下列庭院内外保洁", .must, "保持农具堆放间、仓房、畜禽养殖棚圈等建筑物、构筑物整洁完好", "清除残墙断壁、废弃物"⟩
theorem rule_e94d9ca5beb4_25 (e : Evidence) (i : Position) :
    review check_e94d9ca5beb4_25 e i = .fulfilled ↔
    e.applies check_e94d9ca5beb4_25 i (words check_e94d9ca5beb4_25 i) = .yes ∧
    e.fact check_e94d9ca5beb4_25 i (words check_e94d9ca5beb4_25 i) = .yes :=
  positive_iff check_e94d9ca5beb4_25 e i
example : tests check_e94d9ca5beb4_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第八条（节选）　本条例所称业主包括：（一）依法登记取得房屋所有权的；（二）因人民法院、仲裁委员会的生效法律文书等取得房屋所有权的；
列举前两项归类核对
-/
def check_f8d46ccd85fa_8 : Rule :=
  ⟨"本条例所称业主包括", .member, "依法登记取得房屋所有权的", "因人民法院、仲裁委员会的生效法律文书等取得房屋所有权的"⟩
theorem rule_f8d46ccd85fa_8 (e : Evidence) (i : Position) :
    review check_f8d46ccd85fa_8 e i = .listed ↔
    e.applies check_f8d46ccd85fa_8 i (words check_f8d46ccd85fa_8 i) = .yes ∧
    e.fact check_f8d46ccd85fa_8 i (words check_f8d46ccd85fa_8 i) = .yes :=
  positive_iff check_f8d46ccd85fa_8 e i
example : tests check_f8d46ccd85fa_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十一条（节选）　业主在物业管理活动中履行以下义务：（一）遵守管理规约、业主大会议事规则；（二）按照合同约定支付物业服务费和其他应当由业主共同分摊的费用；
列举前两项归类核对
-/
def check_f8d46ccd85fa_11 : Rule :=
  ⟨"业主在物业管理活动中履行以下义务", .member, "遵守管理规约、业主大会议事规则", "按照合同约定支付物业服务费和其他应当由业主共同分摊的费用"⟩
theorem rule_f8d46ccd85fa_11 (e : Evidence) (i : Position) :
    review check_f8d46ccd85fa_11 e i = .listed ↔
    e.applies check_f8d46ccd85fa_11 i (words check_f8d46ccd85fa_11 i) = .yes ∧
    e.fact check_f8d46ccd85fa_11 i (words check_f8d46ccd85fa_11 i) = .yes :=
  positive_iff check_f8d46ccd85fa_11 e i
example : tests check_f8d46ccd85fa_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
