import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十七条（节选）　具备条件的闲置办公用房、学校、宾馆、医院、疗养院、厂房、商业设施等，可以改造为养老服务设施，有关部门应当简化办事程序，及时办理相关手续,并加强监督管理。
并列分句核对可选行为与义务
-/
def check_04240c5e77a3_17 : Rule :=
  ⟨⟨"具备条件的闲置办公用房、学校、宾馆、医院、疗养院、厂房、商业设施等，", .option, "改造为养老服务设施"⟩, ⟨"有关部门", .duty, "简化办事程序，及时办理相关手续,并加强监督管理"⟩⟩
theorem rule_04240c5e77a3_17 (a b : Evidence) :
    review check_04240c5e77a3_17 a b =
      (interpret check_04240c5e77a3_17.first.mode .yes, interpret check_04240c5e77a3_17.second.mode .yes) ↔
      (a.applies check_04240c5e77a3_17.first = .yes ∧ a.occurrence check_04240c5e77a3_17.first = .yes) ∧
      (b.applies check_04240c5e77a3_17.second = .yes ∧ b.occurrence check_04240c5e77a3_17.second = .yes) :=
  review_iff check_04240c5e77a3_17 a b
example : tests check_04240c5e77a3_17 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十二条（节选）　产生危险废物的单位，必须按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物，不得擅自倾倒、堆放、填埋，防止污染土壤和地下水。
并列分句核对义务与禁止
-/
def check_3bab600ae07f_32 : Rule :=
  ⟨⟨"产生危险废物的单位，", .duty, "按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物"⟩, ⟨"", .ban, "擅自倾倒、堆放、填埋，防止污染土壤和地下水"⟩⟩
theorem rule_3bab600ae07f_32 (a b : Evidence) :
    review check_3bab600ae07f_32 a b =
      (interpret check_3bab600ae07f_32.first.mode .yes, interpret check_3bab600ae07f_32.second.mode .yes) ↔
      (a.applies check_3bab600ae07f_32.first = .yes ∧ a.occurrence check_3bab600ae07f_32.first = .yes) ∧
      (b.applies check_3bab600ae07f_32.second = .yes ∧ b.occurrence check_3bab600ae07f_32.second = .yes) :=
  review_iff check_3bab600ae07f_32 a b
example : tests check_3bab600ae07f_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十一条（节选）　华侨在本省办理金融、教育、医疗、交通、电信、社会保险、财产登记等事务，需要提供身份证明的，可以凭本人的护照证明其身份，有关部门和单位应当予以认可。
并列分句核对可选行为与义务
-/
def check_91da483a32ec_11 : Rule :=
  ⟨⟨"华侨在本省办理金融、教育、医疗、交通、电信、社会保险、财产登记等事务，需要提供身份证明的，", .option, "凭本人的护照证明其身份"⟩, ⟨"有关部门和单位", .duty, "予以认可"⟩⟩
theorem rule_91da483a32ec_11 (a b : Evidence) :
    review check_91da483a32ec_11 a b =
      (interpret check_91da483a32ec_11.first.mode .yes, interpret check_91da483a32ec_11.second.mode .yes) ↔
      (a.applies check_91da483a32ec_11.first = .yes ∧ a.occurrence check_91da483a32ec_11.first = .yes) ∧
      (b.applies check_91da483a32ec_11.second = .yes ∧ b.occurrence check_91da483a32ec_11.second = .yes) :=
  review_iff check_91da483a32ec_11 a b
example : tests check_91da483a32ec_11 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十八条（节选）　直接接触药品的包装材料和容器应当保持清洁，不得污染药品。
并列分句核对义务与禁止
-/
def check_e5fa8420741b_18 : Rule :=
  ⟨⟨"直接接触药品的包装材料和容器", .duty, "保持清洁"⟩, ⟨"", .ban, "污染药品"⟩⟩
theorem rule_e5fa8420741b_18 (a b : Evidence) :
    review check_e5fa8420741b_18 a b =
      (interpret check_e5fa8420741b_18.first.mode .yes, interpret check_e5fa8420741b_18.second.mode .yes) ↔
      (a.applies check_e5fa8420741b_18.first = .yes ∧ a.occurrence check_e5fa8420741b_18.first = .yes) ∧
      (b.applies check_e5fa8420741b_18.second = .yes ∧ b.occurrence check_e5fa8420741b_18.second = .yes) :=
  review_iff check_e5fa8420741b_18 a b
example : tests check_e5fa8420741b_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
