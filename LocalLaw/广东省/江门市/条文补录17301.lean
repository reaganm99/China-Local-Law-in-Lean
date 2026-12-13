import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第四十三条（节选）　本条例所称老年人是指具有本市户籍的六十周岁以上公民。
地方用语在完整释义下的个案归类
-/
def check_84d14424f208_43 : Rule :=
  ⟨"老年人", "具有本市户籍的六十周岁以上公民"⟩
theorem rule_84d14424f208_43 (e : Review) :
    assess check_84d14424f208_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84d14424f208_43.term = .yes ∧
      ((e.description check_84d14424f208_43.meaning = .yes ∧ e.usage check_84d14424f208_43.term = .no) ∨
       (e.description check_84d14424f208_43.meaning = .no ∧ e.usage check_84d14424f208_43.term = .yes)) :=
  conflict_iff check_84d14424f208_43 e
example : tests check_84d14424f208_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第三条（节选）　本条例所称门楼号，是指公安机关依据民政部门公布的标准地名，对建筑物编制的、反映建筑物及其门户具体地理位置的标准地址名称。
地方用语在完整释义下的个案归类
-/
def check_27c11633c76a_3 : Rule :=
  ⟨"门楼号", "公安机关依据民政部门公布的标准地名，对建筑物编制的、反映建筑物及其门户具体地理位置的标准地址名称"⟩
theorem rule_27c11633c76a_3 (e : Review) :
    assess check_27c11633c76a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27c11633c76a_3.term = .yes ∧
      ((e.description check_27c11633c76a_3.meaning = .yes ∧ e.usage check_27c11633c76a_3.term = .no) ∨
       (e.description check_27c11633c76a_3.meaning = .no ∧ e.usage check_27c11633c76a_3.term = .yes)) :=
  conflict_iff check_27c11633c76a_3 e
example : tests check_27c11633c76a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
