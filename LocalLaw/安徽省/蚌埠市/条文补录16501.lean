import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第三十一条（节选）　依照法律、法规规定，应当由市或者县人民政府文化行政主管部门依法实施的行政处罚，市或者县人民政府文化行政主管部门可以依法委托同级文化市场综合执法机构实施。
并列分句核对义务与可选行为
-/
def check_c1217b4f2188_31 : Rule :=
  ⟨⟨"依照法律、法规规定，", .duty, "由市或者县人民政府文化行政主管部门依法实施的行政处罚"⟩, ⟨"市或者县人民政府文化行政主管部门", .option, "依法委托同级文化市场综合执法机构实施"⟩⟩
theorem rule_c1217b4f2188_31 (a b : Evidence) :
    review check_c1217b4f2188_31 a b =
      (interpret check_c1217b4f2188_31.first.mode .yes, interpret check_c1217b4f2188_31.second.mode .yes) ↔
      (a.applies check_c1217b4f2188_31.first = .yes ∧ a.occurrence check_c1217b4f2188_31.first = .yes) ∧
      (b.applies check_c1217b4f2188_31.second = .yes ∧ b.occurrence check_c1217b4f2188_31.second = .yes) :=
  review_iff check_c1217b4f2188_31 a b
example : tests check_c1217b4f2188_31 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
