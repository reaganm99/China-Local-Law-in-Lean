import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十一条（节选）　登记机构应当就需要（预）销售的房屋等建筑物、构筑物所对应的不动产登记簿上记载的房屋等建筑物、构筑物的面积、坐落、权利状况等信息实时推送给住房城乡建设部门；住房城乡建设部门应当就（预）销售房屋等建筑物、构筑物的面积、坐落、销售状况等信息实时推送给登记机构。
同句分段核对义务与义务
-/
def check_adf5ac18c003_61 : Rule :=
  ⟨⟨"登记机构", .duty, "就需要（预）销售的房屋等建筑物、构筑物所对应的不动产登记簿上记载的房屋等建筑物、构筑物的面积、坐落、权利状况等信息实时推送给住房城乡建设部门"⟩, ⟨"住房城乡建设部门", .duty, "就（预）销售房屋等建筑物、构筑物的面积、坐落、销售状况等信息实时推送给登记机构"⟩⟩
theorem rule_adf5ac18c003_61 (a b : Evidence) :
    review check_adf5ac18c003_61 a b =
      (interpret check_adf5ac18c003_61.first.mode .yes, interpret check_adf5ac18c003_61.second.mode .yes) ↔
      (a.applies check_adf5ac18c003_61.first = .yes ∧ a.occurrence check_adf5ac18c003_61.first = .yes) ∧
      (b.applies check_adf5ac18c003_61.second = .yes ∧ b.occurrence check_adf5ac18c003_61.second = .yes) :=
  review_iff check_adf5ac18c003_61 a b
example : tests check_adf5ac18c003_61 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
