import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二条（节选）　本办法所称法律法规实施机关是指市人民政府及其部门、派出机关，市中级人民法院，市人民检察院，以及承担市人民政府职责范围内社会管理职能的实行垂直领导的部门或者机构。
本法规术语与完整定义的双向比对
-/
def check_a9f430f5395c_2 : Rule :=
  ⟨"法律法规实施机关", "市人民政府及其部门、派出机关，市中级人民法院，市人民检察院，以及承担市人民政府职责范围内社会管理职能的实行垂直领导的部门或者机构"⟩
theorem rule_a9f430f5395c_2 (e : Review) :
    assess check_a9f430f5395c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a9f430f5395c_2.term = .yes ∧
      ((e.description check_a9f430f5395c_2.meaning = .yes ∧ e.usage check_a9f430f5395c_2.term = .no) ∨
       (e.description check_a9f430f5395c_2.meaning = .no ∧ e.usage check_a9f430f5395c_2.term = .yes)) :=
  conflict_iff check_a9f430f5395c_2 e
example : tests check_a9f430f5395c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第二条（节选）　本条例所称公共体育设施，是指由政府或者社会力量投资建设的，不以营利为目的、向公众开放用于开展体育活动的场馆、场地和器材。
本法规术语与完整定义的双向比对
-/
def check_92fbde378dae_2 : Rule :=
  ⟨"公共体育设施", "由政府或者社会力量投资建设的，不以营利为目的、向公众开放用于开展体育活动的场馆、场地和器材"⟩
theorem rule_92fbde378dae_2 (e : Review) :
    assess check_92fbde378dae_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_92fbde378dae_2.term = .yes ∧
      ((e.description check_92fbde378dae_2.meaning = .yes ∧ e.usage check_92fbde378dae_2.term = .no) ∨
       (e.description check_92fbde378dae_2.meaning = .no ∧ e.usage check_92fbde378dae_2.term = .yes)) :=
  conflict_iff check_92fbde378dae_2 e
example : tests check_92fbde378dae_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第二条（节选）　本条例所称城市建筑外立面是指城市建（构）筑物和其他设施外侧立面。
本法规术语与完整定义的双向比对
-/
def check_c7341430f932_2 : Rule :=
  ⟨"城市建筑外立面", "城市建（构）筑物和其他设施外侧立面"⟩
theorem rule_c7341430f932_2 (e : Review) :
    assess check_c7341430f932_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7341430f932_2.term = .yes ∧
      ((e.description check_c7341430f932_2.meaning = .yes ∧ e.usage check_c7341430f932_2.term = .no) ∨
       (e.description check_c7341430f932_2.meaning = .no ∧ e.usage check_c7341430f932_2.term = .yes)) :=
  conflict_iff check_c7341430f932_2 e
example : tests check_c7341430f932_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第三条（节选）　本条例所称建筑装饰装修，是指装修人使用装饰装修材料，对建（构）筑物外表和内部进行修饰处理的活动，包括建筑工程的装饰装修和农村居民自建住宅以外的个人住宅的装饰装修。
本法规术语与完整定义的双向比对
-/
def check_b363c780c26b_3 : Rule :=
  ⟨"建筑装饰装修", "装修人使用装饰装修材料，对建（构）筑物外表和内部进行修饰处理的活动，包括建筑工程的装饰装修和农村居民自建住宅以外的个人住宅的装饰装修"⟩
theorem rule_b363c780c26b_3 (e : Review) :
    assess check_b363c780c26b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b363c780c26b_3.term = .yes ∧
      ((e.description check_b363c780c26b_3.meaning = .yes ∧ e.usage check_b363c780c26b_3.term = .no) ∨
       (e.description check_b363c780c26b_3.meaning = .no ∧ e.usage check_b363c780c26b_3.term = .yes)) :=
  conflict_iff check_b363c780c26b_3 e
example : tests check_b363c780c26b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第四十五条（节选）　本条例所称再生水是指污水经处理后，达到一定的水质指标，满足某种用途要求，可以进行使用的水。
本法规术语与完整定义的双向比对
-/
def check_0ff0dd7d5023_45 : Rule :=
  ⟨"再生水", "污水经处理后，达到一定的水质指标，满足某种用途要求，可以进行使用的水"⟩
theorem rule_0ff0dd7d5023_45 (e : Review) :
    assess check_0ff0dd7d5023_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ff0dd7d5023_45.term = .yes ∧
      ((e.description check_0ff0dd7d5023_45.meaning = .yes ∧ e.usage check_0ff0dd7d5023_45.term = .no) ∨
       (e.description check_0ff0dd7d5023_45.meaning = .no ∧ e.usage check_0ff0dd7d5023_45.term = .yes)) :=
  conflict_iff check_0ff0dd7d5023_45 e
example : tests check_0ff0dd7d5023_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
