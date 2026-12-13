import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三条（节选）　本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、散布隐私等方式实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_169c35ea7c19_3 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、散布隐私等方式实施的身体、精神等侵害行为"⟩
theorem rule_169c35ea7c19_3 (e : Review) :
    assess check_169c35ea7c19_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_169c35ea7c19_3.term = .yes ∧
      ((e.description check_169c35ea7c19_3.meaning = .yes ∧ e.usage check_169c35ea7c19_3.term = .no) ∨
       (e.description check_169c35ea7c19_3.meaning = .no ∧ e.usage check_169c35ea7c19_3.term = .yes)) :=
  conflict_iff check_169c35ea7c19_3 e
example : tests check_169c35ea7c19_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第三十九条（节选）　（五）主要林木是指国务院林业主管部门和省人民政府林业主管部门确定并公布的林木。
地方文件明列术语与完整释义
-/
def check_b940776861cd_39 : Rule :=
  ⟨"主要林木", "国务院林业主管部门和省人民政府林业主管部门确定并公布的林木"⟩
theorem rule_b940776861cd_39 (e : Review) :
    assess check_b940776861cd_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b940776861cd_39.term = .yes ∧
      ((e.description check_b940776861cd_39.meaning = .yes ∧ e.usage check_b940776861cd_39.term = .no) ∨
       (e.description check_b940776861cd_39.meaning = .no ∧ e.usage check_b940776861cd_39.term = .yes)) :=
  conflict_iff check_b940776861cd_39 e
example : tests check_b940776861cd_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十九条（节选）　（七）极小种群物种，是指分布地域狭窄或者呈间断分布，长期受到外界因素胁迫干扰，呈现出种群退化和数量持续减少，种群及个体数量都极少，已经低于稳定存活界限的最小生存种群，而随时濒临灭绝的野生动植物种类；
地方文件明列术语与完整释义
-/
def check_79a220f59bf1_39 : Rule :=
  ⟨"极小种群物种", "分布地域狭窄或者呈间断分布，长期受到外界因素胁迫干扰，呈现出种群退化和数量持续减少，种群及个体数量都极少，已经低于稳定存活界限的最小生存种群，而随时濒临灭绝的野生动植物种类"⟩
theorem rule_79a220f59bf1_39 (e : Review) :
    assess check_79a220f59bf1_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_79a220f59bf1_39.term = .yes ∧
      ((e.description check_79a220f59bf1_39.meaning = .yes ∧ e.usage check_79a220f59bf1_39.term = .no) ∨
       (e.description check_79a220f59bf1_39.meaning = .no ∧ e.usage check_79a220f59bf1_39.term = .yes)) :=
  conflict_iff check_79a220f59bf1_39 e
example : tests check_79a220f59bf1_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
