import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三条（节选）　本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式，或者利用其他手段实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_3bca8d2c5830_3 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式，或者利用其他手段实施的身体、精神等侵害行为"⟩
theorem rule_3bca8d2c5830_3 (e : Review) :
    assess check_3bca8d2c5830_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3bca8d2c5830_3.term = .yes ∧
      ((e.description check_3bca8d2c5830_3.meaning = .yes ∧ e.usage check_3bca8d2c5830_3.term = .no) ∨
       (e.description check_3bca8d2c5830_3.meaning = .no ∧ e.usage check_3bca8d2c5830_3.term = .yes)) :=
  conflict_iff check_3bca8d2c5830_3 e
example : tests check_3bca8d2c5830_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十七条（节选）　（一）办案机关是指依法行使侦查权、检察权和审判权的国家机关；
地方文件明列术语与完整释义
-/
def check_7c4598d5db53_57 : Rule :=
  ⟨"办案机关", "依法行使侦查权、检察权和审判权的国家机关"⟩
theorem rule_7c4598d5db53_57 (e : Review) :
    assess check_7c4598d5db53_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7c4598d5db53_57.term = .yes ∧
      ((e.description check_7c4598d5db53_57.meaning = .yes ∧ e.usage check_7c4598d5db53_57.term = .no) ∨
       (e.description check_7c4598d5db53_57.meaning = .no ∧ e.usage check_7c4598d5db53_57.term = .yes)) :=
  conflict_iff check_7c4598d5db53_57 e
example : tests check_7c4598d5db53_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
