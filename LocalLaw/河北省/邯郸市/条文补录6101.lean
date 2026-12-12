import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第八条（节选）　传统地方戏剧保护内容包括：（一）声腔、表演、导演、音乐等演艺技艺；（二）剧目、剧本、曲谱等文学艺术；
列举前两项归类核对
-/
def check_16727c12d46f_8 : Rule :=
  ⟨"传统地方戏剧保护内容包括", .member, "声腔、表演、导演、音乐等演艺技艺", "剧目、剧本、曲谱等文学艺术"⟩
theorem rule_16727c12d46f_8 (e : Evidence) (i : Position) :
    review check_16727c12d46f_8 e i = .listed ↔
    e.applies check_16727c12d46f_8 i (words check_16727c12d46f_8 i) = .yes ∧
    e.fact check_16727c12d46f_8 i (words check_16727c12d46f_8 i) = .yes :=
  positive_iff check_16727c12d46f_8 e i
example : tests check_16727c12d46f_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十五条（节选）　市司法行政机关应当从以下几个方面对规章送审稿进行审查：（一）是否符合上位法要求；（二）是否与现行的本市法规和规章相协调、相衔接；
列举前两项分别核对
-/
def check_578ea3df8164_45 : Rule :=
  ⟨"市司法行政机关应当从以下几个方面对规章送审稿进行审查", .must, "是否符合上位法要求", "是否与现行的本市法规和规章相协调、相衔接"⟩
theorem rule_578ea3df8164_45 (e : Evidence) (i : Position) :
    review check_578ea3df8164_45 e i = .fulfilled ↔
    e.applies check_578ea3df8164_45 i (words check_578ea3df8164_45 i) = .yes ∧
    e.fact check_578ea3df8164_45 i (words check_578ea3df8164_45 i) = .yes :=
  positive_iff check_578ea3df8164_45 e i
example : tests check_578ea3df8164_45 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六条（节选）　市城市管理行政主管部门主要职责是：（一）贯彻实施有关市容和环境卫生管理的法律、法规、规章；（二）编制市容和环境卫生工作的长期规划和年度计划；
列举前两项归类核对
-/
def check_2b7615f24642_6 : Rule :=
  ⟨"市城市管理行政主管部门主要职责是", .member, "贯彻实施有关市容和环境卫生管理的法律、法规、规章", "编制市容和环境卫生工作的长期规划和年度计划"⟩
theorem rule_2b7615f24642_6 (e : Evidence) (i : Position) :
    review check_2b7615f24642_6 e i = .listed ↔
    e.applies check_2b7615f24642_6 i (words check_2b7615f24642_6 i) = .yes ∧
    e.fact check_2b7615f24642_6 i (words check_2b7615f24642_6 i) = .yes :=
  positive_iff check_2b7615f24642_6 e i
example : tests check_2b7615f24642_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第七条（节选）　承担平安建设职能的领导机构负责见义勇为人员确认、奖励和保障工作的下列职责：（一）受理见义勇为人员的举荐、申报，进行调查、核实和确认；（二）协调落实见义勇为人员的奖励和保障措施；
列举前两项归类核对
-/
def check_4c1e339b97ca_7 : Rule :=
  ⟨"承担平安建设职能的领导机构负责见义勇为人员确认、奖励和保障工作的下列职责", .member, "受理见义勇为人员的举荐、申报，进行调查、核实和确认", "协调落实见义勇为人员的奖励和保障措施"⟩
theorem rule_4c1e339b97ca_7 (e : Evidence) (i : Position) :
    review check_4c1e339b97ca_7 e i = .listed ↔
    e.applies check_4c1e339b97ca_7 i (words check_4c1e339b97ca_7 i) = .yes ∧
    e.fact check_4c1e339b97ca_7 i (words check_4c1e339b97ca_7 i) = .yes :=
  positive_iff check_4c1e339b97ca_7 e i
example : tests check_4c1e339b97ca_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十二条（节选）　见义勇为基金来源包括：（一）政府财政拨款；（二）公民、法人或者其他组织自愿捐赠；
列举前两项归类核对
-/
def check_4c1e339b97ca_32 : Rule :=
  ⟨"见义勇为基金来源包括", .member, "政府财政拨款", "公民、法人或者其他组织自愿捐赠"⟩
theorem rule_4c1e339b97ca_32 (e : Evidence) (i : Position) :
    review check_4c1e339b97ca_32 e i = .listed ↔
    e.applies check_4c1e339b97ca_32 i (words check_4c1e339b97ca_32 i) = .yes ∧
    e.fact check_4c1e339b97ca_32 i (words check_4c1e339b97ca_32 i) = .yes :=
  positive_iff check_4c1e339b97ca_32 e i
example : tests check_4c1e339b97ca_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
