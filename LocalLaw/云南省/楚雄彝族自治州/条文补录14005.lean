import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十四条（节选）　违反本条例第十六条规定的，由自然资源规划行政主管部门责令改正；拒不改正的，依照法律、法规的规定处理。
后续条件和初始情形分开核对
-/
def check_0425870c453e_24 : Rule :=
  ⟨"违反本条例第十六条规定的", "由自然资源规划行政主管部门责令改正", "拒不改正的", "依照法律、法规的规定处理", .later⟩
theorem rule_0425870c453e_24 (e : Evidence) :
    ((review check_0425870c453e_24 e).1 = .refer check_0425870c453e_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0425870c453e_24.first = .yes) ∧
    ((review check_0425870c453e_24 e).2 = .refer check_0425870c453e_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0425870c453e_24.second = .yes ∧ additional check_0425870c453e_24 e = .yes) :=
  review_iff check_0425870c453e_24 e
set_option maxRecDepth 4096 in
example : tests check_0425870c453e_24 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十九条（节选）　查处违法建设的机关作出限期拆除决定后，当事人逾期不拆除的，具有强制拆除权的机关应当在违法建（构）筑物的显著位置和本级人民政府、本单位门户网站或者报刊上张贴、刊登催告书，催告限期拆除；经催告仍不自行拆除的，依法强制拆除。
后续条件和初始情形分开核对
-/
def check_64ed5c446ae3_49 : Rule :=
  ⟨"查处违法建设的机关作出限期拆除决定后，当事人逾期不拆除的", "具有强制拆除权的机关应当在违法建（构）筑物的显著位置和本级人民政府、本单位门户网站或者报刊上张贴、刊登催告书，催告限期拆除", "经催告仍不自行拆除的", "依法强制拆除", .later⟩
theorem rule_64ed5c446ae3_49 (e : Evidence) :
    ((review check_64ed5c446ae3_49 e).1 = .refer check_64ed5c446ae3_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_64ed5c446ae3_49.first = .yes) ∧
    ((review check_64ed5c446ae3_49 e).2 = .refer check_64ed5c446ae3_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_64ed5c446ae3_49.second = .yes ∧ additional check_64ed5c446ae3_49 e = .yes) :=
  review_iff check_64ed5c446ae3_49 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_49 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
