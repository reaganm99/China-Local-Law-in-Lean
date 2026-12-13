import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第三条（节选）　本条例所称规范性文件，是指人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下简称制定机关），依照法定权限和程序制定的，涉及公民、法人和其他组织的权利与义务，具有普遍约束力并在一定时期内反复适用的文件。
地方文件明列术语与完整释义
-/
def check_062169a98956_3 : Rule :=
  ⟨"规范性文件", "人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下简称制定机关），依照法定权限和程序制定的，涉及公民、法人和其他组织的权利与义务，具有普遍约束力并在一定时期内反复适用的文件"⟩
theorem rule_062169a98956_3 (e : Review) :
    assess check_062169a98956_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_062169a98956_3.term = .yes ∧
      ((e.description check_062169a98956_3.meaning = .yes ∧ e.usage check_062169a98956_3.term = .no) ∨
       (e.description check_062169a98956_3.meaning = .no ∧ e.usage check_062169a98956_3.term = .yes)) :=
  conflict_iff check_062169a98956_3 e
example : tests check_062169a98956_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第六十一条（节选）　本条例所称其他有效身份证明，是指居民户口簿、军官证、警官证、士兵证、护照、驾驶证等国家规定的其他有效身份证明。
地方文件明列术语与完整释义
-/
def check_176346ce7c47_61 : Rule :=
  ⟨"其他有效身份证明", "居民户口簿、军官证、警官证、士兵证、护照、驾驶证等国家规定的其他有效身份证明"⟩
theorem rule_176346ce7c47_61 (e : Review) :
    assess check_176346ce7c47_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_176346ce7c47_61.term = .yes ∧
      ((e.description check_176346ce7c47_61.meaning = .yes ∧ e.usage check_176346ce7c47_61.term = .no) ∨
       (e.description check_176346ce7c47_61.meaning = .no ∧ e.usage check_176346ce7c47_61.term = .yes)) :=
  conflict_iff check_176346ce7c47_61 e
example : tests check_176346ce7c47_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
