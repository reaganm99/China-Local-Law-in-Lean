import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十六条（节选）　确需暂时保留的，应当在建设工程规划许可证中明确拆除期限，到期后建设单位应当自行拆除。
并列分句核对义务与义务
-/
def check_17f0adbb0342_36 : Rule :=
  ⟨⟨"确需暂时保留的，", .duty, "在建设工程规划许可证中明确拆除期限"⟩, ⟨"到期后建设单位", .duty, "自行拆除"⟩⟩
theorem rule_17f0adbb0342_36 (a b : Evidence) :
    review check_17f0adbb0342_36 a b =
      (interpret check_17f0adbb0342_36.first.mode .yes, interpret check_17f0adbb0342_36.second.mode .yes) ↔
      (a.applies check_17f0adbb0342_36.first = .yes ∧ a.occurrence check_17f0adbb0342_36.first = .yes) ∧
      (b.applies check_17f0adbb0342_36.second = .yes ∧ b.occurrence check_17f0adbb0342_36.second = .yes) :=
  review_iff check_17f0adbb0342_36 a b
example : tests check_17f0adbb0342_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十七条（节选）　市、县（市）区、乡镇人民政府应当在重大建设工程、可能发生严重次生灾害的建设工程以及学校、幼儿园、医院、养老机构、大型商场等人员密集场所推广应用减震隔震等新型防震抗震技术，城乡建设、地震等有关部门应当对应用减震隔震的建设工程给予技术指导。
并列分句核对义务与义务
-/
def check_4c977261ece8_27 : Rule :=
  ⟨⟨"市、县（市）区、乡镇人民政府", .duty, "在重大建设工程、可能发生严重次生灾害的建设工程以及学校、幼儿园、医院、养老机构、大型商场等人员密集场所推广应用减震隔震等新型防震抗震技术"⟩, ⟨"城乡建设、地震等有关部门", .duty, "对应用减震隔震的建设工程给予技术指导"⟩⟩
theorem rule_4c977261ece8_27 (a b : Evidence) :
    review check_4c977261ece8_27 a b =
      (interpret check_4c977261ece8_27.first.mode .yes, interpret check_4c977261ece8_27.second.mode .yes) ↔
      (a.applies check_4c977261ece8_27.first = .yes ∧ a.occurrence check_4c977261ece8_27.first = .yes) ∧
      (b.applies check_4c977261ece8_27.second = .yes ∧ b.occurrence check_4c977261ece8_27.second = .yes) :=
  review_iff check_4c977261ece8_27 a b
example : tests check_4c977261ece8_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
