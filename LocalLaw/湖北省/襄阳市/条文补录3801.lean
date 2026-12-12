import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第四条（节选）　古山寨保护应当遵循保护第一、加强管理、挖掘价值、有效利用的原则。
原则适用核对
-/
def check_16098b8f2cf0_4 : Rule := ⟨"古山寨保护", none, .principle, "保护第一、加强管理、挖掘价值、有效利用的原则",
    "保护第一", ["加强管理", "挖掘价值", "有效利用"], none⟩
theorem rule_16098b8f2cf0_4 (e : Evidence) :
    review check_16098b8f2cf0_4 e = .unmet ↔ gap check_16098b8f2cf0_4 e :=
  gap_iff check_16098b8f2cf0_4 e
example : tests check_16098b8f2cf0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第四条（节选）　生活垃圾治理应当遵循政府主导、全民参与、源头治理、分类管理、全程监管、因地制宜的原则。
原则适用核对
-/
def check_c79171b821f6_4 : Rule := ⟨"生活垃圾治理", none, .principle, "政府主导、全民参与、源头治理、分类管理、全程监管、因地制宜的原则",
    "政府主导、全民参与、源头治理、分类管理、全程监管、因地制宜的原则", [], none⟩
theorem rule_c79171b821f6_4 (e : Evidence) :
    review check_c79171b821f6_4 e = .unmet ↔ gap check_c79171b821f6_4 e :=
  gap_iff check_c79171b821f6_4 e
example : tests check_c79171b821f6_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第四十三条（节选）　襄阳高新技术产业开发区管委会、东津新区（经开区）管委会、鱼梁洲经济开发区管委会应当按照本条例规定，负责做好本辖区内文明行为促进工作。
依规办理核对
-/
def check_67eb48eeb82e_43 : Rule := ⟨"襄阳高新技术产业开发区管委会、东津新区（经开区）管委会、鱼梁洲经济开发区管委会", none, .applyRule, "本条例规定",
    "本条例规定", [], some "负责做好本辖区内文明行为促进工作"⟩
theorem rule_67eb48eeb82e_43 (e : Evidence) :
    review check_67eb48eeb82e_43 e = .unmet ↔ gap check_67eb48eeb82e_43 e :=
  gap_iff check_67eb48eeb82e_43 e
example : tests check_67eb48eeb82e_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三条（节选）　沮漳河流域保护应当坚持生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_44290cc1c61a_3 : Rule := ⟨"沮漳河流域保护", none, .principle, "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则",
    "生态优先、绿色发展、统筹协调、系统治理、公众参与、损害担责的原则", [], none⟩
theorem rule_44290cc1c61a_3 (e : Evidence) :
    review check_44290cc1c61a_3 e = .unmet ↔ gap check_44290cc1c61a_3 e :=
  gap_iff check_44290cc1c61a_3 e
example : tests check_44290cc1c61a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第三条（节选）　鱼梁洲生态保护应当遵循生态优先、预防为主、综合治理、社会参与、绿色发展的原则。
原则适用核对
-/
def check_af7edc5a3775_3 : Rule := ⟨"鱼梁洲生态保护", none, .principle, "生态优先、预防为主、综合治理、社会参与、绿色发展的原则",
    "生态优先、预防为主、综合治理、社会参与、绿色发展的原则", [], none⟩
theorem rule_af7edc5a3775_3 (e : Evidence) :
    review check_af7edc5a3775_3 e = .unmet ↔ gap check_af7edc5a3775_3 e :=
  gap_iff check_af7edc5a3775_3 e
example : tests check_af7edc5a3775_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
