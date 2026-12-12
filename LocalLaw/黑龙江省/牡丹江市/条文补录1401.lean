import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第三条（节选）　镜泊湖水域船舶管理应当坚持生态优先、保障安全、总量控制、分类管理的原则。
并列原则核对
-/
def check_e1e2cd7aaa95_3 : Rule := ⟨.principles, "镜泊湖水域船舶管理", "坚持", "生态优先", ["保障安全", "总量控制", "分类管理"]⟩
theorem rule_e1e2cd7aaa95_3 (e : Evidence) :
    review check_e1e2cd7aaa95_3 e = .unmet ↔ gap check_e1e2cd7aaa95_3 e :=
  gap_iff check_e1e2cd7aaa95_3 e
example : tests check_e1e2cd7aaa95_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十八条（节选）　镜泊湖水域的船舶应当遵守码头（停靠点）环保要求和安全、治安、消防等管理规定。
规定要求核对
-/
def check_e1e2cd7aaa95_18 : Rule := ⟨.provisions, "镜泊湖水域的船舶", "遵守", "码头（停靠点）环保要求和安全、治安、消防等管理规定", []⟩
theorem rule_e1e2cd7aaa95_18 (e : Evidence) :
    review check_e1e2cd7aaa95_18 e = .unmet ↔ gap check_e1e2cd7aaa95_18 e :=
  gap_iff check_e1e2cd7aaa95_18 e
example : tests check_e1e2cd7aaa95_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十三条（节选）　在镜泊湖及其集水区域开发旅游项目，应当符合相关规划，
规划方案核对
-/
def check_7621443fc67e_23 : Rule := ⟨.planning, "在镜泊湖及其集水区域开发旅游项目，", "符合", "相关规划", []⟩
theorem rule_7621443fc67e_23 (e : Evidence) :
    review check_7621443fc67e_23 e = .unmet ↔ gap check_7621443fc67e_23 e :=
  gap_iff check_7621443fc67e_23 e
example : tests check_7621443fc67e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
