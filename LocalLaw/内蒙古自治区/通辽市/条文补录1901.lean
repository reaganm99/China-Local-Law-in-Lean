import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十五条（节选）　鼓励校外托管机构与学生监护人签订书面服务协议，明确双方权利义务。
政策表述与事项
-/
def check_de3ca5baed3b_15 : Rule := ⟨"", [.encourage], .none, "校外托管机构与学生监护人签订书面服务协议，明确双方权利义务"⟩
theorem rule_de3ca5baed3b_15 (e : Evidence) (cs : List Claim) :
    review check_de3ca5baed3b_15 e cs = .matchesText ↔ applies check_de3ca5baed3b_15 e cs :=
  matches_iff check_de3ca5baed3b_15 e cs
example : tests check_de3ca5baed3b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十四条（节选）　倡导文明祭扫，以敬献鲜花、植树绿化、踏青遥祭、网络祭扫、集体共祭、公祭悼念等方式吊唁和祭奠。
政策表述与事项
-/
def check_bb92fda25d60_14 : Rule := ⟨"", [.advocate], .none, "文明祭扫，以敬献鲜花、植树绿化、踏青遥祭、网络祭扫、集体共祭、公祭悼念等方式吊唁和祭奠"⟩
theorem rule_bb92fda25d60_14 (e : Evidence) (cs : List Claim) :
    review check_bb92fda25d60_14 e cs = .matchesText ↔ applies check_bb92fda25d60_14 e cs :=
  matches_iff check_bb92fda25d60_14 e cs
example : tests check_bb92fda25d60_14 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十五条（节选）　倡导满月、庆生、祝寿、升学、入伍、建房、乔迁、开业等余事内办。
政策表述与事项
-/
def check_bb92fda25d60_15 : Rule := ⟨"", [.advocate], .none, "满月、庆生、祝寿、升学、入伍、建房、乔迁、开业等余事内办"⟩
theorem rule_bb92fda25d60_15 (e : Evidence) (cs : List Claim) :
    review check_bb92fda25d60_15 e cs = .matchesText ↔ applies check_bb92fda25d60_15 e cs :=
  matches_iff check_bb92fda25d60_15 e cs
example : tests check_bb92fda25d60_15 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第十四条（节选）　鼓励蒙药研究机构、学术团体、保护单位等组织和个人，从事蒙药经典方、验方、秘方、常用方等药方的挖掘、抢救和保护。
政策表述与事项
-/
def check_18d7ca693cf3_14 : Rule := ⟨"", [.encourage], .none, "蒙药研究机构、学术团体、保护单位等组织和个人，从事蒙药经典方、验方、秘方、常用方等药方的挖掘、抢救和保护"⟩
theorem rule_18d7ca693cf3_14 (e : Evidence) (cs : List Claim) :
    review check_18d7ca693cf3_14 e cs = .matchesText ↔ applies check_18d7ca693cf3_14 e cs :=
  matches_iff check_18d7ca693cf3_14 e cs
example : tests check_18d7ca693cf3_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第十五条（节选）　鼓励拥有蒙药古籍文献、实物、知识产权或者专有技术的组织和个人，通过依法转让、合作开发等多种方式，参与利益分配，发展蒙药产业。
政策表述与事项
-/
def check_18d7ca693cf3_15 : Rule := ⟨"", [.encourage], .none, "拥有蒙药古籍文献、实物、知识产权或者专有技术的组织和个人，通过依法转让、合作开发等多种方式，参与利益分配，发展蒙药产业"⟩
theorem rule_18d7ca693cf3_15 (e : Evidence) (cs : List Claim) :
    review check_18d7ca693cf3_15 e cs = .matchesText ↔ applies check_18d7ca693cf3_15 e cs :=
  matches_iff check_18d7ca693cf3_15 e cs
example : tests check_18d7ca693cf3_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
