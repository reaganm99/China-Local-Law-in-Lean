import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十条（节选）　任何单位和个人应当自觉维护环境卫生，按照规定投放生活垃圾。
普遍义务
-/
def check_7241e41a0088_30 : Rule := ⟨.publicActors, "任何单位和个人", "自觉维护环境卫生，按照规定投放生活垃圾", false⟩
theorem rule_7241e41a0088_30 (xs : List Entry) :
    review check_7241e41a0088_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7241e41a0088_30 x :=
  witness _ _
example : tests check_7241e41a0088_30 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十一条（节选）　任何单位和个人不得随意倾倒、抛撒、堆放厨余垃圾。
普遍禁止
-/
def check_7241e41a0088_31 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、抛撒、堆放厨余垃圾", true⟩
theorem rule_7241e41a0088_31 (xs : List Entry) :
    review check_7241e41a0088_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7241e41a0088_31 x :=
  witness _ _
example : tests check_7241e41a0088_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第四条（节选）　各级人民政府应当依法查处无证无照经营。
各级职责
-/
def check_6bddf5aebdfd_4 : Rule := ⟨.localLevels, "各级人民政府", "依法查处无证无照经营", false⟩
theorem rule_6bddf5aebdfd_4 (xs : List Entry) :
    review check_6bddf5aebdfd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bddf5aebdfd_4 x :=
  witness _ _
example : tests check_6bddf5aebdfd_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第六条（节选）　乡镇人民政府和街道办事处应当推动本辖区基层寄递物流综合服务站发挥代收代发职责，为基层人民群众提供优质寄递服务。
乡镇和街道职责
-/
def check_8b7e3df0e11c_6 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "推动本辖区基层寄递物流综合服务站发挥代收代发职责，为基层人民群众提供优质寄递服务", false⟩
theorem rule_8b7e3df0e11c_6 (xs : List Entry) :
    review check_8b7e3df0e11c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b7e3df0e11c_6 x :=
  witness _ _
example : tests check_8b7e3df0e11c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第五条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，将文明行为基本要求纳入村规民约、居民公约，协助做好本辖区文明行为促进工作。
村居委员会职责
-/
def check_29ecb65061d1_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，将文明行为基本要求纳入村规民约、居民公约，协助做好本辖区文明行为促进工作", false⟩
theorem rule_29ecb65061d1_5 (xs : List Entry) :
    review check_29ecb65061d1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29ecb65061d1_5 x :=
  witness _ _
example : tests check_29ecb65061d1_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第六条（节选）　乡(镇)人民政府、街道办事处应当按照县（区）人民政府规定的职责，做好本区域内的停车场管理工作。
乡镇和街道职责
-/
def check_7ffe1730425c_6 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "按照县（区）人民政府规定的职责，做好本区域内的停车场管理工作", false⟩
theorem rule_7ffe1730425c_6 (xs : List Entry) :
    review check_7ffe1730425c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ffe1730425c_6 x :=
  witness _ _
example : tests check_7ffe1730425c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本区域内河道和水库保护和治理工作。
乡镇和街道职责
-/
def check_2d43a677dec4_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本区域内河道和水库保护和治理工作", false⟩
theorem rule_2d43a677dec4_6 (xs : List Entry) :
    review check_2d43a677dec4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d43a677dec4_6 x :=
  witness _ _
example : tests check_2d43a677dec4_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当将烟花爆竹安全管理纳入基层社会治理工作。
乡镇和街道职责
-/
def check_cadff61806c5_3 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "将烟花爆竹安全管理纳入基层社会治理工作", false⟩
theorem rule_cadff61806c5_3 (xs : List Entry) :
    review check_cadff61806c5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cadff61806c5_3 x :=
  witness _ _
example : tests check_cadff61806c5_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第三十条（节选）　居（村）民委员会应当派代表列席会议。
村居委员会职责
-/
def check_499e39475d2a_30 : Rule := ⟨.committees, "居（村）民委员会", "派代表列席会议", false⟩
theorem rule_499e39475d2a_30 (xs : List Entry) :
    review check_499e39475d2a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_499e39475d2a_30 x :=
  witness _ _
example : tests check_499e39475d2a_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十九条（节选）　县级以上人民政府生活垃圾分类主管部门应当加强对生活垃圾分类投放管理责任人的培训。
县级以上职责
-/
def check_1f51a4a674b7_19 : Rule := ⟨.countyUp, "县级以上人民政府生活垃圾分类主管部门", "加强对生活垃圾分类投放管理责任人的培训", false⟩
theorem rule_1f51a4a674b7_19 (xs : List Entry) :
    review check_1f51a4a674b7_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f51a4a674b7_19 x :=
  witness _ _
example : tests check_1f51a4a674b7_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十一条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_1f51a4a674b7_21 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_1f51a4a674b7_21 (xs : List Entry) :
    review check_1f51a4a674b7_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f51a4a674b7_21 x :=
  witness _ _
example : tests check_1f51a4a674b7_21 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
