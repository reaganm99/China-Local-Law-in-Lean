import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十五条（节选）　登记机关、许可部门和其他相关监管部门发现所查处违法行为属于其他部门的管理权限的，应当依法移送其他有关部门处理；
条件与规范方向核对
-/
def check_9722add26f57_55 : Rule :=
  ⟨"登记机关、许可部门和其他相关监管部门发现所查处违法行为属于其他部门的管理权限", .condition, "", .duty, "依法移送其他有关部门处理"⟩
theorem rule_9722add26f57_55 (e : Evidence) :
    (review check_9722add26f57_55 e = .missing ∨ review check_9722add26f57_55 e = .prohibited) ↔
    conflict check_9722add26f57_55 e := conflict_iff check_9722add26f57_55 e
example : tests check_9722add26f57_55 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十七条（节选）　未建立计量标准的，使用者可以自行送计量技术机构检定或者校准。
条件与规范方向核对
-/
def check_ee598fe0c04e_17 : Rule :=
  ⟨"未建立计量标准", .condition, "使用者", .option, "自行送计量技术机构检定或者校准"⟩
theorem rule_ee598fe0c04e_17 (e : Evidence) :
    (review check_ee598fe0c04e_17 e = .missing ∨ review check_ee598fe0c04e_17 e = .prohibited) ↔
    conflict check_ee598fe0c04e_17 e := conflict_iff check_ee598fe0c04e_17 e
example : tests check_ee598fe0c04e_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十一条（节选）　未成年学生受到处分后有改正表现的，学校应当在其毕业前将处分记录从个人档案中消除。
条件与规范方向核对
-/
def check_a2efe1393b67_21 : Rule :=
  ⟨"未成年学生受到处分后有改正表现", .condition, "学校", .duty, "在其毕业前将处分记录从个人档案中消除"⟩
theorem rule_a2efe1393b67_21 (e : Evidence) :
    (review check_a2efe1393b67_21 e = .missing ∨ review check_a2efe1393b67_21 e = .prohibited) ↔
    conflict check_a2efe1393b67_21 e := conflict_iff check_a2efe1393b67_21 e
example : tests check_a2efe1393b67_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
